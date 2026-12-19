"""Copy Claude Code's global settings into this repo with the grid's machine-local hooks stripped.

Usage: python strip_claude_hooks.py <live settings.json> <repo claude/settings.json>

The grid's hooks are stripped on the way in (O-1255, O-1563). Each command names THIS machine's
interpreter and checkout, so committing one ships a path to every other machine -- which is how
`wsl.exe bash -c "~/miniforge3/..."` once ended up in this repo, unrunnable on a Windows-native
machine and silent when it failed. 3_deploy.ps1 writes the registrations on each machine instead,
through TDBI/tools/setup_machine.py. Every event is swept, not just Stop.

Moved here from the retired 1_save.sh heredoc when dotfiles became one Windows tree (O-1605).
"""
import json
import sys

MACHINE_LOCAL = ("raw-sync.py", "l0-sync.py", "terminate-queue-notice.py")


def strip(settings):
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
    # additionalDirectories are absolute paths on the machine that granted them, and the session
    # scratchpads among them are dead the moment that session ends. ENIAC's eleven reached the
    # committed file and loaded on ANGLACHEL as paths that do not exist there (O-1605).
    permissions = settings.get("permissions")
    if isinstance(permissions, dict):
        permissions.pop("additionalDirectories", None)
    return settings


if __name__ == "__main__":
    src, dest = sys.argv[1], sys.argv[2]
    with open(src, encoding="utf-8") as f:
        settings = json.load(f)
    with open(dest, "w", encoding="utf-8", newline="\n") as f:
        json.dump(strip(settings), f, indent=2, ensure_ascii=False)
        f.write("\n")
