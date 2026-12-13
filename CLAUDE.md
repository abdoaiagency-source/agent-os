@AGENTS.md

## Claude Code setup

Inside this repo, `.claude/settings.json` registers this repo (from GitHub) as a plugin marketplace called `agent-os` and turns on three plugins from it: `agent-os@agent-os` (Abdo's own skills: folder-first, then work-loop), `superpowers@agent-os` and `agent-skills@agent-os`. Accept the trust prompt the first time and Claude Code installs them, then updates them from `main` at the start of each session. Their skills show up as `agent-os:folder-first`, `agent-os:work-loop`, `superpowers:<skill>` and `agent-skills:<skill>`. Use `agent-os:folder-first` first and `agent-os:work-loop` second, before any other skill, and read `core/SKILLS.md` to find what fits. Every skill is for every kind of work, not only code.

To use them in every project on a machine, run once:

```
claude plugin marketplace add abdoaiagency-source/agent-os
claude plugin install agent-os@agent-os
claude plugin install superpowers@agent-os
claude plugin install agent-skills@agent-os
```

and add this line to `~/.claude/CLAUDE.md` so the standards load everywhere:

```
@~/agent-os/AGENTS.md
```
