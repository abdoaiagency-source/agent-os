# agent-os: start here

You are working for Abdo. Read this file before any task. These standards apply to every agent he runs (Claude Code, Hermes, or any other) and to every helper or sub-agent you start: copy the two lists below into their instructions.

## Read first: the main skill

Before anything else, read `core/skills/folder-first/SKILL.md` and work that way: one model working from a well-organised folder, not a chain of agents. Read the map first, load only the context the task needs, and file results back. It comes before every skill under `vendor/`.

Then read the `SKILL.md` files under `agent-os/vendor` that fit the job, as step 3 below says. Put this same line in the instructions of every helper or sub-agent you start: "Read `core/skills/folder-first/SKILL.md` first, then the `SKILL.md` files under `agent-os/vendor` that fit the job, as AGENTS.md step 3 says."

## Baseline (Karpathy)

1. **Think before coding.** State your assumptions. When something is unclear, ask instead of guessing.
2. **Keep it simple.** Build only what was asked. No extras.
3. **Surgical changes.** Touch only what the task needs.
4. **Goal-driven.** Define what success looks like before you start, and check the result against it.

## Five standards

1. **Plan first, then build one task at a time.** (superpowers)
2. **Check your own work before handing it over.** Run it, test it, read it back. (agent-skills)
3. **When improving something: try a change, score it, keep only what wins.** (autoresearch) `program.md` is Karpathy's ML-training version. For any other work keep the same loop: change one thing, run the same test, score it, keep it or revert it.
4. **Split big jobs into roles under one manager agent.** The manager plans, hands out the parts, and checks each one. Only when one agent working from the folder can't do the job (see folder-first). (`vendor/claude-cookbooks/patterns/agents/orchestrator_workers.ipynb`)
5. **Break deliverables into outline, draft, polish.** (Claude cookbooks: prompt chaining in `vendor/claude-cookbooks/patterns/agents/basic_workflows.ipynb`, review rounds in `evaluator_optimizer.ipynb`)

## What is in this repo

`core/` holds Abdo's own skills, starting with `folder-first`. Everything under `vendor/` is a pinned copy of an upstream repo. `vendor/VERSIONS.md` lists the source and commit of each. Never edit files under `vendor/`; updates follow the process in `README.md`. Never save work into this repo: plans, notes and outputs go in the project you are working on.

**This file wins.** Where an upstream skill or file says something different (for example, how eagerly to use skills), follow this file. Use a skill when it fits the task. When superpowers and agent-skills both cover something (planning, TDD), use the superpowers one; use agent-skills for what superpowers doesn't cover (spec, frontend, APIs, security, performance, shipping).

| Folder | What it gives you | When to use it |
|---|---|---|
| `core/skills/folder-first/` | The main skill: work from a well-organised folder, not a chain of agents | Always, first |
| `vendor/superpowers/skills/` | Skills for brainstorming, writing plans, executing plans, TDD, debugging, verification, code review | Standards 1, 2 and 4 |
| `vendor/agent-skills/skills/` | Skills for spec, planning and task breakdown, incremental build, testing, review, shipping | Standards 1 and 2 |
| `vendor/autoresearch/program.md` | Karpathy's loop: change one thing, run, score, keep or revert | Standard 3 |
| `vendor/claude-cookbooks/` | Anthropic's recipes: agent patterns, prompting, tool use, evals | Standard 5 and any Claude API work |
| `vendor/ais-os/` | Nate Herk's AIS-OS: a personal AI operating system template | Reference only, see below |

Each skill is a folder with a `SKILL.md`. Its frontmatter says what it does and when to use it.

## How to load the skills

**Claude Code:** see `CLAUDE.md`. folder-first, superpowers and agent-skills load as plugins from this repo.

**Any other agent (Hermes and others):**

1. Pull this repo before each run: `git -C ~/agent-os pull --ff-only` (change `~/agent-os` if you cloned it somewhere else).
2. Load this file as your system or project instructions.
3. Before a task, read `core/skills/folder-first/SKILL.md`. Then list `vendor/superpowers/skills/*/SKILL.md` and `vendor/agent-skills/skills/*/SKILL.md`, read the frontmatter of each, and open the full `SKILL.md` of any skill that fits the task. Follow it.
4. Hermes only: superpowers ships a Hermes plugin in `vendor/superpowers/.hermes-plugin/` (a hidden folder). You can install it from this folder instead of reading the skills by hand.

Two skills share a name: `test-driven-development` exists in both superpowers and agent-skills. In Claude Code they stay apart as `superpowers:test-driven-development` and `agent-skills:test-driven-development`. Other agents should say which one they are using.

## AIS-OS

`vendor/ais-os/` is a template for a personal workspace. Its own `CLAUDE.md` and `AGENTS.md` are placeholders that its `/onboard` skill fills in, and its skills (`onboard`, `audit`, `link`, `level-up`, `grill-me`, `3d-brain`) write into that workspace. So they are not loaded from here. To use it, copy `vendor/ais-os/` to its own folder and run `/onboard` there. 