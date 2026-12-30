# Optional: Notion and Linear

The kit needs neither. Add them when files in the repo stop being enough, for example when several repos share one roadmap or you want to plan from your phone. You can use only one of the two. The free plans are enough to start, but both have limits, so check them first.

| What | Without them | With them |
|---|---|---|
| Roadmap | `docs/roadmap.md` | A Notion database |
| Spec | `docs/briefs/` | Settled in Notion. The short version still goes in `docs/briefs/`, where the agent reads it |
| Issues and status | `docs/issues/` | Linear, one project per roadmap line |
| Plans, technical decisions, lessons, code | In the repo | In the repo |

The skills stay the same. Only the "Work items" section of `AGENTS.md` changes, so you can go back to files at any time.

## Set up Notion

1. Create a database "Roadmap" with these properties: Name, Order (number), Done when (text), Needs first (relation to itself), Status (To do, Preparing, In progress, Live, Dropped).
2. Give each product or site one page that holds its settled spec. A decision changes that page, not a chat or a comment.
3. Connect Notion to the chat where you settle specs. A coding session does not need it: it reads `docs/briefs/`.

## Set up Linear

1. Create one team. Add two label groups: `size` (S, M, L) and `type` (code, design, doc, manual).
2. Connect the GitHub integration, so that a merged PR closes its issue. Linear reads issue IDs from the PR title, so put only this PR's own ID there.
3. Connect Linear to your coding agent through its MCP server. Use the official address and sign in with your account. Keep any key in an environment variable, never in the repo.
4. When you prepare a roadmap line, create one Linear project with the same name and put its issues there. Dates live on the project only.

## Change AGENTS.md

Replace the "Work items" section with this, and drop what you do not use:

```markdown
## Work items

The roadmap and full specs live in Notion. The short version of a spec is in `docs/briefs/`; read that one to code. Issues live in Linear, team <team>.

- "Do <ID>": read issue <ID> through the Linear MCP server and run the `implement` skill. Its `size` and `type` labels pick the row in `sizes.md`.
- `to-issues` creates Linear issues with the labels `size` and `type`, and links for what blocks them.
- Work left open is written at the top of the issue meant for it, or in the Notion roadmap when there is none.
- Do not change an issue's status. The GitHub integration does that.
- "What's next?": read the open issues of the project in progress, and the branches and PRs that are not merged yet. Answer with what waits for the owner to review or merge, what is blocked, and the next issue to do.
```

In the "Git" section, name branches `<ID>-<slug>` and start PR titles with `<ID>:`.
