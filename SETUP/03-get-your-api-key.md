# Get Your API Key

**Don't do this page until Claude asks you to, in Lesson 7.** It won't make sense until then, and you don't need it for setup.

## What an API key is

An **API key** is like a password — but instead of logging you into a website, it lets this project use a paid AI video service on your behalf. In this course, that service is **Seedance 2.0**, made by a company called **BytePlus**. Seedance is what actually generates your video clips.

## Step 1: Create a BytePlus account

1. Go to **byteplus.com** in your browser.
2. Sign up for an account (or log in if you already have one).

## Step 2: Open ModelArk

**ModelArk** is BytePlus's console (control panel) for their AI models, including Seedance.

1. Once logged in, find and open **ModelArk**.
2. Look for a section about API keys (sometimes called "Access Keys" or "API Keys").

## Step 3: Create an API key

1. Create a new API key.
2. Copy it — it will look like a long random string of letters and numbers. Keep this window open or paste it somewhere temporary (like a Notes app) until the next step.

## Step 4: Add it to the project

Go back to Terminal, inside your `faceless-video-engine` folder, with Claude running (same as Lesson 1). Tell Claude you have your API key ready.

Claude will help you create a file named `.env` — you don't need to do this by hand. The key goes in that file, on one line, like this:

```
ARK_API_KEY=paste-your-key-here
```

Claude will walk you through it step by step.

## Golden rules

- **Never paste your key into the chat with Claude.** It only ever goes into the `.env` file.
- **Never share your key** with anyone, or post it anywhere public.
- **The `.env` file never leaves your computer.** It's automatically excluded from GitHub — nobody sees it but you.

## What it costs

- The free tier covers roughly your **first 18 short video clips** — enough to get comfortable.
- After that, each 5-second clip costs about **$0.36**.
- Claude will always warn you before anything costs money — nothing charges automatically.
