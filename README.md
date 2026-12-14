# agent-setup

pstack + a distilled [master prompt](https://x.com/gabriel1/status/2130749150522114306). Day to day you use [pstack](https://github.com/cursor/plugins/tree/main/pstack) (`/poteto-mode`, `/bro`). When a project or PR is bloated, `/master` zooms out and plans a hard cut before you add more.

Two flavors: `engineer` (default) and `pm`.

## Install

Needs [Claude Code](https://docs.anthropic.com/en/docs/claude-code) and `jq`.

**1. Clone and run setup**

```sh
git clone https://github.com/vmahendru/agent-setup ~/src/agent-setup
cd ~/src/agent-setup
./setup.sh          # engineer
# ./setup.sh pm     # product managers instead
```

Safe to re-run. Symlinks skills/agents into `~/.claude` (or `$CLAUDE_CONFIG_DIR`) and imports that flavor’s global instructions. Engineer also adds a Go/C++ lint hook if you want it later; tools it uses (`golangci-lint`, `clang-tidy`, `gh`) are optional and skipped when missing.

**2. Install pstack** (not bundled here)

In Claude Code:

```text
/plugin marketplace add cursor/plugins
/plugin install pstack@cursor-plugins
```

In Cursor: `/add-plugin pstack`

**3. Configure pstack models once**

```text
/setup-pstack
```

**4. Restart Claude Code** so agents, skills, and the import load.

### Uninstall

```sh
./setup.sh --uninstall       # engineer
./setup.sh --uninstall pm    # pm
```

Removes only what that flavor added. Uninstall the pstack plugin separately if you want it gone too.

## How to use it

1. **Normal work:** `/poteto-mode`
2. **Dense reply:** `/bro`
3. **Messy / huge / vibecoded:** `/master` first → approve the cut (or say go ahead) → implement with `/poteto-mode`

That’s the flow change. Everything else in this repo is optional support around that.

| Flavor | Extra when you need it |
|---|---|
| `engineer` | `pr-stack`, `plan` / `plan-critic`, `simplifier`, `/reviewer-style`, lint hook |
| `pm` | `ship-slice`, product `plan` / `plan-critic`, `simplifier`; use `/unslop` and `/technical-writing` from pstack for stakeholder writing |

Switch flavors anytime with `./setup.sh` or `./setup.sh pm` (clears the other flavor’s links).

More on the problems this targets: [`docs/problems.md`](docs/problems.md).
