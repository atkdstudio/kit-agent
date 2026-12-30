# kit-agent

Five skills, a starter `AGENTS.md` and a CI template for building software with coding agents when one person approves everything.

It needs a GitHub repo, and the free plan is enough. It needs no issue tracker or wiki: specs, issues and lessons are Markdown files in your repo. To use a tracker instead, change one section of your `AGENTS.md`.

| Skill | What it does |
|---|---|
| `grill` | Asks until a vague idea becomes a short spec |
| `to-issues` | Splits a spec into issues with a size, criteria and an order |
| `implement` | Builds one issue, with as much process as its size needs |
| `review` | Checks the change against the issue and says what blocks the merge |
| `compound` | Turns a repeated mistake into a check, a rule or a note |

[sizes.md](skills/implement/sizes.md) decides how much process each piece of work gets. A typo fix needs a diff. A database migration needs an approved plan, end-to-end tests and a review in a new session.

## Daily use

Say these to the agent, inside your repo.

| When you want to | Say | Then you |
|---|---|---|
| Keep an idea for later | "Add to the roadmap: …" | Nothing |
| Start something | "Grill me on …" | Answer, then approve the spec |
| Split the work | "Split this spec into issues" | Approve the list |
| Build | "Do 01" | Approve the plan first if the size is L. Push and open the PR, as a draft if the size asks for a review |
| Check | "Review 01", in a new session | Read the diff, mark the PR ready, merge when the checks pass |
| Keep a lesson | "Compound" | Approve the new check or rule, if there is one |
| Find your place | "What's next?" | Pick one |

Everything this leaves behind is in `docs/`: `roadmap.md`, `briefs/`, `issues/`, `plans/`, `adr/` and `solutions/`. Each appears the first time it is needed.

## Install

```bash
git clone https://github.com/ATKDStudio/kit-agent
kit-agent/install.sh path/to/your/repo
```

This adds:

| Path | Used by |
|---|---|
| `.agents/skills/` | Codex and other tools that read this folder |
| `.claude/skills/` | Claude Code, as links to the folder above |
| `AGENTS.md`, `CLAUDE.md` | Rules for every session. Fill in the `<…>` parts |
| `.claude/settings.json` | Stops Claude Code from reading secrets, pushing, opening or merging PRs. Makes it ask before it deletes files or sends data out. Turns off its private memory, so that rules stay in the repo |
| `.github/workflows/checks.yml` | Secret scan and a warning about large new tooling, on every push to a PR |
| `.github/workflows/full-checks.yml` | Your own check command, once the PR is ready |
| `.github/dependabot.yml` | Weekly updates for GitHub Actions. Add your package manager |
| `.agents/kit-agent.lock` | What the kit wrote, so that an update never overwrites your edits |

To update, pull the kit and run the same command. It writes a file only when it is missing or unchanged since the kit wrote it, and lists everything it skipped. A file that was already there and is identical to the kit's copy counts as written by the kit. If your repo already has an `AGENTS.md` or `settings.json`, copy what you want from [templates](templates) by hand.

## After installing

The kit is installed when one small issue has gone all the way through it. (K31)

1. Fill in `AGENTS.md`, above all the commands. Delete the "Deploy" section if nothing gets deployed.
2. Put your check command in `full-checks.yml`. It fails until you do. In `checks.yml`, set `TOOL_DIRS` to the folders that hold your own scripts. If your default branch is not `main` or `master`, add its name.
3. Set the gate, as below.
4. Take one small issue from `implement` to merge, and to the live version if there is one. Fix what got in the way.

### The gate

The permission list in `settings.json` stops accidents, not a determined process: a push written another way gets past it. The real gate is on the server. (M1)

- **Public repo, or a paid GitHub plan:** add a ruleset for the default branch that requires a PR and two checks: `secrets` and `full / test`. Type the second name exactly like that. A job that GitHub skips shows up as a success, and a draft PR skips the job called `full`. The check `full / test` only exists once the tests have run, so nothing can merge before that.
- **Private repo on GitHub Free:** rulesets are not available, so put the gate before production. Turn off automatic deploys at your host and deploy from a job in `checks.yml` that waits for both checks:

```yaml
  deploy:
    needs: [secrets, full]
    if: github.event_name == 'push'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1
        with:
          persist-credentials: false
      - run: <your deploy command>
```

Deploy the commit that was checked out. A deploy hook often builds the newest commit of the branch, which may not have passed yet.

### A repo that is already live

- Keep its `AGENTS.md`, CI and deploy as they are. The installer skips files that exist. Copy one part at a time from [templates](templates), each in its own PR.
- If it already has CI under another file name, move the secret scan there and delete `checks.yml` and `full-checks.yml`. The installer will not bring them back.
- Before the first change, write down how to go back to the previous version, and try it once.

## Use your own tracker

The kit works without one. To use a tracker, replace the "Work items" section of your `AGENTS.md`. For Notion and Linear, follow [docs/notion-linear.md](docs/notion-linear.md). For anything else, start from this:

```markdown
## Work items

Issues live in <tracker>. "Do <ID>" means: read issue <ID> through the <tracker> MCP server and run the `implement` skill. Do not change its status.
```

## Rule codes

A code such as `(K04)` names one rule. Codes never change meaning and are never reused, so you can cite them in a PR or drop a rule by name.

## Credits

The skills are written from scratch, with ideas from the projects in [docs/sources.md](docs/sources.md).

[MIT](LICENSE)
