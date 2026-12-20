# dotfiles

Dev environment management for Windows, written to be readable, not just runnable. Everything
installs into your own user profile and needs no administrator rights and no WSL.

**One tree since 2026-12-19** (O-1605). Until then this repo carried two deploys: a bash tree for
WSL machines at the root and this PowerShell tree under `user/`. ANGLACHEL moved its grid onto
native Windows, the bash tree was removed, and `user/` moved up to the root. The bash scripts are in
git history. There is no WSL deploy any more: a machine still on WSL moves by deploying this tree, as in [Moving a machine off WSL](#moving-a-machine-off-wsl).

> [!WARNING]
> **This is a full, standalone deploy, not an overlay.** `bootstrap.ps1` (and every module's own
> `2_wipe.ps1` / `3_deploy.ps1`) WIPES existing VS Code extensions and settings, Miniforge and Node,
> then replaces them with this repo's own config. If this machine already has a team dotfiles repo
> (e.g. `dotfiles-team`) deployed, running anything here will strip that out from under it. This has
> happened: an assistant ran the bootstrap on a machine with `dotfiles-team` deployed, and it
> silently stripped the team's 13 VS Code extensions down to this repo's 6.
>
> Only [`personal_overlay/`](personal_overlay/README.md) is safe to run alongside a team deploy:
> it merges settings instead of overwriting them.

## Modules

| Module | What it installs | Where |
|---|---|---|
| `1_conda` | Miniforge, "Just Me", then `base-packages.txt` and `windows-packages.txt` with pip | `%LOCALAPPDATA%\miniforge3` |
| `2_vscode` | Settings, keybindings and extensions; Claude Code's global settings; then TDBI's `setup_machine.py` | `%APPDATA%\Code\User`, `%USERPROFILE%\.claude` |
| `3_shell` | Both shells: the PowerShell profile and `~/.bashrc` for Git Bash | profile files |
| `4_node` | Node.js LTS, the portable zip, checksum verified | `%LOCALAPPDATA%\nodejs`, on the user PATH |
| `5_annex` | **config only, no scripts yet** | -- |
| `6_azure_cli` | Az PowerShell module from PSGallery | the user's module path |
| `7_pac_cli` | Power Platform CLI (`pac`) via winget | user scope |

`bootstrap.ps1` wipes them all in reverse order, deploys them in order, then runs every module's
`4_test.ps1`. Each module also stands alone: `0_setup.ps1` checks prerequisites and changes nothing,
`1_save.ps1` snapshots live state into the repo, `2_wipe.ps1` removes, `3_deploy.ps1` installs,
`4_test.ps1` verifies.

**Run every script in a normal PowerShell window, never an elevated one.** The deploys refuse an
elevated shell on purpose: conda installed under an administrator token lands machine-wide, in
`C:\ProgramData`, which is not the path the grid documents and not what `machine.python_exe()`
looks for. If your editor runs elevated, drop the token rather than the guard:

```powershell
runas.exe /trustlevel:0x20000 "powershell.exe -NoProfile -Command & '<script>' *> '<log>'"
```

### Node is on the user PATH, not the profile

Everything else here puts PATH in the PowerShell profile, which `3_shell` owns. Node is the
exception on purpose. The tcg tests call a bare `npm`, and they run from processes that never load a
profile: an assistant's shell tool, and the close that runs a workspace's gate tests. A process
started before the deploy keeps its old PATH, so restart VS Code after deploying `4_node`.

A `node_modules` installed by another platform's npm (WSL's, say) has no `.cmd` shims, so `tsc` is
"not recognized" until `npm ci` is rerun natively.

### 5_annex has no scripts yet

`git-annex` backs corpus l0 content up to a remote. Neither ANGLACHEL nor ENIAC holds an annexed corpus or a backup remote (ENIAC checked 2026-12-20: no repo there has a `git-annex` branch or an annex uuid), so both run without annex, declare `backup_remote: false`, and TDBI's evidence gate warns rather than blocks. `5_annex/config` (the annex gitconfig) is kept for the first machine that does back a corpus up through annex. The module never creates or points a remote: a remote belongs to a corpus on a machine, and `linter connect-intake` wires it.

### Which shell you land in

`3_shell` deploys the same configuration twice: to the PowerShell profile, and to `~/.bashrc` for
**Git Bash**. **PowerShell stays the default**, and it is the shell the grid is driven from.
Nothing here sets `terminal.integrated.defaultProfile.windows`; a dev who prefers bash sets it:

```json
"terminal.integrated.defaultProfile.windows": "Git Bash"
```

Three managed blocks land on the bash side, each with its own markers and presence check: the main
block and the TDBI PATH block in `~/.bashrc`, and a sourcing line in `~/.bash_profile`. That last
one is not optional. Git Bash opens a **login** shell, which reads `.bash_profile` and never
`.bashrc` on its own.

The bash files are written with LF endings and no BOM, through .NET rather than `Add-Content`.
Windows PowerShell 5.1 writes CRLF and a BOM, and bash answers a CRLF `.bashrc` with
``$'\r': command not found``. `4_test.ps1` checks for stray CR bytes and launches a real login
shell to confirm `python` resolves to the dotfiles Miniforge.

