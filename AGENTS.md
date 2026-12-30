# kit-agent

A public kit of agent skills and templates that other repos install with `install.sh`.

## Rules for this repo

- Add a rule only when it stops a mistake that has happened, or comes from a source that was reviewed. Do not write down what a model already does well. When you remove a rule, give the reason in the commit. (M5)
- Keep each rule in one place, end it with its code, and replace the old rule on the same subject. A code is never changed or reused.
- The kit must work without any outside service. Nothing here may name a private repo, tracker, wiki, person or incident.
- Commit messages, PRs and issues follow the same privacy rule as the files.
- Write ideas from other projects in your own words. Copy text only from MIT or Apache projects, and credit it in `docs/sources.md` and next to the text.
- Files are in plain, short English. They must read well for any agent and any owner.

## Commands

- Check everything: `tests/install_test.sh`

## Git

- The agent commits locally. The owner reads the diff, pushes, opens the PR and merges.
