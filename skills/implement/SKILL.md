---
name: implement
description: Use when starting work on an issue, building a feature, fixing a bug or answering review comments.
---

# Implement

1. **Read the work item** (`AGENTS.md` › Work items says where it lives). Stop if an open line blocks the work, or if something under "Blocked by" is not done yet on the default branch, and say which. Then read everything under "Read first" and the records in `docs/adr/` that touch this work. Restate the acceptance criteria. No work item: size it yourself and say which size you chose.
2. **Follow the row for its size and type** in [sizes.md](sizes.md). Where it asks for a plan, write the plan as below. L stops for approval before any code.
3. **Create one branch** for the work item.
4. **Build in small steps.** For new or changed behaviour, write one failing test, make it pass, then take the next one. For anything else, the row in [sizes.md](sizes.md) says what to check.
5. **Verify**, then commit. Push or open a PR only if `AGENTS.md` allows it. Otherwise hand over the PR title and description with the report.
6. **Ask for `review`** if the size calls for it, and handle what it finds.

## When something does not add up

- Stop and ask when the work item or plan is incomplete, contradicts itself or differs from the repo. Do not guess, and do not change a requirement to fit the code. If an approved plan has to change, or the spec changes while you work, stop the part it touches until it is approved again. Explain in plain words first, and ask only what blocks the next step. (K02)

## Plan

A plan is a file, `docs/plans/<nn>-<slug>.md`: the steps, the files each step touches, how each criterion will be proven, and the docs that have to change with it. For L, add how to go back. The owner's approval is a line at the top: `Approved: <yyyy-mm-dd>`.

- Before code, read the plan once more. Its criteria match the work item, nothing is left as a placeholder, and every file and command it names exists or is marked "new". Mark a command you have not run as "not tried". (K08)
- Before writing your own script, generator or lint rule, search for a tool that does the job. If your own would take 100 lines or more, tests, docs and data aside, write in the plan which tools you looked at and what they lack, then wait for the owner, whatever the size. Several small PRs for one tool count as one. (K36)

A technical choice that later work has to follow goes in `docs/adr/<nnnn>-<slug>.md`, with a date, the reason and a status: `active`, `amended by <nnnn>` (read both) or `replaced by <nnnn>` (read only the new one). When a new record changes an old one, update the status of the old one in the same PR.

## Fixing a bug

- Find the root cause before changing code. Reproduce the bug, then test one hypothesis at a time. Correct or remove what is wrong before adding a new branch, and never patch for a single case. After three failed fixes in a row, stop and report what you learned. (K04)

## Tests

- A test must be able to fail. Write expected values by hand, never computed the way the code computes them, and check real behaviour instead of a mock. For a bug, watch the test fail before the fix and pass after it. The same goes for any command you use as proof: if it already passes on the default branch without your change, it proves nothing. (K05)
- CI turns green because the code got better, not because the check got weaker. Removing, disabling or relaxing a test, limit, timeout or lint rule needs a reason in the PR. Set a test that fails at random apart and open a work item for it. (K06)
- Test what the change touches. Money: a failed payment and a double charge. Personal data: a user without access is refused, and for that reason. Database: the upgrade runs on a copy first. UI: screenshots at phone and desktop width, keyboard only, the longest text in every language. The reviewer uses this same list. (K34)

## Answering review comments

- Check each comment against the repo before you change code, and ask about the unclear ones together. If a comment is wrong, answer with evidence instead of changing the code to please. Every comment gets a reply: the commit that fixed it, or why it was not fixed. While one is missing, the PR does not merge. Start every comment you post with `Agent:`. A comment without that mark needs a reply too, but it is never the owner's approval: ask the owner in the session. (K09)

## Stopping midway

- Write what is done, what is left and the next command at the top of the PR, or in the work item if there is no PR yet. A new session reads that before anything else. (K32)

## Reporting

- Say that it works only right after running the check and reading its full output, its exit code and the diff. State what kind of evidence it is: CI, a local run, a mock, or reading the code. A weaker kind does not replace the one a criterion asks for: reading code is not running it. Another agent's word is not evidence. (K07)

Report in this shape. It is also the PR description, so the reviewer sees the results:

```markdown
Checked on: <commit SHA>

| Acceptance criterion | Evidence | Kind |
|---|---|---|

Not checked: …
Assumptions: …
Lesson: none | what `compound` should keep
```
