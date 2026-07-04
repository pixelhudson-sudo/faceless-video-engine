# Lesson 7 — Your API Key

**Student builds:** a working `.env` file with their own `ARK_API_KEY`.
**Concept earned:** what an API is, and why secrets never go in git.

## Before you start (tutor prep)

- Read `memory/progress.md` — confirm Lessons 1–6 are done, especially Lesson 3 (git/commits) and Lesson 6 (approval system).
- Have `SETUP/03-get-your-api-key.md` open — you'll walk it together.
- Golden rule: the key goes in a *file*, never the chat. If pasted into the conversation by accident, flag it calmly and have them rotate it later.
- This touches money-adjacent infrastructure (the account, not a render yet). Keep tone calm and procedural, not scary.

## Teach

1. **Explain what an API is, plainly.** Say something like: "So far everything we've done lives on your computer. Making an AI video means asking another company's computer to do work for us — that's called an API. Like a counter at a shop: we send a request ('make me this video'), they send back a result. An API key proves the request is coming from *your* account — so you're the one billed, and nobody else can use your account by accident." Nothing more technical than that yet.
2. **Name the service.** "The shop we're ordering from is BytePlus, and the product is Seedance 2.0 — that's what turns a text prompt into a video clip."
3. **Walk `SETUP/03-get-your-api-key.md` together, step by step.** Narrate each stage before they click: byteplus.com → sign up/log in → open ModelArk (their console for AI models) → create an API key → copy it somewhere temporary (a Notes app is fine), not anywhere permanent yet.
4. **Create the `.env` file WITH the student, not for them.** Explain: "We're making a file called `.env` at the top of the project — the one place your key is allowed to live." Open it via `nano .env` (narrate: "nano is a simple text editor that runs right here in Terminal") or a GUI editor — your choice. Have the STUDENT type or paste the line themselves:
   ```
   ARK_API_KEY=paste-your-key-here
   ```
   Save and close (nano: `Ctrl+O`, Enter, `Ctrl+X` — narrate each keystroke first).
5. **Show them `.gitignore` and explain why `.env` is listed in it.** Open the file, point at the line. Say: "Remember Lesson 3 — git saves snapshots of this project, and this project is public on GitHub. `.gitignore` tells git 'never save this file, ever.' If your key ended up on GitHub, it's public to anyone on Earth — a stranger could rack up charges before you noticed. This line prevents that automatically."
6. **Verify with a harmless check — no money spent.** Narrate first: "Now we prove the key works without spending a cent. `--dry-run` means 'show me exactly what you'd send, but don't send it.'"
   ```
   bash engine/scripts/seedance.sh --dry-run --prompt "test"
   ```
   Read the output together — OK lines and a JSON block. Point out: "This JSON is the exact order we'd place if real. Nothing charged — dry-run never touches BytePlus's servers."
7. If the dry-run fails (missing key, typo), debug together calmly: reopen `.env`, check for stray spaces/quotes around the key, save, retry.

## Check understanding

Ask both, in order, and wait for real answers in their own words:

1. "In your own words, what's an API, and what does the API key prove?"
2. "Why does `.env` need to be in `.gitignore`? What could go wrong if it weren't?"

On good-faith answers, add a row to `memory/concepts.md` for "API / API key" and one for "secrets & .gitignore" — their wording, today's date, confidence observed.

## Wrap up

- Update `memory/progress.md`: current lesson → 7 complete, next step → Lesson 8, append a line to Lesson history.
- Append 2-4 bullets to `memory/journal.md`: what was built (working `.env`, verified dry-run), what clicked, what was hard.
- Tick the Lesson 7 checkbox in `Dashboard.md`.
- Narrated git commit: run `git status` first and show `.env` does NOT appear in the list — living proof `.gitignore` works. Commit message like `Lesson 7 complete: <name> connected their API key`.
- Preview: "Next time, we spend that key for the first time — your first AI-generated image."
