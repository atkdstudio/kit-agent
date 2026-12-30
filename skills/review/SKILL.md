---
name: review
description: Use when a branch or PR needs checking against its work item before merge, or again after fixes.
---

# Review

Check the change. Do not edit it. Run in a session that did not write the code.

1. **Fix the target.** Note the base and the head commit SHA. Read the work item, its plan and `AGENTS.md`.
2. **Read the whole diff**, then the callers and guards around it. For each acceptance criterion, find the evidence that it holds.
3. **Compare the diff with the plan.** Look for four things nobody mentioned: a choice the plan left open, behaviour nobody asked for, a file or dependency outside the plan, and an API or field with no source. (K14)
4. **Read the records in `docs/adr/`** that touch the change. Does the diff go against an active one? Does it make a choice that needs a record, or add a record without updating the status of the one it changes?
5. **Look for checks that got weaker** in the diff: a test, limit, timeout or lint rule that was removed, disabled or relaxed. One without a reason in the PR is a blocker. (K06)
6. **Run it yourself** on the head commit: the repo's check command, then each criterion the way a user would meet it. The results in the PR description are a claim to compare with, not proof. What you cannot run goes under "Not checked".
7. **For design**, also check the design tokens, hard-coded styles, accessibility, and performance where a budget exists.
8. **Before a merge**, every expected check must have run, finished and passed on the head commit. Look them up by commit SHA, not by PR number. A check that was skipped or never appeared has not passed. While the PR is a draft, only the quick checks run. (K11)
9. **Report** in the shape below.

## What blocks a merge

Only these four. Everything else is a note. (K12)

- An acceptance criterion that fails or has no evidence.
- Red CI, or a broken rule that is written in the plan, the `implement` skill or `AGENTS.md`. A rule you inferred yourself does not count. Two cases always do: a patch that only makes one case pass, and something from step 3 that changes behaviour, data, permissions or an interface, or has no source.
- A defect you reproduced that corrupts data, money, permissions or security, or takes the service down.
- From round 2: a blocker from the last round that is still there, or something the fix broke.

## Rounds

- A result belongs to one commit SHA. If the head moves, review again. Merge only the SHA that passed. (K10)
- At most two rounds of fixes. If it still does not pass, stop and let the owner decide. (K15)

## Asking for the merge

- Name what could not be checked, the assumptions that were made and the small defects that remain. "Could not check" never means "passed". Record work that is left in the issue meant for it, or under "Later" in the roadmap when there is none. (K16)

## Report

```markdown
Review: passed | not passed · <head SHA> · round <n>

Blockers
- <file:line> What is wrong · which criterion or rule · evidence

Notes
- …

Not checked: …
Assumptions: …
```

No findings is a normal result.
