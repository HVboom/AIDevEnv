# AIDevEnv — Project Profile

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | AI-optimized Project Profile |
| Version | 1.0.4 |
| Last Updated | 2026-12-20 |
| Status | Pre-transition reference profile — initial import verified; approved Baseline 1.0.0; task in progress |
| Owner | Majo (Product Owner) |
| Purpose | AI context selection and targeted retrieval; knowledge map, not specification or access grant |

## 1. Identity and scope

| Key | Value / pointer |
| --- | --- |
| Type | Personal AI-assisted development environment; requirements engineering complete; separate Repository Bootstrap before logical architecture |
| Project context | Logical root; flat initial public import layout approved Q122/TD-012; final platform repository topology undecided |
| Authoritative working docs | Space /AIDevEnv at this candidate checkpoint; GitHub only after verified transfer/recovery and explicit effective transition; Task Document and DOCUMENTATION_RULES.md §2, §5 |
| Scope authority | Master Requirements §1, §3–4, §4.11; SCOPE-01–07; DEC-099–102; Internal / External Dependency / Shared responsibility |
| Current phase | Phase 1 complete, Baseline 1.0.0 DEC-125; TASK-001 Work Package E, verified initial import; separate pre-transition checkpoint and recovery pending; Phase 2 not started |
| Authorization | Current Task Document §7 and §8: Q137 publication and Q138 integration of exact initial root/tag verified; Q140 subsequent checkpoint preparation; see separate delta approval slots and verify actual remote state. No authority transition, Phase 2 or implementation authorized |
| Documentation policy | English inherited default; discussion German; DOCUMENTATION_RULES.md |
| Source repository | https://github.com/HVboom/AIDevEnv public; initial root 4339d168c7834ff4b6a38e8a801a58139af1b3da, v1.0.0-public; main is the pre-transition recovery candidate, Space remains authority |
| Profile form | Reference PROFILE.md; possible future .profile/ directory (OI-025); no chosen schema |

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
| Confirmed/deferred decisions and history | [AIDevEnv_Decision_Log.md](AIDevEnv_Decision_Log.md) |
| Unresolved issues and handoffs | [AIDevEnv_Open_Issue_Log.md](AIDevEnv_Open_Issue_Log.md) |
| Checkpoint delta and history | [AIDevEnv_Change_Log.md](AIDevEnv_Change_Log.md) |
| Historical independent requirements review task | [AIDevEnv_Requirement_Judge_Starter_Prompt.md](AIDevEnv_Requirement_Judge_Starter_Prompt.md) |
| Candidate review evidence | [AIDevEnv_Requirement_Judge_Report.md](AIDevEnv_Requirement_Judge_Report.md); dispositions DEC-109–124 |
| Release and Phase 2 handoff | [AIDevEnv_Phase1_Completion_Summary.md](AIDevEnv_Phase1_Completion_Summary.md); [AIDevEnv_Phase2_Starter_Prompt.md](AIDevEnv_Phase2_Starter_Prompt.md) |
| Repository Bootstrap task / approvals / evidence | [Task Document](AIDevEnv_TASK_001_Repository_Bootstrap.md); [independent requirements review](AIDevEnv_TASK_001_Requirements_Review.md); [independent implementation review](AIDevEnv_TASK_001_Implementation_Review.md) |
| Draft future ChatGPT instructions | [AIDevEnv_ChatGPT_Project_Instructions.md](AIDevEnv_ChatGPT_Project_Instructions.md); not active before approved transition |
| Parked context only when relevant | HVMcpServer Project Checkpoint — separate project, retained unchanged in Space, excluded from public edition (Q104); no access grant or reactivation |

Context selection: mandatory policies + relevant requirements, decisions, issue records, task and source references. Expand only as needed and authorized. Prefer section/stable-ID retrieval over full document duplication. Resolve and verify actual current authority before retrieving current artifact revisions; at this candidate checkpoint Space remains authoritative, GitHub is candidate only. After the verified authorized transition use the canonical GitHub repository, current ref/commit and paths. The approved Requirements Baseline remains 1.0.0; v1.0.0-public will identify the adapted public import only once published and verified.

## 5. Source, interface, test and knowledge gaps

| Area | Status / next reference |
| --- | --- |
| Source-code map | No implemented source in this project at planning checkpoint |
| Components, interfaces, data flows, security topology | Not selected; OI-001–004, 007, 015; Phase 2–3 |
| Product/User Documentation | Separate planned artifacts; no implemented system yet |
| Test map | AC-01–92 in Master Requirements (AC-72/90 optional future; AC-80 Desired / Target; AC-88 Desired / Future Extension; AC-91 Mandatory / Target; AC-92 urgent onboarding Mandatory / Initial; external/shared staged evidence.); not executed; Phase 4 pilot unselected |
| Profile schema/lifecycle | Unselected; OI-025, OI-013 |
| Task lifecycle, state, handover | Block 5 accepted; logical requirements TASK-01–18, DEC-058–066; detailed contracts, status transitions, quality/recovery rules and isolation open (OI-006, 012–013, 020, 023) |
| Quality gates | Block 6 accepted; SCM-01–17, DEC-067–075; detailed workflow, metrics, templates and enforcement open (OI-024, OI-014, OI-012, OI-020). Quality override is not authorization. |
| Security enforcement | Block 7 accepted; SEC-01–15, DEC-076–084; logical enforcement, credentials, approved data flows and incident mechanisms open (OI-015, OI-021, OI-004, OI-013); no AI access to production |
| Infrastructure and operations | Blocks 8–9 accepted; INF-01–14 external/shared; 1–2 h infrastructure restoration excludes production data; current-host setup after isolation verification, separate infrastructure project additional pilot, later migration; Milestone 1 existing verified environment acceptance and Milestone 2 remaining mandatory infrastructure/migration outcomes (DEC-109/114); no fixed task checkpoint interval or dedicated rollback. See DEC-085–092, DEC-099–101, TASK-03–04, TASK-14–16, SEC-09–12, OI-007–012, OI-019, OI-026 |
| Cost and initial scope | Block 9 accepted; common CHF 150 recurring monthly total, CHF 250 total during explicitly approved migration, automatic return to CHF 150; forecasts include commitments and lag (DEC-110–111); open-source software, paid exceptions separately approved; provider-level visibility initially, project/task attribution Desired / Future Extension; controlled warnings/stops. COST-01–12, DEC-093–098, OI-005, OI-011, OI-022; Master Requirements §3.3, §4.9–4.11 |
| Context ownership | Shared AI instructions/roles/rules/templates, project-specific requirements and technical knowledge, task-specific plans/results/handovers; generalize project learnings only by approved change. CTX-04, CTX-07–08, CTX-13, DEC-102; OI-013–014 |
| Independent Judge | Completed independent review of 0.11.0; report preserved; PO confirms ChatGPT 6.3 Astra Max (DEC-125); 16 dispositions DEC-109–124; source-only review (DEC-107–108), no 1.0.0 independent rerun |
| Overall baseline | Approved 1.0.0; questions 1–98 addressed, OI-022 closed, 24 later-phase open issues; no implementation authorization |

Never fill gaps with invented components, code paths, dependencies, interfaces, evidence or capabilities. Update affected profile entries when approved documents or project evidence change.
