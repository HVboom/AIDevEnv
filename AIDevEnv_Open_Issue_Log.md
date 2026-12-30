# AIDevEnv — Open Issue Log

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Governance / Open Issue Log |
| Version | 1.0.33 |
| Last Updated | 2026-12-30 |
| Status | Living cross-phase register. §14 retains issue dispositions and updates Phase 4 technology/pilot routing; no issue status changes. |
| Owner | Majo (Product Owner) |
| Purpose | Track unresolved questions, intended phases, references and eventual resolutions. |

## 1. Legacy open issues from v0.1.0

The following entries are carried forward with their original IDs and descriptions. All 18 were open in v0.1.0; current status and resolution references are recorded below. OI-017 was closed in Block 4. The original draft did not assign a specific phase per issue or identify which are baseline blockers; assignments confirmed in Blocks 2–10 are recorded in the table and sections 5–14 (including Block 5 / section 8). Section 14 records explicit current baseline-blocking status, intended phase and resolution/action; earlier entries remain historical. The standardized table explicitly marks fields that were not separately recorded. The current Phase 1 instruction establishes English project documentation unless agreed otherwise; OI-017 is closed as of Block 4; approved project-specific language adaptations remain possible.

| ID | Recorded | Status | Open issue / Context | Decision needed | References | Intended phase | Resolution |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OI-001 | Not separately recorded | Open | Git/repository topology | Separate repositories with explicit hierarchy metadata vs submodules vs monorepo or other approach; establish rule and dependency resolution | CTX-01–03, CTX-10; DEC-046–047 | Phase 2 / Phase 3 | Unresolved |
| OI-002 | Not separately recorded | Open | Orchestration tooling | Evaluate existing IDE agent frameworks, external orchestrators and minimal file-driven integration; avoid unnecessary custom development | AI-01, AI-04, AI-11–14, AI-20; DEC-037–041, DEC-045 | Phase 2 / Phase 3 | Unresolved |
| OI-003 | Not separately recorded | Open | Desktop/iPad feature parity | Verify actual code-server/browser compatibility, including agent extensions, authentication and interaction modes | DX-01–03; DEC-030 | Phase 3 | Unresolved |
| OI-004 | Not separately recorded | Open | AI provider/model strategy | Identify model support per agent, external overrides, subscriptions/API interoperability and usage limitations | AI-02–03, AI-10, AI-15; DEC-042; SEC-11–12; DEC-080 | Phase 2 / Phase 3 | Unresolved |
| OI-005 | Not separately recorded | Open | Cost enforcement | Compare sustainable monthly cost at varying actual usage; determine enforceable limits and behavior upon budget exhaustion | COST-01–09, COST-12; DEC-093–097 | Phase 2 / Phase 3 | Unresolved |
| OI-006 | Not separately recorded | Open | Workspace lifecycle | Long-lived user workspaces vs dynamically provisioned workspaces; branch/task isolation and concurrency | DX-06–07, DX-10; DEC-032; AI-16–17; DEC-043; TASK-10, TASK-14–16; DEC-058, DEC-062–064 | Phase 2 / Phase 3 | Unresolved |
| OI-007 | Not separately recorded | Open | Environment isolation | Define development, staging and production identity, process, network and privilege model; assess one vs multiple hosts | SEC-01, SEC-08–09; INF-05–06; DEC-077; INF-12; DEC-089; DEC-099–101; OI-026 | Phase 2 / Phase 3; before existing-environment setup | Unresolved |
| OI-008 | Not separately recorded | Open | Infrastructure automation | Select provisioning, configuration and verification strategy, including repeatability, idempotency, external prerequisites and recovery credentials | INF-01–03, INF-08; SEC-09–10; SCM-18; DEC-077–079; INF-10–11; DEC-088; DEC-099–101; OI-026 | Infrastructure project; interface Phase 2 | Unresolved |
| OI-009 | Not separately recorded | Open | New droplet sizing | Measure representative agent, IDE and application workload; assess RAM, CPU, disk and possible overlap of resources | INF-13; DEC-090; DEC-099, DEC-101; OI-026 | Infrastructure project; input Phase 3 / Phase 4 | Unresolved |
| OI-010 | Not separately recorded | Open | Data and disaster recovery | Clarify which data must be preserved, backup/recovery policy, migration acceptance and whether the 1–2 h target includes any restored application data | INF-04, INF-08–09, INF-14; SEC-09, SEC-12; DEC-085–086, DEC-091; DEC-099–101; OI-026 | Infrastructure/application projects; interface Phase 2 / pre-cutover validation | Unresolved |
| OI-011 | Not separately recorded | Open | Migration and overlap budget | Define cutover, verification, rollback window, separately approved old-server retirement and temporary cost treatment | INF-07, INF-14; DEC-004, DEC-091; COST-01, COST-06; COST-11; DEC-094, DEC-099, DEC-101; OI-026 | Infrastructure project; pre-cutover planning | Unresolved |
| OI-012 | Not separately recorded | Open | Task state model | Define status and transition schema, human approvals, failure/rework, handling of partial multi-repo integration, checkpoint intervals and resume rules | AI-08; TASK-01–04; DX-10–11; DEC-032–033; AI-14, AI-20; DEC-041, DEC-045; CTX-14; DEC-051; TASK-11–12, TASK-14–18; DEC-059–060, DEC-062–066; SCM-11, SCM-13–14, SCM-17; DEC-069, DEC-071–072, DEC-075; DEC-087; INF-08 | Phase 2 | Unresolved |
| OI-013 | Not separately recorded | Open | Artifact contracts | Finalize file schemas, task identifiers, storage locations, agent handover contracts, versioning and context selection | AI-05–08, AI-12; TASK-03–05; DEC-037; DEC-028; CTX-15–17; DEC-053; OI-025; TASK-10, TASK-13–14; DEC-058, DEC-061–062; SEC-05, SEC-10, SEC-12, SEC-14–15; DEC-079–080, DEC-082–084; DEC-100, DEC-102; OI-026 | Phase 2 | Unresolved |
| OI-014 | Not separately recorded | Open | Documentation governance | Define Product/User Documentation structures and Decision/Open Issue Log templates, history semantics and ownership/update mechanisms | AI-13; CTX-04, CTX-07; DOC-04–08; DEC-027–029, DEC-038; DOC-10–15; DEC-054–057; SCM-09–12, SCM-15–17; DEC-067–070, DEC-073–075; DEC-100, DEC-102; OI-026 | Phase 2 | Unresolved |
| OI-015 | Not separately recorded | Open | Security and secrets | Threat model, credential isolation, protected branches and environments, approved data flow to model providers, audit logging | CTX-09, CTX-11–14; SEC-01–07; DEC-048–051; SCM-11, SCM-13, SCM-17; DEC-069, DEC-071, DEC-075; SEC-08–15; DEC-076–084 | Phase 2 | Unresolved |
| OI-016 | Not separately recorded | Open | HVMcpServer relevance | Revisit parked proposal only if required capabilities cannot be achieved satisfactorily by the selected architecture | DEC-018; DEC-105 | Phase 3 — conditional; parked | Unresolved |
| OI-017 | Not separately recorded | Closed | Language | Confirm English as repository/documentation language, if different from existing conventions | DOC-12; DEC-054 | Phase 1, Block 4 | 2026-12-17: DEC-054 confirms English as the overridable documentation default. |
| OI-018 | Not separately recorded | Open | Development scope and pilot | Select representative first project and non-production end-to-end scenario for evaluation | DX-12; SCOPE-06–07; DEC-035; DEC-101; OI-026 | Phase 4 | Unresolved |


