---
name: plan
description: Write a product plan or spec a stakeholder can check without already knowing the domain cold. Use before a non-trivial product change.
---

# Plan (product)

Write a plan a cold reader can verify. Prefer evidence over lore. Do not build the full doc suite yet.

If the existing PRD or roadmap is already a mess, run `master` first.

## 1. Intent

Real goal in the user's wording. Who this is for, and what they should decide or feel.

## 2. Current state

How it works today for that user. Cite sources: docs, tickets, quotes, data, prior decisions. Mark gaps.

## 3. The change

What changes, in concrete terms. Smallest version that delivers the base outcome. Rough size (pages, steps, surfaces).

## 4. Options considered

At least three options, including a smaller one and a "do nothing / buy / defer". Why the pick wins.

## 5. Success

Observable success: metric or behavior, what "working" looks like, what would falsify the plan.

## 6. Risks and deferred

What could go wrong, who is affected, what is explicitly out of scope.

## 7. Open questions

Numbered batch. Only real forks in the road.

Keep it short enough to read in five minutes. Then run the `plan-critic` agent and include its findings, or "no findings".
