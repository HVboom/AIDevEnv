# AIDevEnv — Project Profile

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | AI-optimized Project Profile |
| Version | 1.0.38 |
| Last Updated | 2026-12-31 |
| Status | Derived retrieval map. Verify governing revision, successor applicability and actual effects. |
| Owner | Majo (Product Owner) |
| Purpose | AI context selection and targeted retrieval; knowledge map, not specification or access grant |

## 1. Identity and scope

| Key | Value / pointer |
| --- | --- |
| Type | Personal AI-assisted development environment. Use [README §3](README.md#3-project-status) for current orientation. |
| Project context | Logical root. The project and phase logs share a DEC sequence under `decisions/`. Physical topology for other projects remains open. |
| Authoritative working docs | Verified GitHub `main` under Q149. Space is historical. See the [verified policy transition](AIDevEnv_Change_Log.md#wp3-integration-outcome) for the effect of DEC-307. |
| Scope authority | Master Requirements §1, §3–4, §4.11; SCOPE-01–07; DEC-099–102; Internal / External Dependency / Shared responsibility |
| Current work | Use [README §3](README.md#3-project-status) to identify the latest verified outcome and open work. Phase 4 active; Blocks 1–5 decisions accepted. Recover from the [Phase 4 specification](AIDevEnv_Phase4_Architecture_and_Pilot_Specification.md) and [decision log](decisions/AIDevEnv_Phase4_Decision_Log.md). Next Block 6; concrete primary pilot, planned acceptance cases and economic/evaluation strategy, no final technology selection or pilot execution. |
| Authorization | Verify the governing policy, task, approvals and actual effects. Use DEC-293 for authorized knowledge access; DEC-308–310 and Documentation Rules §1 for effective successor authorization/review. Check the [TASK-003 outcome](AIDevEnv_Change_Log.md#task-003-final-integration-and-closure) and live scope; a branch alone cannot activate a project rule, and no implied standing grant. |
| Documentation policy | [Documentation Rules](DOCUMENTATION_RULES.md) governs maintenance; [Security Disclaimer](SECURITY_DISCLAIMER.md) and DEC-343 cover applicable projects without modifying technical controls. Dialogue in German, project documents in English unless agreed otherwise. |
| Source repository | https://github.com/HVboom/AIDevEnv public and authoritative; v1.0.0-public remains on 4339d168c7834ff4b6a38e8a801a58139af1b3da; verify current main |
| Profile form | Stable profile entry point and optional thematic fragments (Logical Architecture §4; Q188/Q190); reference PROFILE.md; possible .profile/ directory not selected; OI-025 format/evidence |

## 2. Capability and responsibility map

Status: requirement/target descriptions, not deployed components. Resolve classifications and decisions at authoritative sources.

| Retrieval tags | Requirement IDs | Logical responsibilities / relevant issues |
| --- | --- | --- |
| scope, operating-model, onboarding | SCOPE-01–07, DX-12, DOC-14 | Product owner, Requirements Engineer/Reviewer; OI-018, OI-022 |
| developer-experience, iPad, desktop, collaboration | DX-01–14 | Orchestrator, Developer; OI-003, OI-006, OI-023 |
| orchestration, agent-roles, model, review | AI-01–20 | Orchestrator, Requirements Reviewer, Architect, Developer, Test Engineer, reviewers, Documentation Specialist, DevOps; OI-002, 004, 024 |
| context, hierarchy, dependency, policy | CTX-01–17 | Orchestrator, Architect, Security Reviewer; OI-001, 012–015, 025 |
| documentation, inventory, profile, decisions | DOC-01–15 | Documentation Specialist, Requirements Engineer/Reviewer; OI-013–014, 025 |
| task-state, hierarchy, approvals, persistence, AI-optimized handover, recovery, completion, termination | TASK-01–18 | Orchestrator, participating roles, Product Owner; DEC-058–066, DEC-087; OI-006, 012–013, 020, 023 |
| source-control, change governance, quality gates, test coverage, legacy quality baseline, risk acceptance, overrides, approval package, integration, deterministic deployment | SCM-01–18 | Orchestrator, Developer, Reviewer, Test Engineer, Product Owner, DevOps; DEC-067–075, 077–078; SCM-18 Optional / Future Extension; OI-012, 014–015, 020, 024 |
| infrastructure, reconstruction, separation, capacity, provisioning, migration, recovery | INF-01–14 (external/shared) | Separate infrastructure/application projects; AIDevEnv task recovery, scoped isolation and workload needs; DEC-085–092, DEC-099–101; OI-007–012, OI-019, OI-026 |
| security, task authorization, agent-free production, protected data, credentials, providers, untrusted context, incident response | SEC-01–15 | Security Reviewer, Architect, Product Owner, Orchestrator; DEC-076–084; OI-004, 007–008, 013, 015, 021 |
| financial, usage, cost, open source, warnings, controlled stop | COST-01–12 | Product Owner, Orchestrator; DEC-093–098; OI-004–005, 011 |

Resolve IDs in [AIDevEnv_Master_Requirements.md](AIDevEnv_Master_Requirements.md). Summaries are discovery aids.

## 3. Relationship and trust map

| Target | Relationship / status | Access meaning |
| --- | --- | --- |
| HVMcpServer | Separate parked proposal; DEC-018, OI-016 | Reference only; no resumption or implementation authorization |
| Infrastructure provisioning (working descriptor) | Separate project; primary realistic isolated pilot selected in Phase 4 (DEC-312–315/338), first task reproducible droplet provisioning component (no live cloud effect), using verified existing development environment, later new-host migration; DEC-099–101; OI-018/026; no created project/repository | Dependency outcomes only; no additional access/implementation authorization |
| HVDigitalSafe, HVKeyGuard | Important future evaluation candidates, not mandatory first pilots; DEC-035, DEC-101; OI-018; actual dependencies/interfaces not verified | No source/runtime access or coordinated changes authorized by this profile |
| Other projects | Prospective managed projects; concrete hierarchy/dependencies undecided | No implied read/write or transitive authorization |

Hierarchy != dependency != required access scope != task authorization. See CTX-05–06, CTX-09–14, SEC-01–15 and relevant decisions. No implicit permissions. Production is agent-free; human-triggered deterministic execution initially (SEC-09, SCM-18); production data and secrets never transferred to AI models/providers except the authentication-only endpoint path; use provider-owned purpose-bound credential only at its intended controlled authentication endpoint; no secret in prompts or persistence (SEC-10/12; DEC-123). No requirement for a separate initial security audit (DEC-083).

## 4. Artifact routing

| Need / retrieval key | Source |
| --- | --- |
| Orientation | [README.md](README.md) |
| Artifact identity, responsibility, authority | [PROJECT_INVENTORY.md](PROJECT_INVENTORY.md) |
| Local rules, minimums and defaults | [Documentation Rules](DOCUMENTATION_RULES.md) §§1, 4–5 and 7. Check DEC-307–310 and §1 for effective rules and transition scope. |
| Documentation consolidation | [TASK-002](AIDevEnv_TASK_002_Documentation_Consolidation.md), [verified closure](AIDevEnv_Change_Log.md#task-002-final-integration-and-closure); consult only for authorized history or evidence. |
| Quality gates and workflow automation | [Verified TASK-003 outcome](AIDevEnv_Change_Log.md#task-003-final-integration-and-closure), DEC-308–310; actual prior integration and receipt, limited Q368 scope subject to live predicates. Historical [task](AIDevEnv_TASK_003_Quality_Gates_Workflow_Automation.md) for authorized evidence only. No runtime proof or inferred grant. |
| Current Phase 4 | [Specification](AIDevEnv_Phase4_Architecture_and_Pilot_Specification.md), [Phase 4 Decision Log](decisions/AIDevEnv_Phase4_Decision_Log.md); tentative native Copilot-first architecture, versioned project installation/optional standards, GitHub Issues backlog, file-based Request/Result contracts, hooks, adaptive workspaces/recovery, primary infrastructure pilot, controlled bootstrap, first task and concrete acceptance cases P01–P16 in §4; economic evaluation and staged acceptance in §5; final consolidation and independent review remain open. |
| Requirements and acceptance | [Master Requirements](AIDevEnv_Master_Requirements.md) §§4 and 8. Resolve workshop chronology through the catalogue. |
| Logical design | [Logical Architecture](AIDevEnv_Logical_Architecture.md) §§2–9. DEC-238 records verified closure. |
| Prior handover | [Phase 2 closure](AIDevEnv_Phase2_Completion_Summary.md). Retrieve the [consumed Phase 3 starter](AIDevEnv_Phase3_Starter_Prompt.md) only on authorized historical request. |
| Phase 2 independent review evidence | [Original Architecture Review](AIDevEnv_Phase2_Architecture_Review_Report.md), [Focused Re-Review](AIDevEnv_Phase2_Architecture_ReReview_Report.md), DEC-221–237 dispositions and PO-confirmed model provenance. Historical evidence, not current authority. |
| Phase 3 comparison | [Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) §§1–9. Dated inputs and conditional recommendations. Its earlier resume steps are historical. |
| Project decisions | [Project Decision Log](decisions/AIDevEnv_Project_Decision_Log.md) for enduring, cross-phase and between-phase decisions. Task-only approvals stay in the task. |
| Phase decisions | [Phase 1 and Bootstrap](decisions/AIDevEnv_Phase1_and_Bootstrap_Decision_Log.md), [Phase 2](decisions/AIDevEnv_Phase2_Decision_Log.md) and [Phase 3](decisions/AIDevEnv_Phase3_Decision_Log.md). Resolve DEC-238 and DEC-293 in Phase 3. Check for later supersession. |
| Unresolved issues | [Open Issue Log](AIDevEnv_Open_Issue_Log.md) §14 and relevant later evidence. Phase labels alone do not authorize tests. |
| Repository maintenance (only for relevant task) | [scripts/README.md](scripts/README.md) and indexed tool/fixture tests; no implicit execution or publication authorization |
| Checkpoint delta and history | [AIDevEnv_Change_Log.md](AIDevEnv_Change_Log.md) |
| Historical independent requirements review task | [AIDevEnv_Requirement_Judge_Starter_Prompt.md](AIDevEnv_Requirement_Judge_Starter_Prompt.md) |
| Candidate review evidence | [AIDevEnv_Requirement_Judge_Report.md](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Requirement_Judge_Report.md); dispositions DEC-109–124 |
| Release and Phase 2 handoff | [AIDevEnv_Phase1_Completion_Summary.md](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Phase1_Completion_Summary.md); [AIDevEnv_Phase2_Starter_Prompt.md](AIDevEnv_Phase2_Starter_Prompt.md) |
| Repository Bootstrap task / approvals / evidence | [Task Document](AIDevEnv_TASK_001_Repository_Bootstrap.md); [independent requirements review](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_TASK_001_Requirements_Review.md); [independent implementation review](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_TASK_001_Implementation_Review.md); [independent post-transition recovery](AIDevEnv_TASK_001_Post_Transition_Recovery_Review.md); closure and retrospective in Task Document |
| ChatGPT Project Instructions | [Instructions](AIDevEnv_ChatGPT_Project_Instructions.md) 0.5.0 payload integrated and receipt observed in TASK-003 closure and Phase 4 initiating sessions. See the [verified outcome](AIDevEnv_Change_Log.md#task-003-final-integration-and-closure); separately verify actual applicable receipt and limits at each dependent session/effect. No settings persistence, future receipt or technical isolation attested. |
| Parked context only when relevant | HVMcpServer Project Checkpoint — separate project, retained unchanged in Space, excluded from public edition (Q104); no access grant or reactivation |

Context selection: mandatory policies + relevant requirements, architecture, decisions, issue records, task and source references. **Default retrieval exclusion:** proposed `examples/ai-interactions/` (Q167, no artifacts exist) is non-authoritative educational material; retrieve only for explicitly authorized learning/analysis, never as current project/task authority. Logical exclusion, not a technical enforcement claim. Historical reports are linked at their pre-move revision for original relative path resolution. Expand only as needed and authorized. Prefer section/stable-ID retrieval over full document duplication. Resolve and verify current GitHub ref/commit; Space historical only after Q149. v1.0.0-public identifies the verified adapted public baseline, not current main.

## 5. Source, interface, test and knowledge gaps

| Area | Status / next reference |
| --- | --- |
| Source-code map | No AIDevEnv product implementation; local repository maintenance helper and fixture tests indexed in [scripts/README.md](scripts/README.md) |
| Components, interfaces, data flows and trust | Logical Architecture §§2–9 including §9 traceability are approved design. Operational controls and technology still require evidence. See OI-001–OI-004, OI-007 and OI-015. |
| Product and User Documentation | Assign owners in planning. Use the separate triggers in Documentation Rules §4 before the first applicable integration. |
| Test map | AC-01–92 in Master Requirements (AC-72/90 optional future; AC-80 Desired / Target; AC-88 Desired / Future Extension; AC-91 Mandatory / Target; AC-92 urgent onboarding Mandatory / Initial; external/shared staged evidence.); not executed; Phase 4 specification §4 identifies concrete task and planned P01–P16 coverage; §5 elaborates P16, reviewer suitability and staged acceptance; exact implementation/validation and external/shared outcomes remain open |
| Profile schema/lifecycle | Logical incremental lifecycle/full rebuild, stable entry and optional fragments; compact metadata/preferred Markdown front matter and hybrid retrieval, file-first comparison priority (Assessment §4.3); additional indexing only if justified; no chosen final schema/format. OI-025, OI-013; Logical Architecture §4 |
| Task lifecycle, state, handover | Phase 1 Block 5 requirements accepted; Phase 2 Block 4 logical task, minimal status, approval, work-package, checkpoint and recovery contracts accepted (§5, DEC-165–178); role/assignment/result contracts accepted (§6) and proportional logical workspace isolation (§7); Assessment §6.5 Git-first authorized persistence and protected unpublished checkpoint investigation; external infrastructure project owns server restoration (Q310/DEC-275), AIDevEnv task recovery on verified available host; recovery evidence/technical mechanisms open OI-006/012–014/020/023/026. |
| AI orchestration | Logical roles, scoped specialist assignments, modular role contracts, mechanism-neutral capabilities, direct PO dialogue, coordinated delegation/concurrency, authorized model overrides and review model diversity accepted (Logical Architecture §6; DEC-180–190). OI-002/004/013/014/020/024; Assessment §2 prioritizes native/thin hybrid; §5 primary OpenAI/Anthropic, supplementary Google/Mistral, legitimate hybrid subscription/API access, quality/risk-based tiers and review experiment; actual access, control, cost and quality unresolved; no models/formats/tools selected. |
| Developer experience | Logical verified client/task context, workspace isolation, explicit manual intervention, layered evidence and task initiation; notifications/overview Desired / Target, approval only in verified context (LA §7; DEC-192–200). Assessment §3: headless DigitalOcean centrally held workspace, macOS/iPadOS, exclusively SSH interactive access for personal reference; compare IDE/hybrid/CLI, worktrees first subject to enforcement; OI-003/006/023 remain open; no runtime parity or selection. |
| Quality gates | Phase 1 Block 6 requirements accepted; Phase 2 Block 4 logical adaptive workflow, approval/gate/override and actual verification semantics accepted (§5); independent role/review and model-diversity standard accepted (§6). DEC-308–310 qualify future task/effect grants, exact eligible review delta and non-material corrections; apply successor §§5.4/6.5 only when effective. Assessment §6.4 local-first checks on Development server, independent reviews and complementary authorized CI; PR optional, no fixed thresholds/tools, actual evidence open OI-024/014/012/020. Quality override is not authorization. |
| Security enforcement | Phase 1 Block 7 requirements and Phase 2 Block 2 logical security accepted (LA §3, DEC-143–150); OI-021 logical resolution, actual enforcement and provider/credential flows open (OI-007/015, OI-004/013). Assessment §6 layered isolation and deterministic sensitive-operation controls, no proof of actual host isolation. DEC-293 separates mandatory authorized-source policy from optional feasible technical memory disablement; actual technical security/access enforcement mandatory, source evidence and limitations retained. No AI access to production. |
| Infrastructure and operations | Phase 1 Blocks 8–9 accepted; logical infrastructure capability/evidence independence, reusable environment profiling and independently owned recovery/resource responsibilities (LA §8, DEC-202–204/211–212); INF-01–14 external/shared; Assessment §7 staged workloads and conditional shared-host priority (Q313 B), simple verified profile/targeted revalidation, external provider focus, separate host if necessary; no sizing/topology or actual resource proof. 1–2 h external infrastructure restoration excludes production data, AIDevEnv task recovery on verified host (Q310); Milestone 1 existing-host after isolation verification, Milestone 2 remaining new-host/migration shared outcomes. App-owned operations, compatible standards Desired / Target; no internal provisioner/monitoring/backup platform. OI-007–012/019/025/026. |
| Cost and initial scope | Phase 1 Block 9 accepted; manual-first cost data, future automated collection option, mandatory forecast/warn/stop, flexible common budget and optional reserve/short-cancellable contract preference (LA §8, DEC-205–210); CHF 150 recurring monthly total, CHF 250 total during explicitly approved migration then 150; forecasts include commitments and lag (DEC-110–111); open-source default, justified paid exceptions separately approved/funded; provider-level visibility initially, attribution Desired / Future Extension. Assessment §8 Q318–322: compare both providers and subscription replacement, optional reserve sensitivity 0/10/20, simple cost sequencing where adequate and all pending costs, no extra fixed costs preferred, existing browser access PO-reported, no paid access-tool need currently demonstrated; illustrative workloads/discounts and actual controls/terms/quality pending evidence. Phase 4 specification §5 selects CHF 10 reserve, common variable allowance, CHF 120/140 normal forecast warnings and CHF 150 ceiling, provisional CHF 30 first pilot budget (not spending authority); provider/task-level pragmatic measure, no weighted score, actual scoped reviewer suitability/evaluation and sequential-first priorities. COST-01–12, OI-004/005/009/011, MR §3.3/4.9–4.11. |
| Context ownership | LA §4; DEC-153–163. Assessment §4 retains independent repository hypothesis, central authoritative instructions with thin native adapters/AGENTS.md entry candidate, file-first retrieval and governed learning/authorized knowledge boundary (DEC-260/261/293; DEC-262 historical). CTX-01–17, DOC-01–15, OI-001/013–015/025; no final topology, schema or runtime evidence. |
| Independent Judge | Completed independent review of 0.11.0; report preserved; PO confirms ChatGPT 6.3 Astra Max (DEC-125); 16 dispositions DEC-109–124; source-only review (DEC-107–108), no 1.0.0 independent rerun |
| Overall baseline | Requirements and Logical Architecture Baselines 1.0.0 historical; 1.1.0 effective after exact approved and verified TASK-003 integration under DEC-308–310. Use actual governing documents and [verified outcome](AIDevEnv_Change_Log.md#task-003-final-integration-and-closure); no runtime proof. |

Never fill gaps with invented components, code paths, dependencies, interfaces, evidence or capabilities. Update affected profile entries when approved documents or project evidence change.

**Phase 3 evidence.** Read the [verified outcome](AIDevEnv_Change_Log.md#phase-3-release-outcome) against the [original conditions](AIDevEnv_Phase3_Completion_Summary.md) §3. For specific evidence retrieve the [review](AIDevEnv_Phase3_Technology_Economic_Review_Report.md), [re-review](AIDevEnv_Phase3_Technology_Economic_ReReview_Report.md) and Phase 3 Decision Log §§13–15. The [Phase 4 starter](AIDevEnv_Phase4_Starter_Prompt.md) is consumed; use the [current specification](AIDevEnv_Phase4_Architecture_and_Pilot_Specification.md) for workshop recovery.
