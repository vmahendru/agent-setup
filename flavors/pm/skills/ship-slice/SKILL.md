---
name: ship-slice
description: Deliver product work as the smallest end-to-end slice first (one user, one flow, one metric), then expand. Use instead of a big-bang PRD rollout.
---

# Ship slice

Perfect a small slice end to end before scaling. Do not write the whole program and phase it afterward.

If the starting brief is bloated, run `master` first.

## The sequence

Each slice is usable and checkable on its own.

1. **Base slice.** One user (or segment), one flow, one success metric. Everything needed for that path, nothing else.
2. **Fix the generator.** Issues found in the slice get fixed at the source (brief, process, copy, gating), not as one-off patches on the output.
3. **Expand.** Next segment, next flow, or next metric. Only after the base slice holds up under real checks.
4. **Cut.** After each expansion, remove steps and sections that did not change the outcome.

## Every slice brief

- **What and why:** two or three sentences, conclusion first.
- **User and job:** who, and what they must decide or feel.
- **Success check:** the observable that proves this slice works.
- **Reading guide:** order to read the artifacts; the one thing to scrutinize.
- **Deferred:** what is intentionally later, one line each.
- **Evidence:** what you checked, proven vs guessed.

Use `/bro` if the brief reads like jargon. Use `/unslop` and `/technical-writing` before it goes to stakeholders.
