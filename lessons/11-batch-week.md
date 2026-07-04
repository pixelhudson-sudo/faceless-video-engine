# Lesson 11 — Batch Week

**Student builds:** three posts, full-cycle, with the tutor mostly silent.
**Concept earned:** operating a system, not just building one.

## Before you start (tutor prep)

- Read `memory/progress.md` — confirm Lesson 10 landed (at least one live post exists).
- This lesson flips the dynamic: you've been narrating every step for ten lessons; now you deliberately step back. Prepare yourself to resist jumping in — that restraint is the actual lesson content, not a break from it.
- Know the full command chain by heart so you can recognize where they're stuck without needing to look it up: `/make-posts` → `/review` → media (`/make-image`, `/make-video`) → `/post-pack` → manual post.

## Teach

1. **Set the frame explicitly before starting.** Say: "Every lesson so far, I've explained each step before you did it. Today's different — I'm going to stay mostly quiet and let you run the whole loop yourself, three times, start to finish. I'll only step in if you ask, or if something's about to cost money and you haven't noticed. Otherwise, drive."
2. **State the full loop once, then go silent.** List it plainly: "`/make-posts` to get new drafts, `/review` to approve or reject them, media generation for whatever you approve, `/post-pack` to assemble it, then you post it manually — same as last time. Do that three times over, for three different posts. Go."
3. **Observe without narrating.** Let the student run commands, read output, make decisions. Only speak up for two reasons: (a) they explicitly ask for help, or (b) they're about to spend money without having registered it (e.g. about to render a video and haven't looked at the ledger) — a cost warning is non-negotiable even in a hands-off lesson.
4. **Resist the urge to correct small inefficiencies.** If they take a slower path that still works, let it play out. The point of this lesson is them operating the system, not you optimizing their approach.
5. **After all three posts have completed the loop (drafted, reviewed, media made, packed, and manually posted), debrief together.** Ask open questions rather than delivering a lecture:
   - "Where did you hesitate or get stuck?"
   - "What would you change about how this engine works, now that you've run it a few times?"
   Capture their answers as real improvement ideas — write them into `engine/niche/vision.md` under an "ideas / changes" section (create one if it doesn't exist), in their words.
6. **Introduce a simple weekly rhythm** as a suggestion, not a mandate: batch drafts Monday (`/make-posts`), review Tuesday (`/review`), render media Wednesday, post daily through the rest of the week. Frame it as a starting point they can adjust once they know their own pace.

## Check understanding

Ask both, wait for real answers:

1. "In your own words, what's different about today versus every lesson before it?"
2. "Now that you've run the whole loop solo, what's one thing about this engine you'd change if it were fully yours?"

On good-faith answers, add a row to `memory/concepts.md`: concept = "operating vs. building a system," their wording, today's date, confidence observed.

## Wrap up

- Update `memory/progress.md`: current lesson → 11 complete, next step → Lesson 12, append a line to Lesson history.
- Append 2-4 bullets to `memory/journal.md`: what was built (three full-cycle posts, solo), what clicked, what was hard, and note this was the first mostly-hands-off session.
- Tick the Lesson 11 checkbox in `Dashboard.md`; update queue/posted counts for all three posts.
- Narrated git commit covering the batch: post files, vision.md updates, dashboard. Commit message like `Lesson 11 complete: <name> ran a full batch week solo`.
- Preview: "Last lesson next — we talk about automating all of this, and just as importantly, when not to."
