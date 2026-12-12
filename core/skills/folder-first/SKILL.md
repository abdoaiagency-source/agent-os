---
name: folder-first
description: Use first, before any task and before any other skill. One model working from a well-organised folder beats a chain of agents. Tells you how to read a workspace's map, load only the context a task needs, file results back, and build "agents" as folders instead of code.
---

# Folder first

Source: Jake Van Clief, "Stop Building AI Agents. One Folder Helped Me Make $753,000 in 3 Months" (YouTube).

## The idea

Don't build an agent, a chain of agents or a swarm for a job. One good model pointed at a well-organised folder becomes whatever agent the question needs. The prompts, rules and know-how live as plain files in the folder, and the model goes and reads the ones the question calls for. You don't build machinery to push the right prompt into the model.

This works because:
- The model reads only what the task needs, so it isn't bloated or stuck being one thing.
- Plain files work with any model and harness (Claude, ChatGPT, Gemini, a local model), so switching models gives roughly the same answers.
- People can read, edit and audit the folder themselves, and stay in the loop at each decision.
- Sharing is solved already: Google Drive, OneDrive or a git repo.

## Every task: how to work in a folder

1. **Read the map.** The start file (`CLAUDE.md`, `AGENTS.md` or a start-here file) is a map: what each folder holds and when to read it. Read it before anything else.
2. **Go only where the task points.** Open the folders the map sends you to for this task, and their context files (`CONTEXT.md` or similar). Skip the rest.
3. **Follow the rules files.** Rules, templates and processes in the folder win over your own defaults, unless Abdo's standards in agent-os say otherwise.
4. **Use the tools the harness already has.** Mail, calendar, Drive and other connectors already exist. Don't build an automation or a new agent to do what a connector does.
5. **Keep the human in the loop.** Show drafts and choices at the points where his opinion matters. Don't run on and hand back a finished pile.
6. **File the result back.** Save outputs and new facts in the folder where the next question will look for them, and update the map if you add a folder. The folder gets smarter as you work.

## When asked to build an "agent"

Build a folder, not code. For example, a brand agent for a client is a folder holding their logos, styles, rules and templates.

1. **Structure it the way the person works.** Ask how he would look for things by hand. One folder per area (for example `brand/`, `knowledge/`, `jobs/`, `clients/`), one record per client or job, assets sorted by type.
2. **Write a short map.** `AGENTS.md` lists each folder, what's in it and which questions it answers. Aim for about 30 lines; if it's longer you need a good reason. `CLAUDE.md` holds one line: `@AGENTS.md`.
3. **Put the detail in each folder.** Each folder gets its own `CONTEXT.md` with its rules, how to write, and the steps for its kind of work. A process that would have been a command, a tool or an agent's prompt becomes a section here.
4. **Add do and don't rules** only where they matter, in the folder they apply to.
5. **Test it with a fresh session.** Point a new chat, ideally on a different model, at the folder and ask a real question. If it reads the map, goes to the right folder and answers well, it works. If not, fix the map or the context file, not the model.

## When more than one agent is right

More agents don't mean better results, above all in design and strategy, where the best answer depends on his opinion. Split a job into roles under one manager (standard 4) only when one agent working from the folder can't do it: the parts are truly independent and can run side by side, or the job is too big for one session. Even then, every role works from the same folder, reads the same map and files its results back there.

## Check before you hand over

- Did you read the map first, and only the context the task needed?
- Did you file the result and any new facts back where they belong?
- If you built a folder: is the map short, does each folder have a context file, and did a fresh session find its way?
