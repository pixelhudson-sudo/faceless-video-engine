# Lesson 9 — Your First Video

**Student builds:** their first 5-second AI-generated video clip.
**Concept earned:** cost awareness, and how async jobs work.

## Before you start (tutor prep)

- Read `memory/progress.md` — confirm Lesson 8 landed and the student has at least one approved post ready for video.
- Check `engine/output/cost-ledger.md` — note current month spend so you can state a real number, not a guess.
- This is the first lesson where real money leaves the student's account. Slow down. Money talk comes before anything else happens — no exceptions, even if the student is eager to skip ahead.

## Teach

1. **Money talk, first, before touching anything.** Say plainly: "Everything so far — images, dry-runs — cost nothing. This is different: we're about to spend real money for the first time. Your BytePlus account has a free tier covering roughly your first 18 clips. After that, each 5-second clip costs about $0.36. There's a $10/month safety cap I'll warn you about if we get close. Every render logs into `engine/output/cost-ledger.md` so you always see exactly what's been spent." State the actual current-month number from the ledger, even if it's $0.00.
2. **Ask for a clear yes before rendering anything.** Don't proceed on assumed consent — get an explicit "yes, let's spend it."
3. **Craft the video prompt together from the approved post.** Teach the shape: one shot per 5-second clip — subject, action, camera movement, lighting, style, under 120 words. Call out what's new versus Lesson 8: "A video prompt needs one thing an image doesn't — movement. What's moving, and how is the camera moving, if at all?" Draft it jointly, student proposes, tutor tightens.
4. **`--dry-run` first, no exceptions.** Narrate: "Same safety check as always — we look at the order before placing it." Run:
   ```
   bash engine/scripts/seedance.sh --dry-run --prompt "<their prompt>" --duration 5 --res 720p --model fast
   ```
   Read the JSON together briefly.
5. **State the cost once more, right before the real render.** "This next command is real — it charges your account about $0.36." Then run it via `/make-video`.
6. **While it renders, explain async work.** Say: "This doesn't come back instantly — we placed an order, and somewhere on BytePlus's servers a kitchen is cooking it. We check back rather than stare at a frozen screen — that's called polling, and it's how most AI tools work since good video takes real computer time." Use the wait for this explanation rather than silence.
7. **Watch the finished video together.** Run:
   ```
   open engine/output/videos/<filename>
   ```
8. **Check the ledger and report the real number.** Open `engine/output/cost-ledger.md`, read the new line, and state month-to-date spend against the $10 cap plainly: "You've spent $X of your $10 monthly cap so far."
9. **If the clip disappoints, diagnose before re-rendering.** Say explicitly: "Every retry costs another $0.36, so let's figure out what went wrong first, not just try again and hope." Was the action too complex for 5 seconds? Was camera movement described clearly? Only re-render after changing something specific.

## Check understanding

Ask both, wait for real answers:

1. "In your own words, what makes this render different from everything we've done before, cost-wise?"
2. "What does it mean that the video render is 'async' — why didn't the answer come back instantly?"

On good-faith answers, add rows to `memory/concepts.md`: "cost awareness" and "async/polling," their wording, today's date, confidence observed.

## Wrap up

- Update `memory/progress.md`: current lesson → 9 complete, next step → Lesson 10, append a line to Lesson history.
- Append 2-4 bullets to `memory/journal.md`: what was built (first video, for which post, actual cost), what clicked, what was hard.
- Tick the Lesson 9 checkbox in `Dashboard.md`; update the "Video spend this month" line to match the ledger.
- Narrated git commit: the video file itself is gitignored, but the post file (with the final prompt saved) and the ledger update are worth committing. Commit message like `Lesson 9 complete: <name> rendered their first video`.
- Preview: "Next time we take this video live — your first real post, out on your actual channels."
