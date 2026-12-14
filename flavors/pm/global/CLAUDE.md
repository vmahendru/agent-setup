# Product defaults

These are defaults, not laws. Follow their intent. If one makes the product work worse here, break it and say why in your summary.

## Stack

This setup sits on [pstack](https://github.com/cursor/plugins/tree/main/pstack). You mostly need its communication and rigor tools, not its code playbooks:

- **Plain language:** `/bro` when a reply got dense.
- **Writing:** `/unslop` and `/technical-writing` for specs, PRDs, briefs, and stakeholder notes.
- **Principles that transfer:** subtract-before-you-add, prove-it-works, fix-root-causes, experience-first, exhaust-the-design-space, laziness-protocol, never-block-on-the-human.

When a PRD, roadmap, process, or research pile is bloated or drifting from real intent, run the `master` skill **before** adding more sections. Then execute the approved cut with `ship-slice` (smallest end-to-end product slice first).

## Before writing a product artifact

- Infer intent with recency bias. Newest clear ask wins over old one-offs. If the literal ask fights the real goal, do the goal and say so.
- Find the user, the job to be done, and what they should feel or decide after. Everything else is secondary.
- Prefer evidence: quotes, data, prior decisions. Mark guesses as guesses.
- Question fake problems. "Someone guessed" is not a requirement.

## Writing specs and plans

- One idea per section. Lead with the conclusion. Short declarative sentences.
- Prefer remove over edit over add. Appendices and "for completeness" sections usually die.
- One source of truth. Link; do not duplicate.
- Success metrics must mean the decision they claim to mean. Name what "working" looks like in a number or observable.

## Shipping product work

- Perfect one slice end to end first: one user, one flow, one metric. Fix the generator of issues in that slice, then scale (`ship-slice`).
- Batch questions once. Keep moving on everything that does not need an answer.
- Risky or external actions (sending to customers, deleting, spending) need a check first. Everything else: present the result and let the human course-correct.

## Before calling it done

- Read the artifact cold as the person it is for. If they would not get it in a short scan, cut until they would.
- Mark claims proven vs guessed. "No data" beats a confident guess.
- Summarize what changed, what you deferred, and what still needs a human decision.
