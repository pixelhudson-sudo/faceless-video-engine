# Troubleshooting

Quick fixes for the most common hiccups. Find your problem below.

## "command not found: claude"

Terminal doesn't know about the `claude` command yet.

1. Fully close Terminal (Cmd+Q).
2. Reopen it (Cmd+Space, type `Terminal`, Enter).
3. Try your command again.

Still not working? Redo the install step in `01-install-claude-code.md`.

## "command not found: git" or a popup about developer tools

macOS is asking to install "command line developer tools" — this is normal and only happens once.

1. Click **Install** on the popup.
2. Wait for it to finish (a few minutes).
3. Run the same command again.

## Paste looks weird in Terminal

Don't worry — this is normal. Use **Cmd+V** to paste (same as everywhere else on your Mac). Extra line breaks or symbols usually still work fine once you press Enter.

## "Permission denied"

You're probably in the wrong folder. Run:

```
cd ~/faceless-video-engine
```

Then try your command again.

## Claude doesn't greet me / doesn't act like a tutor

Make sure you ran `claude` **inside** the `faceless-video-engine` folder, not somewhere else. Check with:

```
pwd
```

The result should end in `faceless-video-engine`. If it doesn't, `cd ~/faceless-video-engine` and run `claude` again.

## "I'm scared I broke something"

You almost certainly didn't. Nothing in this course can damage your Mac. The best next step: tell Claude exactly what you typed and exactly what you saw on screen. Describing problems plainly, in plain English, is a real skill this course is teaching you — you're not expected to diagnose it yourself.

## The golden rule when stuck

Copy the **exact** error message you see, and paste it to Claude. Don't summarize it or paraphrase — the exact wording matters.
