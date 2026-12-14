# agent-setup

**pstack + master prompt.** Day-to-day rigor from [pstack](https://github.com/cursor/plugins/tree/main/pstack) (especially `/poteto-mode` and `/bro`). Ruthless zoom-out and cut from a distilled [master prompt](https://x.com/gabriel1/status/2130749150522114306) when vibecode or a huge PR needs simplification.

Two flavors ship in this repo:

| Flavor | For | Adds on top of pstack |
|---|---|---|
| `engineer` (default) | Code and reviewable PRs | `/master`, `pr-stack`, plan/critic, simplifier, lint hook, reviewer-style |
| `pm` | Specs, PRDs, roadmaps, process | `/master`, product `plan`, `ship-slice`, plan-critic, simplifier |

## Install

```sh
git clone https://github.com/vmahendru/agent-setup ~/src/agent-setup
~/src/agent-setup/setup.sh            # engineer
~/src/agent-setup/setup.sh pm         # product managers
```

Requires `jq`. Then install pstack (this repo does not vendor it):

```text
# Cursor
/add-plugin pstack

# Claude Code
/plugin marketplace add cursor/plugins
/plugin install pstack@cursor-plugins
```

Run `/setup-pstack` once to pick models. Engineer flavor also uses `golangci-lint`, `clang-tidy`, and `gh` when present; missing tools are skipped.

The script symlinks the chosen flavor into `~/.claude` (or `$CLAUDE_CONFIG_DIR`):

- `flavors/<flavor>/agents/*` → `~/.claude/agents/`
- `flavors/<flavor>/skills/*` → `~/.claude/skills/`
- one `@import` of that flavor's `global/CLAUDE.md` appended to `~/.claude/CLAUDE.md`
- engineer only: `PostToolUse` lint hook in `~/.claude/settings.json` (backup at `settings.json.bak`)

Safe to re-run. `./setup.sh --uninstall` or `./setup.sh --uninstall pm` removes exactly what that flavor added.

## Workflow

### Engineer

1. **Build:** `/poteto-mode` for non-trivial work.
2. **Plain English:** `/bro` when a reply got dense.
3. **Simplify hard:** `/master` when the area or PR is bloated (intent → options → cut plan with before/after numbers → prove). Then implement the approved cut with `/poteto-mode` and `pr-stack` if it still needs multiple PRs.
4. **Lint on edit.** The hook feeds Go/C++ findings back to the agent.
5. **Small diff polish:** `simplifier` agent. **Reviewer taste:** `/reviewer-style`.

### Product manager

1. **Write for humans:** `/bro`, `/unslop`, `/technical-writing`.
2. **Simplify hard:** `/master` on a messy PRD, roadmap, or process.
3. **Plan when needed:** product `plan` + `plan-critic`.
4. **Ship:** `ship-slice` — one user, one flow, one metric, then expand.

## Customize

- **Per project:** put repo-specific rules in that repo's `CLAUDE.md` or `AGENTS.md`.
- **C++ (engineer):** copy `flavors/engineer/templates/.clang-tidy` to the project root. Needs `compile_commands.json`.
- **Reviewer guides (engineer):** live in `~/.claude/reviewers/`, outside this repo.
- **Pruning:** a rule that keeps getting broken for good reasons should be reworded or deleted.

## Other harnesses

Skills follow the Agent Skills format. Flavor `global/CLAUDE.md` works as an `AGENTS.md`. Agents and the lint hook use Claude Code's formats and would need porting. pstack has its own Cursor and Claude Code installs.
