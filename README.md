# agent-os

One private repo that every agent Abdo uses loads before it works: his standards plus pinned copies of five upstream repos.

- `AGENTS.md`: the start file for any agent (standards, what's inside, how to load skills)
- `CLAUDE.md`: the same, plus Claude Code setup
- `vendor/`: superpowers, agent-skills, autoresearch, claude-cookbooks and AIS-OS, each pinned to a commit listed in `vendor/VERSIONS.md`

## Pull it before each run

First time on a machine:

```
git clone https://github.com/abdoaiagency-source/agent-os.git ~/agent-os
```

Then before each run.

On your PC (PowerShell):

```
git -C $HOME\agent-os pull --ff-only
```

On the Hermes VPS (put it at the top of the run script or cron job):

```
git -C ~/agent-os pull --ff-only
```

The repo is private, so each machine needs GitHub access once (for example `gh auth login`, or a deploy key on the VPS).

## How updates work

The copies under `vendor/` never change by themselves. To bring in a newer upstream version:

1. `scripts/update-vendor.sh <folder>` (for example `superpowers`). It copies the latest upstream onto a new branch and updates `vendor/VERSIONS.md`. Add a commit after the folder name to pick a specific version.
2. Test the branch on a real task, the same task you ran on the current version.
3. Score both runs. Merge into `main` only if the new version does better; otherwise delete the branch.

Agents pull `main`, so nothing changes for them until a tested update is merged.
