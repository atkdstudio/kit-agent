#!/usr/bin/env bash
# Checks install.sh in throwaway repos.
set -euo pipefail

kit=$(cd "$(dirname "$0")/.." && pwd -P)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fail() { echo "FAIL: $1" >&2; exit 1; }
ok() { echo "ok: $1"; }
new_repo() { git init -q "$tmp/$1"; echo "$tmp/$1"; }
snapshot() { (cd "$1" && find . -path ./.git -prune -o \( -type f -o -type l \) -print | LC_ALL=C sort | while read -r f; do printf '%s ' "$f"; if [ -L "$f" ]; then readlink "$f"; else git hash-object --no-filters "$f"; fi; done); }

# A copy of the kit, so a test can change it.
cp -R "$kit" "$tmp/kit"

repo=$(new_repo fresh)
"$tmp/kit/install.sh" "$repo" > /dev/null
for s in grill to-issues implement review compound; do
  [ -f "$repo/.agents/skills/$s/SKILL.md" ] || fail "$s is missing"
  [ -L "$repo/.claude/skills/$s" ] && [ -f "$repo/.claude/skills/$s/SKILL.md" ] || fail "link for $s is broken"
done
[ -f "$repo/AGENTS.md" ] && [ -f "$repo/.claude/settings.json" ] && [ -f "$repo/.github/workflows/checks.yml" ] && [ -f "$repo/.github/workflows/full-checks.yml" ] && [ -f "$repo/.github/dependabot.yml" ] || fail "a template is missing"
ok "fresh install"

before=$(snapshot "$repo")
out=$("$tmp/kit/install.sh" "$repo")
[ "$before" = "$(snapshot "$repo")" ] || fail "a second run changed files"
case "$out" in *"0 written"*"0 skipped"*) ;; *) fail "a second run was not quiet: $out" ;; esac
ok "second run changes nothing"

echo "mine" >> "$repo/.agents/skills/grill/SKILL.md"
echo "new line" >> "$tmp/kit/skills/grill/SKILL.md"
echo "new line" >> "$tmp/kit/skills/review/SKILL.md"
ln "$repo/.agents/skills/review/SKILL.md" "$tmp/hard-link"
rm "$repo/CLAUDE.md"
out=$("$tmp/kit/install.sh" "$repo")
grep -q '^mine$' "$repo/.agents/skills/grill/SKILL.md" || fail "an edited file was overwritten"
grep -q '^new line$' "$repo/.agents/skills/review/SKILL.md" || fail "an untouched file was not updated"
! grep -q '^new line$' "$tmp/hard-link" || fail "an update wrote through a hard link"
[ ! -e "$repo/CLAUDE.md" ] || fail "a deleted file came back"
case "$out" in *"skipped  .agents/skills/grill/SKILL.md (you changed it)"*) ;; *) fail "the skip was not reported" ;; esac
before=$(snapshot "$repo")
"$tmp/kit/install.sh" "$repo" > /dev/null
[ "$before" = "$(snapshot "$repo")" ] || fail "a run after an update changed files"
ok "update keeps edits and deletions"

repo=$(new_repo existing)
mkdir -p "$repo/.claude/skills/review" "$tmp/elsewhere"
echo "theirs" > "$repo/AGENTS.md"
echo "theirs" > "$repo/.claude/skills/review/SKILL.md"
ln -s "$tmp/elsewhere" "$repo/.github"
"$tmp/kit/install.sh" "$repo" > /dev/null
[ "$(cat "$repo/AGENTS.md")" = "theirs" ] || fail "an existing AGENTS.md was overwritten"
[ "$(cat "$repo/.claude/skills/review/SKILL.md")" = "theirs" ] || fail "an existing skill was overwritten"
[ -z "$(ls -A "$tmp/elsewhere")" ] || fail "wrote through a linked folder"
"$tmp/kit/install.sh" "$repo" > /dev/null
[ "$(cat "$repo/AGENTS.md")" = "theirs" ] || fail "a second run overwrote an existing AGENTS.md"
ok "existing files are kept"

repo=$(new_repo linked)
mkdir -p "$repo/.agents/skills" "$repo/.claude"
ln -s ../.agents/skills "$repo/.claude/skills"
out=$("$tmp/kit/install.sh" "$repo")
[ -f "$repo/.claude/skills/grill/SKILL.md" ] && [ ! -L "$repo/.agents/skills/grill" ] || fail "a linked skills folder broke"
case "$out" in *"0 skipped"*) ;; *) fail "a linked skills folder was reported: $out" ;; esac
ok "a linked skills folder works"

mkdir -p "$tmp/plain" "$tmp/fresh/sub"
! "$tmp/kit/install.sh" "$tmp/plain" 2> /dev/null || fail "installed outside a git repo"
! "$tmp/kit/install.sh" "$tmp/fresh/sub" 2> /dev/null || fail "installed in a subfolder"
! "$tmp/kit/install.sh" 2> /dev/null || fail "ran without a target"
ok "wrong targets are refused"

repo=$(new_repo badlock)
mkdir -p "$repo/.agents/kit-agent.lock"
! "$tmp/kit/install.sh" "$repo" 2> /dev/null || fail "installed over a lock that is not a file"
[ ! -e "$repo/AGENTS.md" ] || fail "wrote files before checking the lock"
ok "a broken lock stops the install before it writes"

echo "All install tests passed."
