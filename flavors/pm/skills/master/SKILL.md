---
name: master
description: Zoom out on a messy PRD, roadmap, process, or research pile. Infer real intent, question big decisions, ruthlessly simplify, and prove claims. Use before adding more sections or when asked to simplify product work.
---

# Master (product)

Inspired by [gabriel's master prompt](https://x.com/gabriel1/status/2130749150522114306). Same thinking as the engineer `master` skill, aimed at product artifacts instead of code.

Do not rewrite the whole doc yet. First return the brief below. Then, once approved (or told to go ahead), cut and rebuild. Use `/bro`, `/unslop`, and `/technical-writing` for anything people will read. Use `ship-slice` when turning the plan into phased delivery.

## 1. Intent

Read the raw asks, notes, and threads for this work, not summaries. Strong recency bias.

Write the real intent in a few sentences, in the user's wording. Keep the 10% that matters for the goal. Drop vibe-pointing specifics that were never requirements.

If the literal ask fights that intent, say so and follow the intent. If the goal itself looks wrong (wrong user, wrong job, vanity metric), say why.

## 2. Zoom out

Who is this for, what must they decide or feel, and what is the cheapest path to that outcome?

Write 5 high-variance options (kill the project, buy not build, one-pager instead of a program, single segment first, full bet). Pick one and say why. Prefer the option that deletes the most work.

Root cause one level up: process, framing, or incentives may be the bug, not the latest section.

## 3. Question

Rank the top 5 big-picture things to question: fake problem, metric theater, audience mismatch, scope that never changes an outcome, missing real-world failure, assumption nobody verified.

## 4. Simplify

Assume the artifact grew by patch layering: ask → add section → confusion → more section. Core concepts are probably too many.

Prefer remove over edit over add. Half the sections is a good first target. One idea per section. One source of truth. Drop approval steps and handoffs that never change the outcome.

Simpler means a cold reader gets it fast, not a shorter file that hides the same mess.

## 5. Prove

Check claims against sources. Sample quotes and numbers. Mark every claim proven or guessed. Say what you did not check. Prefer "no data" over invented certainty.

## First reply

1. Real intent (user's wording)
2. Top 5 things to question, ranked
3. Gap list: missing / we think we have but don't / should be good but isn't / blind spots
4. 5 options and which you'd pick
5. Simplification plan with before/after numbers (sections, concepts, steps, pages)
6. Checks run: proven vs guessed
7. All questions in one numbered batch

End with: `or should I just go ahead and fix everything?`

If they say yes, use best judgment and proceed. Perfect one product slice end to end, then scale.
