# AIDevEnv — Independent Phase 2 Logical Architecture Review

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Independent architecture review report |
| Version | 1.0.0 (first issue of this report) |
| Last Updated | 2026-12-24 |
| Status | Private review completed. Changes and focused independent re-review recommended before release. PO dispositions pending. |
| Owner | Product Owner (custody and disposition) |
| Purpose | Assess Logical Architecture 0.8.0 against Requirements Baseline 1.0.0 and the approved decision record, including suitability for Phase 3. |
| Review date | 2026-12-24, day precision |
| Review responsibility | Independent Software Architecture Reviewer |
| Review mandate | Supplied reviewer prompt 1.0.0, Q252–254 and Q256, initiated by the Product Owner (PO) |

## 1. Executive assessment

**Return the candidate for two focused corrections before release.** Its division of responsibilities, trust boundaries, staged acceptance and technology comparison method provide a sound basis for Phase 3 once the PO has resolved the findings and verified the release conditions. Neither correction requires a new component, a new product requirement or a redesign of the seven integrated blocks.

| Priority for the PO | Findings | Recommended disposition |
| --- | --- | --- |
| 2 blocking logical defects | AR-001–002 | Restore the mandatory first task for incomplete onboarding. Assign responsibility for establishing the quality baseline and using it to distinguish existing gaps from regressions. Independently re-review both corrections. |
| 7 non-blocking improvements | AR-003–009 | Tighten the provider boundary, automation assessment, diagrams, software exception rule, phase timing and handoff documentation. Decide each item explicitly. |
| 3 later-phase assessment/evidence questions | AR-010–012 | Carry the questions into existing issue routes. Require evidence at the applicable gate. No implementation evidence is due from this document review. |

**Consider a routine enhancement to an incompletely documented application.** As written, the architecture could give the enhancement priority, retain a general note about legacy gaps and produce a passing check on the change. The baseline requires the initial knowledge work first unless a more urgent task exists. It also requires an observed quality baseline where feasible, with a way to distinguish old gaps from newly introduced ones. An urgent fix can still proceed once the affected scope, risks, dependencies and controls are understood and the applicable approvals are in place.

The independent findings are ready for PO disposition. Model diversity for this particular review is **unverified** (§2.1). The report supplies no release, publication, integration, closure, spending or phase-start authorization. No acceptance scenario was executed.

## 2. Evidence and limits

### 2.1 Independence and authority

The reviewer evaluated the supplied target in a separate review context, without participating in its drafting or using workshop dialogue, prior conversations, memory, historical Space material or other private packages as evidence. The review used the supplied instructions, the exact candidate and read-only public GitHub evidence. The preparation results were checked independently.

The available reviewer identification is **Codex, GPT-6 family**. The exact deployed model, version and routing identifier were unavailable. The reviewed materials do not establish the drafting model. Neither a different model nor same-model use can be verified. No exception is inferred. Preserve this limitation with the report. Before crediting the different-model standard, the coordinator should record verifiable or PO-confirmed identities. If same-model use is established, apply DEC-182/217 and the reviewer mandate, requiring a different-model review or a justified, explicitly PO-approved exception with independent responsibility and context. Q155 concerns observed project-instruction behavior only. It supplies no model evidence or direct settings-store verification.

### 2.2 Verified identity

