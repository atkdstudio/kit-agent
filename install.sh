#!/usr/bin/env bash
# Install or update kit-agent in a repo: ./install.sh <path-to-repo>
#
# Safe to run any number of times. A file is written only when it is missing or
# still exactly as the kit last wrote it. Anything else is left alone and
# reported. (M6)
set -euo pipefail

usage() { echo "Usage: $0 <path-to-repo>" >&2; exit 2; }
[ $# -eq 1 ] || usage

kit=$(cd "$(dirname "$0")" && pwd -P)
target=$(cd "$1" 2>/dev/null && pwd -P) || { echo "Not a directory: $1" >&2; exit 2; }
root=$(git -C "$target" rev-parse --show-toplevel 2>/dev/null) || { echo "Not a git repo: $target" >&2; exit 2; }
[ "$(cd "$root" && pwd -P)" = "$target" ] || { echo "Run it on the top folder of the repo: $root" >&2; exit 2; }
[ "$target" != "$kit" ] || { echo "The target is the kit itself." >&2; exit 2; }

lock="$target/.agents/kit-agent.lock"
[ ! -e "$lock" ] || [ -f "$lock" ] || { echo "Not a file: $lock" >&2; exit 2; }
new_lock=$(mktemp)
trap 'rm -f "$new_lock"' EXIT
written=0 same=0 skipped=0

hash_of() { git hash-object --no-filters -- "$1"; }
locked_hash() { [ -f "$lock" ] && awk -v p="$1" '$2 == p { print $1; exit }' "$lock" || true; }
skip() { echo "skipped  $1 ($2)"; skipped=$((skipped + 1)); }

# True when a parent folder of $1 is a link, so writing there could land elsewhere.
through_link() {
  local dir
  dir=$(dirname "$1")
  while [ "$dir" != "." ]; do
    [ ! -L "$target/$dir" ] || return 0
    dir=$(dirname "$dir")
  done
  return 1
}

put() { # put <file in kit> <path in target>
  local src="$kit/$1" rel="$2" dest="$target/$2" want have old
  want=$(hash_of "$src")
  old=$(locked_hash "$rel")
  if through_link "$rel"; then
    skip "$rel" "its folder is a link"
  elif [ -L "$dest" ] || { [ -e "$dest" ] && [ ! -f "$dest" ]; }; then
    skip "$rel" "not a regular file"
  elif [ ! -e "$dest" ]; then
    if [ -n "$old" ]; then
      skip "$rel" "you deleted it"
    else
      mkdir -p "$(dirname "$dest")"
      cp "$src" "$dest"
      echo "added    $rel"
      written=$((written + 1))
      old=$want
    fi
  else
    have=$(hash_of "$dest")
    if [ "$have" = "$want" ]; then
      same=$((same + 1))
      old=$want
    elif [ -n "$old" ] && [ "$have" = "$old" ]; then
      rm -f "$dest" # a new file, so that a hard link elsewhere keeps its content
      cp "$src" "$dest"
      echo "updated  $rel"
      written=$((written + 1))
      old=$want
    elif [ -n "$old" ]; then
      skip "$rel" "you changed it"
    else
      skip "$rel" "it was there before the kit"
    fi
  fi
  [ -z "$old" ] || echo "$old $rel" >> "$new_lock"
}

link() { # link <skill name>
  local rel=".claude/skills/$1" to="../../.agents/skills/$1"
  local dest="$target/$rel"
  if [ "$dest" -ef "$target/.agents/skills/$1" ]; then
    same=$((same + 1))
  elif through_link "$rel"; then
    skip "$rel" "its folder is a link"
  elif [ -e "$dest" ] || [ -L "$dest" ]; then
    skip "$rel" "it was there before the kit"
  else
    mkdir -p "$(dirname "$dest")"
    ln -s "$to" "$dest"
    echo "linked   $rel"
    written=$((written + 1))
  fi
}

while IFS= read -r file; do
  put "skills/$file" ".agents/skills/$file"
done < <(cd "$kit/skills" && find . -type f ! -name '.*' | sed 's|^\./||' | LC_ALL=C sort)

for dir in "$kit"/skills/*/; do
  link "$(basename "$dir")"
done

put templates/AGENTS.md AGENTS.md
put templates/CLAUDE.md CLAUDE.md
put templates/claude/settings.json .claude/settings.json
put templates/github/checks.yml .github/workflows/checks.yml
put templates/github/full-checks.yml .github/workflows/full-checks.yml
put templates/github/dependabot.yml .github/dependabot.yml

# Files an earlier version installed and this one no longer has.
if [ -f "$lock" ]; then
  while read -r old rel; do
    if ! awk -v p="$rel" '$2 == p { found = 1 } END { exit !found }' "$new_lock"; then
      [ ! -e "$target/$rel" ] || skip "$rel" "no longer in the kit, delete it if you do not need it"
      [ ! -e "$target/$rel" ] || echo "$old $rel" >> "$new_lock"
    fi
  done < "$lock"
fi

if ! through_link ".agents/kit-agent.lock" && [ ! -L "$lock" ]; then
  mkdir -p "$(dirname "$lock")"
  LC_ALL=C sort -k2 "$new_lock" | cmp -s - "$lock" 2>/dev/null || LC_ALL=C sort -k2 "$new_lock" > "$lock"
fi

echo "Done: $written written, $same already up to date, $skipped skipped."
