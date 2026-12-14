#!/usr/bin/env bash
# shellcheck disable=SC2016  # $c in jq filters is a jq variable, not a shell one
# Install or remove a flavor into your user-level Claude Code config.
#   ./setup.sh                 install engineer (default)
#   ./setup.sh engineer        install engineer
#   ./setup.sh pm              install pm
#   ./setup.sh --uninstall     remove engineer
#   ./setup.sh --uninstall pm  remove pm
#
# Agents and skills are symlinked, so `git pull` updates them.
# pstack is separate: install the pstack plugin after this script.
set -euo pipefail

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
claude_dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
settings="$claude_dir/settings.json"
memory="$claude_dir/CLAUDE.md"

command -v jq >/dev/null || { echo "setup needs jq" >&2; exit 1; }

usage() {
  echo "usage: $0 [engineer|pm] | --uninstall [engineer|pm]" >&2
  exit 1
}

# Symlink src to dest. An existing real file at dest is kept as dest.bak.
link() {
  local src="$1" dest="$2"
  if [[ -e "$dest" && ! -L "$dest" ]]; then
    mv "$dest" "$dest.bak"
    echo "  backed up existing $dest to $dest.bak"
  fi
  ln -sfn "$src" "$dest"
  echo "  linked $dest"
}

# Remove dest only if it is a symlink into this repo.
unlink_ours() {
  local dest="$1"
  if [[ -L "$dest" && "$(readlink "$dest")" == "$repo"/* ]]; then
    rm "$dest"
    echo "  removed $dest"
  fi
}

# Rewrite settings.json through a jq filter, keeping a backup.
edit_settings() {
  [[ -f "$settings" ]] || echo '{}' >"$settings"
  cp "$settings" "$settings.bak"
  jq "$@" "$settings.bak" >"$settings"
}

print_pstack_hint() {
  cat <<'EOF'

Next: install pstack (not bundled here).

  Cursor:       /add-plugin pstack
  Claude Code:  /plugin marketplace add cursor/plugins
                /plugin install pstack@cursor-plugins

Then run /setup-pstack once. Day to day: /poteto-mode. Plain English: /bro.
When things are bloated: /master
EOF
}

install_flavor() {
  local flavor="$1"
  local flavor_dir="$repo/flavors/$flavor"
  local import_line="@$flavor_dir/global/CLAUDE.md"
  local hook_cmd="$flavor_dir/hooks/lint-changed.sh"

  [[ -d "$flavor_dir" ]] || { echo "unknown flavor: $flavor" >&2; exit 1; }

  mkdir -p "$claude_dir/agents" "$claude_dir/skills"

  echo "Flavor: $flavor"

  # Drop symlinks from other flavors in this repo so switches don't leave orphans
  # (e.g. engineer-only pr-stack after installing pm).
  echo "Clearing other flavor links:"
  local cleared=0
  local dest target
  for dest in "$claude_dir"/agents/* "$claude_dir"/skills/*; do
    [[ -e "$dest" || -L "$dest" ]] || continue
    [[ -L "$dest" ]] || continue
    target=$(readlink "$dest")
    case "$target" in
      "$repo"/flavors/"$flavor"/*) ;;
      "$repo"/flavors/*)
        rm "$dest"
        echo "  removed $dest"
        cleared=1
        ;;
    esac
  done
  [[ "$cleared" -eq 1 ]] || echo "  (none)"

  echo "Agents:"
  if compgen -G "$flavor_dir/agents/*.md" >/dev/null; then
    for f in "$flavor_dir"/agents/*.md; do link "$f" "$claude_dir/agents/$(basename "$f")"; done
  else
    echo "  (none)"
  fi

  echo "Skills:"
  if compgen -G "$flavor_dir/skills/*/" >/dev/null; then
    for d in "$flavor_dir"/skills/*/; do link "${d%/}" "$claude_dir/skills/$(basename "$d")"; done
  else
    echo "  (none)"
  fi

  echo "Global instructions:"
  touch "$memory"
  # Drop a stale import from the other flavor in this repo, if present.
  local other
  for other in engineer pm; do
    [[ "$other" == "$flavor" ]] && continue
    local other_line="@$repo/flavors/$other/global/CLAUDE.md"
    if grep -qxF "$other_line" "$memory"; then
      grep -vxF "$other_line" "$memory" >"$memory.tmp" || true
      mv "$memory.tmp" "$memory"
      echo "  removed $other import from $memory"
    fi
  done
  # Also drop the pre-flavor import path if someone still has it.
  local legacy_line="@$repo/global/CLAUDE.md"
  if grep -qxF "$legacy_line" "$memory"; then
    grep -vxF "$legacy_line" "$memory" >"$memory.tmp" || true
    mv "$memory.tmp" "$memory"
    echo "  removed legacy import from $memory"
  fi
  if grep -qxF "$import_line" "$memory"; then
    echo "  already imported in $memory"
  else
    printf '\n%s\n' "$import_line" >>"$memory"
    echo "  added import to $memory"
  fi

  echo "Lint hook:"
  local engineer_hook="$repo/flavors/engineer/hooks/lint-changed.sh"
  local legacy_hook="$repo/hooks/lint-changed.sh"
  if [[ "$flavor" == "engineer" && -f "$hook_cmd" ]]; then
    chmod +x "$hook_cmd"
    if [[ -f "$settings" ]] && jq -e --arg c "$hook_cmd" \
        '[.hooks.PostToolUse[]?.hooks[]?.command] | index($c)' "$settings" >/dev/null; then
      echo "  already in $settings"
    else
      if [[ -f "$settings" ]] && jq -e --arg c "$legacy_hook" \
          '[.hooks.PostToolUse[]?.hooks[]?.command] | index($c)' "$settings" >/dev/null; then
        edit_settings --arg c "$legacy_hook" '
          if .hooks.PostToolUse then
            .hooks.PostToolUse |= map(select([.hooks[]?.command] | index($c) | not))
          else . end'
        echo "  removed legacy hook path"
      fi
      edit_settings --arg c "$hook_cmd" '.hooks.PostToolUse += [{
        matcher: "Edit|Write|MultiEdit",
        hooks: [{type: "command", command: $c, timeout: 60}]
      }]'
      echo "  added PostToolUse hook to $settings"
    fi
    for tool in golangci-lint clang-tidy gh; do
      command -v "$tool" >/dev/null || echo "Note: $tool not found. Parts that use it are skipped until it is installed."
    done
  else
    # Switching away from engineer should drop its hook.
    if [[ -f "$settings" ]]; then
      for c in "$engineer_hook" "$legacy_hook"; do
        if jq -e --arg c "$c" \
            '[.hooks.PostToolUse[]?.hooks[]?.command] | index($c)' "$settings" >/dev/null; then
          edit_settings --arg c "$c" '
            if .hooks.PostToolUse then
              .hooks.PostToolUse |= map(select([.hooks[]?.command] | index($c) | not))
            else . end'
          echo "  removed $c"
        fi
      done
    fi
    echo "  skipped ($flavor)"
  fi

  echo "Done. Restart Claude Code to pick up the changes."
  print_pstack_hint
}

uninstall_flavor() {
  local flavor="$1"
  local flavor_dir="$repo/flavors/$flavor"
  local import_line="@$flavor_dir/global/CLAUDE.md"
  local hook_cmd="$flavor_dir/hooks/lint-changed.sh"

  [[ -d "$flavor_dir" ]] || { echo "unknown flavor: $flavor" >&2; exit 1; }

  echo "Removing $flavor:"
  if compgen -G "$flavor_dir/agents/*.md" >/dev/null; then
    for f in "$flavor_dir"/agents/*.md; do unlink_ours "$claude_dir/agents/$(basename "$f")"; done
  fi
  if compgen -G "$flavor_dir/skills/*/" >/dev/null; then
    for d in "$flavor_dir"/skills/*/; do unlink_ours "$claude_dir/skills/$(basename "$d")"; done
  fi

  if [[ -f "$memory" ]] && grep -qxF "$import_line" "$memory"; then
    grep -vxF "$import_line" "$memory" >"$memory.tmp" || true
    mv "$memory.tmp" "$memory"
    echo "  removed import from $memory"
  fi

  if [[ "$flavor" == "engineer" && -f "$settings" ]]; then
    edit_settings --arg c "$hook_cmd" '
      if .hooks.PostToolUse then
        .hooks.PostToolUse |= map(select([.hooks[]?.command] | index($c) | not))
      else . end'
    echo "  removed hook from $settings"
  fi
  echo "Done."
}

flavor="engineer"
mode="install"

case "${1:-}" in
  "") ;;
  engineer|pm) flavor="$1" ;;
  --uninstall)
    mode="uninstall"
    case "${2:-}" in
      "") flavor="engineer" ;;
      engineer|pm) flavor="$2" ;;
      *) usage ;;
    esac
    ;;
  *) usage ;;
esac

case "$mode" in
  install) install_flavor "$flavor" ;;
  uninstall) uninstall_flavor "$flavor" ;;
esac
