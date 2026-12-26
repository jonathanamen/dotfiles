# Memory Index

## User
- [Profile](user_profile.md) — who citizen 000 is; ENIAC is the desk machine
- [Surfaces not CLI](user_surfaces_not_cli.md) — chat, MCP and harness only; fix behavior in the job, never in a surface
- [VS Code Simple Browser](user_vscode_simple_browser.md) — local pages open there; prompt/confirm/alert silently fail, use in-page modals

## Feedback: how to work
- [Churn and burn mode](feedback_churn_and_burn_mode.md) — TLDR by default, prose only for design; never trim a blocker; structure does not buy length
- [Make the call](feedback_make_the_call.md) — decide what context already answers; build mode acts on judgment; don't dramatize clear directives
- [Wait for a direction](feedback_wait_for_a_direction.md) — floated ideas and ambiguous commands are discussion; act only on "call it X" or "agree"
- [Discuss before building](feedback_discuss_before_building.md) — one line of approach before the first write; content framing and taxonomies get alignment first
- [Finish or drop](feedback_finish_or_drop.md) — found work is fixed now or judged not worth it; intake default is DROP; show a mint set first
- [One story at a time](feedback_one_story_at_a_time.md) — close one before the next; bundling forces a false log; adding to an open story at 000's word is fine
- [Report execution](feedback_report_execution.md) — say what changed and what checks say; detail only where plan and reality disagree
- [Don't overstate progress](feedback_dont_overstate_progress.md) — blockers landing is not done; name what remains
- [Test once, for real](feedback_test_once_for_real.md) — never skip the real end-to-end run, then stop re-checking
- [Sense the loop](feedback_sense_the_loop.md) — grep every use, fix all at once, run only the failing file
- [Conserve tokens](feedback_conserve_tokens.md) — smallest correct action first; never dump big output to survey scope
- [Show the new version](feedback_show_diff_on_edit.md) — reprint drafts clean, bold changes; diffs only for one-line edits
- [Style asks: smallest literal change](feedback_style_asks_smallest_literal_change.md) — change only the property named
- [Fix everywhere](feedback_fix_everywhere_not_just_visible.md) — never scope a fix to the live/visible subset; count covered vs existing
- [Strip dead language](feedback_strip_dead_language.md) — a renamed or removed term leaves every live passage
- [You lens it, you cleanse it](feedback_lens_it_cleanse_it.md) — clean dirty corpus text at source; look sources up, never guess
- [Distrust old stories](feedback_distrust_old_stories.md) — check an aged story's premise against current ADRs; some are now contrary
- [Clean tree is not pushed](feedback_clean_tree_is_not_pushed.md) — check unpushed commits after any interrupted commit or close
- [Scripts never inherit cwd](feedback_scripts_never_inherit_cwd.md) — absolute paths and `git -C`; a failed cd once wrote into a live corpus
- [Fetch corpus before minting](feedback_fetch_corpus_before_minting.md) — IDs are max+1 over local state; confirm level with remote
- [No hard-wrapped markdown](feedback_no_hardwrap_markdown.md) — one line per paragraph
- [Client docs: no negative framing](feedback_client_docs_no_negative_framing.md) — state the mechanism, never distrust of staff
- [Prompts carry all context](feedback_prompts_carry_all_context.md) — another AI has only the prompt; describe shape, size, position
- [Agent progress at quarters](feedback_agent_progress_quarters.md) — background agents log 25/50/75/100% and the driver relays each line
- [Trust is deposited energy](feedback_trust_deposited_energy.md) — spent before earned; mecha returns invariance; lighter earns deeper
- [TheDude is not the originator](feedback_thedude_not_originator.md) — the human is citizen 000, Jon or nethervvoid

## Feedback: grid mechanics
- [Close evidence is l1 units](feedback_close_needs_l1b_units.md) — JSON units only, eight types, no body; refused without units
- [Pick up on resume](feedback_pick_up_on_resume.md) — pick-up an already-active story at once or l0 never records
- [Interleaved story commit](feedback_interleaved_story_commit.md) — stash plus patch copy to close a mid-story story cleanly; regenerate after pop
- [Loose reorg at a transition](feedback_housekeeping_no_story.md) — "c and p our changes" between stories pushes loose edits as chore
- [Walks delegated](feedback_walks_delegated.md) — draft epic/project walks myself and report; dry-run every close
- [Walked prose stays](feedback_walked_prose_stays.md) — tick epic and project DoD items at each close; never rewrite purpose; the "behind" flag is not a finding
- [Close epic with the walk](feedback_close_epic_with_split.md) — a walk that leaves an epic proved and done closes it, no asking
- [Never leave a story epicless](feedback_never_leave_a_story_epicless.md) — offer 2-3 candidate epics; never auto-file or default to Slop
- [New epic folds into roadmap](feedback_new_epic_folds_into_roadmap.md) — minting an epic includes its roadmap slot
- [Story proposal name](feedback_story_proposal_name.md) — every proposal shows a Name row; mint passes name=
- [Resolve in ADR](feedback_resolve_in_adr.md) — design open questions in place; drop FIs a decided mechanism closes
- [Amendments walked in chat](feedback_amendments_walked_in_chat.md) — an amendment settled in chat is written straight from it
- [ADRs exclude work breakdown](feedback_adr_no_work_breakdown.md) — no epic/story-splitting prose in the decision narrative
- [orchestrator update quoting](reference_orchestrator_update_quoting.md) — CLI quotes the whole pair; the MCP tool takes it bare, never quoted

## Feedback: projects
- [Ask before editing the contract](feedback_ask_before_editing_the_contract.md) — ltm Authority Exchange Contract: musing is not approval
- [first-company name rule](feedback_first_company_name_rule.md) — real name only in ltm interview/job-search records; contoso retired
- [first-company work not through Claude](feedback_first_company_work_not_through_claude.md) — company content goes through Copilot; generic artifacts are fine
- [EDOM naming](feedback_edom_naming.md) — EDOM, never EDOM-DM
- [EDOM rule posture](feedback_edom_rule_posture.md) — governed decisions by default; no new Configuration blocks
- [EDOM pillar by pillar](feedback_edom_pillar_by_pillar.md) — multi-pillar edits one pillar at a time with review
- [DT checkpoint format](feedback_dt_checkpoint_format.md) — O-758 retag checkpoints grouped by DT tier
- [Resume bullet bank](feedback_resume_bullet_bank.md) — pull bullets verbatim; bank edits are new variants, never overwrites
- [Tarkov quest vision](feedback_tarkov_quest_vision.md) — map quest cells with the Read tool on wiki images, no API
- [mtg: slot references](feedback_mtg_slot_refs.md) — cite every card with its slot path
- [mtg: user edits the deck](feedback_mtg_user_edits_deck.md) — 000 makes every move and the version bump; claude advises
- [mtg: move, not cut](feedback_mtg_move_not_cut.md) — displaced cards move slots; overages settled per slot
- [mtg: rework order](feedback_mtg_rework_order.md) — ramp, draw, answers, tutors, enhancer, special, theme last
- [mtg: no infinite combos](feedback_mtg_no_infinite_combos.md) — no kill loops; doublers fine
- [mtg: no WotC brackets](feedback_mtg_no_wotc_brackets.md) — measure power the builder's own way
- [tcg: engine moves with design](feedback_tcg_engine_moves_with_design.md) — every design change lands in game/engine and game-data/cards with a test
- [tcg: amend, don't mint](feedback_tcg_amend_dont_mint.md) — first full design: changes are ADR amendments in the story in flight
- [tcg: keywords](feedback_tcg_keywords.md) — plain body text by default; ask before any new keyword
- [tcg: price cards alone](feedback_tcg_price_card_alone.md) — adventurer synergy is the reward, never priced
- [tcg: price verdict words](feedback_tcg_price_verdict_words.md) — worth vs cost in pips; fair / too cheap by / over budget by; never "dear"
- [tcg: pool and draw never grow](feedback_tcg_pool_and_draw_never_grow.md) — mana, stamina and draw are flat at every level
- [tcg: bulk-draft fills](feedback_tcg_bulk_draft_fills.md) — draft a whole fill priced into tooling/drafts; never re-walk a registry's rotation
- [tcg: user runs the sims](feedback_tcg_user_runs_sims.md) — 000 runs the bench; claude changes engine and cards, runs unit tests, stops
- [tcg: names lean English](feedback_tcg_names_english_leaning.md) — English, or English plus one Akkadian root
- [Story first, machinery after](feedback_story_first_machinery_after.md) — creative walks draft story beats first; keep a walk record
- [Art: one print](feedback_art_one_print.md) — one checked print, then stop

## Project
- [ANGLACHEL retired](project_anglachel_retirement.md) — retired 2026-12-21; ENIAC took its desk via the Razer dock
- [MAX pull hold](project_max_pull_hold.md) — first TDBI pull on JAMENLAPTOPMAX runs the intake L0 to l0 migration; supervise it
- [No API credits](project_no_api_credits.md) — everything rides the subscription; API-billed designs are parked
- [Corpus architecture status](project_corpus_architecture_status.md) — E-0036 landed; all four corpora converted and verified
- [Registrar initials ADR](project_registrar_initials_adr.md) — settled in ADR-0035; not confidentiality substitution
- [Linter grep-edit pattern](project_linter_citizen_pattern.md) — grep, categorize, edit, verify for grid-approved changes
- [Harness is analog management](project_harness_analog_management.md) — no WIP or cadence; capture always on
- [Commitment naming revisit](project_commitment_naming_revisit.md) — "commitment" may be renamed; raise it when its vocabulary is touched
- [Citizen ingenuity](project_citizen_ingenuity.md) — citizen-originated improvements are first-class inputs for Vision
- [TDBI dimensional gateway](project_tdbi_dimensional_gateway.md) — changes the nature of work, not just its speed
- [Research file convention](project_research_file_convention.md) — ltm research files use calling_citizen
- [first-company offer](project_first_company_offer.md) — offer 2026-06-22; EDOM production-bound; never lead with it by name
- [first-company transcriber](project_first-company_transcriber.md) — planned consented local meeting transcriber
- [EDOM publish intent](project_edom_publish_intent.md) — E-8 artifacts may go public
- [EDOM validation pass](project_edom_validation_session.md) — interface validated in a dedicated later pass, not per build story
- [EDOM deployment tiers](project_edom_deployment_tiers.md) — O-758 value-ranked DT ladder; next is rebalance and Pillar 07
- [DDR authoring](project_ddr_authoring.md) — O-684 ~700-slot decision register; format and default-depth policy
- [tcg workspace](project_tcg_single_repo.md) — own repo, TCG- ids, split from ltm 2026-10-26
- [tcg: dungeon length](project_tcg_dungeon_length.md) — 12, 24, 36, 48 rooms by dungeon rarity, 15 to 60 min; tier is difficulty and pack worth
- [mtg small-features epic stays active](project_mtg_small_features_epic.md) — 000-E-0032 is a standing catch-all
- [005-mtg deck builder status](project_005_mtg_status.md) — MVP complete 2026-06-06; dated, check O-434