## 2. Block 1 open issues

| ID | Recorded | Status | Open issue / Context | Decision needed | References | Intended phase | Resolution |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OI-019 | 2026-12-16 | Open | Required standardized operational information and cross-application evaluation capabilities | Clarify what information and evaluation are required, and what must be initial versus long-term. | SCOPE-03–04; DEC-020; DEC-092; SEC-12 | Phase 2 / Phase 3 | Unresolved |
| OI-020 | 2026-12-16 | Open | Task types, applicable lifecycle variations and approval requirements | Identify required types, suitable workflows, results and approval points; distinguish initial and target capabilities. | SCOPE-06–07; TASK-01–08; DEC-022; TASK-10–12, TASK-17–18; DEC-058–060, DEC-065–066; SCM-09–17; DEC-067–075; DEC-098, DEC-101 | Phase 2 | Unresolved |
| OI-021 | 2026-12-16 | Open | Authorization boundaries for future AI-assisted server administration | Define required security and authorization boundaries; defer enforcement design to Phase 2 or later. | SCOPE-02; SEC-01–07; DEC-019; SEC-08–09, SEC-13; SCM-18; DEC-076–078, DEC-081 | Phase 2 | Unresolved |
| OI-022 | 2026-12-16 | Closed | Actual capabilities required in the initial release | Reconcile priority and scope across all confirmed requirements before baseline approval. | All requirements; DEC-023; DEC-098–102; SCOPE-01; COST-01–12; DEC-103–108; DEC-109–125 | Phase 1, Block 10 — complete | 2026-12-19: DEC-125; baseline 1.0.0 approved, RJ-001–016 dispositions recorded in DEC-109–124 |


OI-019–OI-022 were accepted as open issues during Block 1. Their requirements aspects are assigned to Phase 1; technical details may be transferred to later phases after explicit review. OI-022 must be addressed before final requirements baseline approval. No issue is closed at this checkpoint.

## 3. Governance

Retain open and closed entries. As issues are refined, record relevant requirements, status, owner if applicable, intended phase, baseline-blocking classification and decision or resolution references. Do not close or defer a Phase 1 blocker without explicit agreement. Final platform-wide issue schema and status transitions remain open under OI-014.

## 4. Documentation checkpoint — follow-up

- **OI-014:** The project-specific documentation rules, inventory and standardized document headers and log structures are now being used in AIDevEnv (DEC-027–029). Review practical findings and the transferability of these rules in Phase 1, Block 4. This does not close the broader documentation governance issue.
- **OI-013:** The initial inventory is Markdown only (DEC-028). Determine whether a machine-readable representation or specific inventory/agent artifact contracts are required during the relevant subsequent workshop or architecture phase. The issue remains open.

No issue was added, closed or deferred by this checkpoint.


## 5. Block 2 refinement and new open issue

Confirmed follow-up for existing issues; all original descriptions and statuses remain unchanged.

- **OI-003 (Phase 3):** Demonstrate equivalent development workflows on iPad and desktop; identical UI is not required.
- **OI-006 (Phase 1, Block 5 / Phase 2; technology assessment in Phase 3):** Clarify workspace lifecycle, client-independent continuation and parallel execution; continuation is Desired / Initial, not mandatory. Technical feasibility and cost are to be assessed later.
- **OI-012 (Phase 1, Block 5):** Clarify critical decision handling, interruption and controlled recovery without bypassing approval.
- **OI-018 (Phase 4):** Specify the HVDigitalSafe / HVKeyGuard review as a candidate pilot, including security, UI and test coverage. No pilot or application changes are authorized.
- **OI-020 (Phase 1, Block 5):** Clarify differences between workflows for analysis, review and implementation tasks.

| ID | Recorded | Status | Open issue / Context | Decision needed | References | Intended phase | Resolution |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OI-023 | 2026-12-17 | Open | Requirements for notifications and consolidated cross-project task overview | Clarify task events, user attention and overview needs; determine feasible channels and presentation without requiring dedicated custom services. Both capabilities are Desired / Target. | DX-13–14; DEC-032, DEC-036; TASK-11, TASK-17–18; DEC-059, DEC-065–066 | Phase 2 | Unresolved |

No issue was closed in Block 2. Critical authorization boundaries require further requirements discussion in Blocks 3, 6 and 7 under the existing task, change governance and security requirements.


## 6. Block 3 refinement and new open issue

Confirmed follow-up for existing issues; original descriptions and statuses remain unchanged.

- **OI-002 (Phase 2 / 3):** Evaluate technical mechanisms for logical roles and required capabilities; do not assume one technical agent per role. Compare feasible orchestration alternatives.
- **OI-004 (Phase 2 / 3):** Define model configuration, approved override boundaries and provider compatibility. Mandatory replaceability remains distinct from Desired / Initial multi-provider integration.
- **OI-006 (Block 5 / Phase 2; feasibility in Phase 3):** Clarify workspace isolation and parallel execution of independent tasks and agent activities.
- **OI-012 (Block 5):** Define delegation coordination, adaptive workflow depth and required approvals.
- **OI-013 (Block 5 / Phase 2):** Define persistent agent artifacts, handover and common task context, including direct specialist interactions.
- **OI-014 (Block 4):** Clarify centrally maintained role definitions, shared standards and permitted project-specific extensions.

| ID | Recorded | Status | Open issue / Context | Decision needed | References | Intended phase | Resolution |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OI-024 | 2026-12-17 | Open | Mandatory quality and review criteria for requirements and implementation | Define proportionate requirements review criteria, evidence, independent review responsibilities and which implementation changes require independent review; maintain mandatory controls in adaptive tasks. | AI-18–20; DX-11; SCOPE-07; DEC-039, DEC-044–045; TASK-12, TASK-17–18; DEC-060, DEC-065–066; SCM-09–17; DEC-067–075 | Phase 2 | Unresolved |

No issue was closed in Block 3. Adaptive role and workflow selection will be detailed in Blocks 5–6, with authorization constraints addressed in Block 7.


## 7. Block 4 refinement, closure and new issue

- **OI-001 (Phase 2 / 3):** Physical representation of confirmed flexible single-parent hierarchy and independent dependencies.
- **OI-012 (Block 5):** Task policy baseline, relevant policy changes, reassessment and renewed authorization.
- **OI-013 (Block 5 / Phase 2):** Artifact structures, targeted context selection and profile/result references.
- **OI-014 (Block 6 / Phase 2):** Minimum standards and defaults confirmed; detailed central templates, lifecycle quality gates, governance schemas and enforcement remain open.
- **OI-015 (Block 7 / Phase 2):** Enforcement of dependency, access scope and authorization distinctions; no automatic transitive permissions.
- **OI-017 (Closed 2026-12-17):** English is the overridable default (DEC-054); no automatic translation of legacy documents.

