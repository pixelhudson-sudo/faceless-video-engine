# Install Claude Code

Before you start: make sure you've read `00-what-is-a-terminal.md` so you know how to open Terminal and type a command.

## What you need first

A **Claude account** on the **Pro plan or higher** (about $20/month). This is what lets you use Claude Code, the AI assistant that will teach you this whole course.

1. Go to **claude.ai** in your browser.
2. Sign up or log in.
3. Subscribe to the Pro plan (or Max, if you already have it).

You need this before continuing — the install won't work without an active plan.

## Step 1: Install Claude Code

Open Terminal (Cmd+Space, type `Terminal`, press Enter). Then type or paste this exact line and press **Enter**:

```
curl -fsSL https://claude.ai/install.sh | bash
```

**What this does, in one sentence:** it downloads and installs the Claude Code app onto your Mac so you can run it from Terminal.

You'll see some text scroll by as it installs. That's normal — wait for it to finish and give you back the prompt (the line ending in `%` or `$`).

## Step 2: Restart Terminal

Close the Terminal window completely (Cmd+Q), then reopen it the same way as before (Cmd+Space, type `Terminal`, Enter).

This step matters — your Mac needs a fresh Terminal window to recognize the new app.

## Step 3: Check it installed correctly

Type this and press Enter:

```
claude --version
```

You should see a version number printed, like `1.2.3`. That means it worked.

## Step 4: Log in

Now type this and press Enter:

```
claude
```

Claude Code will start and give you a link to open in your browser. Click it (or copy-paste it into your browser), log in with the same Claude account from Step 0, and approve the connection. Come back to Terminal — it should now show you're connected.

You can close this session for now (type `exit` and press Enter, or just close the window). You've confirmed everything works.

## If you see "command not found"

This means Terminal doesn't know about the `claude` command yet. Almost always, this is fixed by:

1. Fully closing Terminal (Cmd+Q).
2. Reopening it (Cmd+Space, `Terminal`, Enter).
3. Trying `claude --version` again.

Still stuck? See `troubleshooting.md` in this same folder.
