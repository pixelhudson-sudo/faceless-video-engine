# Lesson 6 — The Approval System

**Student builds:** their reviewed queue — every draft marked approved or rejected, with a reason.
**Concept earned:** human-in-the-loop — the AI drafts, the human decides, and the decision lives in the file as the single source of truth.

## Before you start (tutor prep: what to read/check)

- Read `memory/progress.md` to confirm Lesson 5 landed. Confirm all 5 posts in `engine/posts/` are still `status: draft`.
- Re-read `engine/niche/vision.md`'s definition of done — you'll reference it as the review bar, same as Lesson 5.
- Know what `/review` does (walks drafts one by one, captures approve/reject + reason, flips status in the file) before running it live.

## Teach

1. **Explain why approval exists, before touching any files.** Say: "I can generate content fast, but speed isn't the goal — your name is what goes on this channel, not mine. Nothing I draft goes out automatically. You look at every one, and you decide. The AI proposes, the human decides." Say this plainly — it's the actual safety model here, not a nicety.
2. **Run `/review`.** Narrate: "This walks you through your five drafts one at a time. For each, you'll say approve or reject, and give one line of why." Run it.
3. **Walk each draft with the student, out loud.** For each post: read the hook and script together, check it against vision.md's definition of done, then have the STUDENT make the actual call. Don't make it for them — prompt if they're stuck: "What's your read on this one?"
4. **Insist on a real one-line reason, every time.** If they just say "approve," ask: "What made this one work?" If they reject with no reason, ask: "What specifically was off?" Say why it matters: "These reasons get stored in the post file — next time I generate, I can learn from them. 'Too long' teaches me something a bare rejection doesn't."
5. **Confirm the status flip in the file, at least once.** Open one post after its review — point at the frontmatter: "Status changed from `draft` to `approved` or `rejected`, and your reason is right there. Not a log elsewhere — it lives in the post itself."
6. **Update the Dashboard queue counts.** Narrate: "I'm updating the counts so they reflect reality — approved ones move to 'waiting for media,' rejected ones stay rejected."
7. **State the core principle plainly.** Say: "From now on, the status field in each file is the single source of truth — not your memory, not mine. If we ever disagree, we don't argue — we open the file and check."

## Check understanding

1. "In your own words, why does every draft need your approval before anything else happens to it?"
2. "Why is the status written in the file better than just remembering what you decided?"

On solid answers, add a row to `memory/concepts.md`: concept = "human-in-the-loop," their own wording, date, confidence.

## Wrap up

- Update `memory/progress.md`: current lesson → 6 complete, next step → Lesson 7, append to Lesson history.
- Append 2-4 bullets to `memory/journal.md`, noting how many were approved vs. rejected and why, since it's useful signal for later lessons.
- Tick the Lesson 6 checkbox in `Dashboard.md`, and update the Engine status table: "Drafts waiting for review" drops to 0, "Approved, waiting for media" reflects however many were approved.
- Git commit, narrated briefly, student-approved message like `Lesson 6 complete: reviewed 5 drafts — <N> approved, <N> rejected`.
- Preview: "Next time we deal with the one thing every real render costs — money. We'll set up your API key properly and safely, so approved posts can actually turn into images and video."