| ID | Recorded | Status | Open issue / Context | Decision needed | References | Intended phase | Resolution |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OI-025 | 2026-12-17 | Open | AI-optimized project profile structure and lifecycle | Evaluate profiling process, format, granularity, provenance, context retrieval, verification and update rules. Compare single PROFILE.md, possible .profile/ directory with dedicated files, or other forms without choosing physical layout. | CTX-15–17; DOC-14–15; DEC-053; OI-013 | Phase 2 / Phase 3 | Unresolved |

Block 4 added OI-025 and closed OI-017. All other issues remain open.

## 8. Block 5 refinement and phase handoffs

The product owner approved the following refinements with Block 5 (question 39). Original issue descriptions and current statuses are preserved; the intended phases reflect the remaining work. No issue is closed or newly created.

- **OI-006 (Phase 2 / Phase 3):** Workspace isolation and technical support for concurrent work; user-triggered recovery is sufficient initially, client-independent continuation and concurrent work remain Desired / Initial.
- **OI-012 (Block 6 / Phase 2):** Common foundational status model and approval, checkpoint, recovery and reasoned termination principles confirmed. Block 6 addresses quality/change governance and partially integrated multi-repository tasks; exact state transitions, idempotency, recovery mechanics and checkpoint intervals remain for Phase 2 and the recovery-requirements review (Block 8). Maximum tolerable lost progress remains open.
- **OI-013 (Phase 2):** Define task identities, persistence and AI-optimized handover contracts, schemas, storage, provenance and retrieval; technical formats not selected.
- **OI-020 (Blocks 6 and 9 / Phase 2):** Foundational task-specific completion criteria and adaptive workflow/approval interactions confirmed; detail quality controls and initial scope in Phase 1, logical workflow design in Phase 2.
- **OI-023 (Phase 2):** Determine notification and overview representation/mechanisms using common task status dimensions; DX-13–14 remain Desired / Target.
- **OI-024 (Block 6):** Review mandatory quality gates, independent requirements/implementation review and evidence; combined approval interaction and reasoned termination must never bypass applicable quality or authorization controls.

Correction: The document header now reflects both open and closed issues. OI-017 was already closed at v0.5.0; historical records and issue status remain unchanged.

## 9. Block 6 refinement and phase handoffs

Accepted by the product owner with Block 6 (questions 40–51). Quality and change governance requirements are established, including risk-based controls, legacy quality baselines and scoped product-owner risk acceptance; detailed mechanisms remain open. No issue is closed or added.

- **OI-012 (Block 8 / Phase 2):** Confirmed integration approval/execution separation and controlled partial multi-repository integration; explicit recovery decisions and scoped quality overrides do not imply further authorization. Exact state/transition and consistent recovery/integration mechanics remain open; recovery objectives/checkpoint loss in Block 8.
- **OI-014 (Phase 2):** Detailed documentation, review, approval, evidence, quality baseline and override record contracts and templates remain open. Maintain current documentation conventions, traceability and source authority.
- **OI-015 (Block 7 / Phase 2):** Quality risk acceptance must not override independent security or authorization boundaries. Define access and execution separation, data flows, audit requirements and subsequent enforcement mechanisms.
- **OI-020 (Block 9 / Phase 2):** Risk-proportionate workflow/quality principles and task-specific deliverables confirmed; reconcile initial scope in Block 9 and design actual logical workflow in Phase 2.
- **OI-024 (Phase 2):** Confirmed risk-based mandatory minimum controls, project-specific test objectives, independent review of relevant changes, evidence and human-oriented approval packages, legacy quality baseline and scoped, reviewable, revocable product-owner risk acceptance. Define detailed gate schemas, evidence, metrics, templates and enforcement in Phase 2.

Documentation consistency correction: Section 1 now references Blocks 2–6 and sections 5–9; previous recorded issue history and statuses are unchanged.

## 10. Block 7 refinement and phase handoffs

Accepted by the product owner with Block 7 (questions 52–59). No issue is closed or added. The preceding original descriptions and historical references remain intact; remaining scope is interpreted in accordance with these confirmed decisions.

- **OI-004 (Phase 2 / Phase 3):** Select feasible provider configuration and approved data-policy enforcement. Ordinary source code and non-sensitive test data are not additionally confidentiality-restricted in the current operating model; production data and secrets are excluded from AI processing across environments.
- **OI-007 (Block 8 / Phase 2 / Phase 3):** Agent-free production boundary confirmed; specify isolation outcomes and evaluate identity, process, network and host topology with representative requirements and cost. Current Linux separation is not a selected proof of adequate enforcement.
- **OI-008 (Block 8 / Phase 2 / Phase 3):** Reproducible deterministic provisioning/recovery and manually initiated production deployment process; assess recovery inputs and controlled verification without AI production access. External AI-assisted deployment remains Optional / Future Extension (SCM-18); GitHub features are an evaluation option.
- **OI-013 (Phase 2):** Design safe task/handover and evidence contracts, including exclusion of production data/secrets, appropriate references and handling of untrusted content.
- **OI-015 (Phase 2):** Define threat model, credential mechanisms, authorization and environment controls, approved data flows and proportionate incident handling. DEC-083 removes an additional dedicated initial security-audit/logging requirement; reuse existing task, approval, source-control and incident traceability. Original issue text refers historically to audit logging, not a current commitment to build it. Do not grant production access to agents or use real production data/secrets for AI validation.
- **OI-021 (Phase 2):** SCOPE-02 remains Mandatory / Target for authorized AI-assisted administration, with the confirmed agent-free production boundary and separate deterministic production execution. The related requirements boundary is established by Block 7; remaining logical enforcement design is open, not implementation authorization or mandatory initial AI production orchestration.

The introductory reference reflects Blocks 2–7 and sections 5–10.

## 11. Block 8 refinement and phase handoffs

Accepted by the product owner with Block 8 (questions 60–68). The requirements-level scope is established; technical details remain open. No issue is closed or added.

- **OI-007 (Phase 2 / Phase 3):** Shared-host preference subject to verified security and isolation; no selected topology. Evaluate enforcement, identity, privilege and network/process/host isolation.
- **OI-008 (Phase 2 / Phase 3):** Design and assess repeatable, verifiable provisioning, safe re-execution, external prerequisites and controlled recovery credentials; no production agent access.
- **OI-009 (Phase 3 / Phase 4):** Assess representative workloads, sizing, capacity expansion, cost and production non-interference; no fixed hardware size or performance figures selected.
- **OI-010 (Phase 2 / pre-cutover validation):** Infrastructure restoration objective excludes production data. Document and verify application-specific backup/recovery procedures before live cutover; manually initiated deterministic procedures suffice initially. Exact application-specific needs, inputs and mechanisms remain open.
- **OI-011 (Block 9 / Phase 7):** Resolve temporary overlap budget in Block 9. Later plan controlled migration, verification and product-owner-approved cutover and manual retirement. Historical reference to a rollback window remains in the original text; no dedicated rollback mechanism or window is required. Address data divergence in migration planning.
- **OI-012 (Phase 2):** No fixed time-based checkpoint interval or guaranteed maximum loss of progress is required. Design proportionate checkpoints, state contracts and safe resume under existing requirements.
- **OI-019 (Phase 2 / Phase 3):** Application-specific operational information stays application-owned; common standards and cross-application evaluation are Desired / Target. Exact information categories, schema and evaluation mechanisms remain open; no initial centralized platform mandatory.

The introductory reference now reflects Blocks 2–8 and sections 5–11. Earlier issue descriptions and refinement history are retained.