| Object | Independent result |
| --- | --- |
| Current authority | [HVboom/AIDevEnv](https://github.com/HVboom/AIDevEnv), public, repository ID `1503540042`, default and governing ref `refs/heads/main` |
| Main and `phase2/block-07-infrastructure-cost` | [7ae2276c0fa44017e33a243e1171627dbbbfbfe7](https://github.com/HVboom/AIDevEnv/commit/7ae2276c0fa44017e33a243e1171627dbbbfbfe7) |
| Block 7 parent and tree | Parent `942494437d0305f22c521a11fe4ade7ce137e16e`, tree `e3155bee929bd45cf019a854ac891c5bc42978a9` |
| Adapted public requirements edition | `v1.0.0-public` → [4339d168c7834ff4b6a38e8a801a58139af1b3da](https://github.com/HVboom/AIDevEnv/commit/4339d168c7834ff4b6a38e8a801a58139af1b3da), Master Requirements document 1.0.2, blob `f0252f86acc23a4291b622563a8ea07067aa5a54` |
| Private target | Logical Architecture 0.8.0, tree `332089f2a8a8f6f2d71dd859aae6500967bf4f20`, architecture blob `0aeecf0fc84ede070292319c27ae29b4a3031fb7` |
| Candidate Master Requirements | Document 1.0.14, blob `72e7d7e9533377e95de874afe398b765fa706349`, approved requirements remain 1.0.0 under DEC-125 |
| ZIP SHA-256 | `593984ac3b6be5a20dc4c93a3ebcb7b56843a1de24f73671e6b0dab7a59d9da0` |
| Manifest SHA-256 | `df0e7cc274c41307a57bfb55db1870c97780972b4586bd52ddceab15fb0f3a6f` |
| Patch SHA-256 | `b26f738b8ca3ce4c74eb23fc332b7206b734da069e7f9a73554f6722e89443e5` |
| External and packaged prompt SHA-256 | `599e51fff3cb803a830425eb0e5c67474a8884f0e283aacce1e3ca8e2a59dc61`, byte-identical |

The public tag identifies the adapted edition. No comparison to historical Space bytes was made. The seven recorded checkpoint commits, trees and single-parent sequence agree with GitHub from the Q158 closure commit `90b1ebffda66f981b06c66a0b20b1cf88b98cb26` through Block 7 (DEC-140/151/164/179/191/201/214). A final read-only check confirmed the same main, Block 7 and tag targets. The private Block 8 decisions record Q250–256. The PO authorized preparation and initiated this review. The proposed architecture baseline 1.0.0 remains unreleased.

### 2.3 Source key and scope

Paths below are relative to `AIDevEnv_Phase2_Review_Candidate/candidate/` in the ZIP and to the public repository root where available. Finding references use these keys and candidate line numbers counted from 1. The package root README, `REVIEW_MANIFEST.json`, `SHA256SUMS`, `candidate.patch` and the supplied reviewer prompt define the transport and assignment.

| Key | Path | Public base → private target |
| --- | --- | --- |
| LA | `AIDevEnv_Logical_Architecture.md` | 0.7.0 → 0.8.0, all chapters reviewed |
| MR | `AIDevEnv_Master_Requirements.md` | 1.0.13 → 1.0.14, including all §4 rows and §8 scenarios |
| D2 | `decisions/AIDevEnv_Phase2_Decision_Log.md` | 1.0.13 → 1.0.14, including DEC-214–220 |
| D1 | `decisions/AIDevEnv_Phase1_and_Bootstrap_Decision_Log.md` | 1.0.7 unchanged, selected decisions and full row preservation |
| OI | `AIDevEnv_Open_Issue_Log.md` | 1.0.13 → 1.0.14, §14 and relevant handoffs |
| Rules | `DOCUMENTATION_RULES.md` | 1.0.11 → 1.0.12 |
| Summary | `AIDevEnv_Phase2_Completion_Summary.md` | New 0.1.0 candidate |
| P3 | `AIDevEnv_Phase3_Starter_Prompt.md` | New 0.1.0 draft, assessed without invocation |
| Navigation | `README.md`, `PROJECT_INVENTORY.md`, `PROFILE.md` | 1.0.14 → 1.0.15, 1.0.16 → 1.0.17, 1.0.14 → 1.0.15 respectively |
| Workshop | `AIDevEnv_Phase2_Starter_Prompt.md`, `AIDevEnv_Change_Log.md` | 1.0.11 → 1.0.12 and 1.0.13 → 1.0.14, relevant scope and checkpoint |
| Governance | `AIDevEnv_ChatGPT_Project_Instructions.md`, `AIDevEnv_TASK_001_Repository_Bootstrap.md` | 0.3.1 with payload 0.3.0 and 0.5.8, selected authority, closure and retrospective records |

### 2.4 Independent verification

- The ZIP passed integrity and path checks. All 30 entries listed in `SHA256SUMS` matched, covering every package file except the checksum list itself. All 26 candidate paths, lengths, SHA-256 values, Git blob IDs and modes matched. Reconstructing the tree from the files and modes produced the expected private tree.
- The recursive public tree was complete. Downloaded governing documents matched their GitHub blob IDs. Unchanged paths were matched by object ID and mode. The reconstructed base tree matched. Applying the patch to an isolated copy of the affected base documents reproduced all 12 changed or new Markdown files byte for byte. The other 14 paths were identical. The delta was 302 additions and 33 deletions. LA §§2–8 were already present verbatim on main. The review covers these chapters as well as the new consolidation.
- All changed documents' relative file targets resolved. A limited independent pattern check of added lines found no obvious credential markers. This cannot establish public disclosure readiness, metadata or reachable-history safety. Diagram semantics were reviewed without rendering. Repository scripts were neither studied as implementation evidence nor executed.
- All 131 earlier and 82 existing Phase 2 decision rows were preserved. Seven additions extend the continuous sequence to DEC-220. All 26 current issue IDs and statuses agree, with 23 open and OI-017/021/022 closed at their recorded scope. Only OI-015's action text changed in §14, replacing the pending Block 7 reassessment with its outcome and retained technical work.
- **No mismatch was found in the preparation claims independently checked.** The metadata defect in AR-009 is outside the stated count, digest and link checks. Matching digests establish identity relative to the supplied references. They do not authenticate an author or prove runtime behavior.

## 3. Coverage and architectural assessment

### 3.1 What the counts establish

I compared the ordered requirement and acceptance rows, including their original links, as bytes across the tag, working main and candidate. All **150 requirement rows and 92 scenario rows** agree. Expanding the inclusive ranges in LA §9.3 produced exactly one primary assignment for each ID across 16 groups, with no gaps, duplicates or unknown IDs. The classification totals were unchanged.

| Classification | Initial | Target | Future Extension |
| --- | ---: | ---: | ---: |
| Mandatory | 134 | 2 | 0 |
| Desired | 8 | 3 | 1 |
| Optional | 0 | 0 | 2 |

Delivery responsibility totals **133 Internal, 10 External Dependency and 7 Shared**. INF-04–06/08 and COST-01/06/11 are Shared. The other ten INF requirements are External Dependency. This distinction matters for both acceptance milestones.

I expanded the MR §8 reference column into **398 distinct scenario–requirement pairs**. For AC-04/08/09/11/14, a bare number after a comma inherits the preceding family. Conditional links are included. Every requirement has at least one link. Of these pairs, 257 stay within one primary group and 141 cross groups. **63 scenarios span groups.** For TASK-05, TASK-08 and TASK-09, all linked scenarios sit elsewhere, respectively AC-03/49, AC-08/43 and AC-66/68.

This confirms the usefulness and the limit of the compact index. Keep it. For each comparison or test, follow the original MR links in both directions. A look-up derived from those references can do this without a second maintained matrix. A scenario can exercise several requirements while providing only part of the evidence for one of them.

### 3.2 Substantive review of the 16 primary groups

The rows follow LA §9.3 in order. Counts refer to primary assignments. The assessment also reflects the cross-group obligations above. The counts measure coverage only.

| Area | Requirements / ACs | Assessment against the governing contract |
| --- | ---: | --- |
| Scope and lifecycle | 3 / 4 | §§1–2 and 5.7 allow one PO to complete code and non-code tasks. AC-15 spans both milestones. AC-16/53 do not require irrelevant integration or deployment. |
| Reusable workflow definitions | 1 / 1 | §5.1 separates Initial adaptation and criteria from Mandatory / Target SCOPE-07 and AC-91. No workflow engine is required. |
| Security and environment boundaries | 18 / 12 | §§2.5 and 3 separate authorization, identity, technical enforcement and observed effects. Dependencies, prompts and quality exceptions confer no access. There is a distinct staging context with contrasting policies, deterministic rehearsal and bounded AI validation. Production stays agent-free even through privileged indirect paths. Clarify external provider transfers in AR-003. |
| Operations and standards | 2 / 2 | §§2.2 and 8.5 keep diagnostics with applications. AC-17/80 distinguish current ownership from future compatibility. Preserve internal accountability for the latter under AR-012. |
| Clients, intervention and onboarding | 11 / 6 | §7 ties iPad and desktop to the same actual task, workspace, revisions and evidence. Reconnect alone cannot restart work. Explicit intervention suspends conflicting writes and preserves actual effects. DX-10 may be deferred with justification and PO approval. See AR-001–002. |
| Future environments and visibility | 3 / 3 | §§7.4, 8.1 and 9.2 separate DX-07 from required reference provisioning. DX-13/14 remain Desired / Target. Notifications give a route to the verified task. They cannot approve work. |
| Roles and adaptive orchestration | 7 / 4 | §6 assigns one role per specialist assignment, keeps additional delegation coordinated and preserves direct PO interaction. Skills and instructions guide work, hooks invoke it and tools perform bounded operations. No fixed agent count or custom engine follows. |
| Model and provider selection | 4 / 2 | §§6.4 and 8.4 cover defaults, scoped PO/orchestrator override, suitability, cost and escalation. AI-10 requires replaceability even with one provider. Exercise multiple providers only when AI-02 is delivered. A subscription alone establishes no API entitlement. |
| Context, handover and replacement | 4 / 2 | §§4.4, 5.3 and 6.3 link scoped assignments, evidence and recoverable files. AC-03/49 need recovery and actual replacement with valid authority. A smaller context alone cannot demonstrate either. |
| Cross-repository coordination and concurrency | 3 / 3 | §§5.6, 6.1 and 7.2 retain mandatory ordered coordination even when AI-16/17 are deferred. Independent work needs compatible writes, scope and resources. AR-011 tests the shared financial limit. |
| Quality and independent reviews | 9 / 8 | §§5.4 and 6.5 separate actual results, scoped risk acceptance, authority and independent judgment. AI-18 review precedes approval. AI-19 retains independent review with the DEC-182 model standard. The legacy baseline and automation evidence need attention in AR-002/004. |
| Knowledge and documentation | 32 / 14 | §4 separates single-parent inheritance, dependency declarations and grants. Mandatory policies accumulate. Local defaults cannot affect siblings. Product and user knowledge, decisions, issue history and task evidence have distinct purposes. Templates and metadata confer no authority. See AR-001 and AR-009. |
| Task state, recovery and closure | 18 / 9 | §5 separates lifecycle, execution, approvals, integration, delivery and workflow. Intent and actual effects support safe reconciliation. Revocation stops affected work. Termination preserves results and unmet needs. See AR-005/010. |
| Source control and integration | 9 / 5 | §§5.4–5.7 and 9.2 retain GitHub, normal branches, optional PR, exact reviewed scope, PO authorization and per-repository verification. Partial or unknown effects stop dependent work. Public upload, integration and production each retain their own controls. |
| Infrastructure and recovery | 14 / 9 | §§2.4 and 8.1–8.3 separate the generic capability boundary from the reference project. Verify isolation before current-host setup. Reuse valid evidence with targeted requalification. Fresh-host restoration includes usable services, projects and task state within the 1–2 h target, excluding production data. Preserve the old host during rehearsal. |
| Cost and controlled stopping | 12 / 8 | §8.4 retains provider-level visibility, estimates, lag, commitments, warning, stop and reconciliation from Initial delivery. CHF 150/month normally, CHF 250 total/month during explicitly approved migration, then CHF 150. Prior approval is required above the applicable ceiling. Quotas, spend and model suitability are distinct. See AR-006/011. |

### 3.3 Handoff and proportionality

LA §§9.4–9.6, Summary §§3–4 and P3 §§1–5 provide a workable sequence. Compare at least three complete setups for minimal incremental cost, balanced trade-offs and sustainable productivity within budget. Apply every applicable mandatory requirement to each setup before ranking. A confirmed conflict excludes the setup absent a valid change decision. An unresolved mandatory item can remain under investigation and cannot count as passed. Separate evidence quality, entitlement, licensing, effort, cost ranges and constraints. Numerical weighting remains optional.

Keep the phase boundaries. Phase 3 assesses feasibility and economics. Phase 4 selects a tentative architecture and specifies the pilot, tests and accountable evidence. Phase 5 plans implementation. Actual setup, operation, migration and any earlier bounded verification require their own authorization. OI-016 stays parked. OI-018 leaves pilot selection open. No particular related application is a mandatory first pilot.

For Milestone 1, missing isolation evidence prevents setup. Separate operating-system users or an unchanged profile alone cannot prove isolation. For Milestone 2, the operator supplies versioned provisioning inputs, safe re-execution and timed reconstruction evidence. Applications supply verifiable data recovery, functional and integrity evidence before cutover. Migration, live cutover and manual retirement remain separately controlled. The old host is assumed unavailable for the rehearsal without disabling it. A dedicated rollback system is unnecessary.

The design is proportionate if implementations reuse task state, evidence references, existing tools and the same approval record for different views. Avoid a second progress store, per-role runtime instances, a coupled provisioning interface or a billing engine merely to implement these logical distinctions. The highest-value simplifications are eliminating duplicated document metadata and making evidence retrievable without repeated verification-only commits.

## 4. Findings for disposition

The classifications below describe consequences for the proposed logical baseline. The recommended edits implement existing obligations unless explicitly identified as a policy choice. The PO retains disposition authority. The listed roles are proposed owners for follow-up.

### AR-001 — Enforce the first task for incomplete onboarding

**Blocking logical defect** · Phase 2 · Software Architect and Requirements Engineer

**Evidence.** LA §4.5, line 297, says “Prefer profiling/documentation consolidation as the first task when no more urgent work exists.” MR §4.4, DOC-14, line 312, requires that ordering. Rules §7 and DEC-057 confirm it. DEC-124/157 retain the urgent path. LA §§2.3, 7.3 and 9.3 reference onboarding without restoring the mandatory order. Related evidence is DX-12, CTX-15–17, AC-23/40/45/92 and OI-020/025.

**Consequence.** A reviewer following the local contract could accept an ordinary feature as the first task for an incompletely documented existing project merely because a minimum profile is available. That sequence violates DOC-14. The defect concerns priority. It does not impose complete remediation before all development.

**Recommended disposition.** Bind §4.5 to DOC-14 explicitly. For incomplete existing projects, profiling and documentation consolidation must be first unless a more urgent task exists. A direct reference to the mandatory ordering is sufficient. Preserve the sufficient-understanding check, stop on missing context, valid scoped quality exceptions where needed, mandatory security and approvals, and prompt follow-up. Making the ordering discretionary would require a separately approved baseline change.

**Re-review.** Trace three cases through §§4.5, 5.4 and 7.3. A routine enhancement waits. An urgent fix with adequate context can proceed under applicable controls. An urgent fix with insufficient context stops. Keep scoped read-only external dependencies outside full onboarding.

### AR-002 — Assign the creation and use of the quality baseline

**Blocking logical defect** · Phase 2 · Software Architect, Test Engineer and project owner

**Evidence.** MR §4.6, SCM-10/16, lines 399, 405 and 413, and DEC-068/074 require an observed baseline where feasible, identification of undefined, unverified or unmet objectives, prioritized improvement proposals and assessment of affected functionality and regressions. See AC-55/56/62/92, OI-020/024/025. LA §2.2 assigns project objectives, §4.5 handles the knowledge profile, §5.4 lines 407–412 capture check outcomes and existing gaps, and §6.5 invokes SCM-09–17. The quality group in §9.3 lists the IDs. These provisions describe how to process a known result. They leave the initial assessment, its accountable output and its use for comparison unassigned.

**Consequence.** A new task could report a passing check or an accepted legacy risk with no evidence of what was previously known or whether affected behavior regressed. Neither a profile gap list nor an override establishes the missing comparison. This gap affects a Mandatory / Initial outcome. Choosing metrics and test tooling can wait.

**Recommended disposition.** Add a short responsibility link between §§4.5 and 5.4. The project owns objectives and the baseline. The orchestrator assigns the assessment to a qualified responsibility, for example the Test Engineer. Reference existing evidence or record the feasible observation, uncertainty or reason unavailable, gaps and prioritized follow-up. On applicable changes, compare changed and affected behavior with that reference, separate pre-existing gaps from regressions and route unmet criteria through SCM-11/17. An existing project test or quality record can carry this information. No new file, universal coverage threshold or complete cleanup is required.

**Re-review.** Use AC-56/62/92 with undefined objectives, a known old failure and a new regression. Verify that missing evidence stays visible, an unchanged legacy gap alone does not block authorized development, and an old risk acceptance cannot silently cover the new regression.

### AR-003 — Make the external AI provider boundary explicit

**Non-blocking improvement** · Phase 2 · Security Reviewer

**Evidence.** LA §3.3 lines 170–176 formulates the prohibition as “Prohibited as AI inputs” and identifies the narrow authentication exception. LA §9.2 line 766 and P3 §4 line 41 use similar shorthand. MR §4.8 SEC-10–12, AC-66–68, DEC-080/123/145–146 and Rules §2 expressly cover transfer to external AI providers. OI-004/015 retain provider-flow assessment.

**Consequence.** A check limited to the model prompt could overlook a provider-side diagnostic upload or stored attachment. The controlling rule and the narrow endpoint exception are already explicit elsewhere. The candidate grants no such transfer. The risk lies in reading the flow table in isolation.

**Recommended disposition and check.** In §3.3 name both destinations, AI models and external AI providers, in any environment. Bind the check to outbound transfer and safe persistence. Permit only the authorized purpose-bound provider-owned credential through the controlled mechanism to its intended authentication endpoint. Exclude secret values from prompts, logs, handovers and development records. Review the wording against synthetic cases for a model request, an ancillary provider channel, persistence, the intended endpoint and a wrong endpoint. No real credentials or production inputs.

### AR-004 — Make feasible automation assessable

**Non-blocking improvement** · Phase 2 handoff · Software Architect and DevOps Engineer

**Evidence.** MR §4.6 SCM-06, lines 395, 411 and 425–433, and DEC-013 cover implementation, testing and code review after the relevant approvals. LA §§5.1, 6.1–6.2 and 7.2 support agent work and deterministic routines. §9.3 indexes SCM-06 with quality. Its linked AC-15/34 focus on workflow evidence and independent judgment. P3 §4 lines 38 and 42 could be satisfied superficially by demonstrating orchestration tools alone. See DX-08, AI-19 and OI-002/024.

**Consequence.** Two setups could look equally capable despite one requiring avoidable manual testing or review. The underlying automation direction is present. The comparison needs to make that difference visible.

**Recommended disposition and check.** Add one cue to §9.5 or P3. For each of implementation, testing and code review, identify feasible automation after approval, responsible role, retained evidence and justified limitations. Compare one routine and one security-sensitive change. Preserve independence and human approval points. A deterministic check cannot by itself establish reviewer judgment.

### AR-005 — Remove two misleading paths in the workflow diagrams

**Non-blocking improvement** · Phase 2 · Software Architect

**Evidence.** LA §5.1 line 341 routes findings and material changes directly back to execution. In §5.5 lines 429–430, termination shares a hold path with recoverable conflicts and a return to verification. The surrounding text, §§5.2, 5.4 and 5.7, and DEC-112/169/174/177/189 correctly require reassessment and prohibit revival. See TASK-15/18, SCM-13, AC-51/52/54/59/63 and OI-012/024.

**Consequence.** A diagram used alone could encourage immediate execution of a changed scope or suggest that renewed authority can reopen a terminated task. The written transition rules prevent both outcomes.

**Recommended disposition and check.** Label the direct rework loop as valid only inside the approved scope. Route material impacts to the earliest affected review or authorization gate. Give termination a terminal exit with a new task for further work. A concise guard annotation suffices. Walk through an editorial fix, a material scope change, revocation and termination without introducing new state values.

### AR-006 — Separate software licensing from purchase price

**Non-blocking improvement** · Phase 2 handoff · Requirements Engineer and PO

**Evidence.** LA §8.4 line 680 describes paid non-open-source software. §9.2 line 770, §9.5 line 818 and P3 §4 line 44 retain the software rule or paid exceptions. MR §4.9 COST-10 requires the open-source default and separately approved and funded paid exceptions. AC-85's expected evidence refers to non-open-source development software. DEC-093/110 and OI-005 are relevant.

**Consequence.** Reading price and licence status as a single condition leaves a zero-price proprietary development tool ambiguous. This tension already exists in the source wording. The current candidate selects no such tool.

**Recommended disposition and check.** Evaluate licence status and expenditure separately. Do not mark a closed-source tool compliant solely because it costs zero. Apply AC-85 to the exception and identify the budget impact, including zero where applicable. Keep justified paid development software exceptions separately approved and funded, with commercial AI and hosting assessed under their own rules. Check one zero-price proprietary example and one paid exception before scoring. Any intended relaxation of AC-85 requires explicit PO change control.

### AR-007 — Distinguish specifying tests from running them

**Non-blocking improvement** · Phase 2 · Software Architect and Test Engineer

**Evidence.** LA §3.3 line 176 says to validate with synthetic markers in Phase 4. §4.4 line 293 refers to verifying AC-38/41 and recovery scenarios in Phase 4. §9.5 line 832 uses “selects/pilots”. MR §§8.1 and 11, DEC-104/109/219, Summary §4 and P3 §5 assign test definition and pilot specification to Phase 4. See AC-12/38/41/66–68, OI-012/015/018/025.

**Consequence.** A chapter-level handoff might schedule runtime proof too early. The explicit authorization guards elsewhere remain effective.

**Recommended disposition and check.** Specify which checks Phase 4 will design and who will supply evidence. Distinguish any separately authorized bounded check from formal acceptance. Check the stage and owner of the synthetic provider test, profile selection test and host-loss rehearsal against both handoff documents. Do not mark later evidence as delivered.

### AR-008 — Give the next session a verifiable route to the review evidence

**Non-blocking improvement** · Phase 2 release preparation · Documentation Specialist and PO

**Evidence.** LA §9.6, Summary §3 lines 42–48 and P3 §§1–2 lines 15–22 require a preserved review, dispositions and verified closure. P3 expects to retrieve the independent report and dispositions via current inventory/profile. The present mandate authorizes a private report only. D2 §3, DEC-217–220, Rules §§5/9 and the Q158 precedent in the Bootstrap Task §§7.4/8 distinguish approval from actual integration.

**Consequence.** A future session restricted to the public repository could correctly stop if the original remains private and the approved evidence route is unclear. A summary prepared before integration also cannot attest to the result of its own publication. Both are release-preparation questions. The draft correctly leaves the gates pending.

**Recommended disposition and check.** At release preparation, decide the permitted evidence route. Options include a separately reviewed and explicitly authorized public report, or retention of the original privately with an expressly approved, independently verifiable evidence record and matching access instructions. If the second route changes P3's retrieval requirement, obtain the PO's approval for that change. A digest identifies a report but cannot replace required access to its contents. Preserve finding IDs, dispositions, residual risk, model limitations and re-review provenance.

Record conditional closure and the expected release scope before integration. Verify the resulting ref, tree, versions and tag afterwards and retain the result through an authorized delivery record or subsequent checkpoint. Avoid a chain of commits confirming themselves. Check that a fresh reader can verify the selected route and stops if required evidence is absent. This report grants no publication rights.

### AR-009 — Apply the local document header and inventory rules

**Non-blocking improvement** · Phase 2 documentation checkpoint · Documentation Specialist

**Evidence.** Summary lines 3–11 place `Baseline` after `Owner` and omit the required `Purpose` field. Rules §3 requires the common fields in order before extra fields. The revised LA entry in `PROJECT_INVENTORY.md` §2, line 31, repeats 0.8.0 although the inventory's §§1/5 and Rules §4 exclude per-artifact versions. See DOC-08/10/12, DEC-133/215 and OI-014.

**Consequence.** The summary remains understandable, but a common-header check fails and a copied version can go stale. The inventory can explain candidate authority without duplicating document versions.

**Recommended disposition and check.** Insert a concise purpose before the baseline field. Keep the candidate status and path in the inventory and resolve the version from LA or the manifest. Verify the header order and navigation in the next authorized documentation check. No product schema change or separate architecture review is needed for these edits.

### AR-010 — Demonstrate recovery before public release is authorized

**Later-phase assessment/evidence question** · OI-012/013/015/026 · DevOps Engineer and Security Reviewer

**Evidence and risk.** LA §§4.4, 5.3, 5.5 and 8.2 require recoverable Git state, revisions, handovers and approvals. Rules §5 and DEC-130/131 protect public disclosure, including branches. MR TASK-03/09/14–16, INF-08, SEC-05/12 and AC-03/12/50–52/75/87 still apply. A checkpoint held only on the lost host cannot support recovery. Publishing unreviewed content to gain durability could violate the disclosure boundary.

**Assessment and proof.** In Phase 3 compare how each setup keeps the latest valid, authorized checkpoint recoverable outside the original host, including any needed unpublished work. Consider authorized restricted Git persistence or an approved recoverable copy of the necessary Git objects and references. No new public repository or fixed checkpoint interval is implied. In Phase 4 specify a non-production loss rehearsal before publication approval. At the applicable milestones demonstrate independent reconstruction, preserved approvals and actual remote-effect reconciliation without disabling the old host or exposing protected data.

### AR-011 — Test concurrent spending against one remaining allowance

**Later-phase assessment/evidence question** · OI-004/005/006/011 · Cost-control responsibility and Orchestrator

**Evidence and risk.** LA §§6.1, 7.1 and 8.4 cover optional parallel or disconnected work and mandatory pre-spend checks. MR COST-01/03/05/07/09/11, AI-16/17, DX-10, AC-13/21/31/32/81–83/86 and DEC-111/186/205–209 require the common limit to survive lag and pending commitments. Two individually acceptable estimates can exhaust the same remaining allowance.

**Assessment and proof.** With CHF 140 already incurred or committed in a normal month, two proposed CHF 6 activities each appear to fit. Together they project CHF 152. Compare simple sequencing with reliable accounting for pending work before admitting another activity. In Phase 3 assess feasibility under manual inputs, delayed reports and quota exhaustion. In Phase 4 specify the case, including disconnected execution if offered. The second affected spend must be held unless a valid reassessment or separate prior approval permits it. Require warning, preserved results, reconciliation and no silent model downgrade. Do not require concurrent execution, a reservation service or per-task billing.

### AR-012 — Identify who demonstrates cross-application compatibility

**Later-phase assessment/evidence question** · OI-019 · Software Architect and application owners

**Evidence and risk.** MR §4.10 classifies SCOPE-03 as an Internal constraint and SCOPE-04 as Internal, Desired / Target. LA §§2.2, 8.5 and 9.1, DEC-092/212 and P3 §4 line 43 correctly leave production monitoring, diagnostics and data provision with applications. AC-17/80 additionally require a cross-application evaluation when the target is delivered. Two independently documented interfaces alone cannot establish compatibility.

**Assessment and proof.** In Phase 3 distinguish the shared convention and its AIDevEnv acceptance responsibility from each application's implementation. If the Target capability is authorized, designate an owner for demonstrating one comparable evaluation across two synthetic application examples, or demonstrate equivalent compatibility through an agreed existing convention. No central monitoring platform, live production access or Milestone 1 delivery follows.

## 5. Recommended disposition and re-review boundary

1. **Resolve AR-001 and AR-002 against the existing baseline.** Keep prior decision text and record the PO's disposition, the affected provisions and the corrected candidate identity. A decision to relax an approved requirement needs separate explicit change approval.
2. **Decide AR-003–009 individually.** Preserve reasons and residual risk for any retained wording. Route AR-010–012 into the cited issues at their due phases without changing their status by this review.
3. **Independently re-review the affected scope.** For localized corrections, review the actual diff, LA §§2.2, 4.5, 5.1/5.4, 6.3/6.5, 7.3 and §9, the relevant onboarding and quality scenarios, and any amended handoff or trust provisions. Repeat identity, unchanged-row and coverage checks. Apply the review-model rule in §2.1. Use a full re-review if the changes are widespread or their impact is uncertain.
4. **Keep release and invocation separate.** Only explicit PO approval of the final exact architecture baseline and the applicable publication and integration steps, followed by verified actual integration and effective closure, can satisfy the release gates. Phase 3 additionally requires explicit PO invocation of its approved prompt.

This review changed no source or candidate file, repository, issue, approval or environment configuration. It excludes implementation inspection, provider and pricing research, live control tests, production data and credentials, historical Space access and the parked HVMcpServer artifact. No runtime, commercial, disclosure or final acceptance decision is expressed.
