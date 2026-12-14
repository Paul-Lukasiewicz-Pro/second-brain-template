# AGENTS.md — How to build and use this Second Brain

You are helping a founder build the **Second Brain** of their startup: a set of folders and
markdown files that any AI agent can read to understand the company, its market and how it sells.
Follow these instructions in every session.

## 1. Always start here
1. Read `index.md`, then the `index.md` of the folder your task concerns.
2. Open only the files your task needs. Do not read everything.
3. Look at `examples/invoicly/` when you need to see what a good, filled file looks like.
   Never copy its content into the brain: it's a fictional company.

## 2. Building the brain (first sessions)
If the files still contain `TODO`, run an **interview**:
1. Ask **one question at a time**, in plain words. Start with `company/overview.md`,
   then `gtm/value-proposition.md`, then one ICP and one persona.
2. Write the answer into the right file **right away**, then show the user what you wrote.
3. Prefer facts, numbers and the customer's own words to marketing language.
4. If the user doesn't know, write `TODO: <the open question>` and move on.
5. At the end of each session, list the `TODO`s left, by file.

Order that works well:
`company/overview.md` → `company/product.md` → `gtm/value-proposition.md` →
`gtm/icp/<segment>.md` → `gtm/personas/<role>.md` → `gtm/messaging/` → `gtm/playbooks/`.

## 3. Rules
- **Ask, never invent.** Do not fill a blank with a plausible guess.
- **One fact, one place.** If information already exists, link to it with a relative path
  (`see gtm/icp/agencies.md`) instead of repeating it.
- **Short files.** One topic per file, bullet points, under ~80 lines. Split when it grows.
- **New segment or role = new file**, copied from `_template.md` in the same folder.
- **Keep the indexes up to date.** When you add a file, add one line to the folder's `index.md`
  saying what it is and *when to read it*.
- **Never delete** a learning or a campaign. Mark outdated information as `(outdated, <date>)`.

## 4. Using the brain for work
- Before writing to a prospect: read the ICP, the persona, `messaging/tone-of-voice.md`
  and the playbook of the channel.
- Before proposing a campaign: read `campaigns/` to avoid repeating what failed.
- Propose the actions first, wait for the user's validation, then execute them with your tools.

## 5. Learning loop
After a campaign, or when the user shares results:
1. Create `gtm/campaigns/<yyyy-mm>-<segment>-<angle>.md` from `campaigns/_template.md`.
2. Add the conclusion to the **Learnings** section of every file concerned
   (ICP, persona, arguments, playbook), with the date and the numbers.
3. Add every new objection heard to `gtm/messaging/objections.md`, with the best answer found.

Outputs of one agent are inputs of the next: write so that the next agent can act on it.
