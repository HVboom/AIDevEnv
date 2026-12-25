# AIDevEnv — Project Profile

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | AI-optimized Project Profile |
| Version | 1.0.25 |
| Last Updated | 2026-12-25 |
| Status | Phase 2 closed (DEC-238); Phase 3 Block 8 accepted, checkpoint integration pending; approved baselines 1.0.0 |
| Owner | Majo (Product Owner) |
| Purpose | AI context selection and targeted retrieval; knowledge map, not specification or access grant |

## 1. Identity and scope

| Key | Value / pointer |
| --- | --- |
| Type | Personal AI-assisted development environment; Phase 1 complete; TASK-001 closed; Phase 2 complete, approved Logical Architecture Baseline 1.0.0; Phase 3 initiated |
| Project context | Logical root; Phase 1 flat import evolved locally to phase-specific decision logs under decisions/ (Q165–166); platform repository topology undecided |
| Authoritative working docs | Verified current GitHub main (Q149 effective transition); Space historical only. Task Document §7.4, §8, §10; Documentation Rules |
| Scope authority | Master Requirements §1, §3–4, §4.11; SCOPE-01–07; DEC-099–102; Internal / External Dependency / Shared responsibility |
| Current phase | Phase 1 complete (DEC-125); TASK-001 closed (Q158); Phase 2 exact approved release and effective closure verified at 2746251f08c5388f01215d5ed365d3b33c09fb90 (Q271/DEC-238); PO explicitly invoked Phase 3. Blocks 1–7 integrated and verified (DEC-246/252/259/264/270/276/282); Block 8 accepted Q318–322 (DEC-283–287), private checkpoint approval only; exact publication/integration approval and verification before Block 9 Consolidation & Recommendations. |
| Authorization | Q149 effective GitHub authority, Q150/Q155 session-level instruction evidence, Q158 bootstrap closure; previous phase approvals preserved. Q271 exact release verified DEC-238; explicit Phase 3 invocation. Block 2 actual integration verified (DEC-252; approval evidence limitation recorded); compact 0.4.1 PO-confirmed and exact session text observed (DEC-253). Q293 exact Block 3 integration verified DEC-259; Q299 exact Block 4 integration verified DEC-264; Q305 exact Block 5 integration verified DEC-270; Q311 exact Block 6 integration verified DEC-276; Q317 exact Block 7 integration verified DEC-282; Q322 approves private Block 8 preparation only. DEC-262 strict auto-memory exclusion managed work/independent reviews, current coordinating workshop provisionally source-grounded only, no verified memory isolation or settings change. Separate exact publication/integration approval and verification required. No final technology selection, implementation, spending, new repository, environment change or later phase authorization. |
| Documentation policy | English inherited default; discussion German; DOCUMENTATION_RULES.md |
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
| Infrastructure provisioning (working descriptor) | Separate project; additional pilot using existing verified development environment, later new-host migration; DEC-099–101; OI-026; no created project/repository | Dependency outcomes only; no additional access/implementation authorization |
| HVDigitalSafe, HVKeyGuard | Important future evaluation candidates, not mandatory first pilots; DEC-035, DEC-101; OI-018; actual dependencies/interfaces not verified | No source/runtime access or coordinated changes authorized by this profile |
| Other projects | Prospective managed projects; concrete hierarchy/dependencies undecided | No implied read/write or transitive authorization |

Hierarchy != dependency != required access scope != task authorization. See CTX-05–06, CTX-09–14, SEC-01–15 and relevant decisions. No implicit permissions. Production is agent-free; human-triggered deterministic execution initially (SEC-09, SCM-18); production data and secrets never transferred to AI models/providers except the authentication-only endpoint path; use provider-owned purpose-bound credential only at its intended controlled authentication endpoint; no secret in prompts or persistence (SEC-10/12; DEC-123). No requirement for a separate initial security audit (DEC-083).

## 4. Artifact routing

