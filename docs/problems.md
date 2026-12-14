# Problems this repo addresses

Frontier models usually get local correctness right. Where things go wrong is accumulation: vibecode patch layers, intent drift, huge PRs, and prose nobody asked for. This repo does not replace [pstack](https://github.com/cursor/plugins/tree/main/pstack). It adds a master-prompt zoom-out and a few complementary pieces, in engineer and PM flavors.

## In agent-built work

- **Vibecode layering.** Ask → add → break → patch → repeat. Nobody zooms out. Core objects and flows get too complex.
- **Intent drift.** Literal instructions win over the real goal. Old asks override new ones, or the reverse with no judgment.
- **Reinventing libraries / buying time with frameworks.** Hand-rolled versions of existing tools; speculative flexibility.
- **Weak names and indirection.** Vague functions, one-use wrappers, layers that feel clean but cost readers.
- **Obscure edge cases.** Handling for unlikely paths that make the main path hard to see.
- **AI prose.** Comments, docs, and specs that read like notes to self or chatbot filler.
- **Product-side bloat.** PRDs and processes that grow sections instead of decisions. Fake problems. Metric theater.

## In review and delivery

- **Huge PRs.** Thousands of lines that could have been a few hundred after a real cut.
- **Placeholder splits.** Slicing a finished change into PRs creates undo-noise.
- **Plans hard to check.** Claims without citations in an unfamiliar codebase or domain.
- **Thin proof.** "It compiles" or "looks good" instead of checking the real artifact.

## Where each problem is addressed

| Problem | Addressed by |
|---|---|
| Vibecode layering / oversized change | `/master` (both flavors), then pstack `/poteto-mode` |
| Intent drift | `/master` intent step; flavor `global/CLAUDE.md` recency bias |
| Need plain restatement | pstack `/bro` |
| AI prose | pstack `/unslop`, `/technical-writing`; PM `simplifier` |
| Day-to-day engineering rigor | pstack `/poteto-mode` + principles |
| Reinvention, weak names, local complexity | engineer `simplifier`, pstack subtract/laziness principles |
| Huge PRs / placeholder splits | engineer `pr-stack`; `/master` before stacking a mess |
| Plans hard to check | flavor `plan` + `plan-critic` |
| Product fake problems / metric theater | PM `plan-critic`, PM `/master` |
| Big-bang product rollouts | PM `ship-slice` |
| Non-idiomatic Go/C++ | engineer `hooks/lint-changed.sh`, `templates/.clang-tidy` |
| Reviewer preferences | engineer `reviewer-style` |
| Thin proof | `/master` prove step; pstack prove-it-works |

## Credit

- [pstack](https://github.com/cursor/plugins/tree/main/pstack) by Poteto — the daily harness (`/poteto-mode`, `/bro`, principles).
- [gabriel's master prompt](https://x.com/gabriel1/status/2130749150522114306) — inspiration for the `/master` zoom-out and ruthless simplify loop.
