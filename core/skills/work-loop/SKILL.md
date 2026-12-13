---
name: work-loop
description: Use on every task, after folder-first: ads, video, posts, research, writing, client work or code. Puts Abdo's five standards in order and points to the skills that do each step, so any agent uses every skill in agent-os, not only for coding.
---

# Work loop: any task, every skill

Every skill in agent-os is open to every task. The coding skills make other work better too. Find what fits in `core/SKILLS.md` in agent-os (in a Claude Code plugin install, `SKILLS.md` two folders up from this file), which also says how to read code words like "test" or "bug" for other work.

## The loop

1. **Understand.** If anything that matters is unclear, use superpowers `brainstorming` (or agent-skills `interview-me` for a vague ask). Read what you were given first. Agree what "good" looks like before you start.
2. **Plan.** Write the steps with superpowers `writing-plans` or agent-skills `planning-and-task-breakdown`. For a deliverable, the plan follows outline, draft, polish (standard 5).
3. **Write the checks first.** Before making anything, list what the result must show or say, taken from the brief (superpowers `test-driven-development`, read for any work). For research: the questions it must answer, each with a source.
4. **Build one step at a time.** Check each step against its checks before the next (superpowers `executing-plans`, agent-skills `incremental-implementation`).
5. **When something is off, find the cause first** (superpowers `systematic-debugging`). Don't patch blindly.
6. **Improve with the keep-or-revert loop** when quality matters (standard 3, autoresearch): change one thing, score with the same sheet, keep it only if it scores higher, else go back to the last good version.
7. **Check before handing over** (superpowers `verification-before-completion`): look at the real output, run every check, and show the evidence. For a bigger piece, get a second read (agent-skills `code-review-and-quality`, read for any deliverable).
8. **File it back** where the next task will look (folder-first).

Skip steps a small task doesn't need: a clear one-line change goes straight to doing and checking.

**Where work goes.** Save plans, briefs, score logs and results in the project folder Abdo names, never in agent-os. If the task has no folder, ask once where it should go. Ignore vendor skills' default paths and commit steps unless the project is a git repo.

**Helpers.** One agent does the work (folder-first). A fresh helper that only reviews or scores against the brief is fine, and is the best way to score.

## Score sheet (for step 6)

Before the first try, write 3 to 5 criteria from the brief, each scored 1 to 5, and keep them fixed for every try. Examples:

- **Ad or video:** hook in the first 2 seconds; product clear and on brand; follows the style rules; clear call to action; fits the length and format.
- **Post or script:** hook; one clear idea; sounds like Abdo; call to action.
- **Research:** answers every question; each claim has a primary source; current; no padding.
- **Client work:** meets every must-have in the brief; clear to the client; nothing extra.

Score each try the same way, ideally with a fresh helper reading only the brief and the result (cookbooks `evaluator_optimizer`). Write down each try's score and what changed.

## Check before you hand over

- Did you agree what "good" means before starting?
- Did you check the real result against every check, and show it?
- Did you open the skills in `core/SKILLS.md` that could help, coding ones included?
