---
name: project-max-pull-hold
description: citizen 000 held TDBI pulls on JAMENLAPTOPMAX until the E-0070 l0 work was done; its first pull runs the intake L0 to l0 migration on real annexed data
metadata:
  type: project
---

As of 2026-11-23, citizen 000 would not pull TDBI on JAMENLAPTOPMAX until the l0 work (O-1563 capture, O-1570 distillation) was finished.

**Why:** O-1563 renamed intake's raw tier `L0` to `l0`, and `lib/corpus_paths.migrate_intake_l0` renames the directory automatically the first time registrar resolves it. JAMENLAPTOPMAX is the only machine holding real annexed intake data under `intake/L0`, and the migration was tested only in temp repos.

**How to apply:** when that machine's turn comes, run its first registrar job supervised, check the annex still resolves after the rename, then run the dotfiles VS Code deploy so `register_hook` installs the l0-sync and notice hooks; the first Copilot turn there is the live test of the Copilot hook.

**Cost of the hold (found 2026-11-23 at the O-1570 close):** while MAX runs pre-O-1570 TDBI, every close there writes old-shape memories (l1a execution records, l1b rows, `_staging`) into the shared corpora. forge's FRG-O-44 and FRG-O-45 collided with the migration and were remigrated by hand. Any corpus MAX closes into before it pulls needs the same treatment: restore upstream memories, rerun `l1_combine.py <ws> --apply`, and continue the rebase.
