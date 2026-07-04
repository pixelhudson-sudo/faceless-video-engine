---
description: Generate new post drafts
---

Guard: if `engine/niche/niche.md` or `engine/niche/vision.md` is missing, stop and tell the student to run `/find-niche` first. Do not generate posts without both files.

1. Read `engine/niche/niche.md` (pillars, audience) and `engine/niche/vision.md` (definition of done) fully before writing anything.

2. Ask how many posts to generate (default 5 if the student has no preference).

3. Generate that many drafts, each grounded in one of the niche's content pillars and meeting vision.md's definition of done. Vary hook style and format across the batch (e.g. question hook, bold claim, before/after, list, POV) — don't repeat the same shape twice in one batch.

4. For each post, create one file at `engine/posts/<slug>.md` with a short descriptive slug filename, frontmatter (`status: draft`, `platforms: [instagram-reels, youtube-shorts, threads]`, `created: <today>`), and filled sections: Hook, Script (spoken text, 30-60s when read aloud), Caption, Hashtags, Visual idea (one concrete shot: subject, action, style), Review notes (leave empty), Post URLs (leave empty).

5. Update the "Drafts waiting for review" count in `Dashboard.md`.

6. List the created files with a one-line summary of each (hook or angle), then tell the student to run `/review` next.

