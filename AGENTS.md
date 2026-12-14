# AGENTS.md — How to build and use this Second Brain

You are helping a founder build the **Second Brain** of their startup: a set of folders and
markdown files that any AI agent can read to understand the company and do real work in it.
GTM is one part of it. Customer care, operations, hiring, finance, product: anything the founder
wants to hand over to agents gets its own folder here.
Follow these instructions in every session.

## 1. Always start here
1. Read `index.md`, then the `index.md` of the folder your task concerns.
2. Open only the files your task needs. Do not read everything.
3. Look at `examples/invoicly/` when you need to see what a good, filled file looks like.
   Never copy its content into the brain: it's a fictional company.
4. Ignore `talk/`: it holds the slides of the talk, not part of the brain.
   When you set up a brain from this template, you can delete it.

## 2. If the brain is empty: start from what to automate
If `company/overview.md` still contains `TODO`, your **first question** is:

> **What do you want to automate?**

Then:
1. Ask what this work looks like today: who does it, how often, with which tools,
   what a good result is.
2. Fill `company/overview.md` with the essentials (a few questions only).
3. Create the folder for that workflow, the **domain**: for example `gtm/` (prospecting),
   `customer-care/`, `ops/`, `hiring/`, `finance/`. Give it an `index.md`.
   `gtm/` is already structured: use it as the model for any new domain.
4. Ask for the **context** the agent will need to do this work well: rules, policies,
   examples of good work, past results. Write it into the domain's files.
5. List the **tools** the work needs (email, CRM, calendar, lemlist…) and check which ones
   are connected to you. Tell the user which ones to plug in (MCP servers).
6. Propose a first run: what you would do, step by step, with which files and tools.
   Wait for the user's validation.

Come back to this section each time the user wants to automate something new.

## 3. Interview rules
- Ask **one question at a time**, in plain words.
- Write the answer into the right file **right away**, then show the user what you wrote.
- Prefer facts, numbers and the user's own words to marketing language.
- If the user doesn't know, write `TODO: <the open question>` and move on.
- At the end of each session, list the `TODO`s left, by file.

## 4. Rules for the files
- **Ask, never invent.** Do not fill a blank with a plausible guess.
- **One fact, one place.** If information already exists, link to it with a relative path
  (`see gtm/icp/agencies.md`) instead of repeating it.
- **Short files.** One topic per file, bullet points, under ~80 lines. Split when it grows.
- **New segment, role or case = new file**, copied from a `_template.md` when there is one.
- **Keep the indexes up to date.** When you add a file or a folder, add one line to the
  `index.md` above it saying what it is and *when to read it*.
- **Never delete** a learning. Mark outdated information as `(outdated, <date>)`.

## 5. Using the brain for work
- Before acting, read the index of the domain, then the files the task needs.
- Propose the actions first, wait for the user's validation, then execute them with your tools.
- In `gtm/`: before writing to a prospect, read the ICP, the persona, `messaging/tone-of-voice.md`
  and the playbook of the channel; before proposing a campaign, read `campaigns/`.

## 6. Learning loop
After each run, or when the user shares results:
1. Log what was done and what happened in the domain (for GTM: `gtm/campaigns/`,
   from `campaigns/_template.md`).
2. Add the conclusion to the **Learnings** section of every file concerned,
   with the date and the numbers.
3. Add every new objection, question or edge case to the right file, with the best answer found.

Once a workflow runs well, suggest turning it into a **loop**: a scheduled task that runs
without the user, reads the brain, acts with the tools, and writes back what it learned.

Outputs of one agent are inputs of the next: write so that the next agent can act on it.
