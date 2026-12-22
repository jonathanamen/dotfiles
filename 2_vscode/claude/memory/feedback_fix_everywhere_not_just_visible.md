---
name: feedback-fix-everywhere-not-just-visible
description: a fix or refactor covers every instance regardless of age, tier or visibility; scoping to the live or hot subset is the recurring defect
metadata:
  type: feedback
---

When fixing or refactoring, apply it **everywhere**: every corpus, every tier, every record, regardless of age or whether the data is visible to the tool doing the work. Never scope a migration to the "live" or "active" subset.

**Why:** this failure has recurred across the grid. O-1158 converted ltm "live story and epic project refs" only, so 206 rotated stories kept bare slugs; O-1168 then tore down the slug bridge because "every corpus was converted", leaving those 206 pointing at names nothing resolves. Same shape as O-1033 (408 archived tdbi stories missing for nine days) and O-1195 (epic membership read off the hot log fold, so closed stories stopped being members). The hot/rotated split makes partial coverage look complete, because the tool that checks reads the same partial view the fix used.

**How to apply:** before calling a migration done, scan the full population (`_full_state()` / `_full_history()`, not `current_state(load_log())`) and report the count covered against the count that exists. If a tier genuinely cannot be rewritten (immutable archives, L0 originals), fix it at the read layer instead (e.g. `prior_slugs` on the project doc) rather than declaring the remainder out of scope. Say explicitly what was covered and what was not. Related: [[feedback-strip-dead-language]], [[project-corpus-architecture-status]].