| Need / retrieval key | Source |
| --- | --- |
| Orientation | [README.md](README.md) |
| Artifact identity, responsibility, authority | [PROJECT_INVENTORY.md](PROJECT_INVENTORY.md) |
| Local rules, minimums/defaults | [DOCUMENTATION_RULES.md](DOCUMENTATION_RULES.md) |
| Requirements, scope, acceptance, handoff | [AIDevEnv_Master_Requirements.md](AIDevEnv_Master_Requirements.md) |
| Phase 2 logical design and resume position | [AIDevEnv_Logical_Architecture.md](AIDevEnv_Logical_Architecture.md) (approved release; effective closure verified DEC-238) |
| Phase 2 summary and conditional Phase 3 handoff | [Completion Summary](AIDevEnv_Phase2_Completion_Summary.md) and [Phase 3 Starter Prompt](AIDevEnv_Phase3_Starter_Prompt.md) (approved historical closure/next-phase initiation contract; verified DEC-238) |
| Phase 2 independent review evidence | [Original Architecture Review](AIDevEnv_Phase2_Architecture_Review_Report.md), [Focused Re-Review](AIDevEnv_Phase2_Architecture_ReReview_Report.md), DEC-221–237 dispositions and PO-confirmed model provenance. Historical evidence, not current authority. |
| Phase 3 technical/economic comparison and resume | [Technology & Economic Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) — Blocks 1–7 integrated; Block 8 economics/contract and usage sensitivity, no-additional-fixed-cost preference (Q321 B/322 A), provider controls and commitment-aware forecast, reported existing browser access; paid alternatives deferred. Block 9 next after exact verified integration; no technology/contract selected |
| Confirmed/deferred decisions and history | [Phase 3 Decision Log](decisions/AIDevEnv_Phase3_Decision_Log.md) (active, DEC-238 onward); [Phase 2 Decision Log](decisions/AIDevEnv_Phase2_Decision_Log.md) (DEC-132–237, historical); [Phase 1 and Bootstrap Decision Log](decisions/AIDevEnv_Phase1_and_Bootstrap_Decision_Log.md) (DEC-001–131; retrieve selectively) |
| Unresolved issues and handoffs | [AIDevEnv_Open_Issue_Log.md](AIDevEnv_Open_Issue_Log.md) |
| Repository maintenance (only for relevant task) | [scripts/README.md](scripts/README.md) and indexed tool/fixture tests; no implicit execution or publication authorization |
| Checkpoint delta and history | [AIDevEnv_Change_Log.md](AIDevEnv_Change_Log.md) |
| Historical independent requirements review task | [AIDevEnv_Requirement_Judge_Starter_Prompt.md](AIDevEnv_Requirement_Judge_Starter_Prompt.md) |
| Candidate review evidence | [AIDevEnv_Requirement_Judge_Report.md](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Requirement_Judge_Report.md); dispositions DEC-109–124 |
| Release and Phase 2 handoff | [AIDevEnv_Phase1_Completion_Summary.md](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Phase1_Completion_Summary.md); [AIDevEnv_Phase2_Starter_Prompt.md](AIDevEnv_Phase2_Starter_Prompt.md) |
| Repository Bootstrap task / approvals / evidence | [Task Document](AIDevEnv_TASK_001_Repository_Bootstrap.md); [independent requirements review](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_TASK_001_Requirements_Review.md); [independent implementation review](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_TASK_001_Implementation_Review.md); [independent post-transition recovery](AIDevEnv_TASK_001_Post_Transition_Recovery_Review.md); closure and retrospective in Task Document |
| ChatGPT Project Instructions | [AIDevEnv_ChatGPT_Project_Instructions.md](AIDevEnv_ChatGPT_Project_Instructions.md); compact 0.4.1 PO-confirmed activation and exact current-session text observed DEC-253; no independent settings-store or fresh-session verification; repository alignment pending integration |
| Parked context only when relevant | HVMcpServer Project Checkpoint — separate project, retained unchanged in Space, excluded from public edition (Q104); no access grant or reactivation |

Context selection: mandatory policies + relevant requirements, architecture, decisions, issue records, task and source references. **Default retrieval exclusion:** proposed `examples/ai-interactions/` (Q167, no artifacts exist) is non-authoritative educational material; retrieve only for explicitly authorized learning/analysis, never as current project/task authority. Logical exclusion, not a technical enforcement claim. Historical reports are linked at their pre-move revision for original relative path resolution. Expand only as needed and authorized. Prefer section/stable-ID retrieval over full document duplication. Resolve and verify current GitHub ref/commit; Space historical only after Q149. v1.0.0-public identifies the verified adapted public baseline, not current main.

## 5. Source, interface, test and knowledge gaps

