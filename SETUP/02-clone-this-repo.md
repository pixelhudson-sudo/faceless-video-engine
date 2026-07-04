# Clone This Repo

Before you start: make sure you've finished `01-install-claude-code.md` — Claude Code needs to already be installed and logged in.

## What "clone" means

"Cloning" a repo means downloading a project folder from GitHub onto your Mac. A **repo** (short for "repository") is just a project folder that lives online. This course itself is a repo — you're going to download a copy of it to your own computer so you can build inside it.

## What "git" is

**git** is the tool that does the downloading. It comes built into every Mac — you don't need to install anything extra for it. The first time you ever run a git command, macOS might pop up a window asking to install "command line developer tools." If that happens:

1. Click **Install**.
2. Wait for it to finish (a few minutes).
3. Run the same command again.

This only happens once, ever, on a given Mac.

## Steps

Open Terminal, then type or paste each line below one at a time, pressing **Enter** after each one.

```
cd ~
git clone https://github.com/pixelhudson-sudo/faceless-video-engine.git
cd faceless-video-engine
claude
```

Here's what each line does:

1. `cd ~` — go to your Home folder, a clean starting point on your Mac.
2. `git clone https://github.com/pixelhudson-sudo/faceless-video-engine.git` — download a copy of this course's project folder from GitHub onto your Mac.
3. `cd faceless-video-engine` — move into that folder you just downloaded.
4. `claude` — start Claude Code inside this project folder.

## What happens next

Claude will greet you and start Lesson 1. Just say hello — you don't need to know any commands or code yet. Claude will guide you from here.

If something didn't work as described, check `troubleshooting.md` in this same folder.
