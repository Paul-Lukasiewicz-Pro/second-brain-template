# Second Brain template

A ready-to-fill knowledge base for your whole startup, built to be read by AI agents.
Start with what you want to automate: prospecting, customer care, ops, hiring… GTM comes pre-structured as an example.
Folders and plain text files: no tool to install, no lock-in.

> From the talk **“How to build an agentic GTM system”**, ESSEC Hackathon, December 2026.

## Get started: copy, paste, done

Open **Claude Code** (or any coding agent) in an empty folder and paste this prompt:

```text
Clone https://github.com/Paul-Lukasiewicz-Pro/second-brain-template into a new folder called "second-brain", move into it, read AGENTS.md, and help me set up my Second Brain.
```

The agent's first question: **“What do you want to automate?”**
Then it interviews you, fills the files, tells you which tools to plug in, and asks when it doesn't know.

<details>
<summary>Prefer to do it by hand?</summary>

1. Click **Use this template** (or `git clone` the repo).
2. Open the folder with your agent: `cd second-brain-template && claude`
3. Say: *“Read AGENTS.md and help me set up my Second Brain.”*

</details>

## What's inside

```
AGENTS.md            ← instructions your agent follows to build and use the brain
index.md             ← the map: what lives where, and when to read it
company/             ← who you are
gtm/                 ← how you sell (pre-structured, the model for any domain)
  index.md
  value-proposition.md
  market/            ← the competition
  icp/               ← who you target (one file per segment)
  personas/          ← who you talk to (one file per role)
  messaging/         ← what you say
  playbooks/         ← how, per channel
  campaigns/         ← what you tried, and what you learned
<your-domain>/       ← customer-care/, ops/, hiring/… created with your agent
examples/invoicly/   ← a fully filled example
talk/                ← the slides of the talk (not part of the brain)
```

## Then plug in tools

- **lemlist** (prospecting): add the MCP server `https://app.lemlist.com/mcp`.
- Ask for an intent, not a list of actions: *“I want to test the agencies ICP. Propose a campaign.”*
- Create loops with scheduled tasks: *“Every week, read our campaigns, analyze what works, and update the Second Brain.”*

## The three rules

1. **One fact, one place.** Never copy the same information into two files: link to it.
2. **Ask, never invent.** A blank is better than a guess.
3. **Every result becomes a learning.** After each campaign, update the files it taught you something about.

Think agentic first. Become context engineers.
