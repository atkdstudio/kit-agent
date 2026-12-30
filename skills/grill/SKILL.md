---
name: grill
description: Use when an idea, feature or design is still vague and needs its decisions settled before any issue or code exists.
---

# Grill

Turn a vague request into a short spec by asking until no decision is left open.

1. **Look things up first.** Read the repo, its docs and past decisions. Facts are your job; only decisions go to the owner.
2. **Ask in rounds.** Each round holds only questions whose answers do not depend on another open question. Number them and put your recommended answer under each one, worded so that "yes" accepts it. Then wait.
3. **Repeat** with the questions the last answers opened up. Drop a question that this piece of work does not need answered.
4. **Stop** when every branch is settled. List any assumption you had to make and get a yes on it.
5. **Write the spec** to `docs/briefs/<yyyy-mm-dd>-<slug>.md`, unless `AGENTS.md` names another place. Record decisions, not the discussion.

**When a settled spec changes**, edit the spec itself and, in the same turn, every issue it touches that is not done yet. If one of them is being built, say which part has to stop.

Size the work with [sizes.md](../implement/sizes.md). S needs no spec: say so and stop. M gets a short one. L fills every section.

## Spec

```markdown
# <Title>

Size: M | L · Type: code | design

## Purpose
Who needs this and what changes for them.

## Scope
In: … · Out: … · Later: …

## Integrations and data
Systems touched, data read and written, who owns it, how to go back if it fails.

## Acceptance criteria
- [ ] Something a person or a command can check.
```

**Design work adds** screens, the states of each screen (empty, loading, error, full) and the final copy. L also adds the foundation: contrast and keyboard access to WCAG 2.2 AA, fonts for every language the product ships in, breakpoints, and a performance budget.
