---
description: Assemble a ready-to-post pack
---

List approved posts that have a rendered video recorded in their file, and ask which one to pack.

1. Create `engine/post-packs/<YYMMDD>-<slug>/` (today's date, post's slug).

2. Copy the post's rendered video from `engine/output/videos/` into that folder.

3. Write `caption.txt` inside it: the post's Caption text, then a blank line, then its Hashtags.

4. Write `checklist.md` inside it, with one section per platform listed in the post's `platforms:` frontmatter (only the ones that apply — instagram-reels, youtube-shorts, threads). For each platform give the manual steps: open the app (or studio.youtube.com for Shorts), upload the video, paste the caption, post it, then paste the resulting URL back into this checklist.

5. Tell the student the pack is ready and where it is; remind them posting is manual — they do it themselves, then come back.

6. After the student confirms they've posted and gives you the URL(s): flip that post's `status:` to `posted` in `engine/posts/<slug>.md`, save the URL(s) into its Post URLs section, update `Dashboard.md` counts (ready-to-post packs down, posted up), and give a brief congratulation — no more than one sentence.

