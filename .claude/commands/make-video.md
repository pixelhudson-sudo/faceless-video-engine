---
description: Generate a video for an approved post
---

List posts in `engine/posts/` with `status: approved` and ask which one this video is for.

1. Read that post's Visual idea and Script. Build a video prompt describing one shot only — subject, action, camera, lighting, style — under 120 words. Show it to the student for confirmation.

2. Check `engine/output/cost-ledger.md` for month-to-date video spend (treat missing file as $0.00). State the estimate for this render (~$0.36 for a 5s 720p fast clip, more if the student wants longer/higher-res) plus the running month total, and get an explicit yes before spending anything.

3. Run `bash engine/scripts/seedance.sh --prompt "<prompt>" --duration 5 --res 720p --model fast --dry-run` first and explain what the dry run checked.

4. Only after the student confirms again, run the real render (drop `--dry-run`).

5. `open` the resulting file from `engine/output/videos/`.

6. If the student wants a retry: don't just re-render. First diagnose what was wrong with the prompt (be specific), propose the fix, restate the new cost estimate and running total, and get another explicit yes.

7. Record the output filename in that post's file (`engine/posts/<slug>.md`), and log the render's cost in `engine/output/cost-ledger.md` (create it with a simple date/amount table if it doesn't exist).