## 12. Block 9 refinement and phase handoffs

Accepted by Majo with Block 9 (questions 69–76d, revised bootstrap). The requirements scope is established; OI-022 remains for Block 10 final review. OI-026 added; no issue closed.

| ID | Recorded | Status | Open issue / Context | Decision needed | References | Intended phase | Resolution |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OI-026 | 2026-12-18 | Open | Infrastructure project boundary and dependencies | Define inter-project responsibilities, prerequisites, deliverable interfaces, evidence and transfer of infrastructure requirements to separately authorized project documentation; verify isolation before initial setup. | INF-01–14; SCOPE-01; CTX-04–14; DEC-099–102 | Phase 2; separate infrastructure project | Unresolved |

- **OI-005 (Phase 2 / Phase 3):** Common CHF 150 normal recurring limit; monthly per-provider cost visibility, configurable warnings and controlled stop; separately approved exceptions and simple planning currency convention. Project/task attribution Desired / Future Extension. Evaluate actual provider usage reporting/limits, uncertainty, feasible thresholds and irregular usage; no custom billing or cost optimization system mandated.
- **OI-007 (Phase 2 / Phase 3, before setup):** Verify effective existing-host isolation before AI use; assess shared-host preference subject to security. No production agent access.
- **OI-008–010 (separate infrastructure/application projects, with Phase 2–4 interface inputs):** Separate owners for provisioning, sizing and application backup/recovery; preserve approved INF IDs and requirements pending authorized transfer. AIDevEnv contributes task/state recoverability, isolation and representative workload needs.
- **OI-011 (infrastructure project / pre-cutover):** Temporary overlap costs may exceed recurring budget with separate explicit approval. No dedicated rollback mechanism or window required. Controlled migration and separately approved manual retirement remain mandatory.
- **OI-013–014 (Phase 2):** Specify context and artifact contracts; distinguish shared platform rules, project-specific facts/rules and task work. Define responsibility representation, provenance and controlled promotion of generalizable findings.
- **OI-018 (Phase 4):** Infrastructure project is an additional pilot using current working development environment; HVKeyGuard/HVDigitalSafe remain important evaluation candidates, not mandatory first pilots. Exact pilot tasks/order and evidence assignment remain open.
- **OI-020 (Phase 2):** Initial task scope and role/workflow principles confirmed; define detailed logical lifecycle variations and approval interactions.
- **OI-022 (Block 10):** Reconcile initial scope and responsibility across all 150 reviewed requirements; final baseline approval pending. Desired / Initial deferral requires explicit justified acceptance.
- **OI-026 (Phase 2 / separate infrastructure project):** Define dependency interface, ownership, evidence, bootstrap prerequisites and authorized requirements handoff under new boundary. No separate project artifact or repository created; no implementation approval.

Introductory references now include Blocks 2–9 and sections 5–12. Historical issue descriptions, statuses and earlier handoffs are retained.

## 13. Block 10 candidate refinement

Accepted by Majo on 2026-12-19 (questions 77–81). No issue closed or added at candidate stage; other phase handoffs retained.

- **OI-016 (Phase 3, conditional):** HVMcpServer remains parked and unchanged; only evaluate relevance if architecture/technology assessment establishes a need and appropriate authorization exists. Do not resume the parked project.
- **OI-022 (Phase 1, Block 10 — release pending):** Initial scope and responsibility reviewed; candidate acceptance traceability completed. Retain this issue open until independent Requirement Judge findings have been assessed, any Phase 1 blockers resolved and the entire baseline explicitly released. Close only at the authorized release.
- **OI-026 (Phase 2 / separate infrastructure project):** Existing interface handoff remains; verify actual isolation before the host setup.

The separate Requirement Judge report is evidence for review, not an approved decision or automatic issue update. Record confirmed findings and resolutions in the applicable artifacts only following Product Owner review. DEC-103–108 define the candidate process.

## 14. Final current issue disposition — baseline 1.0.0

