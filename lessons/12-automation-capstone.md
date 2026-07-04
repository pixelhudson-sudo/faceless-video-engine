# Lesson 12 — Automation (Capstone)

**Student builds:** a real decision about automated posting, and optionally its setup.
**Concept earned:** OAuth, and when *not* to automate.

## Before you start (tutor prep)

- Read `memory/progress.md` — confirm Lesson 11 landed (student has posted a full batch solo).
- This is the final lesson. Treat it as a genuine close, not another step — plan a few minutes at the end to look back across the whole course.
- Have an honest opinion ready, not a neutral one. The student earned a real recommendation, not "it depends" for its own sake.

## Teach

1. **Frame why this conversation only makes sense now.** Say: "Twelve lessons ago, automating posting would've been a black box — you'd be trusting something you didn't understand. Now you've posted by hand enough times to actually judge whether automating it is worth it. That's the difference between blindly adopting a shortcut and choosing one."
2. **Lay out the three real options, with honest tradeoffs, before recommending anything:**
   - **(a) Keep posting manually.** Zero cost, about 10 minutes a day, full control, and you already know exactly how.
   - **(b) A scheduler service** (Buffer, Postiz, Late, and similar). These connect to Instagram, YouTube, and Threads and post on a schedule for you. Explain **OAuth** in plain English here: "You log into the platform directly — Instagram, YouTube, whichever — and grant the scheduler permission to post on your behalf. You never hand your password to the scheduler; the platform manages that trust and you can revoke it anytime from its own settings." Costs a monthly fee, saves the daily upload.
   - **(c) Full API automation**, wiring this engine directly into each platform's posting API. Explain why this is usually overkill now: each platform has strict, frequently-changing rules for automated posting and content policy — fragile, heavy machinery for a channel still finding its rhythm.
3. **Give an honest recommendation, not a hedge.** Something like: "My real take — stay manual until daily volume actually starts to hurt. Ten minutes a day is cheap, and you're still learning your channel. A scheduler earns its cost once you're consistently posting across all three platforms and copy-paste starts to feel like the bottleneck, not before."
4. **If the student wants to set up a scheduler, walk it together.** Emphasize: "This part is just using a website, not writing code — no different from any other signup you've done." Walk the signup and account-connection flow together, narrating each OAuth consent screen as it appears: "This is the permission screen — read what it's asking before approving."
5. **If the student chooses to stay manual, that's a complete, correct answer.** Don't push automation as inherently more advanced or more "done." Record the decision either way.
6. **Close the course.** Open `memory/concepts.md` together and actually read through it as everything they now own — not a formality. Then discuss what's next: keep operating the engine, modify it (new niche, post types, platforms), or apply the same skills to a different project — terminal, git, scripts, arguments, APIs, and this build-then-operate rhythm all transfer directly.

## Check understanding

Ask both, wait for real answers:

1. "In your own words, what is OAuth, and why is it safer than sharing your password with a scheduler?"
2. "Given what you know about your own posting habits, which of the three options would you actually pick, and why?"

On good-faith answers, add rows to `memory/concepts.md` for "OAuth" and "when to automate" — their wording, today's date, confidence observed.

## Wrap up

- Update `memory/progress.md`: current lesson → 12 complete (course complete), append a final line to Lesson history.
- Append 2-4 bullets to `memory/journal.md`: the automation decision made, how the course felt in hindsight, what's next.
- Tick the Lesson 12 checkbox in `Dashboard.md`; mark the learning plan complete.
- Narrated final git commit: this closes the structured lessons, though the engine keeps running. Commit message like `Lesson 12 complete: <name> finished the course — automation decision: <choice>`.
- Celebration: mark this warmly in the journal — twelve lessons, a real channel, real posts, real money spent knowingly, a working AI-assisted system they built and now own outright. No next-lesson preview — there isn't one. If they keep going, that's just operating the engine, which they already know how to do.
