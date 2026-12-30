# Sizes

Size depends on what the work touches, not on how long it takes. An agent may raise a size when it finds the work touches more. Only the owner may lower one.

| Size | When |
|---|---|
| **L** | Any of: a new site or app, a design system, a schema or data migration, infrastructure, secrets or auth, money, deleting data, a large framework or dependency |
| **M** | A new feature or screen in an existing app, two or more modules, a new outside integration |
| **S** | Everything else: a fix, copy, style, small config, docs |

## Code

| Size | Before code | Tests | Review | Owner checks |
|---|---|---|---|---|
| **S** | Nothing | Type check, lint, secret scan. A logic fix also gets a test that reproduces the bug | None | Diff |
| **M** | Spec, then a short plan. No need to wait | S, plus integration tests for the new part | `review` in a new session | Diff |
| **L** | Full spec, then a plan. Stop until the owner approves it | M, plus an end-to-end test of the main flow. With a UI, also an accessibility and performance check | `review` in a new session | Plan, then diff |

## Design

| Size | Before drawing | Draw | Check | Owner checks |
|---|---|---|---|---|
| **S** | Nothing | Reuse existing components, no new drawing | Screenshot in the PR, accessibility check | Diff and screenshot |
| **M** | Short spec: screens, states, copy | One version inside the existing design system | Accessibility, tokens, `review` in a new session | The drawing, then the diff |
| **L** | Full spec, then a plan: how many versions, which reference each one follows, how they differ. Stop until the owner approves it | Three versions, one of them a bold departure. The owner keeps one, which is then built into the design system | `review` in a new session, accessibility, performance, hard-coded styles | Plan, chosen version, diff |

## Doc and manual

| Type | Who does it | Proof | Closed when |
|---|---|---|---|
| **doc** | The agent, as size S unless the owner says otherwise | Links open, commands in it were run, facts name their source | Merged |
| **manual** | The owner. The agent writes the steps first and never reports it as done | What the owner saw, written in the issue: a link, a screenshot or a sentence | The owner says so |

## Risky changes

Changes to secret scanning, public data, secrets or CI are risky at any size. Have a model from another company review them, because models from one company tend to miss the same things. If you have only one, say so under "Not checked".
