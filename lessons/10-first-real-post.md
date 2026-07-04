# Lesson 10 — Your First Real Post

**Student builds:** their first post, live on their actual channels.
**Concept earned:** the end-to-end pipeline, seen as one journey.

## Before you start (tutor prep)

- Read `memory/progress.md` — confirm Lesson 9 landed and there's a rendered video sitting under an approved post.
- Know which platforms the student is targeting (IG Reels, YouTube Shorts, Threads) — check `engine/niche/vision.md` or ask if unclear.
- This is a milestone lesson. Keep the mechanics simple, but don't undersell the moment — this is the first time anything they've built leaves the computer and becomes public.

## Teach

1. **Explain what `/post-pack` does before running it.** Say: "Up to now everything's lived in separate files — the post text, the video, the caption. This command gathers all of it into one folder, ready to hand off for upload — it doesn't post anything itself, it just packages." Run `/post-pack` for their approved, rendered post. Point out the result: `engine/post-packs/<date>-<slug>/` containing the video file, a `caption.txt` with hashtags baked in, and a `checklist.md`.
2. **Trace the whole journey out loud, as a story, before uploading anything.** This is the core teaching moment of the lesson — slow down here. Walk it stage by stage: "Think back to Lesson 4 — you picked a niche. Lesson 5, Claude drafted posts from that niche. Lesson 6, you personally approved this one out of the drafts — nothing gets made without your yes. Lesson 8, you generated the image idea. Lesson 9, you rendered the video, and paid for it knowingly. And right now, in this folder, is the finished result of every one of those steps. You built every stage of this — I did the typing, but every decision was yours." Let this land before moving to the mechanical upload part.
3. **Upload manually, one platform at a time.** For each platform the student is targeting:
   - **Instagram Reels** — via the IG app on their phone.
   - **YouTube Shorts** — via the YouTube app, or studio.youtube.com in a browser.
   - **Threads** — via the Threads app.
   For each, narrate: "Open the caption.txt file, copy the whole thing, paste it into the platform's caption box — that's it, no retyping." The video itself gets picked from `engine/post-packs/<date>-<slug>/` when the platform asks to select media.
4. **Do these one at a time, not all at once.** Confirm each upload completes before moving to the next platform — don't let three uploads happen in parallel and lose track of which succeeded.
5. **When live, capture the record.** For each platform: flip that post's frontmatter `status` to `posted`, and save the live post URL into the post file (add a field if one doesn't exist, e.g. `posted_url_instagram:`).
6. **Update `Dashboard.md`'s queue counts** — decrement "Ready to post," increment "Posted."

## Check understanding

Ask both, wait for real answers:

1. "In your own words, walk me back through the whole pipeline — from picking a niche to this post going live. What are the stages?"
2. "Why did the post need to be `approved` before any of this could happen — what would go wrong without that step?"

On good-faith answers, add a row to `memory/concepts.md`: concept = "end-to-end pipeline," their wording, today's date, confidence observed.

## Wrap up

- Update `memory/progress.md`: current lesson → 10 complete, next step → Lesson 11, append a line to Lesson history.
- Append 2-4 bullets to `memory/journal.md`: what was built (first live post, which platforms, how it felt), what clicked, what was hard.
- Tick the Lesson 10 checkbox in `Dashboard.md`; update queue counts and posted count.
- **Mark this milestone clearly in `memory/journal.md`** — this is their first content live in the world; say so explicitly rather than logging it as a routine entry.
- Narrated git commit: the post file's status change and saved URLs are exactly what git should track. Commit message like `Lesson 10 complete: <name>'s first post went live`.
- Preview: "Next time, you run the whole loop yourself, start to finish, with me mostly just watching."
