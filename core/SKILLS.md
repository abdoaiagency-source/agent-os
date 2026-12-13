# Skill guide: every skill, for every task

Every skill in agent-os is open to every agent on every task: ads, video, posts, research, writing, client work and code alike. Skills are not sorted by kind of work, and no agent is limited to a subset. A coding skill often makes other work better: testing turns into checking a draft against the brief, debugging turns into finding why an ad or a search went wrong, code review turns into a second read of a script or a report.

Use this page to find what fits. Scan the lines below and open the full `SKILL.md` of the skills that help with the step you're on; open the next ones when their step comes, so you load only what the task needs (folder-first). Don't skip a skill just because it was written for code.

Where a vendor skill clashes with how Abdo works, AGENTS.md wins. The common clashes: keep Abdo in the loop at taste and decision points, even where a skill says not to check in or to never stop (executing-plans, autoresearch); save plans and notes in the project folder, not the skill's default path (`docs/superpowers/...`, `docs/ideas`) and with no commits unless the project is a git repo; follow brainstorming for the first questions, and use interview-me or idea-refine only where brainstorming doesn't fit.

Paths are from the root of agent-os. In Claude Code, superpowers and agent-skills also load as plugins (`superpowers:<name>`, `agent-skills:<name>`).

## Code words, read for any work

Most skills are written for software. Read their words this way when the work is something else:

| Skill says | For other work it means |
|---|---|
| code, implementation | the deliverable: the ad, script, post, report, plan, site copy |
| spec, requirements | the brief: goal, audience, must-haves, what "good" looks like |
| test, failing test | a check written before the work: what the result must show or say, checked against the brief |
| run the tests, verification | check the result against that list, and look at the actual output (watch the video, read the report) |
| bug, failing build | something off in the result: wrong look, weak hook, a fact you can't source, a missed requirement |
| refactor, simplify | tighten it: cut what doesn't serve the goal |
| commit, branch | save a version you can go back to; try a variation without losing the last good one |
| pull request, code review | hand it over for a second read with a short "what changed and why" |
| ship, deploy | publish, deliver to the client, post |
| codebase, repo | the project folder and its files |

## The loop for any task

`core/skills/work-loop/SKILL.md` puts these skills in order for any task: brainstorm, plan, build in small steps, check, score and keep what wins, then outline, draft, polish.

## superpowers (`vendor/superpowers/skills/`)