`HOME` matters. Git Bash takes it from `%USERPROFILE%` unless something already set it, which is
where `3_deploy.ps1` writes. If your `HOME` points elsewhere, `0_setup.ps1` says so.

## Prerequisites you install by hand, once

None of these need administrator rights.

| Tool | How |
|---|---|
| VS Code | The **User Installer** (`VSCodeUserSetup-x64-*.exe`), not the System Installer |
| Git | The Git for Windows installer, run as a normal user. `PortableGit` also works |
| SSH key | Your GitHub key in `%USERPROFILE%\.ssh` (`id_ed25519` and `id_ed25519.pub`). Everything around it is `0_personalize.ps1`'s job |

`0_personalize.ps1` does the rest of the SSH path, because the grid pushes with nobody at the keyboard and every piece has to answer without a prompt. It points git at Windows OpenSSH (`core.sshCommand`, since Git for Windows' bundled ssh reads a different config), adds a `github.com` entry over port 443 (`ssh.github.com`) to `%USERPROFILE%\.ssh\config` if it has none, and pins GitHub's host keys into `known_hosts` from `api.github.com/meta`. A key with a passphrase needs the `ssh-agent` service, which only an administrator can enable; a key without one needs nothing more. `2_vscode\4_test.ps1` checks that git reaches GitHub with no prompt.

## Where to clone the repos

Clone into the Documents folder **Windows reports**, not `%USERPROFILE%\Documents`. OneDrive
redirects Documents on most machines, and on a redirected one those are two different folders:

```powershell
[Environment]::GetFolderPath('MyDocuments')    # the real one
```

`mkdir -Force` on the assumed path does not fail on a redirected machine: it silently creates a
second Documents that Explorer never shows. `0_personalize.ps1` reads the real path and offers it as
the default. Take the default.

## Running it

    .\0_personalize.ps1    <- asks eight questions, writes config.env and the machine file
    .\bootstrap.ps1

`0_personalize.ps1` **asks** rather than making you hand-edit `config.env`, and re-running it offers
your current values as defaults, so pressing Enter through it changes nothing. It asks your name,
email, GitHub username, Windows username, the GitHub directory, which AI extension this machine
deploys, whether a git-annex backup remote is available, and your first project. It also sets your
git identity and `init.defaultBranch main`.

It writes `TDBI/config/machine.local.json` too: this machine's capabilities, recorded where the grid
reads them (`platform: windows` and the native interpreter). If TDBI is not cloned yet it prints the
file and where to put it.

Or one module at a time:

    cd 1_conda; .\2_wipe.ps1; .\3_deploy.ps1; .\4_test.ps1

`.\0_personalize.ps1 -Defaults` asks nothing and keeps every value `config.env` already has, for a rerun on a machine that is already personalized.

## Moving a machine off WSL

A machine whose grid ran through WSL (ENIAC until 2026-12-20, ANGLACHEL until O-1605) moves by deploying this tree. Its WSL install is left alone and stops being used.

1. Copy the GitHub key from WSL's `~/.ssh` (`id_ed25519`, `id_ed25519.pub`) into `%USERPROFILE%\.ssh`. A private key never goes through this repo.
2. Fill in `config.env`, or run `.\0_personalize.ps1`. It writes `TDBI\config\machine.local.json` with `platform: windows`, which is the move as far as the grid is concerned: from then on `lib/machine.py` builds native commands.
3. Deploy the modules in order with each `3_deploy.ps1`: `1_conda`, `4_node`, `3_shell`, `2_vscode`. Not `bootstrap.ps1` from inside an assistant: the vscode wipe uninstalls every extension, the assistant's own included, and the session running the bootstrap goes with it.
4. Run each module's `4_test.ps1`, then restart VS Code so it reads the new user PATH, `PYTHONIOENCODING`, `.mcp.json` and hooks.
5. In a repo with `node_modules` installed by WSL's npm, rerun `npm ci` natively: WSL's install has no `.cmd` shims.

## Ongoing workflow

### Saving your VS Code and Claude Code state

```powershell
.\2_vscode\1_save.ps1
git add -A; git commit -m "chore: snapshot vscode config"; git push
```

This saves settings, keybindings, the installed-extension snapshot, and Claude Code's global
`settings.json` with the grid's hook registrations stripped. Those name this machine's interpreter
and checkout, so they are never committed; `2_vscode/3_deploy.ps1` has TDBI's `setup_machine.py`
write them back on each machine. `extensions.txt` is the curated list and is edited by hand.

### Saving your shell config

```powershell
.\3_shell\1_save.ps1
```

A snapshot for reference and history, not the deploy source: `3_deploy.ps1` writes its blocks from
the script itself.

### Adding a project

A project is a VS Code workspace overlay under `2_vscode/projects/p###-name/`, holding a
`settings.json` and an `extensions.txt`, deployed with `.\2_vscode\3_deploy.ps1 p###-name`. The
overlay is additive and never removes anything the global config installed.

Never name a project after a client. `2_vscode/projects/` is committed, and a company name in the
committed tree is exactly what the gitignored company registry exists to prevent.

`p008-arcane-predictive` (MTG trading, Python and data stack) is the one project today. Its
extensions are already in the global list, so it is kept for its `settings.json`.
