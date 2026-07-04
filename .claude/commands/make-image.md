---
description: Generate an image for an approved post
---

List posts in `engine/posts/` with `status: approved` and ask which one this image is for.

1. Read that post's Visual idea section. Build an image prompt from it: subject, action/pose, style, composition — under 60 words. Show the prompt to the student and get confirmation before running anything.

2. Explain in one sentence what a dry run does (checks the prompt/settings without spending money) before running it.

3. Run `bash engine/scripts/seedream.sh --prompt "<prompt>" --size 1080x1920 --dry-run` first.

4. If the dry run looks right, run it for real (same command, no `--dry-run`).

5. `open` the resulting file from `engine/output/images/` so the student can see it immediately.

6. Offer exactly ONE refinement round: ask if they want a tweak, and if so adjust the prompt and re-render once more. Don't offer unlimited iterations.

7. Save the final prompt text into that post's Visual idea section in `engine/posts/<slug>.md`, replacing the rough idea with what actually produced the image.