- **brainstorming**: before making or planning anything (an ad, a talk, a business, a feature): find out what is really wanted, lay out approaches, get a pick.
- **writing-plans**: turn the agreed idea into small, checkable steps before starting.
- **executing-plans**: work through a plan step by step yourself, checking each step.
- **subagent-driven-development**: hand plan steps to helpers and review each one (use only when folder-first says one agent can't do it).
- **dispatching-parallel-agents**: run truly independent parts side by side, such as researching five competitors.
- **test-driven-development**: write the check before the work: what the result must show, then make it pass.
- **systematic-debugging**: when a result is wrong, find the real cause before changing anything.
- **verification-before-completion**: never say done without showing the evidence (the file, the frame, the source).
- **requesting-code-review**: get a fresh read of any deliverable before it goes out.
- **receiving-code-review**: weigh feedback on any work with care, neither blindly nor defensively.
- **finishing-a-development-branch**: wrap up and hand over finished work cleanly.
- **using-git-worktrees**: keep a variation separate from the last good version.
- **writing-skills**: write a new skill for a job Abdo repeats, and test it.
- **using-superpowers**: how to find and use skills before acting.
- **diagnosing-superpowers**: when a session went wrong, work out why.

## agent-skills (`vendor/agent-skills/skills/`)

- **interview-me**: one question at a time until the real goal is clear; for vague asks.
- **idea-refine**: widen then narrow an idea: hooks, concepts, angles, offers.
- **spec-driven-development**: write the brief before the work: goal, audience, scope, done means.
- **planning-and-task-breakdown**: split a job into ordered, sized tasks.
- **incremental-implementation**: deliver in thin slices you can check one at a time.
- **constraint-driven-development**: write down the quality bar (length, style, budget, credits) and hold to it.
- **doubt-driven-development**: have a fresh mind attack a plan or claim before it stands.
- **source-driven-development**: ground every claim in an official or primary source; cite it.
- **context-engineering**: load the right files and notes so the agent works with the right facts.
- **test-driven-development**: same idea as the superpowers one, Addy Osmani's version.
- **debugging-and-error-recovery**: find what broke in any result and why.
- **code-review-and-quality**: review any deliverable on several axes (correct, clear, fits the brief, simple).
- **code-simplification**: cut a draft down without losing what it does.
- **documentation-and-adrs**: record decisions and why, and catch notes that went stale.
- **git-workflow-and-versioning**: keep versions clean and easy to go back to.
- **api-and-interface-design**: design what others touch: a client form, an intake flow, a handover format.
- **frontend-ui-engineering**: build pages and screens that look finished (client sites, portals).
- **accessibility-engineering**: make pages, videos and posts readable by everyone (contrast, captions, alt text).
- **browser-testing-with-devtools**: check a page in a real browser.
- **performance-optimization**: make a page, a pipeline or a render faster or cheaper.
- **observability-and-instrumentation**: make a running system show what it did (logs for Hermes, the studio OS).
- **security-and-hardening**: protect keys, client data and inputs.
- **ci-cd-and-automation**: make a repeated process run the same way every time.
- **shipping-and-launch**: a checklist before anything goes live: a site, a campaign, a channel.
- **deprecation-and-migration**: move off an old tool or setup without breaking things.
- **using-agent-skills**: how to pick and use these skills.

Notebooks (`.ipynb`) are JSON: read their markdown cells for the method; running them needs an API key.

Also in that repo: `references/` (checklists, including `definition-of-done.md` and `orchestration-patterns.md`) and `agents/` (reviewer personas you can ask a helper to play).

## autoresearch (`vendor/autoresearch/program.md`)

- **The keep-or-revert loop**: change one thing, run the same check, score it, keep it only if it wins, else go back. Karpathy's version scores ML training and runs without asking the human; for Abdo's work keep him in the loop, and use the score sheet in `core/skills/work-loop/SKILL.md`. Good for hooks, thumbnails, ad cuts, prompts, outreach messages, search queries.

## Claude cookbooks (`vendor/claude-cookbooks/`)

- **patterns/agents/basic_workflows.ipynb**: prompt chaining (outline, draft, polish), routing, parallel work.
- **patterns/agents/evaluator_optimizer.ipynb**: one pass makes, one pass judges against criteria, repeat until it passes.
- **patterns/agents/orchestrator_workers.ipynb**: one manager splits a job and checks each part.
- **misc/metaprompt.ipynb**: how to structure a strong prompt. Written for Claude prompts; borrow the structure for image and video tool prompts.
- **misc/building_evals.ipynb** and **misc/generate_test_cases.ipynb**: build a repeatable test set and score sheet for any output.
- **misc/using_citations.ipynb**: answers that cite their sources, for research.
- **misc/session_memory_compaction.ipynb**: keep long sessions on track.
- **tool_use/**, **multimodal/**, **images/**, **skills/**: calling tools, reading images and video frames, building skills.

## AIS-OS (`vendor/ais-os/.claude/skills/`)

These skills write into an AIS-OS workspace. Read them for the method; run them only inside a copy of `vendor/ais-os/` (see AGENTS.md).

- **grill-me**: interview someone hard about a plan, saving every answer; good for client discovery or stress-testing an idea.
- **audit**: score a workspace for findable, current context; good for checking a client or project folder.
- **level-up**: pick the one constraint to fix next and ship one fix.
- **onboard**, **link**, **3d-brain**: set up, wire and map an AIS-OS workspace.
