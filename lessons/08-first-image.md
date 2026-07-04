# Lesson 8 — First Image

**Student builds:** their first AI-generated image, for a real approved post.
**Concept earned:** scripts and arguments.

## Before you start (tutor prep)

- Read `memory/progress.md` and `Dashboard.md` — confirm the student has at least one post with `status: approved` in `engine/posts/` (from Lesson 6). If not, pick one with them first, or approve one on the spot.
- Skim `engine/scripts/seedream.sh`'s flags: `--prompt`, optional `--size` (default likely portrait for Reels/Shorts), `--dry-run`.
- This is the first time they'll write a prompt for a model, not just talk to Claude conversationally. Frame that distinction early.

## Teach

1. **Explain what a script is, plainly.** Say: "A script is a saved list of instructions, like a recipe. Instead of writing the whole recipe out every time, you just fill in the blanks. Those blanks are called *arguments* — like `--prompt`, which is the blank where we describe the image we want." Point at `seedream.sh` by name only — they don't need to open or read the code inside it.
2. **Pick one approved post together.** Open it, read its `visual idea` field out loud.
3. **Craft the image prompt together, as a joint exercise, not a dictation.** Teach the shape of a good prompt: subject + style + composition, under 60 words. Ask the student to propose the subject and style themselves; you help tighten wording. Example scaffold to teach, not to hand over verbatim: "a [subject] doing [action], [style] look, [composition] shot." Write the final prompt down somewhere visible before running anything.
4. **Dry-run first — always.** Narrate: "Same as last lesson — we check what we're about to send before we send it." Have the student run:
   ```
   bash engine/scripts/seedream.sh --dry-run --prompt "<their prompt>" --size 1080x1920
   ```
   Read the JSON output together, briefly — just enough to say "yep, that's our prompt, that's our size, nothing surprising in here."
5. **Real run, via `/make-image`.** Explain: "This is a shortcut command I've set up that does the same thing seedream.sh does, without you needing to remember every flag." Run `/make-image` for this post. No cost warning is needed here if seedream renders are free/cheap per repo facts — but if the student asks about cost, answer honestly rather than guessing; if unsure, check the ledger behavior against seedance's for consistency.
6. **Open the result together.** Narrate: "`open` just tells the Mac to open a file with whatever app handles that file type — Preview for an image." Run:
   ```
   open engine/output/images/<filename>
   ```
7. **Offer one iteration.** Ask: "Does this match what you pictured? Want to change anything — the style, the framing, the subject?" If yes, adjust the prompt together and re-render once. Keep it to one iteration this lesson so the lesson doesn't sprawl — more iteration is fair game outside lesson time.
8. **Save the final prompt back into the post file**, under the post's visual idea field or a new `image_prompt` field, so it's on record for later reference (e.g. for `/post-pack` in Lesson 10).

## Check understanding

Ask both, wait for real answers:

1. "In your own words, what's a script, and what's an argument?"
2. "Why did we run `--dry-run` before the real thing — what would we have caught if something was wrong?"

On good-faith answers, add a row to `memory/concepts.md`: concept = "scripts & arguments," their wording, today's date, confidence observed.

## Wrap up

- Update `memory/progress.md`: current lesson → 8 complete, next step → Lesson 9, append a line to Lesson history.
- Append 2-4 bullets to `memory/journal.md`: what was built (first image, for which post), what clicked, what was hard.
- Tick the Lesson 8 checkbox in `Dashboard.md`; bump "Approved, waiting for media" / add an image marker if the dashboard tracks it.
- Narrated git commit: explain the image file itself may be gitignored (regenerable media), but the updated post file (with the saved prompt) is exactly the kind of change git should track. Commit message like `Lesson 8 complete: <name> generated their first image`.
- Preview: "Next time is the big one — your first AI video, and the first time this project actually spends real money."
