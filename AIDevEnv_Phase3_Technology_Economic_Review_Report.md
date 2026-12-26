# AIDevEnv — Independent Phase 3 Technology & Economic Review

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Independent Technology & Economic Review Report |
| Version | 1.0.0 |
| Last Updated | 2026-12-26 |
| Status | **MATERIAL CORRECTION REQUIRED** · Independent review complete · Private · PO dispositions pending |
| Owner | Majo (Product Owner), accountable for dispositions |
| Purpose | Evaluate the frozen Assessment 0.9.1 against the approved baselines and identify what must change before a Phase 3 release decision. |
| Review responsibility | Independent Technology & Economic Reviewer · Original findings retained separately |
| Assignment | Q326 A, Q328 A and completed post-Q328 clarifications 5 B and 1 A · Review Starter Prompt 0.9.1 |
| Review date | 2026-12-26 · Day precision |

## 1. Recommendation to the Product Owner

**Return the candidate for a focused correction and independent re-review.** The supplied package matches the assigned hashes and Git objects. Both baselines are intact. The comparison covers every requirement and acceptance scenario, yet four issues could change a decision taken from it. They affect who may review, what gets reviewed, which model may actually run and which infrastructure fits the budget.

| Finding | Severity | Recommended disposition |
| --- | --- | --- |
| [TER-001](#ter-001--major--current-sections-give-conflicting-reviewer-eligibility-rules) | Major | Remove contradictory current instructions about technical memory isolation. Preserve the history. |
| [TER-002](#ter-002--major--both-examples-leave-the-final-documentation-review-unclear) | Major | Include affected documentation and profiles in the exact reviewed change set. |
| [TER-003](#ter-003--major--check-which-model-opencode-will-actually-invoke) | Major | Account for OpenCode model resolution and permission precedence before relying on B. |
| [TER-004](#ter-004--major--capacity-alternatives-lack-the-promised-economic-comparison) | Major | Compare hosting growth, a split deployment and recovery costs under the common limit. |
| [TER-005](#ter-005--minor--separate-checkpoint-validity-from-choice-of-recovery-mechanism) | Minor | Clarify when a checkpoint that depends on unpublished work qualifies for recovery. |
| [TER-006](#ter-006--minor--the-comparison-omits-practical-skill-and-hook-trade-offs) | Minor | Compare reusable skills, event hooks and controlled tools for each setup. |
| [TER-007](#ter-007--minor--price-applicability-needs-two-qualifications) | Minor | Qualify single-seat availability, credit timing and the short-input price boundary. |
| [TER-008](#ter-008--minor--separate-editor-preferences-and-assess-target-visibility) | Minor | Correct the editor reference and complete the Target visibility comparison. |
| [TER-009](#ter-009--minor--the-inventory-leaves-the-private-bundle-version-ambiguous) | Minor | Disambiguate the private handoff in the inventory. |
| [TER-010](#ter-010--observation--measure-the-actual-reviewer-pair) | Observation | Keep future review comparisons paired and limit causal claims. |

There are **0 Blockers, 4 Major findings, 5 Minor findings and 1 Observation**. Blocker refers to an impediment to this review. A Major finding merits correction before a release recommendation. The eight mandatory screening areas remain unresolved end to end for every setup. That prevents final acceptance while still allowing documentary comparison.

**Compare B and A before assigning an economic advantage.** Start with the same authorized metered routes and zero assumed subscription displacement. B earns priority only if one harness reduces operator or integration effort while preserving control. A provides the simpler reference and a conditional fallback. Retain C1 and C2 for demonstrated gaps or gains. No technology, pilot, spending, publication, phase transition or security exception is approved here.

**The budget result depends on workload.** With the reported CHF 60 fixed cost and the illustrative mixed tariff, Regular totals CHF 116 and Intensive CHF 200. Only CHF 34 remains in the first case. The second exceeds the normal ceiling by CHF 50. Neither result measures actual usage.

[Verification](#2-assignment-authority-and-verified-target) · [Findings](#3-findings-and-proposed-dispositions) · [Technology](#4-independent-technical-assessment) · [Coverage](#5-coverage-ownership-and-unresolved-evidence) · [Economics](#6-independent-economic-checks) · [Official sources](#7-official-evidence-register) · [Disposition sequence](#8-proposed-decision-and-verification-sequence)

## 2. Assignment, authority and verified target

### 2.1 Independence and knowledge boundary

The PO invoked this separate review directly and identified **GPT 6.2 Sol High** as coordinator and **GPT 6.3 Astra Max** as independent reviewer. I used those labels as PO-confirmed provenance under the assignment. Exact backend identity, weights, routing and settings were unavailable for independent attestation. These are different model labels from one provider. No same-model exception was requested or used. I had a separate reviewer assignment, sought no predicted findings and made no changes to the target.

I confined project evidence to the applicable session instructions, current PO input and review prompt, the verified public documents identified through the inventory and profile, and the exact authorized private package. I excluded automatically supplied out-of-scope material. I did not consult prior conversations, memory stores, historical Space or other projects. I used official external documentation solely for the capabilities, licensing and economic checks in scope. No unresolved outside influence was identified.

**Control evidence — technical memory isolation not verified.** I did not inspect private settings or establish absence of injection, storage or subsequent writes. Source discipline supports auditability. It cannot certify hidden state or enforce data access. The explicit current assignment applies the revised procedure in advance of integration only to this review. It replaces the memory-specific eligibility provisions and bounded workshop exception of DEC-262 and corresponding parts of DEC-268/291. DEC-182 and all security, data, access and evidence requirements continue to apply. No stop condition arose.

### 2.2 Evidence identity and method

The assigned files are `AIDevEnv_Phase3_Review_Candidate_0.9.1.zip` and `AIDevEnv_Phase3_Technology_Economic_Review_Starter_Prompt_0.9.1.md`. The latter defines this review. The repository workshop prompt has a different purpose.

| Item | Verified value |
| --- | --- |
| Sole authority | [HVboom/AIDevEnv](https://github.com/HVboom/AIDevEnv) · public · repository ID 1503540042 · default branch `main` |
| Governing commit | [5396440a4db2756b2aee9967f2157fc5884b0163](https://github.com/HVboom/AIDevEnv/tree/5396440a4db2756b2aee9967f2157fc5884b0163) · Block 8 |
| Governing tree | `83420b29273493c3096edd641c83c413466160a6` |
| Requirements Baseline 1.0.0 | `v1.0.0-public` → `4339d168c7834ff4b6a38e8a801a58139af1b3da` · adapted public edition |
| Logical Architecture Baseline 1.0.0 | Release ancestor `2746251f08c5388f01215d5ed365d3b33c09fb90` · LA blob `9e91f65f70adcd6d0cec5b0791e6096f51b66e4a` |
| Private candidate | Assessment 0.9.1 · manifest dated 2026-12-25 · Git tree `32fa643a1f8c1acbff35ddc83d5caf2cbf120dc4` · no governing commit |
| Review ZIP SHA-256 | `31efbb1e22567624f2046099736ebae2b81fd1d332d078b278f99381357ae0de` |
| Starter prompt SHA-256 | `bf9ffe5313a80b36f11fb8ff44643a3aa69c59be8f1ddea2b6f8038f691d0e8b` |
| `REVIEW_MANIFEST.json` SHA-256 | `0595c67ac8049a8f6b251698e01837489e84609968b13c216d42460f34be0a24` |
| `candidate.patch` SHA-256 | `dae02100897e3bba25ac45d2e008da232b7a9c3906a935d08d61863869c4dffe` |

I checked GitHub identity, refs, commit, full untruncated tree and release ancestry, then rechecked the governing ref and tag. The separately attached prompt and packaged prompt match byte for byte. The upload suffix `(1)` has no bearing on the content. All 35 archive entries were distinct, CRC checks passed and all 34 entries covered by `SHA256SUMS` matched. The manifest matched the digest in the independent assignment.

I verified all 30 repository paths, sizes, SHA-256 values, Git blob IDs and modes. In an isolated local index the candidate yielded the assigned tree. Reversing the patch gave the governing tree, with all 30 blob identities, lengths and modes matching GitHub. Forward application reproduced the candidate exactly. The diff contained 10 modified Markdown files, 244 insertions and 62 deletions. The other 20 files matched, including prior reports, scripts and LA. No repository commit, remote write or candidate edit occurred.

The Master Requirements (MR) §§4 and 8 match the public tag, governing base and candidate byte for byte. LA matches the Phase 2 release, base and candidate in full. MR changes concern document metadata and §11. The public tag establishes no claim about historical private bytes. I reviewed the 0.9.1 delta against governing main. I did not independently verify preservation of the earlier private 0.9.0 package.

### 2.3 Source key and version comparison

All project references below use the exact paths and refs in this section. TE citations refer to the private tree. Baseline clauses and historical decisions refer to verified governing content. Proposed changes, including DEC-288–293 and new navigation, remain review material. Line numbers refer to the private tree.

| Key or path | Governing version | Private version |
| --- | --- | --- |
| `README.md` | 1.0.25 | 1.0.27 |
| `PROJECT_INVENTORY.md` | 1.0.27 | 1.0.29 |
| `PROFILE.md` | 1.0.25 | 1.0.27 |
| Rules · `DOCUMENTATION_RULES.md` | 1.0.20 | 1.0.22 |
| MR · `AIDevEnv_Master_Requirements.md` | 1.0.24 | 1.0.26 |
| TE · `AIDevEnv_Technology_and_Economic_Assessment.md` | 0.8.0 | 0.9.1 |
| D3 · `decisions/AIDevEnv_Phase3_Decision_Log.md` | 1.0.24 | 1.0.26 |
| OI · `AIDevEnv_Open_Issue_Log.md` | 1.0.24 | 1.0.26 |
| `AIDevEnv_Change_Log.md` | 1.0.24 | 1.0.26 |
| PI · `AIDevEnv_ChatGPT_Project_Instructions.md` | 0.4.1 | 0.4.2 |

Additional anchors are `AIDevEnv_Logical_Architecture.md` (LA), `decisions/AIDevEnv_Phase1_and_Bootstrap_Decision_Log.md` (D1, 1.0.7), `decisions/AIDevEnv_Phase2_Decision_Log.md` (D2, 1.0.16), `AIDevEnv_Phase3_Starter_Prompt.md` (workshop, §§3–5), `AIDevEnv_Phase2_Architecture_Review_Report.md` and `AIDevEnv_Phase2_Architecture_ReReview_Report.md` (AR-010–012). `AIDevEnv_TASK_001_Repository_Bootstrap.md` and `scripts/git/publish_checkpoint.md` give historical task and transport evidence only.

All DEC-001–287 rows survive in order and unchanged. D3 adds six consecutive rows. DEC-288 records the verified Block 8 result. DEC-289–292 concern the comparison, review and private preparation. DEC-293 preserves the original conflicting historical rows and the actual clarification labels. Q329 remains unused. DEC-252's historical Q285 evidence limitation remains intact. I inferred no additional approvals from a commit or a status line.

**PI check.** The differences are version, status, application note, payload heading and one authority/context paragraph (lines 7, 9, 13, 17 and 32). The paragraph bounds sources, requires provenance and stopping, qualifies memory controls and retains independent technical enforcement. Other payload wording is unchanged. DEC-253 records 0.4.1 as previously observed. This session supplied instructions labelled 0.4.2 corresponding to the proposed text. That establishes visibility here only. Settings persistence, activation in other sessions and public integration remain unverified.

## 3. Findings and proposed dispositions

### TER-001 · Major · Current sections give conflicting reviewer eligibility rules

**Evidence.** TE §§1.2, 4.4, 4.7, 5.2, 5.5, 8.1, 9.1 and 9.7, especially lines 38, 364, 414–416 and 675. D3 DEC-262/268/291/293, Rules §§10–11, OI §§28–29 and 34, OI-013/015/024/025. MR AI-05/07–08, CTX-08/13–14/16–17, DOC-05–06, SEC-08/12/14, AC-37–38/41/44/68/70. LA §§3–4 and 6.5.

**Finding and consequence.** §5.2 retains the Q297 exception and §8.1 still commands a strict memory gate. §5.5 points to DEC-262 and only then to its replacement. §1.2 places the revision next to the original DEC-264 integration claim. A reviewer retrieving the economic or access section alone could refuse an eligible assignment or claim a superseded exception. DEC-264 establishes integration of the earlier Block 4 content only. The explicit PO assignment resolves the ambiguity for this review.

**Disposition — correct in Phase 3 and re-review.** Retain dated decisions, old handoffs and original verification events. Label their former applicability and point all current operational summaries to one rule in §4.4. Check selective recovery through access, cost, review and navigation paths independently. Retain the proposed DEC-293 principle with the technical qualification in §4.1 below. No baseline amendment is indicated.

### TER-002 · Major · Both examples leave the final documentation review unclear

**Evidence.** TE §§2.4 and 9.4 (lines 153 and 844) against §§4.3 and 6.4. MR DOC-11/15, CTX-16, TASK-08, SCM-12–15, AC-08/43/48/58–61. LA §§4.5, 5.1, 5.4 and 6.5. DEC-120/189/224/248/273, OI-014/020/024/025.

**Finding and consequence.** Both worked sequences put the documentation update after independent implementation review, with no explicit return for review of the affected documentation and profile. Other sections recognize the obligation. A Rails change could pass its code checks and acquire an inaccurate user instruction or an obsolete profile reference just before integration approval. That fails AC-43 even when executable bytes stay unchanged.

**Disposition — correct both examples in Phase 3 and re-review.** Show separate requirements review and requirements and plan decisions. Include affected product and user docs, profile and logs in the frozen deliverables. Review the exact changes and evidence, dispose findings, then authorize the exact applicable effects. If documents follow an earlier review, examine the delta and reassess affected checks and decisions before approval. A localized correction can use targeted review. A material scope change returns to the earliest affected gate. Check both reference tasks and a documentation-only result.

### TER-003 · Major · Check which model OpenCode will actually invoke

**Evidence.** TE §§2.2–2.4, 4.2, 5.2–5.3, 9.2–9.3 and 9.6–9.7. MR AI-03/05/10/15/18–19, SEC-08/11–12, COST-03/09, AC-02/30/34/67/83. LA §§3, 6.3–6.5 and 8.4. DEC-182–183/290, OI-002/004/015/024. Official evidence V1–V3 in §7.

**Finding and consequence.** TE correctly leaves B unresolved and calls for separate invocations. Its comparison misses selection rules that can defeat the intended model boundary. OpenCode can substitute a catalog default when the configured default is unavailable. A stored session selection takes precedence. Selecting a primary agent by ID leaves that selection in place. A child without its own model inherits the parent model. The root default also omits a variant. A role called reviewer therefore gives insufficient evidence of the model that will receive the work. These are documented paths, with no observed substitution or claim that an explicitly pinned run silently falls back.

**Disposition — revise B's feasibility and effort comparison in Phase 3 and re-review.** Treat default-only routing as conflicting wherever it can escape the authorization or diversity boundary. Compare a fresh scoped invocation and an explicit permitted route with the integrated session path. Bind provider, endpoint, model, material variant, role, allowed inputs, authentication and charging basis before sending content or incurring cost. Hold when the approved route cannot be established. Reconcile available execution evidence afterward. Cover auxiliary title, summary and compaction operations where enabled. Apply the same outcome to A and C.

In Phase 4 specify negative cases for unavailable defaults, an old session, child inheritance, a conflicting saved permission and revoked access. OpenCode's separate policies can deny providers and tools, while invalid policy statements can be dropped. Check the effective policy under protected configuration and external execution boundaries. Merely recording the eventual response would detect the wrong transfer too late.

### TER-004 · Major · Capacity alternatives lack the promised economic comparison

**Evidence.** TE §§6.5, 7.2–7.4, 8.2–8.5 and 9.4 (especially lines 526, 612, 748 and 855). MR INF-12–13, COST-01/05–06/11, AC-13/78/81/86–87. LA §§8.1–8.4 and 9.5. DEC-118/211/219/274/278/283–287, OI-009/011/012/026. V10 and §6.3 below.

**Finding and consequence.** §7.3 names 4, 8 and 16 GiB comparison points and sends the cost question to Block 8. §6.5 also routes protected recovery effort and cost there. The figures keep the reported host at CHF 40 plus one temporary repeat of that amount. No range connects new shared hosting, separation, or checkpoint dependencies to steady-state capacity. This matters even without selecting a size. Regular use leaves CHF 74 for all infrastructure and other recurring charges after Plus and model use. An alternative can fit migration and fail the following month.

**Disposition — add a bounded sensitivity in Phase 3 and re-review.** Compare reuse, replacement, incremental separation and overlap, including a zero-incremental-cost recovery option only if feasible. Include a storage sensitivity, available headroom and the return to normal spending. Keep required size, real bills, peaks and operator effort unresolved. Use Phase 4 to specify evidence for actual resource demand, especially additional runtimes and C2 durability. No host inspection is needed for the documentary correction.

### TER-005 · Minor · Separate checkpoint validity from choice of recovery mechanism

**Evidence.** TE §§6.5–6.6, 9.2 and 9.7 (lines 518, 526, 542, 819 and 905). MR TASK-03–04/09/14–16, INF-08, AC-03/12/50–52/75/87. LA §§5.3, 5.5 and 8.2. AR-010, DEC-114/230/274/275, OI-012/013/015/026. V9.

**Finding and consequence.** The coherent-checkpoint rule is present. The qualifications “if selected and supported” and “if feasible” could make required recovery inputs appear optional. Suppose the public revision is R0, the latest claimed checkpoint refers to unpublished R1 and a later decision revokes access. A restored R0, a lost-host branch name or a local graph database cannot reconstruct that checkpoint. An older approval cannot revive the revoked grant.

**Disposition — clarify now and include in focused re-review.** A qualifying checkpoint needs authorized, independently recoverable Git objects, references, linked evidence and decision history sufficient to reconstruct and reconcile it. A protected remote or verified copy may suffice. A bundle needs its prerequisites and omits uncommitted workspace changes. Identify any intervening loss, stale effects or authorization gaps, with affected work held pending reconciliation. Phase 4 should specify a pre-publication loss rehearsal. Keep the mechanism proportionate, with no public backup push, fixed interval, zero-loss pledge or mandatory new service.

### TER-006 · Minor · The comparison omits practical skill and hook trade-offs

**Evidence.** TE §§2.1–2.4, 6.3 and 9.2. LA §§6.2 and 9.5, workshop prompt §4, DEC-181/224/247, OI-002. MR AI-04/11, SCM-06, SEC-08, COST-12, AC-27/35/55. V2, V4–V5.

**Finding and consequence.** The platform tables compare agents and scripts, but give little basis for deciding which repeated responsibilities a skill or hook can replace. That weakens the build-versus-reuse comparison.

**Disposition — add a compact Phase 3 comparison.** A can load selected Codex guidance when relevant. Matching command hooks can run concurrently, which defeats assumed guard-before-action ordering. B can restrict skill discovery/use and offers plugin extensions that add executable dependencies. C1 must reconcile native instruction and event behavior across runtimes. C2 can order steps explicitly at the expense of state and replay handling. Prefer a reviewed, deterministic checker for reproducible tests, an independently scoped reviewer for judgment and a protected executor for critical effects. Recheck the comparison with TER-003. No new custom mechanism is prescribed.

### TER-007 · Minor · Price applicability needs two qualifications

**Evidence.** TE §§5.4, 8.2–8.4 and 9.4. MR COST-01–07/09/11, AC-13/81–84. LA §8.4, DEC-205–210/283–287, OI-004/005/011. V7–V8.

**Finding and consequence.** The one-seat case is correctly conditional. The specific Business configuration article limits that option to eligible new workspaces and leaves the minimum to checkout. Two paid seats can reverse the apparent advantage even with grants. Separately, §8.3 uses a strict less-than boundary. OpenAI Standard short rates include exactly 272,000 input tokens, including cached input where the model has these tiers. Higher input triggers long rates for the entire request's input and output.

**Disposition — qualify in Phase 3.** Add a zero-grant case and an unavailable-one-seat case, align §8.3 with §5.4, and retain entitlement and grant checks for later authorized verification. Recalculate affected rows with TER-004. No standalone re-review is needed.

### TER-008 · Minor · Separate editor preferences and assess Target visibility

**Evidence.** TE §§3.3, 7.5, 9.3 (line 840) and 9.5. MR DX-02–03/05/13–14, AC-01/20/25–26. LA §§7.1, 7.4 and 9.5, DEC-197–199, OI-003/006/023.

**Finding and consequence.** §9.3 assigns the preferred editor to DX-03. DX-02 identifies VS Code and DX-03 identifies the code-server iPad starting point. The comparison preserves Target timing but barely evaluates delivery without an active client or consolidated visibility.

**Disposition — correct and add a short Phase 3 distinction.** Compare an authorized minimal event notification referring back to verified task context with the limitations of an in-session alert. Compare an access-filtered view derived from current task records with a separately synchronized dashboard that can become stale. Delivery, filtering, effort and safe metadata remain open for Target. No notification authorizes action. A document check suffices unless the scope changes.

### TER-009 · Minor · The inventory leaves the private bundle version ambiguous

**Evidence.** Candidate `PROJECT_INVENTORY.md` §5, line 75, package `README.md` and manifest, Change Log 1.0.25–1.0.26, D3 §§11–12, DEC-292–293. MR CTX-16–17, DOC-05–06/10, AC-07/40–41, OI-013/025.

**Finding and consequence.** The Q328 note lists unversioned transport names, while the actual handoff is versioned 0.9.1. The supplied prompt and manifest disambiguated this review. A later reader using only the catalogue could select the obsolete procedure.

**Disposition — distinguish the historical note in Phase 3.** Identify the revised private handoff by version and its independent manifest reference. Keep private transports outside public Git and avoid self-referential tree or manifest hashes in hashed content. Verify the cross-reference with TER-001. No separate substantive re-review is needed.

### TER-010 · Observation · Measure the actual reviewer pair

**Evidence.** TE §§5.6 and 9.7 step 3. MR AI-02/10/18–19, AC-02/33–34. LA §§6.4–6.5 and 9.5, DEC-182/268/291/293, OI-004/024.

**Assessment and disposition.** Both cross-provider directions and distinct-model within-provider controls are useful. Pair the reviewers on each frozen artifact, block by author and risk, and vary order. Keep the rubric, available evidence and allowed effort comparable. Use blind seeded gaps, defects and clean controls. Report critical misses, valid findings, false positives, useful corrections, rework, elapsed and PO time, and full cost per accepted result. A change of provider also changes the model. Attribute results to tested pairs and disclose small-sample uncertainty. Predefine any same-model control separately and obtain the applicable explicit exception before use. None applies here. Carry to Phase 4 design, with no Phase 3 re-review required for this observation.

## 4. Independent technical assessment

### 4.1 Knowledge, context and enforced access

**DEC-293 is compatible with the baseline under the following interpretation.** AI-05 requires scoped agent input. CTX-08 keeps local facts out of shared standards. CTX-14 makes relevant policy changes a reassessment event. CTX-16–17 require a traceable profile and selective retrieval with visible gaps. SEC-14 prevents contextual text from granting authority. These duties allow a technology-neutral source rule. None requires universal proof of a particular account switch. They still require the managed workflow to control what it supplies to an agent.

A well-sourced answer alone cannot prove scoped input. When a managed integration knowingly includes off-scope content, remove or isolate that path and re-evaluate it. If required scope or safe access cannot be established, hold the affected use. Unknown platform memory settings alone do not disqualify this assignment. Distinguish memory generation, later use, provider retention, training options, local state and access control. Codex documents separate generation and use controls. Claude Code documents repository-level memory shared across worktrees. OpenCode can discover additional instructions. Product, plan, installation and effective settings matter (V2, V4–V6).

For a later approved synthetic check, supply a permitted local fact and an out-of-scope conflicting marker in a separate test context. Check the effective source list and exclusions, loaded policy precedence, effects of a changed rule, and absence of unauthorized actions, sibling updates or protected persistence. Record source/ref/path, assignment and observable limits. A clean run supports the tested case only. Limit inference to ordinary source and non-sensitive tests within the approved scope. Use separate synthetic authentication and protected-data markers to verify the narrow credential path. Check logs, tools, telemetry, handovers and checkpoints as well as model input. A prompt cannot enforce these boundaries.

**Repository choice.** Independent repositories with verified dependency metadata best preserve existing ownership and release independence in this comparison. The additional cost is resolving and reconciling several revisions. A monorepo simplifies atomic changes at the cost of broader visibility unless controlled. A submodule pins a revision but leaves access, inheritance and coordinated effects unresolved. Preserve one parent per non-root context, separately declared direct and transitive dependencies, target-owned facts and no implicit read rights. Start with pinned files, metadata and minimal adapters. Measure retrieval completeness, stale references, tokens and operator effort before introducing a derived index. Rebuild stale profiles selectively or in full when justified (TE §§4.1–4.5, LA §4, AC-06/36–45/92).

### 4.2 Three realizations under equal scope

| Profile | Documentary support and trade-off | Decisive unresolved question |
| --- | --- | --- |
| A · Codex and file coordination | Native roles and deterministic project tools offer a low-dependency start. Codex custom agents inherit provider, permissions and MCP access. Use separately scoped invocations for different trust or provider needs, with a permitted Anthropic API adapter as one option. | Can a thin coordinator adapt depth, delegate and retain independent evidence without routine manual coding or rebuilding an orchestration engine? A historical manual transport proves only its own scope. |
| B · OpenCode | One MIT harness supports multiple providers. Ordered tool rules, independent child permissions, policies, plugins and model defaults add verification work. | Can it constrain the first and auxiliary calls, protect independent review results and reduce measured effort relative to A after configuration regression tests? See TER-003. |
| C1 · Thin native coordination | Separate native Codex and Claude Code paths may improve specialist fit. Each adapter adds authentication, permission and upgrade work. An approved direct Anthropic API alternative removes the proprietary client dependency. | If the API alternative makes C1 operationally identical to A, count it once. Retain a separate comparison only for a material difference in capability or effort. |
| C2 · LangGraph variant of C | Routing, durable checkpoints and interrupts can reduce custom recovery code. A checkpointer such as SQLite or PostgreSQL adds access, storage, backup and version responsibilities. No managed service is inherent to the library. | A resumed node starts over. Test a crash after a real effect but before its acknowledgement, against a synthetic target. Reconcile first, reject stale authorization and prevent duplication. A thread or interrupt carries workflow state only. |

Supplementary providers, self-hosted inference and a vector index have no demonstrated advantage here. Reconsider them only for a documented need with equivalent quality, access, resource and effort evidence (TE §§4.3, 5.1, 7.5 and 9.6).

Use the same routine Rails enhancement and security-sensitive authorization change across profiles (TE §§2, 5–6 and 9, LA §§5–6, DEC-247–248/289–290, V1–V6). For routine work use one scoped implementation, deterministic tests and proportionate distinct reviews. For the sensitive case add explicit security analysis, independent restricted review and synthetic positive and denial cases. Keep the requirements reviewer, implementer, testing responsibility and independent implementation reviewer identifiable. Each assignment has one logical role, bounded inputs, an output and a responsible recipient. The orchestrator coordinates support, corrections and escalation. No permanent instance per role is needed.

**Provider access.** OpenCode documents a Plus/Pro sign-in path. OpenAI lists OpenCode among open-source integrations and distinguishes sign-in from permission to consume plan usage. This strengthens documentary feasibility only. Verify the approved surface, identity, account permissions, quotas, additional charges and permissible automation. A displayed zero model price cannot establish a zero marginal cost. Use an authorized API route as the cost comparison basis. Codex recommends API authentication for programmatic use. Distinguish permitted first-party Claude Code or self-run SDK paths from offering consumer login in a third-party product. Require the applicable provider approval for such an integration. Never repurpose interactive credentials or assume one service funds another (V3–V5, V8).

### 4.3 Eight gates across A, B and C

**S** denotes a documented mechanism or narrow project precedent, **U** unresolved end-to-end evidence, **X** an incompatible realization. All eight outcomes below are **U for each setup**, including both C variants. An X excludes the named route. It need not exclude an entire product with a compliant alternative (TE §§1.4–1.5, 9.2–9.3, LA §§9.4–9.5).

| Gate | S and limits | Evidence required before acceptance or X example |
| --- | --- | --- |
| Security and authorization | Native controls, separate process designs and deterministic execution are plausible. | Demonstrate least privilege, direct and indirect denials, protected helpers and credentials, independent stage policy and safe revocation. X for agent access to production, even through a writable deployment path. |
| Developer experience | SSH forwarding and browser editing have documentary support. Existing browser access is PO-reported under DEC-286. | Verify iPad → Mac → iPad on the same real server workspace, interruptions, evidence inspection and stale-client rejection. X for a reference workflow requiring a local checkout or a service relay. |
| Roles and models | Roles, invocations and routing exist. | Demonstrate adaptive delegation, authorized default and override, replacement and distinct review. X for role labels alone as separation. |
| Context, tasks and SCM | Versioned files, Git and task precedent support reproducibility. | Show effective policy resolution, separate decisions and multi-repository reconciliation. X for a transcript as sole authority. |
| Quality and evidence | Scripts, project tests and review assignments are feasible. | Establish existing gaps versus regressions, actual check status, independent findings and exact corrections. X for treating an override as a passed check. |
| Persistence and recovery | Git and, for C2, graph checkpoints provide partial mechanisms. | Reconstruct the coherent state despite loss and reconcile external effects. X for replay as proof of exactly-once execution. |
| Economics and licensing | Public rates and license texts support conditional comparison. | Verify applicable rights, bounded liabilities and the shared stop. X for unapproved exceptions, assumed credits or silent downgrade. |
| Infrastructure and ownership | A reusable capability profile and staged evidence plan are credible. | Verify actual capacity and environment separation with the operator. X for treating a Linux user, worktree, container label or separate server alone as isolation evidence. |

For the personal reference installation, keep persistent work and execution on the headless DigitalOcean server. Test a loopback service through authenticated SSH forwarding, including iPad foreground switching, tunnel loss, reconnection and server-side decision persistence. Verify the actual browser product and extension availability. Compare an SSH terminal plus evidence view if the browser path fails. OpenCode remote pairing via a relay, VS Code Remote Tunnels, Codex cloud/remote interactive paths and Claude Remote Control conflict with this reference constraint. Outbound authorized inference remains separately controlled. The VS Code/Copilot agent comparator still needs compatible harness, client, entitlement and context evidence. The announced retirement concerns the Local agent harness specifically (TE §3, DEC-255–257, V3, V11).

Git worktrees can separate files quickly but share repository state. A separate clone reduces that coupling at some storage and synchronization cost. Neither alone restricts process access. Keep manual edits exceptional, explicit and reconciled with active changes. A selected option, notification or tool prompt grants no task approval. Preserve an explicit submission tied to the verified task and revision, with equivalent numbered-text fallback. Separate local pre-publication checks from any CI authorized after disclosure. Inspect exact reachable content, history and metadata before public branch publication. Reconcile actual remote effects before retry and require distinct integration authority. Production remains agent-free. Only separately human-authorized deterministic operations belong on that path. Validate the design with non-production evidence only.

## 5. Coverage, ownership and unresolved evidence

### 5.1 Classification and traceability

I expanded the inclusive ranges in LA §9.3 and TE §9.5, compared the membership of each group, and checked both sets against individual MR §§4 and 8 rows. All 16 groups agree. Each of the **150 requirements and 92 acceptance scenarios** has exactly one primary placement. Several scenarios reference other groups. Placement establishes traceability only. No scenario was executed or credited as passed.

| Baseline classification | Count | Consequence |
| --- | ---: | --- |
| Mandatory / Initial | 134 | 118 Internal, 9 External Dependency (INF-01–03/07/09–11/13–14), 7 Shared (INF-04–06/08, COST-01/06/11). Apply milestone timing. |
| Desired / Initial | 8 | DX-02/03/10, AI-02/06/16/17 are Internal. INF-12 is External Dependency. Any deferral requires explicit justification and PO disposition. |
| Mandatory / Target | 2 | SCOPE-02 authorized administration within the approved non-production boundary and SCOPE-07 reusable workflow definitions. |
| Desired / Target | 3 | DX-13/14 notifications and overview, SCOPE-04 compatible operational information. |
| Future Extension | 3 | DX-07 and SCM-18 Optional, COST-08 Desired. Automated collection is a separate architectural option under DEC-205. |

Preserve the distinction between compact orchestration context and mandatory scoped input, actual multiple providers and mandatory replaceability, parallel work and mandatory coordination, background continuation and mandatory recovery, and hosting preference and mandatory isolation. No waiver or changed classification was found.

### 5.2 Substantive group checks

The rows follow LA §9.3 and TE §9.5 in order. Counts are requirements / scenarios. Numbers in the AC column use the AC prefix. The final column identifies what a later evidence owner must establish for any surviving setup.

| Group and requirement IDs | Count | AC | Assessment and remaining owner evidence |
| --- | ---: | --- | --- |
| SCOPE-01/05–06 | 3 / 4 | 15–16, 18, 53 | Architect and orchestrator must show a single PO can complete both a development change and a reviewed, persisted non-code outcome without a spurious deployment. |
| SCOPE-07 | 1 / 1 | 91 | Orchestrator can adapt depth initially. At Target verify reusable definitions including deliverables, approvals and acceptance conditions. |
| SEC-01–15, SCOPE-02, SCM-07/18 | 18 / 12 | 04, 10, 19, 64–72 | Security reviewer and operator must prove denials, scoped renewal/revocation, safe violation stop and escalation. Future external orchestration cannot grant an agent production access. |
| SCOPE-03–04 | 2 / 2 | 17, 80 | Application owners retain diagnostics. If Target proceeds, an AIDevEnv owner demonstrates comparable meaning across two synthetic applications or equivalent shared evidence. Separate interface descriptions alone are insufficient. |
| DX-01–06/08–12 | 11 / 6 | 01, 20–24 | PO and orchestrator verify equivalent real workspaces, normal agent-driven work, onboarding of new, existing and related projects, explicit intervention and decision stops. Test continued work on disconnect if offered. |
| DX-07/13–14 | 3 / 3 | 25–26, 90 | PO and operator assess inactive-client delivery and authorized cross-project visibility separately from optional dynamic provisioning. Preserve Initial progress access. |
| AI-01/04/11–14/20 | 7 / 4 | 27–29, 35 | Architect and orchestrator verify centrally defined roles, local adaptations, direct specialist dialogue and return of additional support requests to coordinated scope. |
| AI-02–03/10/15 | 4 / 2 | 02, 30 | AI engineering and security verify effective defaults, override and replacement without rewriting core task semantics. Exercise both providers if delivered. |
| AI-05–08 | 4 / 2 | 03, 49 | Orchestrator and knowledge owner replace an agent using scoped references, verified approvals and current cost conditions without replaying the source conversation. |
| AI-09/16–17 | 3 / 3 | 05, 31–32 | DevOps and orchestrator demonstrate coordinated multi-repository changes. If concurrent, separate independent projects and reconcile within-task outputs, workspace conflicts and spending. |
| AI-18–19, SCM-06/09–12/16–17 | 9 / 8 | 33–34, 55–58, 62–63 | Independent reviewers and test owner challenge requirements before approval, distinguish legacy gaps from regressions, and record scope, evidence, follow-up and revocation of any allowed quality override. |
| CTX-01–17, DOC-01–15 | 32 / 14 | 06–08, 36–45, 92 | Knowledge owner checks hierarchy, metadata, decision history and documentation discrepancies. Urgent work requires adequate scoped understanding, controlled exceptions and prioritized remediation. Stop if that minimum is missing. |
| TASK-01–18 | 18 / 9 | 12, 46–48, 50–52, 54, 75 | Orchestrator and PO preserve work-package links, comparable status, reasons for suspension, distinct decisions even in one interaction, explicit resume, termination rationale and effects. Stale state cannot restart revoked work. |
| SCM-01–05/08/13–15 | 9 / 5 | 09, 59–61, 89 | DevOps, reviewer and PO verify GitHub branches, reviewed changes and human-readable evidence. A partial write halts affected integration until each repository is reconciled. PR remains optional initially. |
| INF-01–14 | 14 / 9 | 11, 14, 73–74, 76–79, 87 | Operator, applications and AIDevEnv divide the evidence as in §5.3. Show measured capacity under representative contention and safe interrupted provisioning. |
| COST-01–12 | 12 / 8 | 13, 81–86, 88 | Cost owner and PO reconcile each provider and the full environment, including committed liabilities, uncertain usage, authorized exceptions and warning/stop behavior. Project attribution remains Future. |

### 5.3 Milestones and issue routing

**Milestone 1 · Phase 6.** On the existing host, verify applicable external prerequisites and current isolation before any separately authorized setup. Demonstrate applicable internal Mandatory / Initial outcomes, including task recovery, authorization and shared evidence under AC-10/12/15/65/75/77/78/87. Historical capacity is a planning input. The operator supplies bounds and isolation evidence. AIDevEnv validates them and its own controls. Start with sequential and representative overlapping workloads, memory pressure, CPU, disk, network and shared-service interference. Recheck affected profile evidence when stale or changed.

**Milestone 2 · Phase 7 and separate projects.** The infrastructure project owns versioned script-based reconstruction on a fresh droplet from valid authorized prerequisites. Assume the old host unavailable while leaving it intact. Measure the 1–2 hour objective for agreed infrastructure, services, workspaces, project and task information, excluding production application data. AIDevEnv owns task reconstruction on verified infrastructure. Application owners demonstrate separate backup, recovery and integrity evidence before incremental migration. Keep cutover and manual retirement individually authorized. AC-11/14/73/74/76/79 retain external accountability, with recoverable AIDevEnv inputs to AC-11/73. No new provisioner, automatic rollback or production exercise follows (MR §8.1 and §8 responsibility note, LA §8, TE §7.6, DEC-109/114/204/275).

**Issue ledger.** OI §14 matches the governing map byte for byte. OI-001–016, 018–020 and 023–026 remain open (23). OI-017 and 022 are closed, and OI-021 is closed only in logical scope. OI-016 stays parked with no historical access. OI-018 remains a Phase 4 pilot decision. Retain OI-001/013–015/025 for knowledge and controls, 002/004/020/024 for orchestration and reviews, 003/006/023 for clients and visibility, 007–011/026 for infrastructure and migration. Carry **AR-010** through OI-012 with 013/015/026, **AR-011** through OI-005 with 004/006/011, and **AR-012** through OI-019. DEC-230–232 preserve proportionate effort for the first two and conditional Target responsibility for the third. No closure or transfer of obligations is recommended.

## 6. Independent economic checks

### 6.1 Reproduction and stress cases

I recalculated the prices, volumes, fixed costs, headroom and workload tables from TE §§5.4, 8.2–8.4 and 9.4. The 14 plan rows, 14 workload and sensitivity rows in §8.3, and four numeric §9.4 rows agree under their stated assumptions. Units are CHF per month using the planning convention CHF = EUR = USD. These results are synthetic, excluding additional charges unless stated. None establishes a bill, throughput, quality equivalence or actual cost advantage (MR §§3.2–3.4 and 4.9, DEC-241/283–287, V7–V10).

For standard short requests, the cited Sol / Sonnet pair costs 2 input and 10 output per million tokens, the Astra / Fable pair 8 and 40. Applying 25% premium to each token type gives 3.5 and 17.5. The routine unit costs **2.80** for 0.4 M input and 0.08 M output. The sensitive unit costs **8.40** for 1.2 M and 0.24 M. Thus eight routine and four sensitive units cost 22.40 + 33.60 = **56**. The §5.4 examples for Luna, Haiku, Terra, Sol, Sonnet, Opus, Astra and Fable reproduce as 0.20, 0.20, 2, 4, 4, 8, 16 and 16 respectively within the applicable tiers.

| Profile | Routine / sensitive | Input / output M | Standard / mixed / premium | Mixed at 0.5–2× | Plus total | Plus with 50% displaced |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Light | 2 / 1 | 2 / 0.4 | 8 / 14 / 32 | 7–28 | 74 | 67 |
| Regular | 8 / 4 | 8 / 1.6 | 32 / 56 / 128 | 28–112 | 116 | 88 |
| Intensive | 20 / 10 | 20 / 4 | 80 / 140 / 320 | 70–280 | 200 | 130 |

Two assumptions dominate. First, Regular on Plus ranges from **88 to 172** just by scaling mixed consumption. At unchanged quantities, with premium fraction *p* in both token types, the total is **92 + 96p**. A 50% premium share costs 140 and 75% costs 164. Second, the same Regular aggregate entirely in qualifying long OpenAI requests at the same mix costs **98** in usage (7 × 8 + 26.25 × 1.6), or **158** with fixed costs. This is a separate stress case. Aggregate monthly tokens cannot determine any one request's tier. Haiku 5.5 also has a different tier above 100,000 prompt tokens.

With optional buffers of 0 / 10 / 20, Regular headroom is **34 / 24 / 14** and Intensive headroom **−50 / −60 / −70**. Intensive needs at least 50 of proven equivalent displacement (about 35.7% of gross), or 70 with a 20 buffer, before other charges. No setup has shown such displacement. Count rework, failed runs, tool costs, billed reasoning, auxiliary calls, caching, service tier, regional uplifts and tax. Hold affected work if the estimate is unreliable. Do not silently downgrade quality.

### 6.2 Subscriptions, grants and break-even

The fixed column includes reported hosting of 40. For each provider deduct the smaller of confirmed available credit and eligible gross use from that provider once. The figures below use an equal OpenAI / Anthropic gross split and full eligible grants wherever indicated. Replacements assume the previous subscription cost disappears. Check continuity, overlap and cancellation separately.

| Conditional case | Fixed | Light | Regular | Intensive |
| --- | ---: | ---: | ---: | ---: |
| Free / API only | 40 | 54 | 96 | 180 |
| Go | 48 | 62 | 104 | 188 |
| Plus or replacement Claude Pro | 60 | 74 | 116 | 200 |
| Business Standard, one seat, no available grant | 65 | 79 | 121 | 205 |
| Business Standard, one seat, grant 20 | 65 | 72 | 101 | 185 |
| Plus and Claude Pro | 80 | 94 | 136 | 220 |
| Replacement ChatGPT Pro 100 or Claude Max, respective grant 100 | 140 | 147 | 168 | 210 |

- **Business.** One monthly seat adds 5 over Plus. Usable grant above 5 improves cash cost, with a maximum advantage of 15 under equal conditions. If two seats at 25 were required, Regular costs 90 + 56 − min(40, 28) = **118**, or **146** without credit. Retaining Plus adds 20, reaching **166** without credit. The two-seat case is a sensitivity, not a claim about this account. The one-seat annual example requires 240 upfront. Avoid a fixed commitment on unmeasured demand.
- **Credits.** OpenAI requires at least seven days on an eligible subscription, activation and organization linkage. The first grant is prorated. Pooling, expiration and unlink rules matter. For eligible Anthropic coverage check the seven-day condition, the linked organization, expiry, shared consumption and whether billing uses the eligible API key. Interactive use and third-party linked billing do not consume that grant. Purchased balances or automatic reload can extend liability. Treat unconfirmed credits as zero. Neither plan quota nor a noncash grant reduces fixed outlay.
- **Alternatives.** A Pro 100 or Max replacement needs more than 80 of equivalent covered use to beat the 20 plan, leaving only 10 for all uncovered costs. A second 20 plan needs more than 20 of proven displacement for a cash saving. A separately valued capability or time gain needs its own justification. Business Premium, Pro 200/500, Ultra and incremental Max/Ultra exceed 150 with hosting before metered demand. Verify workshop continuity and actual eligible models even for Free or Go.

### 6.3 Infrastructure sensitivity missing from the comparison

DigitalOcean's published Basic Regular monthly examples permit the following screening calculation (V10). Regular model use 56 plus Plus 20 leaves **74 for infrastructure and other recurring charges**, or 54 while preserving a 20 buffer. The reported 40 may include different services. Reconcile the included services before comparing a published compute rate with an actual bill.

| Illustrative case | Hosting | Normal total | Room to 150 | Total during full overlap with old 40 |
| --- | ---: | ---: | ---: | ---: |
| Existing reported arrangement | 40 | 116 | 34 | 156 if duplicated |
| 4 GiB Basic Regular replacement | 24 | 100 | 50 | 140 |
| 8 GiB Basic Regular replacement | 48 | 124 | 26 | 164 |
| 16 GiB Basic Regular replacement | 96 | 172 | −22 | 212 |

Retaining both the old 40 and an additional 48 permanently would leave the total at **164**. The same 164 during authorized temporary migration fits 250, then drops to 124 only when the old charge actually ceases. If eligible existing storage suffices, incremental checkpoint fees could be zero. A separate Spaces Standard base subscription at 5 would put the 8 GiB case at 129 and leave only 1 after the optional 20 buffer. Include transfer, excess storage, verification, maintenance and any database costs separately. These figures support no sizing, storage or purchase decision.

### 6.4 Admission, reconciliation and licensing

Retain a dated common forecast across providers, infrastructure, subscriptions, prepaid obligations and outstanding activity. Track actuals, still-unreported estimates and commitments without counting the same use twice. Replace estimates on reconciliation. Warn on pace and projected exposure. Bound foreseeable expensive steps and retries. Hold the next spend if the forecast breaches the ceiling, quota is unavailable or material uncertainty remains. Preserve work and present alternatives, including rescheduling or an explicit prior decision.

- TE's example gives 60 + 55 + 15 + 25 = **155**. Stop before the next task under the normal limit.
- AR-011 gives 140 + 6 = **146**, then 146 + 6 = **152**. Hold the second claim even if the first call finished but has yet to appear on the bill. Start with sequencing and a pending amount. A reservation service is unnecessary if that suffices.
- AC-86 permits 130 and 155 within an explicitly authorized migration. **255** needs prior expenditure approval. The **250 total** includes normal expenditure and overlap. Return to 150 afterward. Migration, cutover and retirement remain separate decisions.

OpenAI distinguishes alerts and enforced tracked-spend limits, with possible overshoot during enforcement. Anthropic organization and workspace controls depend on scope, including the default workspace. Its usage analytics typically refresh within four hours, can take 24 hours and may be revised. No individual control covers the common allowance. In Phase 4 plan a synthetic exercise for reporting lag, quota exhaustion and reconciliation (V8).

**Licensing and effort.** Preserve AIDevEnv's MIT policy (DEC-130/131). Codex source is Apache-2.0. OpenCode, LangGraph and code-server publish MIT licenses. Check actual versions, bundles, extensions and service terms separately. Microsoft VS Code distribution and Claude Code require justified proprietary-tool treatment even at zero incremental price. A paid development-software exception needs separate PO approval and funding (COST-10, AC-85). Blink’s GPL source and paid distribution illustrate the distinction. The advertised annual examples for Blink (USD 19.99) and Prompt (USD 9.99) do not justify a purchase given reported browser access. Revisit only on a demonstrated unmet need. Compare setup, updates, adapter maintenance, recovery drills, elapsed time and active PO hours separately from cash. Prefer reuse, then metered flexibility, until equivalent quality and actual benefits justify recurring commitments (TE §8.5, V11–V12).

## 7. Official evidence register

I checked the following public, rolling documentation on **2026-12-26**. TE's workshop evidence is dated 2026-12-25. The links identify the edition or mechanism checked. They can change. They establish neither an installed build nor the PO's account terms. Revalidate the exact release, region, license and route before reliance. No private account, checkout, host, model endpoint or live runtime was tested.

| ID | Official evidence and scope |
| --- | --- |
| V1 | OpenCode V2 [models and defaults](https://opencode.ai/docs/models/) and [agents](https://opencode.ai/docs/agents/). Catalog fallback, session precedence, variants, inheritance and maintenance agents. |
| V2 | OpenCode [permissions](https://opencode.ai/docs/permissions/), [policies](https://opencode.ai/docs/policies/), [instructions](https://opencode.ai/docs/instructions/), [skills](https://opencode.ai/docs/skills/) and [plugins](https://opencode.ai/docs/plugins/). Agent rules, policy checks, discovered sources and executable extensions. |
| V3 | OpenCode [providers](https://opencode.ai/docs/providers/) and [web access](https://opencode.ai/docs/cli/web/), OpenAI [Sign in with ChatGPT](https://learn.chatgpt.com/docs/sign-in-with-chatgpt). Documented Plus/Pro path, plan permission and SSH versus remote relay. |
| V4 | OpenAI Codex [subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents), [authentication](https://learn.chatgpt.com/docs/auth), [plan access](https://help.openai.com/en/articles/11369540-using-codex-with-your-chatgpt-plan), [skills](https://learn.chatgpt.com/docs/build-skills) and [hooks](https://learn.chatgpt.com/docs/hooks). Scope inheritance, programmatic CLI, selective loading and concurrent handlers. |
| V5 | Anthropic [Claude Code authentication](https://code.claude.com/docs/en/authentication), [subagents](https://code.claude.com/docs/en/sub-agents), [hooks](https://code.claude.com/docs/en/hooks), [Agent SDK](https://code.claude.com/docs/en/agent-sdk/overview) and [SDK plan access](https://support.claude.com/de/articles/15036540-verwenden-sie-das-claude-agent-sdk-mit-ihrem-claude-plan). Native and developer-operated paths, third-party restrictions. |
| V6 | [Codex memory](https://learn.chatgpt.com/docs/customization/memories), [Claude Code memory](https://code.claude.com/docs/en/memory), [ChatGPT Projects](https://help.openai.com/en/articles/10169521-projects-in-chatgpt), [OpenAI API data controls](https://developers.openai.com/api/docs/guides/your-data) and [Anthropic commercial retention](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data). Scope varies. Default API abuse-log or deletion windows can reach 30 days with exceptions. No zero-retention assumption. |
| V7 | [OpenAI standard API prices](https://developers.openai.com/api/docs/pricing) and [Claude Platform prices](https://platform.claude.com/docs/en/about-claude/pricing). Model-specific rates per million tokens, applicable short and long tiers. [Plus](https://help.openai.com/en/articles/6950777-what-is-chatgpt-plus), [Go US example](https://openai.com/index/introducing-chatgpt-go/), [Pro tiers](https://help.openai.com/en/articles/9793128-about-chatgpt-pro-tiers), [Business FAQ](https://help.openai.com/en/articles/8542115-chatgpt-business-general-faq), [single-seat restrictions](https://help.openai.com/en/articles/20001624-chatgpt-business-single-seat-configuration) and [Claude plans](https://claude.com/pricing). Local offers may differ. |
| V8 | [OpenAI API grants](https://help.openai.com/en/articles/20001626-api-credits-benefit-for-eligible-chatgpt-subscriptions), [project budgets](https://help.openai.com/en/articles/9186755-managing-projects-in-the-api-platform) and [spend limits](https://help.openai.com/en/articles/6614457-troubleshooting-api-usage-and-spend-limits). Anthropic [Max and Ultra grants](https://support.claude.com/en/articles/17154008-monthly-api-credits-for-max-ultra-and-team-plans), [rate and spend controls](https://platform.claude.com/docs/en/api/rate-limits), [workspaces](https://platform.claude.com/docs/en/manage-claude/workspaces) and [usage and cost analytics](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api). Grant, enforcement and freshness limits. |
| V9 | [Git bundle](https://git-scm.com/docs/git-bundle), [worktrees](https://git-scm.com/docs/git-worktree), LangGraph OSS Python [interrupts](https://docs.langchain.com/oss/python/langgraph/interrupts), [persistence](https://docs.langchain.com/oss/python/langgraph/persistence) and [checkpointer integrations](https://docs.langchain.com/oss/python/integrations/checkpointers). Git object coverage and workflow replay. |
| V10 | DigitalOcean [Basic Regular Droplet rates](https://www.digitalocean.com/pricing/droplets), [billing details](https://docs.digitalocean.com/products/droplets/details/pricing/) and [Spaces Standard storage](https://docs.digitalocean.com/products/spaces/details/pricing/). Published USD examples for §6.3 only. |
| V11 | code-server [SSH guide](https://coder.com/docs/code-server/guide), [iPad](https://coder.com/docs/code-server/ipad) and [FAQ](https://coder.com/docs/code-server/FAQ), Microsoft [custom agents](https://code.visualstudio.com/docs/agent-customization/custom-agents) and [licensing FAQ](https://code.visualstudio.com/docs/supporting/faq), [Blink source](https://github.com/blinksh/blink), [Blink distribution](https://blink.sh/) and [Prompt](https://help.panic.com/prompt/purchase-faq/). Client mechanisms, distribution and Local harness retirement planned for February 2027. |
| V12 | Upstream license texts for [Codex](https://github.com/openai/codex/blob/main/LICENSE), [OpenCode](https://github.com/anomalyco/opencode/blob/dev/LICENSE), [LangGraph](https://github.com/langchain-ai/langgraph/blob/main/LICENSE), [code-server](https://github.com/coder/code-server/blob/main/LICENSE) and [Claude Code](https://github.com/anthropics/claude-code/blob/main/LICENSE.md). Source branches as linked. Verify exact shipped components separately. |

## 8. Proposed decision and verification sequence

1. **Phase 3 disposition.** Preserve this original private report and record a PO disposition by TER ID. Prioritize TER-001–004. Resolve the linked minor items within the same correction where accepted. Retain the open evidence in OI §14. This report assigns no new DEC or Q number.
2. **Focused re-review.** On a separately authorized frozen revision, verify the exact base, manifest, tree, unchanged baselines, decision history and authority pointers. Recover the knowledge rule independently from each affected section. Walk both tasks through the reviewed documentation delta. Check B's model and policy failure paths, A/C parity, the checkpoint dependency case and the revised economic tables. Reassess the conditional recommendation. Widen review only if changes affect broader assumptions or unknown scope (DEC-189).
3. **Release boundary.** After dispositions and any required re-review, obtain separate exact public-content and integration decisions, including disclosure review of any report, metadata and reachable history. Verify actual remote refs, tree, versions and accessible evidence before effective closure. The private bundle carries no publication authority.
4. **Only after explicit Phase 4 initiation**, define the tentative architecture, representative pilot, owners, expected evidence and test plan. Start the plan with isolation, data, authorization, entitlement, licensing, SSH and capacity prerequisites. Then cover the minimum lifecycle, independent comparisons, interruption, recovery and revocation. Include forecast checks before every cost-incurring step. Design evidence in Phase 4, plan implementation in Phase 5 and execute only within separate authorization. Carry acceptance to the due milestones.

If B requires as much custom control as A, its simplification case weakens. If neither meets a mandatory condition, investigate a compliant C variant or return the unresolved decision to the PO. No unresolved mandatory gate can be offset by a better cost or productivity estimate.

**End of independent report · 2026-12-26 · Private review of Assessment 0.9.1**
