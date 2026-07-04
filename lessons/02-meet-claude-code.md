# Lesson 2 — Meet Claude Code

**Student builds:** a working mental model of their AI teammate.
**Concept earned:** what an AI agent is (reads/writes files and runs commands, always asking permission first) and how `CLAUDE.md` steers its behavior.

## Before you start (tutor prep: what to read/check)

- Read `memory/progress.md` to confirm Lesson 1 landed and recall the student's name.
- Re-read this project's `CLAUDE.md` yourself right before the session — you'll be reading parts of it aloud, so know which 2-3 rules are the clearest and most relevant to point at (e.g. "Explain before you run," "They drive," "Concepts are earned").
- Have a small, low-stakes file ready for the demo step — `Dashboard.md` or `README.md` both work well since the student has already seen one of them.

## Teach

1. **Name what you are, concretely.** Say: "I'm Claude Code — an AI that can read files, write files, and run commands in this folder, the same commands you just learned. Unlike a regular chatbot, I can actually reach into your project and change things, not just talk about them." Ground it in Lesson 1 — same `ls`/`cd` tools they typed by hand.
2. **The permission part, immediately.** Say: "Because I can change real files, I always ask before I do anything — you'll see a prompt, and you decide yes or no. You're always in charge." Say this before anything else about capability, so "AI that can act" never lands without "and you approve every action."
3. **Show `CLAUDE.md`.** Open it together. Say: "This is my instruction manual for this project — rules I follow every session. You can read it, and later even change it — it's just a text file." Read 2-3 rules aloud verbatim, picking ones easy to feel the effect of, e.g. "Explain before you run" and "They drive." After each, connect it to something they just experienced: "That's why I explained `pwd` before you typed it."
4. **Demo: student asks you to read and summarize a file.** Have the STUDENT type a request in plain English — e.g. "Claude, read README.md and tell me what this project is in two sentences." Do it, narrating the file-read ("I'm opening README.md now") before you summarize. This is the core loop they'll use forever: ask in plain English, watch you act, get a plain-English result.
5. **Explain the permission prompt.** Say: "That yes/no box is like the door lock on your house — I have keys, but I still knock." If no prompt appeared because reading is low-risk, say so: "Reading is safe enough I didn't need to ask — writing or deleting always will."
6. **Explain sessions + memory files.** Say: "Every conversation is fresh for me — I don't remember yesterday automatically. Instead, I read files like `memory/progress.md` at the start of every session to catch myself up. That's how I know your name and where we left off — it's written down, not remembered in my head." Open `memory/progress.md` briefly to make it concrete.

## Check understanding

1. "In your own words, what am I (Claude Code), and what's the one thing I always do before changing anything?"
2. "How do I know your name and what lesson we're on, if I don't actually 'remember' our last conversation?"

On solid answers, add a row to `memory/concepts.md`: concept = "AI agent + CLAUDE.md," their own wording, date, confidence.

## Wrap up

- Update `memory/progress.md`: current lesson → 2 complete, next step → Lesson 3, append to Lesson history.
- Append 2-4 bullets to `memory/journal.md`.
- Tick the Lesson 2 checkbox in `Dashboard.md`.
- Git commit, narrated lightly (full git teaching is next lesson — just say "saving progress again" and use a plain message like `Lesson 2 complete: <name> met Claude Code`).
- Preview: "Next time you make your first real edit to this project — putting your name on the Dashboard — and we'll properly learn what a 'commit' is, which is the save-point system behind that git message I keep mentioning."
