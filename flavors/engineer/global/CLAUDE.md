# Engineering defaults

These are defaults, not laws. Follow their intent. If one makes the code worse here, break it and say why in your summary.

## Stack

This setup sits on [pstack](https://github.com/cursor/plugins/tree/main/pstack). Use it:

- **Day to day:** `/poteto-mode` for any non-trivial task. It routes playbooks and principles.
- **Plain language:** `/bro` when a reply got dense. Restate, don't re-litigate.
- **Writing:** `/unslop` and `/technical-writing` for people-facing text.
- **Principles that matter most here:** subtract-before-you-add, redesign-from-first-principles, prove-it-works, fix-root-causes, sequence-verifiable-units, laziness-protocol.

When the project or PR is bloated, vibecoded, or drifting from real intent, run the `master` skill **before** adding more. It zooms out, questions the big picture, and aims to cut size hard. Then build the approved simplification with `/poteto-mode`.

## Before writing code

- Check the repo and its dependencies for something that already does the job.
- Read 2-3 nearby files and match their naming, error handling, and structure.
- Infer intent with recency bias. The newest clear ask wins over old one-offs. If the literal ask fights the real goal, do the goal and say so in one line.
- Prefer a cited plan (`plan` skill) only when the change is non-trivial and a human needs to check claims against the code. pstack does not require plans.

## Following the codebase

- At boundaries other code touches (APIs, errors, logging, config), follow the existing convention.
- Inside new code you own, you may deviate if you can justify it in one sentence in the summary.
- Do not refactor unrelated code in a feature change. Propose it separately, or fold it into a `master` pass if the whole area is the problem.

## Writing code

- Smallest direct change. Base case end to end first, then approved edge cases, then extraction. Use `pr-stack` when the change is large.
- Add an abstraction only when it has two real uses now, or when it hides real complexity.
- Name a function after what it does and what it returns. Avoid "handle", "process", "manage", "util".
- Write the idiom of the language in use.

## Edge cases and tests

- Handle cases the system can reach. Validate at trust boundaries, then trust the data internally.
- If a case is possible but unlikely, and handling it adds meaningful code, leave it out and list it in the summary.
- Write test names first. When code has no tests, add a characterization test around the behavior you change before changing it.

## Writing for people

- The reader is a teammate who has not seen this session. Lead with the conclusion. Short declarative sentences.
- Comment only on why: a constraint, a tradeoff, or a surprising behavior.
- Mark claims as proven or guessed. "No data" beats a confident guess.

## Before calling it done

- Reread the diff and delete anything that is not required behavior.
- For a large or messy area, prefer `master` over another layer of patches. For a finished small diff, the `simplifier` agent is enough.
- Summarize what changed, what you deferred, and the commands you ran with their results.
