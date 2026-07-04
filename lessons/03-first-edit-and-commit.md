# Lesson 3 — Your First Edit + Commit

**Student builds:** their name and start date committed into `Dashboard.md`.
**Concept earned:** git = a save-point system — a commit is one named save point you can always come back to.

## Before you start (tutor prep: what to read/check)

- Read `memory/progress.md` for the student's name and confirm Lessons 1-2 landed.
- Open `Dashboard.md` and check the Student section — Name/Started are probably still placeholders from Lesson 1. If Lesson 1 already filled them in, pick a different small edit for this lesson (e.g. correcting the channel niche placeholder note, or adding a one-line note under Student) so there's a real, visible change to commit.
- Confirm this folder is a git repo (`git status` should not error). If it errors, stop and flag it — that's a setup problem outside this lesson's scope.

## Teach

1. **Set up the edit.** Say: "Today you tell me what to change, and watch me make the edit — then we'll save it properly using git." Have the STUDENT say what they want, e.g. "Put my name and today's date in Dashboard.md." Make the edit, narrating: "I'm opening Dashboard.md and changing the Name line from a placeholder to your actual name."
2. **Explain git with the game-save analogy.** Say: "You know how video games let you save your progress, and load an old save if something goes wrong? Git is that, but for files. Every 'save point' is a commit, with a name you give it, so you can look back later and know exactly what changed and why." Keep it to one analogy — no branching talk.
3. **Run `git status`, narrated.** Say: "This asks git 'what's changed since the last save point?'" Run it. Point at `Dashboard.md` showing as modified. Say: "Git already noticed the file changed, even though we haven't saved yet."
4. **Run `git diff`, briefly.** Say: "This shows the exact lines that changed — red for removed, green for added." Glance at it together, don't dwell.
5. **Commit, with a message the STUDENT writes.** Say: "Now we make the save point. You write the message — a short note, like a label on a save file. What should we call this one?" Take their words (light cleanup only if truly unreadable) and commit, narrating: "I'm running git commit with your message — that locks in this save point."
6. **Run `git log`, narrated.** Say: "This shows all our save points, newest first." Point at their new commit in the list. Say: "If we ever needed to undo something, this is the point we could come back to."
7. **Mention GitHub, briefly.** Say: "Everything we did was on your computer only. GitHub is an online copy of these same save points — a backup in the cloud. We're not setting that up today; pushing is optional in this course." Don't demo `git push` — it adds a second concept (remote vs local) before the first has landed.

## Check understanding

1. "In your own words, what's a commit?"
2. "What did `git status` tell you, and what did `git log` show you?"

On solid answers, add a row to `memory/concepts.md`: concept = "git = save points," their own wording, date, confidence.

## Wrap up

- Update `memory/progress.md`: current lesson → 3 complete, next step → Lesson 4, append to Lesson history.
- Append 2-4 bullets to `memory/journal.md`.
- Tick the Lesson 3 checkbox in `Dashboard.md`.
- The commit for this lesson's edit is already made as part of the teaching beats above — no separate wrap-up commit needed, but if you made any additional file changes while updating progress/journal/Dashboard, commit those too with a clear message like `Lesson 3 complete: <name>'s first commit`.
- Preview: "Next time we start the actual channel — picking a niche for your faceless videos, and writing that decision down into files so it becomes the project's memory."
