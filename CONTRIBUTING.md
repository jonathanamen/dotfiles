# Contributing

Standards, conventions, and decisions for this repo. Follow these when adding or modifying anything. When in doubt, default to best practice and most common convention for the language or tool in use.

---

## Table of contents

1. [General principles](#1-general-principles)
2. [Module structure](#2-module-structure)
3. [Bootstrap order](#3-bootstrap-order)
4. [File and folder naming](#4-file-and-folder-naming)
5. [PowerShell standards](#5-powershell-standards)
6. [Git standards](#6-git-standards)
7. [Decision log](#7-decision-log)

---

## 1. General principles

- **Best practice first** — always use the most widely accepted approach for the language or tool. Personal preference comes second. If you are unsure what best practice is, research it before deciding.
- **Document decisions** — if you make a non-obvious choice, add it to the Decision log at the bottom of this file with a reason.
- **Readable over clever** — code should be easy to understand for someone reading it for the first time. Prioritize clarity.
- **Modular and self-contained** — each module must be able to run independently without depending on other modules.
- **Standardization is the path to perfection** — every module must follow the same formula. No exceptions.
- **Always take the high road when the cost is low** — if a better solution exists and the effort to implement it is small, use it. Do not leave known improvements on the table.

---

## 2. Module structure

Every environment module follows this structure. A module with nothing to snapshot has no
`1_save.ps1`; every other script is always present, even as a stub.

    N_modulename/
    ├── 0_setup.ps1      <- prerequisites only, checks and changes nothing
    ├── 1_save.ps1       <- snapshot current state to repo
    ├── 2_wipe.ps1       <- clean uninstall
    ├── 3_deploy.ps1     <- full install from repo
    └── 4_test.ps1       <- validate current state, report pass/fail

### Script responsibilities

| Script | Purpose | Destructive? |
|---|---|---|
| 0_setup.ps1 | Prerequisites, checked | No |
| 1_save.ps1 | Snapshot current state to repo | No |
| 2_wipe.ps1 | Clean uninstall; accepts `-Force` | Yes |
| 3_deploy.ps1 | Full install from repo | Yes |
| 4_test.ps1 | Validate state, report pass/fail | Never |

### Rules

- Each script must be independently runnable
- Nothing here needs administrator rights, and a deploy refuses an elevated shell
- `4_test.ps1` must be non-destructive: validates state only, never changes anything
- A `0` prefix is reserved for setup only, never for regular process steps
- Data a module reads (package lists, settings, config) lives in the module folder beside its scripts

### Adding a new module

1. Determine the correct position in the bootstrap order
2. Create the folder with the correct numeric prefix
3. Create the scripts, even if some are stubs initially
4. Add the module to `$Modules` in `bootstrap.ps1`
5. Document the module in `README.md` under Modules
6. Add any non-obvious decisions to the Decision log in this file

---

## 3. Bootstrap order

| Order | Module | Reason |
|---|---|---|
| 1 | 1_conda/ | Python runtime: the grid and VS Code's Python extensions run on it |
| 2 | 2_vscode/ | Editor and Claude Code settings, then TDBI's setup_machine.py, which needs the python above |
| 3 | 3_shell/ | Shell profiles; reference the tools installed above |
| 4 | 4_node/ | Node.js for the tcg engine, tools and bench; no dependents here |
| 5 | 5_annex/ | Config only, not in the bootstrap until it has scripts |
| 6 | 6_azure_cli/ | Az PowerShell module |
| 7 | 7_pac_cli/ | Power Platform CLI |

### Running a single module

    cd 1_conda;  .\2_wipe.ps1; .\3_deploy.ps1; .\4_test.ps1
    cd 4_node;   .\2_wipe.ps1; .\3_deploy.ps1; .\4_test.ps1

---

## 4. File and folder naming

### Numbered prefixes

Any file or folder that is part of a process is numbered so files display and run in order:

    1_save.ps1
    2_wipe.ps1
    3_deploy.ps1
    4_test.ps1

The `0_` prefix is reserved for setup and prerequisites only.

### Naming conventions by type

| Type | Convention | Example |
|---|---|---|
| Module folders | numeric prefix + underscore + name | 1_conda/, 2_vscode/ |
| Process scripts | numeric prefix + underscore + name | 1_save.ps1, 3_deploy.ps1 |
| Project folders | padded project number + name | p008-arcane-predictive/ |
| Non-process files | lowercase with hyphens | global/, base-packages.txt |
| Standard repo files | uppercase by convention | README.md, CONTRIBUTING.md |
| Script variables | PascalCase | $RepoDir, $DotfilesRoot |

### Project numbering

Project folders use zero-padded 3-digit numbers supporting up to 999 projects:

    p008-arcane-predictive/    <- correct
    p8-arcane-predictive/      <- incorrect

---

## 5. PowerShell standards

Scripts target Windows PowerShell 5.1, which every Windows machine has; nothing may require 7.

- `$ErrorActionPreference = 'Stop'` at the top of every script that changes anything; `'Continue'`
  in a `4_test.ps1`, which reports every failure rather than stopping at the first
- Single quotes for static text, double quotes only where a variable expands
- Every non-obvious line carries a comment saying why
- Never write a file another tool reads with `Set-Content` or `Out-File` defaults: 5.1 writes ANSI,
  or a BOM with `-Encoding utf8`. Use .NET with `UTF8Encoding($false)`, or Python
- The native-command rules are in the Decision log under PowerShell

---

## 6. Git standards

### Commit messages

Use Conventional Commits format:

    type: short description

| Type | When to use |
|---|---|
| feat | A new feature or capability |
| fix | A bug fix |
| docs | Documentation changes only |
| chore | Maintenance, config changes, housekeeping |
| refactor | Code restructure with no behavior change |

### Commit often

Commit every logical unit of work independently. Small frequent commits are preferred over large infrequent ones. Do not bundle unrelated changes.

### Branch strategy

For a personal repo, committing directly to main is fine. If collaborating, use feature branches:

    git checkout -b feat/conda-module
    git push origin feat/conda-module
    # open pull request

---

## 7. Decision log

Decisions are grouped by category. Add new decisions to the relevant category.

### Architecture

| Decision | Reason |
|---|---|
| One repo for all dotfiles | Single clone gets everything; tools are modular within the repo |
| One Windows tree, no WSL (O-1605, 2026-12-19) | ANGLACHEL moved its grid onto native Windows and PowerShell, and keeping a bash tree no machine deploys would be a second set of scripts to keep true. The `user/` tree moved up to the root and the bash tree went to git history. The rows below about `user/`, the two trees and WSL record how it got here and are superseded by this one. |
| Claude Code settings are saved and deployed by `2_vscode`, hooks stripped by `strip_claude_hooks.py` | The strip used to be a heredoc inside `1_save.sh`; it became a file beside the module so the PowerShell save can run it on the native interpreter. |
| Node lives on the user PATH, unlike everything the profile carries | The tcg tests call a bare `npm` from processes that load no profile (an assistant's shell, the close's gate tests). |
| A `user/` tree, not a second repo | A fork means every module fix is made twice and the two drift. One repo keeps a single history and a single set of standards. |
| Named `user/`, not `win/` | The tree was called `win/` first, for the platform. The property that actually defines it is **privilege**: it installs entirely into the user profile and needs no administrator. It happens to be Windows-only because the machine that forced it has no WSL, but a future no-admin Linux target would belong here too and would make a platform name a lie. |
| A platform tree, not a flag on the existing scripts | The root modules are bash targeting a Linux userland — `1_conda` fetches the Linux Miniforge behind `sudo apt`, `3_shell` writes `~/.bashrc`, `4_node` runs `sudo apt install`. That is a different operating system, not an option a switch can turn off. A flag would have meant a conditional in every script and two untested paths through each. |
| `user/` holds scripts only, never config data | `config.env`, `base-packages.txt` and `2_vscode/global/` are read from the root tree. A Windows copy of a settings file is a second source of truth that silently drifts from the first. |
| Every `user/2_wipe.ps1` accepts `-Force`, even the ones that never prompt | `bootstrap.ps1` then calls all of them identically instead of keeping a list of which ones happen to ask a question. |
| `user/0_personalize.ps1` prompts; the bash one reads a hand-edited file | The bash script runs on a machine that already has WSL and an editor. The Windows one runs on a bare machine where "open config.env and fill it in" is a worse first instruction than four questions. Both write the same `config.env`. |
| The AI extension list is closed, not free text | A mistyped extension id installs nothing and reports nothing — `code --install-extension` treats an unknown id as a no-op. A closed list turns that silent failure into a validation error. |
| `0_personalize` writes TDBI's `machine.local.json`, but only if TDBI is there | dotfiles is normally deployed before the repos are cloned, so a missing TDBI is the ordinary case on a fresh machine rather than a failure. It prints the file and where it goes instead, so either clone order works. |
| `backup_remote` defaults to false and the prompt steers to no | It decides whether TDBI's evidence gate blocks or warns. Answering yes without a real remote creates a gate nothing can clear. |
| Each module has all 5 scripts | Standardization ensures every module is fully manageable independently. |
| conda before vscode in bootstrap order | Python must exist before VS Code extensions can function. |
| Modules must be independently runnable | Allows surgical wipe or redeploy of a single module without a full bootstrap. |
| bootstrap wipes before deploying | Guarantees a clean state every run, so updates are always applied. |
| The slot numbers do not pair across the two trees | `4_node` and `5_annex` at the root have no `user/` counterpart, and `user/4_azure_cli` and `user/5_pac_cli` have no root counterpart. The number orders a tree's own bootstrap; it is not a cross-tree identity, and reading it as one is the mistake the scheme invites. |

### PowerShell

| Decision | Reason |
|---|---|
| Never redirect a native command's stderr (`2>$null`, `2>&1`) in PowerShell 5.1 | 5.1 wraps every stderr line from a native exe in a `NativeCommandError` and sets `$?` to false **even when the exit code is 0**. Under `$ErrorActionPreference = 'Stop'` that is terminating. Found on first contact with a real machine: `code.cmd` is a node wrapper, node printed a `url.parse()` deprecation warning, the extension installed successfully, and the whole bootstrap aborted anyway. |
| Judge a native command by `$LASTEXITCODE`, never by `$?` or by whether it wrote to stderr | Plenty of working tools write warnings to stderr. The exit code is the only thing that states success or failure. |
| Drop `$ErrorActionPreference` to `Continue` around native calls, then restore it | Keeps `Stop` for the PowerShell logic, where an unhandled error genuinely should abort, without letting a third-party tool's chattiness decide whether the deploy finishes. |
| A failed extension install warns and continues | One unavailable extension is not a reason to leave a machine half configured. `4_test.ps1` is what decides whether the result is acceptable. |
| The AI extension is reported by `4_test.ps1`, never failed | VS Code ships Copilot as a **built-in**, and built-in extensions do not appear in `code --list-extensions` at all. Absence from that list is therefore not evidence of absence from the editor — the test failed a machine that had Copilot working the whole time. A check that cannot distinguish "missing" from "invisible" must not fail a deploy. |
| Installing a built-in extension fails, and that is not a bug | `GitHub.copilot` pulls `GitHub.copilot-chat`; the bundled built-in is newer than the version that dependency resolves to, so the CLI refuses to downgrade and exits 1. On a current VS Code the right value is `none` — the editor already provides it. |

### Naming and structure

| Decision | Reason |
|---|---|
| Numbered file and folder prefixes | Files display and run in logical order; process is self-documenting |
| 0_ prefix reserved for setup only | Clear separation between prerequisites and regular process steps |
| Padded project numbering (p008 not p8) | Consistent sort order up to 999 projects |

### Bash

| Decision | Reason |
|---|---|
| Single quotes for static echo statements | Avoids backslash escaping; easier to read and maintain |
| WSL over Git Bash (superseded, O-1605) | WSL was a real Linux environment; the grid now runs on native Windows and PowerShell |
| git status over git diff in save script suggestions | git diff only shows changes to tracked files; new files on first run only appear in git status |

### Conda

| Decision | Reason |
|---|---|
| Miniforge over Miniconda | Miniforge ships with conda-forge pre-configured; Miniconda hard-codes Anaconda defaults that are difficult to remove |
| conda-forge as default channel | No vendor TOS or commercial licensing restrictions, larger package selection, faster updates, industry standard |
| Named environments per project over base environment | Clean dependency separation, industry standard, prevents package conflicts across projects |

### Shell

| Decision | Reason |
|---|---|
| Keep only 1 local .bashrc backup | Git holds full history; local backup is only a safety net for the current run. Older backups are redundant. |
| Backup rotation in 0_setup.sh and 2_wipe.sh only | These are the only scripts that modify ~/.bashrc directly; save scripts write to the repo not the live file |

### VS Code extensions

| Decision | Reason |
|---|---|
| Separate extensions.txt and extensions.snapshot | extensions.txt is the curated intentional list; extensions.snapshot records live reality |
| Separate extensions.txt and extensions.md | extensions.txt stays machine-readable for deploy; extensions.md is human-readable reference with docs links |
| Prefer an extension that bundles its tool over one that shells out to PATH (principle retained, both extensions since removed) | `matangover.mypy` needs `dmypy` in the environment and `base-packages.txt` never listed mypy, so it failed on any machine where mypy had not arrived some other way. `ms-python.mypy-type-checker` bundles its own. This is the same defect class as flask being imported by the harness and installed by nothing: a declared tool with an undeclared dependency, invisible wherever the dependency happened to already exist. A bundled extension cannot drift from its dependency, and it adds nothing to a client laptop's install footprint. |

| Curate the extension list for reading code, not writing it | Citizen 000 does not author code by hand, so an extension whose value lands only while a human types installs a cost with no reader on the other end. The surviving list serves three uses that are real: reading code someone else wrote, running Python scripts, and converting markdown to PDF. Recorded because the removed extensions are individually defensible and will look like oversights to anyone who does not know the premise. |
| Extension packs are not installed | `donjayamanne.python-extension-pack` bundles further extensions nobody chose individually, and uninstalling it CASCADES: removing the pack also removed `ms-python.python`, `debugpy`, `vscode-pylance` and `vscode-python-envs`, all of which are keepers. A pack owns extensions you selected for your own reasons, which is the whole objection. |
| The AI assistant extension is never listed in extensions.txt | Which assistant a machine gets is a per-machine decision held in gitignored `config.env` as `DOTFILES_AI_EXTENSION`, because a client machine with no local administrator may not be permitted all of them. Putting it in the shared curated list would deploy one machine's answer to every machine. |
| An unused theme is removed like any other unused extension | Both `akamud.vscode-theme-onedark` and `pkief.material-icon-theme` were installed while `settings.json` selected `Default High Contrast` and set no `workbench.iconTheme` at all. What is on screen is decided by the settings, not by what is installed, so the settings are the evidence. |

### Shell aliases

| Decision | Reason |
|---|---|
| No company repo ever gets a bash alias | An alias in `3_shell/config/.bash_aliases` is committed code, so aliasing a client would publish a confidential workspace name to every machine this repo deploys to and to anyone it is later forked for. Company workspaces are located through TDBI's gitignored local registry instead. |
| Aliases are only for repos that exist on every machine the file deploys to | An alias to a checkout that is not there resolves to a `cd` into nothing, which reads as a broken environment rather than a stale list. |

### Python packages

| Decision | Reason |
|---|---|
| Base-env packages live in 1_conda/base-packages.txt, not in TDBI | The TDBI grid runs on the miniforge **base** python, so its dependencies are machine state, and machine state is dotfiles' job. A requirements.txt inside TDBI would be a second source of truth that a fresh machine never runs. |
| 4_test.ps1 imports them rather than checking pip list | An installed-but-broken package passes a `pip list` check and fails at the first search. The import is the only test that means anything. |
| TDBI_EMBED_THREADS=4 and OMP_NUM_THREADS=4 exported in .bashrc | ONNX defaults to one thread per core. On ENIAC (32 cores) an embedding pass spawned enough threads to take WSL down mid-index, live. An embedding pass is a background convenience, not a workload, and it must never be able to kill the machine it runs on. |
| ...but the .bashrc export is NOT the real cap | `.bashrc` returns early for non-interactive shells, and the grid runs every citizen through `wsl.exe bash -c` -- which is non-interactive. So the export never reaches librarian. The binding cap is the default in TDBI's `lib/retrieval.py`; the export only covers interactive terminals. Worth knowing before trusting an env var to constrain anything the grid runs. |

### git-annex

| Decision | Reason |
|---|---|
| Dotfiles installs git-annex but wires no remote | A backup remote is a property of a corpus on a machine, not of the machine: ENIAC uses a local folder, the client laptop uses the client's OneDrive. The grid (linter connect-intake) wires it and can re-point it with `git annex enableremote`. Dotfiles installs the tool; the grid decides where the bytes go. |
| annex.largefiles is never set globally | A git config value for annex.largefiles **overrides** a repo's own .gitattributes. Verified live on 2026-07-12: a global `annex.largefiles=nothing` silently un-annexed the TDBI intake L0 tier and sent raw artifacts into the git object store even though .gitattributes said to annex them. Which files annex is a property of the corpus, and only the corpus may declare it. 3_deploy.sh actively unsets it. |
| annex.autocommit=false | Every commit on the grid goes through the terminate gate, where the work is verified before anything is written. Annex never commits on our behalf. The gate used to be herald's and moved under TDBI's O-1369, and the session ritual that wrapped it was retired in O-1386; the rule outlived both, because the point was never which citizen held the gate. |
| 2_wipe.sh never touches annexed content | The L0 tier is evidence and nothing may delete it. Uninstalling the tool must not destroy the data — reinstall and `git annex get` restores access. |
