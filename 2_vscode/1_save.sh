#!/usr/bin/env bash
# save.sh — Snapshot current VS Code and Claude Code state into this repo
#
# Usage:
#   ./save.sh
#
# Run from the vscode/ directory of this repo whenever you want to commit
# your current VS Code settings and extension list to git.
#
# Files written:
#   global/settings.json        — live VS Code settings (Windows side preferred)
#   global/keybindings.json     — live keybindings (Windows side preferred)
#   global/extensions.snapshot  — everything currently installed (auto-generated, do not edit)
#   claude/settings.json        — Claude Code global settings (~/.claude/settings.json)
#
# Note: global/extensions.txt is your curated intentional list and is NOT
# overwritten by this script. Edit it manually when you want to add or remove
# an extension from your standard deploy.

set -e  # Exit immediately if any command fails

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GLOBAL_DIR="$REPO_DIR/global"
CLAUDE_DIR="$REPO_DIR/claude"

# Load config.env to get Windows username
DOTFILES_ROOT="$(cd "$REPO_DIR/.." && pwd)"
if [[ -f "$DOTFILES_ROOT/config.env" ]]; then
    source "$DOTFILES_ROOT/config.env"
fi

# VS Code settings paths — prefer Windows side (where UI writes), fall back to WSL
WINDOWS_SETTINGS_DIR="/mnt/c/Users/${DOTFILES_WINDOWS_USERNAME}/AppData/Roaming/Code/User"
WSL_SETTINGS_DIR="$HOME/.vscode-server/data/Machine"

if [[ -d "$WINDOWS_SETTINGS_DIR" ]]; then
    VSCODE_SETTINGS_DIR="$WINDOWS_SETTINGS_DIR"
    echo "      Using Windows-side settings (authoritative for UI changes)."
else
    VSCODE_SETTINGS_DIR="$WSL_SETTINGS_DIR"
    echo "      Windows path not found, falling back to WSL-side settings."
fi

echo '=== VS Code Save ==='

# ── 1. Settings and keybindings ───────────────────────────────────────────────
echo ''
echo '[1/3] Saving settings and keybindings...'

mkdir -p "$GLOBAL_DIR"
cp "$VSCODE_SETTINGS_DIR/settings.json"    "$GLOBAL_DIR/settings.json"
cp "$VSCODE_SETTINGS_DIR/keybindings.json" "$GLOBAL_DIR/keybindings.json"

echo '      Saved settings.json and keybindings.json.'

# ── 2. Extension snapshot ─────────────────────────────────────────────────────
echo ''
echo '[2/3] Saving extension snapshot...'

# Write live extension list to snapshot file — NOT extensions.txt
# extensions.txt is the curated intentional list and is managed manually
# Use powershell.exe to invoke Windows-side code CLI -- WSL's code command
# only sees WSL server extensions and misses Windows-installed extensions
powershell.exe -Command "code --list-extensions" | tr -d '\r' | sort > "$GLOBAL_DIR/extensions.snapshot"

echo '      Saved extensions.snapshot.'
echo ''
echo '--- Currently installed extensions ---'
cat "$GLOBAL_DIR/extensions.snapshot"
echo '--------------------------------------'
echo ''
echo '      Tip: compare snapshot to curated list to see drift:'
echo '      diff global/extensions.txt global/extensions.snapshot'

# ── 3. Claude Code global settings ───────────────────────────────────────────
echo ''
echo '[3/3] Saving Claude Code global settings...'

# Claude Code GUI runs on Windows; settings.json lives in the Windows user home.
# Prefer Windows path (authoritative), fall back to WSL home.
WIN_USER="${DOTFILES_WINDOWS_USERNAME:-$(echo "$DOTFILES_ROOT" | cut -d/ -f5)}"
WIN_CLAUDE_SETTINGS="/mnt/c/Users/$WIN_USER/.claude/settings.json"
if [[ -f "$WIN_CLAUDE_SETTINGS" ]]; then
    CLAUDE_SETTINGS="$WIN_CLAUDE_SETTINGS"
else
    CLAUDE_SETTINGS="$HOME/.claude/settings.json"
fi

if [[ -f "$CLAUDE_SETTINGS" ]]; then
    mkdir -p "$CLAUDE_DIR"
    # The grid's hooks are stripped on the way in (O-1255, O-1563). Each command names THIS
    # machine's interpreter and checkout, so committing one ships a path to every other machine --
    # which is how `wsl.exe bash -c "~/miniforge3/..."` ended up in this repo, unrunnable on a
    # Windows-native machine and silent when it failed. 3_deploy.sh writes the registrations on
    # each machine instead, via TDBI/tools/register_hook.py. Every event is swept, not just Stop.
    python3 - "$CLAUDE_SETTINGS" "$CLAUDE_DIR/settings.json" <<'STRIP'
import json, sys
MACHINE_LOCAL = ("raw-sync.py", "l0-sync.py", "terminate-queue-notice.py")
src, dest = sys.argv[1], sys.argv[2]
with open(src, encoding="utf-8") as f:
    settings = json.load(f)
hooks = settings.get("hooks") or {}
for event in list(hooks):
    kept = []
    for group in hooks.get(event) or []:
        if not isinstance(group, dict):
            continue
        remaining = [h for h in group.get("hooks", [])
                     if not (isinstance(h, dict)
                             and any(m in str(h.get("command", "")) for m in MACHINE_LOCAL))]
        if remaining:
            kept.append({**group, "hooks": remaining})
    if kept:
        hooks[event] = kept
    else:
        hooks.pop(event, None)
if hooks:
    settings["hooks"] = hooks
else:
    settings.pop("hooks", None)
with open(dest, "w", encoding="utf-8") as f:
    json.dump(settings, f, indent=2)
    f.write("\n")
STRIP
    echo "      Saved $CLAUDE_SETTINGS (the grid's hooks stripped -- they are machine-local)."
else
    echo '      settings.json not found (checked Windows and WSL home) -- skipping.'
fi

# ── Suggest next steps ────────────────────────────────────────────────────────
echo ''
echo '=== Save complete. Review and commit your changes: ==='
echo ''
echo '    git status'
echo '    git add -A'
echo '    git commit -m "chore: snapshot vscode env $(date +%Y-%m-%d)"'
echo '    git push'
