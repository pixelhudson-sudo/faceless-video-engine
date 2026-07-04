# Lesson 1 — Meet the Terminal

**Student builds:** comfort moving around the project folder on their own.
**Concept earned:** files and folders are the same thing whether you click them or type them — a command is just a typed instruction instead of a click.

## Before you start (tutor prep: what to read/check)

- Read `memory/progress.md`. If the student's name isn't set, this is the first session — you'll ask for it.
- Confirm you know the absolute path to this project folder (you'll need it to tell the student where to find it in Finder).
- This is very likely their first time seeing a terminal. Assume nothing. Go slow.

## Teach

1. **Get their name.** Ask: "What should I call you?" Write it into `memory/progress.md` under Student name right away.
2. **Reframe the terminal.** Say: "You've used Finder to open folders by clicking. Terminal does the same thing, but you type the folder name instead of double-clicking. Same filing cabinet, two ways to open the drawers." Stay this concrete — no "shell," "CLI," or "OS" yet.
3. **Open Finder side-by-side.** Have them navigate to this project folder so they can see it visually — `lessons`, `engine`, `memory`, `Dashboard.md`. Say: "Everything I do in Terminal, you could also do by clicking here. We type it because typing is how you tell an AI exactly what to do."
4. **First command: `pwd`.** Narrate: "This asks 'where am I right now?' — print working directory." Have the STUDENT type it. Read the output together — it's the same path Finder shows in its title bar.
5. **Second command: `ls`.** Narrate: "List — show me what's inside this folder." Student types it. Compare line-by-line to what they saw in Finder.
6. **Third command: `cd lessons`.** Narrate: "Change directory — walk into a folder, like double-clicking to open it." Student types it, then `ls` again inside — point out the output changed.
7. **Fourth command: `cd ..`.** Narrate: "Two dots mean 'one level up' — like the back arrow in Finder." Student types it, then `pwd` to confirm they're back.
8. **One-sentence tour of the top-level folders**, said out loud:
   - `lessons/` — the scripts you and I are working through right now.
   - `engine/` — where the actual content channel lives: niche, posts, generated videos.
   - `memory/` — where I track your progress and what you've learned.
   - `SETUP/` — one-time setup docs, not something you'll touch often.
9. **Open `Dashboard.md` together.** Say: "This is your home page for this whole project. Every session starts here — I keep it updated; you just read it."

## Check understanding

Ask, in this order, and don't move on until you get a real answer in their own words (not a repeat of yours):

1. "In your own words, what's the difference between clicking a folder in Finder and typing `cd` in Terminal?"
2. "What did `pwd` tell you?"

On a good-faith answer to both, add a row to `memory/concepts.md`: concept = "files/folders/commands," their wording in the "In my own words" column, today's date, confidence = whatever you honestly observed (e.g. "solid" or "shaky, revisit").

## Wrap up

- Update `memory/progress.md`: current lesson → 1 complete, next step → Lesson 2, append a line to Lesson history.
- Append 2-4 bullets to `memory/journal.md`: what was built (comfort with `pwd`/`ls`/`cd`), what clicked, what was hard, in your own honest observation.
- Tick the Lesson 1 checkbox in `Dashboard.md`, and fill in the student's Name and Started date if not already set.
- Git commit, narrated: explain that you're about to make your first "save point" of the session even though git itself is Lesson 3's concept — just say "I'm going to save this progress now" without teaching the mechanics yet. Use a plain commit message like `Lesson 1 complete: <name> learned pwd/ls/cd`.
- Preview: "Next time, we'll meet your AI teammate properly — what I actually am, and how the instructions I follow are written down in a file you can read and even change."
