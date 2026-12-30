---
name: to-issues
description: Use when a settled spec has to be split into issues that an agent can pick up one at a time.
---

# To issues

1. **Read the spec**, the "Later" lines in the roadmap that belong to it, and the parts of the repo it touches. A "Later" line that becomes an issue leaves the roadmap. If a decision is still open, go back to `grill`.
2. **Slice it.** One issue gives one result: one PR, one page, or one manual task. Prefer a thin slice that works end to end over one layer of everything. A change that must touch the whole codebase at once becomes three steps: add the new form, move callers in batches, remove the old form.
3. **Label each issue** with size and type (`code`, `design`, `doc`, `manual`). Sizes are in [sizes.md](../implement/sizes.md).
4. **Order them.** Name the issues that block each one.
5. **Show the list** (title, size, blocked by, what it delivers) and wait for a yes before writing anything.
6. **Write them**, blockers first, to the place `AGENTS.md` › Work items names. The default is one file per issue: `docs/issues/<nn>-<slug>.md`.

- Work left open anywhere is written down at once: as a line under "Open" in the issue meant for it, or under "Later" in the roadmap when there is no such issue yet. An issue closes only when none of its open lines are left. (K17)

## Issue

```markdown
# <nn>: <Title>

Status: open · Size: S | M | L · Type: code | design | doc | manual · Blocked by: <nn> or none

## Open
- [ ] A question, blocker or leftover to settle first. Delete this section when it is empty.

## Goal
The behaviour that exists when this is done, seen from the user's side.

## Acceptance criteria
- [ ] Something a person or a command can check.

## Read first
Links to the spec, decisions and files that matter.

## Out of scope
What a reader might expect here but should not be done.
```
