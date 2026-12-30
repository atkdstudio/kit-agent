---
name: compound
description: Use after a merge, when an agent repeats a mistake, or when the owner corrects how you work, to keep the lesson where the next session will find it.
---

# Compound

1. **Decide whether there is a lesson.** Would someone starting from the current code, without this note, make the same mistake or repeat the investigation? If not, write nothing and say so.
2. **Look for an existing note** in `docs/solutions/` and update it instead of adding a second one.
3. **Pick the strongest form that fits**, in this order:
   1. An automatic check: a test, lint rule, CI step or permission rule. A mistake made twice belongs here.
   2. A line in the skill that covers that step.
   3. A line in `AGENTS.md`, only when it applies to every task.
   4. A note in `docs/solutions/<slug>.md`, when it is knowledge rather than a rule.
4. **Propose** checks and rule changes to the owner. Write the note yourself.

- A new rule names the mistake it prevents and replaces the old rule on the same subject.
- Rules for later sessions live in the repo, never in the private memory of one tool. When the owner corrects how you work and no rule covers it, propose the rule in that same reply. (K18)

## Note

```markdown
# <What went wrong, in one line>

Date: yyyy-mm-dd · Seen in: <PR or commit>

**Symptom.** What you saw.
**Cause.** Why it happened.
**Fix.** What solved it.
**Next time.** What to check first.
```
