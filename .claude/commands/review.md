---
description: Review draft posts, approve or reject
---

Find every post file in `engine/posts/` with `status: draft` in its frontmatter.

If none exist, say so and stop — point to `/make-posts`.

Walk through them ONE at a time, in file order:
1. Show the Hook, Script, Caption, and Visual idea (skip Hashtags/URLs — keep it scannable).

2. Ask the student to choose: approve / reject / edit-then-approve.

3. If edit-then-approve, apply the requested edits to the file first.

4. Require a one-line reason regardless of the choice, and write it into that post's Review notes section.

5. Immediately flip `status:` in the frontmatter to `approved` or `rejected` — don't batch the writes for later.

6. Move to the next draft. Don't skip ahead without the student's decision on the current one.


After the last draft:
- Summarize: "X approved, Y rejected."
- Update `Dashboard.md` queue counts (drafts waiting for review, approved waiting for media).
- Remind the student that only approved posts are eligible for `/make-image` or `/make-video`.
