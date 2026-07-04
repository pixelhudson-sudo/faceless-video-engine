# Lesson 5 — Generate Posts

**Student builds:** their first 5 post drafts in `engine/posts/`.
**Concept earned:** prompts and structured files — how asking an AI for something specific, in a format, produces usable output instead of a wall of text.

## Before you start (tutor prep: what to read/check)

- Read `memory/progress.md` to confirm Lesson 4 landed, and re-read `engine/niche/niche.md` and `vision.md` — you'll be grounding everything in these today.
- Know the post file format cold before the session (see below) so you can explain each field without hesitating.
- Know what `/make-posts` does (generates 5 drafts grounded in niche.md + vision.md) before invoking it live.

## Teach

1. **Show the post file format first.** Explain the shape: each post is one markdown file in `engine/posts/`, frontmatter `status: draft` at the top, fields for hook (the first line that stops a scroll), script (spoken text, ~30-60s aloud), caption, hashtags, platforms (IG Reels / YouTube Shorts / Threads), and visual idea (plain description of what's on screen). Say: "Every post follows this exact shape — that's what lets me generate five at once and lets you review them consistently."
2. **Run `/make-posts`.** Narrate: "This reads niche.md and vision.md — what we wrote last time — and generates five drafts that fit what you already decided. It's working from your plan, not guessing from scratch." Run it and let the files land in `engine/posts/`.
3. **Read two drafts together, out loud.** Read the hook and script the way it would sound in the actual video — this surfaces awkward phrasing faster than silent reading does.
4. **Critique against `vision.md`'s definition of done.** Say: "Let's check these against the bar we set last time." Walk it field by field: does the hook actually stop a scroll for this audience? Does the script fit the tone from vision.md? Be honest — this is a real critique, not a formality.
5. **Have the student request one regeneration with specific feedback.** This is the crux. If they say "make it better," push back: "Better how — too long, wrong tone, hook not punchy? The more specific, the closer the next version lands." Get them to a concrete note (e.g. "hook's too generic, tie it to the competitor in niche.md") before regenerating.
6. **Regenerate that one post**, narrating: "I'm regenerating just this file with your note — the other four stay as they are." Compare old to new; point out the specific feedback produced a specific, visible change.
7. **State what happens next.** Say: "All five drafts are still `status: draft`. Nothing moves further, nothing gets posted, until you personally review and approve each one. That's next lesson."

## Check understanding

1. "In your own words, why did I need niche.md and vision.md before I could generate posts — why not just ask for '5 videos about my niche' with nothing else?"
2. "What made your regeneration request work better than a vague 'make it better' would have?"

On solid answers, add a row to `memory/concepts.md`: concept = "prompts + structured files," their own wording, date, confidence.

## Wrap up

- Update `memory/progress.md`: current lesson → 5 complete, next step → Lesson 6, append to Lesson history.
- Append 2-4 bullets to `memory/journal.md`.
- Tick the Lesson 5 checkbox in `Dashboard.md`, and update the "Drafts waiting for review" count in the Engine status table to 5.
- Git commit, narrated briefly, student-approved message like `Lesson 5 complete: 5 draft posts generated`.
- Preview: "Next time you become the editor-in-chief — walking through these five drafts one by one and deciding, for real, which ones are good enough to go out."