| Area | Status / next reference |
| --- | --- |
| Source-code map | No AIDevEnv product implementation; local repository maintenance helper and fixture tests indexed in [scripts/README.md](scripts/README.md) |
| Components, interfaces, data flows, security topology | Context, logical trust, project knowledge, task governance, orchestration, developer interaction and infrastructure/cost boundaries accepted in Logical Architecture §§2–8; overall consolidation and full-ID traceability in §9 review candidate; technical controls and technologies not selected; OI-001–004, 007, 015; Phase 2–3 |
| Product/User Documentation | Separate planned artifacts; no implemented system yet |
| Test map | AC-01–92 in Master Requirements (AC-72/90 optional future; AC-80 Desired / Target; AC-88 Desired / Future Extension; AC-91 Mandatory / Target; AC-92 urgent onboarding Mandatory / Initial; external/shared staged evidence.); not executed; Phase 4 pilot unselected |
| Profile schema/lifecycle | Logical incremental lifecycle/full rebuild, stable entry and optional fragments; compact metadata/preferred Markdown front matter and hybrid retrieval, file-first comparison priority (Assessment §4.3); additional indexing only if justified; no chosen final schema/format. OI-025, OI-013; Logical Architecture §4 |
| Task lifecycle, state, handover | Phase 1 Block 5 requirements accepted; Phase 2 Block 4 logical task, minimal status, approval, work-package, checkpoint and recovery contracts accepted (§5, DEC-165–178); role/assignment/result contracts accepted (§6) and proportional logical workspace isolation (§7); Assessment §6.5 Git-first authorized persistence and protected unpublished checkpoint investigation; external infrastructure project owns server restoration (Q310/DEC-275), AIDevEnv task recovery on verified available host; recovery evidence/technical mechanisms open OI-006/012–014/020/023/026. |
| AI orchestration | Logical roles, scoped specialist assignments, modular role contracts, mechanism-neutral capabilities, direct PO dialogue, coordinated delegation/concurrency, authorized model overrides and review model diversity accepted (Logical Architecture §6; DEC-180–190). OI-002/004/013/014/020/024; Assessment §2 prioritizes native/thin hybrid; §5 primary OpenAI/Anthropic, supplementary Google/Mistral, legitimate hybrid subscription/API access, quality/risk-based tiers and review experiment; actual access, control, cost and quality unresolved; no models/formats/tools selected. |
| Developer experience | Logical verified client/task context, workspace isolation, explicit manual intervention, layered evidence and task initiation; notifications/overview Desired / Target, approval only in verified context (LA §7; DEC-192–200). Assessment §3: headless DigitalOcean centrally held workspace, macOS/iPadOS, exclusively SSH interactive access for personal reference; compare IDE/hybrid/CLI, worktrees first subject to enforcement; OI-003/006/023 remain open; no runtime parity or selection. |
| Quality gates | Phase 1 Block 6 requirements accepted; Phase 2 Block 4 logical adaptive workflow, approval/gate/override and actual verification semantics accepted (§5); independent role/review, model-diversity standard and finding/re-review responsibilities accepted (§6). Assessment §6.4 local-first checks on Development server, independent reviews and complementary authorized CI; PR optional, no fixed thresholds/tools, actual evidence open OI-024/014/012/020. Quality override is not authorization. |
| Security enforcement | Phase 1 Block 7 requirements and Phase 2 Block 2 logical security accepted (LA §3, DEC-143–150); OI-021 logical resolution, actual enforcement and provider/credential flows open (OI-007/015, OI-004/013). Assessment §6 layered isolation and deterministic sensitive-operation controls, no proof of actual host isolation. DEC-262 strict verified auto-memory disablement/absence for managed work and independent reviews; bounded source-grounded current coordinating workshop exception only. No AI access to production. |
| Infrastructure and operations | Phase 1 Blocks 8–9 accepted; logical infrastructure capability/evidence independence, reusable environment profiling and independently owned recovery/resource responsibilities (LA §8, DEC-202–204/211–212); INF-01–14 external/shared; Assessment §7 staged workloads and conditional shared-host priority (Q313 B), simple verified profile/targeted revalidation, external provider focus, separate host if necessary; no sizing/topology or actual resource proof. 1–2 h external infrastructure restoration excludes production data, AIDevEnv task recovery on verified host (Q310); Milestone 1 existing-host after isolation verification, Milestone 2 remaining new-host/migration shared outcomes. App-owned operations, compatible standards Desired / Target; no internal provisioner/monitoring/backup platform. OI-007–012/019/025/026. |
| Cost and initial scope | Phase 1 Block 9 accepted; manual-first cost data, future automated collection option, mandatory forecast/warn/stop, flexible common budget and optional reserve/short-cancellable contract preference (LA §8, DEC-205–210); CHF 150 recurring monthly total, CHF 250 total during explicitly approved migration then 150; forecasts include commitments and lag (DEC-110–111); open-source default, justified paid exceptions separately approved/funded; provider-level visibility initially, attribution Desired / Future Extension. Assessment §8 Q318–322: compare both providers and subscription replacement, optional reserve sensitivity 0/10/20, simple cost sequencing where adequate and all pending costs, no extra fixed costs preferred, existing browser access PO-reported, no paid access-tool need currently demonstrated; illustrative workloads/discounts and actual controls/terms/quality U pending evidence. COST-01–12, OI-004/005/009/011, MR §3.3/4.9–4.11. |
| Context ownership | LA §4; DEC-153–163. Assessment §4 retains independent repository hypothesis, central authoritative instructions with thin native adapters/AGENTS.md entry candidate, file-first retrieval and governed learning/strict auto-memory gate (DEC-260–262). CTX-01–17, DOC-01–15, OI-001/013–015/025; no final topology, schema or runtime evidence. |
| Independent Judge | Completed independent review of 0.11.0; report preserved; PO confirms ChatGPT 6.3 Astra Max (DEC-125); 16 dispositions DEC-109–124; source-only review (DEC-107–108), no 1.0.0 independent rerun |
| Overall baseline | Requirements and Logical Architecture Baselines 1.0.0; Phase 2 closed DEC-238; Phase 3 Blocks 1–7 integrated, Block 8 accepted Q318–322; OI-017/021/022 closed, 23 open; no implementation authorization. Assessment §§1–8; Block 9 next after exact checkpoint approval and verified integration. |

Never fill gaps with invented components, code paths, dependencies, interfaces, evidence or capabilities. Update affected profile entries when approved documents or project evidence change.