The table preserves the Phase 3 dispositions and date-specific evidence. For new work use Requirements/Logical Architecture Baselines 1.1.0, DEC-308–310 and [verified TASK-003 outcome](AIDevEnv_Change_Log.md#task-003-final-integration-and-closure). No issue closes by design alone; all 23 open / 3 closed statuses and nonblocking dispositions remain. Apply the following successor evidence routing to the referenced rows: OI-004/024: fresh scoped reviewer provenance, missing-model stop, exact reviewed A and eligible verified B vs material independent re-review, no runtime quality claim; OI-006/012: selective refresh, actual effects/revocation, separate protected checkpoints and reconciliation; OI-013/014: existing grant/evidence contracts and affected docs before effective integration, no additional approval register; OI-015: live intersected effect authority, actual technical access, prior rule, denied/self-relaxing/trigger and branch-only cases; OI-020: contingent task scope and packages with explicit substantive decisions and reviewed predicates; OI-023: actionable decisions/exceptions and meaningful progress, no repeated unchanged-status notification (Target unchanged). Supersede only conflicting future gate wording in the table; retain prior assessment context and responsible roles.

**Current register.** 23 open and three closed. OI-017 and OI-022 closed in Phase 1. OI-021 closed only at logical scope under Q182 and the verified Q183 checkpoint (DEC-151). The blocking flags refer only to the Phase 1 baseline. For dates, earlier assignments and original wording see §§1–13 and the [previous register](https://github.com/HVboom/AIDevEnv/blob/cf9c377bffb2e74262aa2bc1069e528a7acef63e/AIDevEnv_Open_Issue_Log.md#14-final-current-issue-disposition--baseline-100). Sections 15–35 are dated evidence. A statement there that §14 was unchanged describes that checkpoint.

**How to read the rows.** Section numbers in open actions refer to the [Technology & Economic Assessment](AIDevEnv_Technology_and_Economic_Assessment.md), especially [§9.5](AIDevEnv_Technology_and_Economic_Assessment.md#95-full-id-coverage-and-evidence-routing). Roles identify the evidence responsibility or proposed lead, without appointing a person. The PO decides scope and approvals. OI-018 primary pilot selection has been made under DEC-312–315; concrete task and detailed acceptance/evidence remain open in the [Phase 4 specification](AIDevEnv_Phase4_Architecture_and_Pilot_Specification.md). AIDevEnv owns internal evidence. External and shared contributions remain with the parties shown.

**Decision boundary.** Phase 4 designs evidence and proposes a tentative architecture and pilot. Phase 5 plans implementation. Execution, including any earlier bounded check, requires separate authority under [DEC-227](decisions/AIDevEnv_Phase2_Decision_Log.md). Early checks do not establish acceptance. The current blocking effect of an open item is undetermined until the relevant decision or activity is scoped, except for explicit prerequisites below. No row grants entry to a phase or a waiver. OI-016 stays parked. Desired / Target work creates no Initial delivery obligation.

| ID | Current status | Phase 1 baseline-blocking | Next stage or gate | Evidence, responsibility and remaining action or resolution | Decision references |
| --- | --- | --- | --- | --- | --- |
| OI-001 | Open | No | Phase 4 design | §4.1 compares repositories. The architect should specify how a pilot would resolve hierarchy, dependencies and conflicting rules across authorized repositories. Independent repositories remain a hypothesis. Retain AC-06, AC-36, AC-37 and AC-39. | DEC-118; DEC-153–154/159 |
| OI-002 | Open | No | Phase 4 design | §§2.2–2.5 compare native and hybrid mechanisms. The architect and orchestrator should start from native Copilot-first role/delegation/tool hypotheses in Phase 4 specification §2, shared contracts and independent controls; assess alternatives only for a demonstrated gap or justified benefit. Verify actual behavior, no final framework selected. | DEC-121; DEC-180–181/184–188 |
| OI-003 | Open | No | Phase 4 design · Initial | §§3.1–3.3 compare access and continuity. Developer and PO should specify iPad–Mac–iPad evidence for the same task, revisions, interaction and verified context after pause or loss of connection; native VS Code Remote SSH and server-side Copilot CLI via SSH hypotheses (Phase 4 specification §2.2). Allow safe continuation where supported. Editor preferences DX-02 and DX-03 are Desired / Initial. See §35 of this log. | DEC-116/121; DEC-192/194/195 |
| OI-004 | Open | No | Phase 4 design · before inference | §§5.2–5.6 compare access, data paths and model tiers. AI Engineering and Security should define proof of the actual provider, model, authorized overrides, replacement, cost and review quality. Cover auxiliary routes, provider diversity and the explicit justified same-model exception under Q218; see conditional Copilot/BYOK, OpenAI/Anthropic route and replacement evidence in Phase 4 specification §2. | DEC-115/121/123; DEC-182–183 |
| OI-005 | Open | No | Phase 4 design · before spending | §§8.2–8.4 distinguish actual, estimated and committed costs. The cost owner and orchestrator should specify Initial evidence for manual reporting, lag, forecast, pace warnings and controlled stops under one limit. Keep AR-011 low priority and effort. Account for pending work, sequence when sufficient and cover overlaps when relevant. No reservation service required. See OI-004, OI-006 and OI-011. | DEC-110/111; DEC-205–210; DEC-231 |
| OI-006 | Open | No | Phase 4 design | §§3.4 and 6.2 compare isolation approaches. The orchestrator and DevOps should define conflict, interruption and recovery cases for adaptive parallel work, including explicitly initiated manual intervention and minimal essential verification. | DEC-116; DEC-186/193/196 |
| OI-007 | Open | No | Phase 4 design · before Milestone 1 setup | §§6.2 and 7.4–7.6 identify missing host evidence. The operator supplies current capability evidence. AIDevEnv and Security must verify isolation, capacity, stage differences, denial of indirect privilege and production access, and absence of production agents before setup. Re-profile affected capabilities on change. | DEC-109/113/121; DEC-143/144/149–150; DEC-202/203 |
| OI-008 | Open | No | Phase 4 evidence plan · new host | §7.6 identifies provisioning inputs. The external infrastructure project owns versioned inputs, service inventory, manual prerequisites, credential separation and safe reruns after interruption. AIDevEnv verifies only required capabilities. New-host completion is not a Milestone 1 prerequisite on a verified existing host. | DEC-114/118; DEC-202–204 |
| OI-009 | Open | No | Phase 4 design · before affected workloads | §§7.2–7.4 give unmeasured capacity hypotheses. The operator owns safe capacity limits, monitoring and scaling. AIDevEnv should specify representative synthetic loads, growth, concurrency, cost and non-interference evidence. Hold affected work if safety is unproved. | DEC-118; DEC-211 |
| OI-010 | Open | No | Phase 4 design · Milestone 2 before cutover | §§6.5 and 7.6 separate the infrastructure project’s fresh-host rebuild from AIDevEnv task recovery on a verified host. The 1–2 h rebuild target assumes the original is unavailable and excludes production application data. Application owners supply backup and integrity evidence. Cutover needs separate approval. | DEC-109/114; DEC-204 |
| OI-011 | Open | No | Phase 4 cost plan · Phase 7 before cutover | §§7.6 and 8.4 cover migration overlap. Infrastructure owns migration inputs. The cost owner and PO must account for combined costs under the normal CHF 150 monthly limit or the approved CHF 250 migration total, then revert. Spending above the ceiling, cutover and retirement each need applicable approval. No mandatory rollback. | DEC-110; DEC-204/206/208–210 |
| OI-012 | Open | No | Phase 4 design · before relying on recovery | §§6.3–6.5 prefer authorized Git checkpoints and assess protected off-host recovery. The orchestrator and DevOps should specify durable state, invalid approval, termination, revocation and stale, conflicting, partial or completed multi-repository effects. Stop on uncertainty and renew authorization as needed. For low-priority, low-effort AR-010 design a synthetic loss case before its publication decision. Include required unpublished work without bypassing disclosure controls. No fixed interval or zero-loss guarantee. See OI-013, OI-015 and OI-026. | DEC-112/114/120; DEC-165–178; DEC-230 |
| OI-013 | Open | No | Phase 4 design | §§4.2–4.5 compare file-first retrieval and adapters. The knowledge owner and orchestrator should define evidence for versioned profiles, task handovers, role assignments, results, exact input provenance and recovery. Schema, storage and selection mechanisms remain open. | DEC-117; DEC-153–158/161–163; DEC-166/172–173/178; DEC-188 |
| OI-014 | Open | No | Phase 4 design · Phase 5 ownership | §§4.3 and 6.4 describe metadata and quality boundaries. The architect and knowledge owner should distinguish local documentation rules from reusable templates and enforcement. Define schema, language, role and approval evidence. Assign product and user documentation owners in planning and require applicable content before integration approval. | DEC-117/122; DEC-156/160–163; DEC-165/166/168/169/171/178; DEC-188–189 |
| OI-015 | Open | No | Phase 4 design · before affected access | §§4.4 and 6.1–6.3 distinguish policy and enforcement. Security and DevOps should specify synthetic evidence by stage for actual credentials, provider and auxiliary data paths, task authority, scoped inputs and denied access. Enforce DEC-293. The operator supplies infrastructure evidence. Unresolved mandatory controls block affected use. | DEC-113/123; DEC-143–150; DEC-181/183/188 |
| OI-016 | Open | No | Parked · separate PO decision | §1.2 preserves the HVMcpServer boundary. Only the PO can authorize consideration on demonstrated need. No access, evaluation or delivery date follows. | DEC-105 |
| OI-017 | Closed | No | Phase 1 closed | English documentation default with approved exceptions. | DEC-054 |
| OI-018 | Open | No | Phase 4 | Primary isolated pilot selected: separate infrastructure project. Specify first minimal complete development task, native-first validation, bounded alternative comparison only for a demonstrated gap or justified benefit (DEC-320), and detailed evidence/acceptance in the [Phase 4 specification](AIDevEnv_Phase4_Architecture_and_Pilot_Specification.md#12-accepted-pilot-and-comparison-scope); add targeted synthetic or further pilot only for uncovered outcomes. No actual task, access or execution granted. | DEC-101/109; DEC-312–315/320 |
| OI-019 | Open | No | Desired / Target · only if authorized | §§7.5–7.6 keep operations with application owners. They supply compatible operational information. AIDevEnv owns shared compatibility acceptance and must assign the architecture or evidence role if AR-012 is selected. Use synthetic cross-application examples or an equivalent convention. No live production data, Initial requirement or central monitoring platform. | DEC-092; DEC-212; DEC-232 |
| OI-020 | Open | No | Phase 4 design · Initial and Target separately | §§2.3–2.4 and 4.5 frame adaptive tasks. The architect and orchestrator should define Initial evidence for task-specific packages, one role per specialist assignment and urgent onboarding. Keep reusable definitions and their proof at Target when realized. | DEC-119/120/124; DEC-167/170/176/178; DEC-180/186–187 |
| OI-021 | Closed (logical scope) | No | Phase 2 Block 2 — complete (Q183 verified) | Q181/Q182 define future authorized non-production administration while preventing direct and indirect production access; Logical Architecture §3.5. Technical assessment/validation under OI-007/015; no implementation. | DEC-077/078; DEC-149/150 |
| OI-022 | Closed | No | Phase 1 closed | All requirements classified; independent findings accepted; explicit release approval DEC-125. | DEC-109–125 |
| OI-023 | Open | No | Desired / Target · when realized | §9.5 and §35 of this log distinguish Initial interaction from Target visibility. The architect and PO should specify configurable notifications and the authorized cross-project view, including verified-context approvals. Channels and evidence for DX-13 and DX-14 remain open. | DEC-059/065–066; DEC-197–199 |
| OI-024 | Open | No | Phase 4 design · before applicable approval | §§5.6, 6.4 and 9.7 describe paired comparisons. Requirements, test and independent review roles should define evidence for reviewer suitability, model provenance, exact implementation, tests, affected documents, quality decisions and re-review. Experimental same-model results confer no exception to DEC-182 or DEC-189. | DEC-112/120; DEC-167–169/171/175/177–178; DEC-182/189 |
| OI-025 | Open | No | Phase 4 design · before context reliance | §§4.3–4.5 compare file-first profiles. The knowledge owner should define evidence for trusted entry, modular selection, incremental updates, full rebuild, urgent minimum onboarding and exclusion of unauthorized influence. Technical format and effectiveness remain open under DEC-293. | DEC-124; DEC-156–158/163 |
| OI-026 | Open | No | Phase 4 design · Milestones 1 and 2, including Phase 7 | §§6.5 and 7.6 map contributor boundaries. The infrastructure project owns provisioning and server restoration. Application owners supply application evidence. AIDevEnv verifies prerequisites including isolation before setup and owns task recovery on the available host. Identify each external or shared outcome, contributor, milestone, exact evidence or gap and recovery inputs. No mandatory project API. | DEC-109/114; DEC-135; DEC-202–204 |

## 15. Repository Bootstrap planning handoff (Q126)

At the bootstrap checkpoint all existing issue IDs, statuses, phase assignments and baseline-blocking classifications remained unchanged (24 open, two closed). Bootstrap-specific risks and decisions are maintained in [AIDevEnv_TASK_001_Repository_Bootstrap.md](AIDevEnv_TASK_001_Repository_Bootstrap.md), not duplicated here. DEC-126–131 record the approved project governance direction.

For OI-002 / OI-020 (Phase 2), consider the reference-task observation “AI for reasoning — deterministic tools for execution”: favor existing deterministic mechanisms where no AI reasoning is needed, evaluate reuse versus custom wrappers by quality, risk, effort, maintainability and cost (COST-12). This is a discussion point from Q120/Q125, not a selected architecture, new requirement, mandatory rule, or closing disposition. Evaluate configurable user/project language preferences under the existing context and documentation issues (OI-013/014; DEC-054; Q117). No project issue is added, closed or deferred.

## 16. Phase 2 — Block 1 architecture handoff

Q161–164 establish high-level logical system, dependency, acceptance and production delivery boundaries (Logical Architecture §2, DEC-134–137). OI-001/025 continue in Block 3; OI-007/015 in Block 2; OI-012/024 in Block 4; OI-026 retains detailed interface, external specification transfer and evidence work in Block 7 and its previously assigned later phases. At Block 1 checkpoint 24 were open and two closed; no issue was added, closed or reclassified by that discussion. See §14 for the current disposition. Q165 retains one cross-phase Open Issue Log with stable IDs. Educational examples (Q167) are a future project-documentation opportunity, not an additional product requirement or open issue.

## 17. Phase 2 — Block 2 architecture handoff

Q174–181 and Q182 acceptance (DEC-143–150; Logical Architecture §3) establish logical authorization, staging roles and validation, classification, credentials, common threats, controlled fallback and future administration boundary. OI-021 logical question is resolved on verified integration of this checkpoint; no new issue. OI-007 and OI-015 remain open for actual isolation, enforcement and synthetic evidence; OI-004 provider/model and auth evaluation and OI-012/013 remaining contracts stay assigned. No implementation, actual production test, acceptance waiver or technology choice. Current status is in §14; earlier sections retain historical checkpoint context.

## 18. Phase 2 — Block 3 architecture handoff

Block 2 actual integration verified under Q183 (DEC-151); OI-021 closed at logical scope. Q184–195 and Q196 acceptance (DEC-153–163; Logical Architecture §4) establish logical hierarchy, rule provenance, reference-based selective context, metadata, profile lifecycle, repository comparison hypothesis, language, templates and shared learning. OI-001/013/014/025 remain open as routed in §14; task/agent contracts continue in Blocks 4–5 and technology/evidence in Phase 3/4. No additional issue, closure, baseline change, repository restructuring or implementation. 23 open and three closed.

## 19. Phase 2 — Block 4 architecture handoff

Block 3 actual integration verified under Q197 (DEC-164). Q198–212 and Q213 acceptance (DEC-165–178; Logical Architecture §5) establish minimal multidimensional task state, current state vs history/evidence, adaptive workflow/work packages, scoped approvals and quality overrides, reference handovers, coherent checkpoints, recovery, multi-repository integration and terminal/revocation behavior. Execution states reduced to Idle/Running/Suspended; causes and resume conditions retained separately. OI-012/013/014/020/024 remain open as routed in §14; OI-006 workspace isolation and OI-023 Desired / Target notification/overview remain assigned. Independent review roles and orchestration follow in Block 5; technical feasibility and evidence later. No new issue, closure, baseline change or implementation. 23 open and three closed.

## 20. Phase 2 — Block 5 architecture handoff

Block 4 actual integration verified under Q214 (DEC-179). Q215–226 and Q227 acceptance (DEC-180–190; Logical Architecture §6) establish orchestration/specialist separation, one logical role per specialist assignment with adaptive task-specific role selection, mechanism neutrality, deterministic routine tooling, role/assignment/result contracts, model defaults/controlled overrides, different-model review standard with justified explicit same-model exception, provider diversity comparison hypothesis, delegation, direct PO dialogue, adaptive parallelism and risk-proportionate independent re-review. OI-002/004/013/014/020/024 remain open for concrete mechanisms, formats, control and evidence as routed in §14; OI-006/015 linked for isolation and enforcement. No issue added or closed; 23 open and three closed; unchanged baseline and no technology choice or implementation. Block 6 developer interaction/workspace/evidence and target notification/overview (OI-003/006/023) follows verified Block 5 integration.

## 21. Phase 2 — Block 6 architecture handoff

Block 5 actual integration verified under Q228 (DEC-191). Q229–236 and Q237 acceptance (DEC-192–200; Logical Architecture §7) establish verified client context selection, task-oriented logical workspaces and proportional isolation, layered task evidence, natural instruction-driven task initiation, explicit manual intervention with minimal required checks, and Desired / Target notifications and action-oriented task overview with approvals in the verified task context. OI-003/006/023 remain open as routed in §14 for concrete realization and evidence; no issue added or closed, 23 open and three closed. Q237 explicitly requests direct private transport preparation/delivery for PO-controlled upload without another chat approval; actual publication/integration verification remains necessary before Block 7. No baseline change, selected implementation or new interface.

## 22. Phase 2 — Block 7 architecture handoff

Block 6 actual integration verified under Q237 (DEC-201). Q238–248 and Q249 acceptance (DEC-202–213; Logical Architecture §8) establish product infrastructure independence, verified reusable environment profiling and targeted re-qualification, independent operator/app/task recovery ownership with reference-installation shared evidence, manual-first cost visibility and Desired / Future Extension collection automation option while Mandatory / Initial controls remain, common flexible monthly budget and usage distinction, risk-proportionate forecast, pace/stop/warnings, flexible contract preference, resource-aware orchestration and application-owned compatible operating standards Desired / Target. OI-005/007–011/019/026 remain open as routed in §14; no issue added/closed (23 open and three closed); no baseline change. All approved reference-installation external/shared requirements and Milestones 1/2 remain accountable. Q249 approves direct reviewed transport for PO-controlled upload without extra chat approval; actual publication/integration verification remains necessary before Block 8. No infrastructure action, implementation, technology selection or spending.

## 23. Phase 2 — Block 8 private architecture review candidate

Actual Block 7 integration verified under Q249 (DEC-214). Q250–255 and Q256 approval (DEC-215–220; Logical Architecture §9) establish compact grouped full-ID traceability, consolidated responsibilities/contracts/risks, Phase 3 mandatory eligibility gates and comparison criteria, independent private document review and conditional release process. The §14 current status/phase map is retained: OI-017, OI-021 (logical scope), OI-022 closed; 23 open for their later assessment/evidence/conditional scope, including parked OI-016 and Phase 4 OI-018. No issue added or closed by the candidate, no waived mandatory outcome or acceptance evidence claim. Independent findings may reveal logical gaps; their dispositions and any change to scope/status/requirement must be explicitly approved. No Phase 2 closure, release or implementation yet.

## 24. Phase 2 — Review dispositions and final release

Q257–269 and Q270–271 (DEC-221–237) accept all AR-001–012 dispositions, focused independent re-review and ARR-001 documentation correction. The §14 current action and status map remains unchanged from corrected candidate 0.9.0, including low-effort low-priority authorized checkpoint recovery (OI-012 and linked routes), low-effort concurrent budget assessment (OI-005 and linked routes) and cross-application compatibility only if Desired / Target delivered (OI-019). No issue added or closed; 23 open and three closed at recorded scope. Priorities do not waive mandatory conditions or evidence. No requirement or scenario changed, no technical acceptance claim. Phase 3 assessment/evidence and later phases remain as routed; effective closure and separate explicit Phase 3 invocation per Completion Summary §3.

## 25. Phase 3 — Block 1 assessment handoff

Phase 2 exact release integration and explicit Phase 3 invocation verified under DEC-238. Q272–278 accept the Assessment Framework and topic routing (DEC-239–245; [Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) §1). The current issue map in §14 remains unchanged (23 open, OI-017/021/022 closed at recorded scope); no new, closed or reclassified issue, no waived mandatory outcome or acceptance evidence claim. OI-016 remains parked; OI-018 pilot choice remains Phase 4. Assess actual feasibility and economics across the approved blocks, with relevant open issues and later evidence responsibilities preserved. Separate checkpoint publication/integration approval and actual verification required before Block 2.

## 26. Phase 3 — Block 2 orchestration assessment handoff

Actual Block 1 integration verified under Q279 (DEC-246). Q280–284 accept documentary screening and comparative reference tasks plus native/hybrid priority (DEC-247–251; [Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) §2). OI-002/013/014/020/024 remain open for concrete contracts, applicability/enforcement and actual evidence; OI-004 model access/provider and independence follows Blocks 5–6; OI-003/006/023 developer experience/workspace/interaction follow Block 3, including structured decisions under existing DX-11 (no additional UI requirement or issue). OI-015 remains open for effective controls. OI-016 parked, OI-018 pilot choice Phase 4. §14 unchanged (23 open and three closed); no new/closed/reclassified issue or mandatory waiver. No final technology, runtime acceptance, spending or implementation. Exact checkpoint approval/integration and actual verification required before Block 3.

## 27. Phase 3 — Block 3 developer experience handoff

Actual Block 2 integration verified (DEC-252). Q287–292 accept the comparison scope, worktree priority, reference-installation constraints and private checkpoint (DEC-254–258; [Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) §3). OI-003/006/023 remain open: actual SSH/iPad tunnel and equivalent task/evidence/approval context, workspace separation and controlled continuity evidence; notifications/overview remain Desired / Target. OI-007/015 actual boundary enforcement and OI-009 host capacity remain for Blocks 6–7; provider access/licensing and economics Blocks 5/8; OI-001/013–015/025 continue in Block 4. OI-016 parked, OI-018 pilot choice Phase 4. §14 unchanged (23 open and three closed); no new/closed/reclassified issue or mandatory waiver. No runtime evidence, final technology, spending or implementation. Exact checkpoint publication/integration approval and actual verification required before Block 4.

## 28. Phase 3 — Block 4 context and knowledge handoff

Actual Block 3 integration verified under Q293 (DEC-259). Q294–298 accept common instructions/minimal adapters, file-first selection and the strict automatic-memory gate for managed agents/independent reviews with bounded current workshop exception (DEC-260–263; [Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) §4). OI-001/013/014/025 remain open for topology, concrete contracts, metadata/profile/retrieval, and actual enforcement/maintenance evidence. OI-015 and related OI-002/004/006/024 retain provider/runtime memory controls, actual disablement/absence, negative cross-task/worktree and file-based recovery/review tests; route Blocks 5–6 and Phase 4. OI-016 parked, OI-018 pilot choice Phase 4. §14 unchanged (23 open and three closed); no new/closed/reclassified issue or mandatory waiver. No runtime tests, settings change, spending, final topology/technology or implementation. Exact checkpoint publication/integration approval and actual verification required before Block 5.

## 29. Phase 3 — Block 5 model/provider handoff

Actual Block 4 integration verified under Q299 (DEC-264). Q300–304 accept provider scope, legitimate hybrid access, quality/risk-based tiers and cross-/within-provider review comparison (DEC-265–269; [Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) §5). OI-004/024 remain open for actual access, provider/model configuration, authorized overrides, replaceability, role and reviewer suitability, quality and incremental provider diversity evidence. OI-002/005/015 retain orchestrator integration, common budget/enforceability/lag, credentials, data handling and effective memory disablement/absence; route Blocks 6–8 and Phase 4. OI-016 parked, OI-018 pilot choice Phase 4. §14 unchanged (23 open and three closed); no new/closed/reclassified issue or mandatory waiver. No runtime tests, settings change, spending, final provider/technology or implementation. Exact checkpoint publication/integration approval and verified integration required before Block 6.

## 30. Phase 3 — Block 6 security, quality and task recovery handoff

Actual Block 5 integration verified under Q305 (DEC-270). Q306–310 accept layered isolation, deterministic sensitive-operation control, Development-server local-first quality with complementary authorized CI, Git-first recovery and protected unpublished checkpoint investigation (DEC-271–275; [Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) §6). OI-007/015 remain open for actual isolation, scope enforcement, data/auth/memory and revocation tests; OI-012/014/020/024 for coherent task checkpoints, actual quality/review/effect and recovery evidence. Q310 explicitly reconfirms separate infrastructure project responsibility for Development Server restoration; AIDevEnv verifies prerequisites and owns task/workspace recovery on restored verified infrastructure, not provisioning/restoration. OI-008/010/026 external/shared evidence retained, OI-012 AR-010 unpublished checkpoint assessment remains; Block 7/Phase 4 evidence planning, related OI-004/006/013 and Block 8 cost. §14 unchanged (23 open and three closed); OI-016 parked, OI-018 pilot choice Phase 4. No new/closed/reclassified issue, mandatory waiver, host changes, runtime tests, spending, tool selection or implementation. Exact checkpoint publication/integration approval and verified integration required before Block 7.

## 31. Phase 3 — Block 7 infrastructure handoff

Actual Block 6 integration verified under Q311 (DEC-276). Q312–316 accept staged workload/parallelism investigation, shared-host priority if all mandatory gates proven (Q313 B), simple verified logical environment profile/targeted checks and initial external model focus (DEC-277–281; [Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) §7). OI-007/009/026 remain open for actual host isolation/capacity/current-host prerequisites and external/shared reference evidence; OI-008/010/011 for separately owned fresh-host provisioning/restore, migration and cost/overlap; OI-019 Target compatible app-owned operational information (AR-012 only if authorized). OI-006/012/015/025 retain related scoped workload, task checkpoint and authorization/profile evidence. Q310 responsibility unchanged: server restoration external, task recovery and prerequisite verification AIDevEnv. Route Block 8 common economics and Phase 4 evidence planning; OI-016 parked, OI-018 pilot choice Phase 4. §14 unchanged (23 open and three closed); no new/closed/reclassified issue, mandatory waiver, host measurements/access/change, sizing/technology selection, spending or implementation. Exact checkpoint publication/integration approval and verified integration required before Block 8.

## 32. Phase 3 — Block 8 economics handoff

Actual Block 7 integration verified under Q317 (DEC-282). Q318–322 accept extended OpenAI/Anthropic subscription/contract replacement hypotheses, optional reserve sensitivity, simplicity priority and actual pending-cost accounting, illustrative task/workload/pricing, licensing and effort comparison, existing browser VS Code access PO-reported and no added fixed-cost/access purchase preference (DEC-283–287; [Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) §8). Q321 B requested and Q322 A accepted refinements, not actual contract change or paid exception. OI-004/024 remain open for access, suitability, replaceability and independent review; OI-005/AR-011 for actual provider cost/enforceability/lag, forecasts, combined commitments, warning/controlled stop including concurrency where useful; OI-009/011/026 for verified host resources and shared migration/overlap cost/environment evidence; related OI-003/006/015/023 for actual SSH/workspace/agent controls and effective memory/data gates. §14 unchanged (23 open and three closed); OI-016 parked, OI-018 pilot choice Phase 4. No issue added/closed/reclassified, mandatory waiver, host/account/settings access/change, final technology/contract selection, expenditure or implementation. Exact checkpoint publication/integration approval and verified integration required before Block 9.

## 33. Phase 3 — Block 9 independent review handoff

Actual Block 8 integration verified under Q323 (DEC-288). Q324–328 including Q327 A accept three setup comparison and LangGraph alternative within C, B conditional lead/A fallback if verified, prioritized Phase 4 evidence and focused independent review/private preparation (DEC-289–292; [Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) §9). Full-ID group coverage and issue routes retained, no runtime eligibility pass. OI-001–015/019–020/023–026 remain open for concrete applicability, implementation/enforcement, actual acceptance and reference infrastructure/evidence milestones at assigned scope; OI-016 parked, OI-018 pilot choice Phase 4. §14 unchanged (23 open and three closed); no new/closed/reclassified issue or mandatory waiver. The original 0.9.0 review required actual memory-off evidence and independent model/context (memory gate subsequently superseded by DEC-293; see §34). No implementation, provider contract, trial/spending, host/settings change or final technology/pilot choice. Candidate non-authoritative; PO dispositions/re-review as applicable; separate exact release approval, integration/verification and Phase 3 effective closure before explicit Phase 4 invocation.

## 34. Post-Block 9 — authorized knowledge-policy clarification

DEC-293 supersedes the DEC-262 technical memory gate and workshop exception, retaining required scoped input, traceable project-specific evidence, governed file handover and independently enforced security/data/authorization. OI-013/015/024/025 and related OI-002/004/006 retain actual source selection/provenance, negative unauthorized influence and access tests, role/model independence and feasible memory-control evidence/limitations for Phase 4. Unknown technical memory disablement alone is no longer an eligibility failure; unresolvable prohibited influence or unknown/conflicting mandatory security evidence still blocks affected use. No issue created/closed/reclassified; §14 unchanged (23 open, 3 closed). Private 0.9.1 review procedure explicitly revised; no runtime evidence, implementation, settings change or publication.

## 35. Focused review correction evidence routing

Q329–334 / DEC-294–299 clarify existing evidence obligations, not new issues or reclassification: OI-002/004/005/015/024 pre-inference authorized effective route, auxiliary inference and review model provenance; OI-013/015/025 scoped input assembly plus DEC-293 knowledge-policy evidence; OI-014/020/024 exact implementation, test and affected documents review; OI-012/026 valid independently recoverable checkpoint, external server restoration distinct; OI-007–011/026 capacity/storage cost and migration scenarios; OI-003 DX-02/03 editor preferences (Desired / Initial client evidence), OI-023 DX-13/14 notifications/overview (Desired / Target delivery and evidence), OI-024 paired review experiment. §14 remains unchanged (23 open, 3 closed; OI-018 pilot choice not made); no runtime test, scope expansion, implementation or spend. Focused independent re-review of 0.9.2 returned; Q335 A/DEC-300 accepts all ten original verdicts and the TERR-002 routing correction. Prior §35 shorthand mistakenly grouped editors with Target; this correction preserves §14 and all classifications/statuses. Private 0.9.3 targeted independent delta check prepared but not executed, per subsequent PO instruction DEC-301. Coordinator verified limited documentation corrections; Q336 residual-risk approval and separate Q337–338 release/integration gates. No issue status changed.

## 36. Phase 4 — Block 2 technology and provider evidence routing

Q376–383 (DEC-318–324) refine OI-002/003/004/005/015/018/024 through [Phase 4 specification §2](AIDevEnv_Phase4_Architecture_and_Pilot_Specification.md#2-technology-and-provider-selection). Copilot-first is a tentative native realization, not a final selection; paired A/B work only for actual gaps/justified benefits. Cheapest eligible Copilot plan or BYOK, conditional direct Anthropic access, independent native-review hypothesis and central Mac/iPad SSH continuity need actual eligibility, security, entitlement, auxiliary/model route, cost and review evidence. Related OI-006/012/013/020/025/026 remain open. No new/closed/reclassified issue or status/phase/baseline-blocking changes (23 open, 3 closed), no mandatory waiver, runtime pass, account/access, paid tool, spend or infrastructure/implementation grant. Retain separate M1/M2 and external/shared responsibility.
