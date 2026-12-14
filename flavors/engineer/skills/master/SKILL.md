---
name: master
description: Zoom out on a messy or vibecoded project or oversized PR. Infer real intent, question big decisions, ruthlessly simplify, and prove the cut. Use before adding more layers, before a rewrite, or when asked to simplify.
---

# Master

Inspired by [gabriel's master prompt](https://x.com/gabriel1/status/2130749150522114306). Distilled for this repo. Not a checklist. Pointers for how to think.

Do not write the big rewrite yet. First return the brief below. Then, once approved (or told to go ahead), implement with `/poteto-mode` and keep `/bro` available for plain restatement.

## 1. Intent

Read the raw asks and transcripts for this work, not summaries. Strong recency bias: newer clear asks beat older ones unless the new one is a one-off.

Write the real intent in a few sentences, in the user's wording. That is the north star. About 90% of what was said is noise for the goal. Keep the 10% that matters.

If the literal ask fights that intent, say so and follow the intent. If the goal itself looks wrong, say why.

## 2. Zoom out

Think from first principles for this kind of problem. Look for the cheaper design that makes most of the work disappear: reuse what exists, one model call, one slice perfected then scaled, AI-speed estimates.

Write 5 high-variance options, from boring-safe to aggressive. Pick one and say why. Often the best option deletes most of the plan.

Find root cause one level up. Do not patch the symptom if the structure or the instructions are the problem.

## 3. Question

Rank the top 5 big-picture things the user should question: wrong premise, fake problem, abstraction that does not earn its place, metric that does not mean what we think, missing real-world failure mode.

## 4. Simplify

Assume vibecode layering until checked: ask → add → break → patch → repeat, never zoom out. Core objects and flows are probably too complex.

Prefer remove over edit over add. One source of truth. Aim to cut size by about 2–4× while keeping required behavior. Simpler means easier to follow, not complexity moved into more files.

Concrete deletion targets: unused caches/retries/queues, duplicate paths for the same idea, flags nobody changes, speculative frameworks, state copied in many places, special cases for one example.

## 5. Prove

Run obvious checks first (totals that must be 100% or 0%). Sample real outputs. Mark every claim proven or guessed, with confidence. Say what you did not check.

## First reply

Return only this, short enough to scan:

1. Real intent (user's wording)
2. Top 5 things to question, ranked
3. Gap list: missing / we think we have but don't / should be good but isn't / blind spots
4. 5 options and which you'd pick
5. Simplification plan with before/after numbers (lines, files, concepts)
6. Obvious checks run: proven vs guessed
7. All questions in one numbered batch

End with: `or should I just go ahead and fix everything?`

If they say yes, use best judgment on open questions and proceed. Perfect one small slice end to end, then scale. Build and verify with `/poteto-mode`.
