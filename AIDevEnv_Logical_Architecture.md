# AIDevEnv — Logical Architecture

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Logical Architecture |
| Version | 1.1.0 |
| Last Updated | 2026-12-29 |
| Status | Logical Architecture Baseline 1.1.0 successor under DEC-308–310; effective only after explicit exact release approval and verified integration on governing main. |
| Owner | Majo (Product Owner) |
| Purpose | Define product-neutral responsibilities, boundaries, information, interactions and contracts that satisfy the approved Requirements Baseline. |

## 1. Architectural Purpose & Principles

### 1.1 Authority and scope

AIDevEnv provides governed AI-assisted development capabilities across independent and explicitly related projects. It coordinates authorized work, knowledge, quality assurance and delivery without assuming ownership of the managed products, external infrastructure or production execution.

The applicable [Requirements Baseline](AIDevEnv_Master_Requirements.md) governs. Baseline 1.0.0 was approved under DEC-125 (adapted public edition tag `v1.0.0-public`); Baseline 1.1.0 and this logical successor amend only the affected contracts under DEC-308–310 after verified exact integration. Historical releases remain unchanged. This architecture describes logical responsibilities rather than a product, framework, deployment topology or implementation choice. The diagram in Master Requirements §5 is a working hypothesis, not a binding design. Nothing in this document authorizes implementation, infrastructure operations, expenditure, production access, protected disclosure or additional repository access.

Preserve all classifications and requirements, including the distinction between Mandatory / Initial model/provider replaceability (AI-10) and Desired / Initial multi-provider operation (AI-02), initial single-user operation (SCOPE-05), and staged acceptance (DEC-109). Support existing deterministic mechanisms before considering custom software; assess alternatives and trade-offs rather than assuming that every logical capability needs its own process, agent or component. Technology and economic assessment remain Phase 3; pilot selection and detailed tests Phase 4. Historically, Logical Architecture Baseline 1.0.0 was the PO-approved final Phase 2 release (Q271), based on independently reviewed 0.9.0 with no material logical contract changes. It becomes effective as governing architecture only upon verified exact integration under the Phase 2 Completion Summary closure contract. The original review, focused re-review and dispositions remain separately traceable.

### 1.2 Workshop and document organization

Use the following sequence, accepted under Q159. Q160 establishes one structured architecture document with minimal necessary redundancy, distinct chapter responsibilities, stable references and selective retrieval. Split a chapter into a separately registered document only when justified and approved. Record rationales and approvals in the [Phase 2 Decision Log](decisions/AIDevEnv_Phase2_Decision_Log.md), not as duplicated history here; maintain unresolved matters in the [Open Issue Log](AIDevEnv_Open_Issue_Log.md).

| Block | Topic | Chapter | Status |
| --- | --- | --- | --- |
| 1 | System Context & Boundaries | §2 | Integrated; Q164/Q168–169 |
| 2 | Security & Trust Boundaries | §3 | Integrated; Q182/Q183 |
| 3 | Project Context & Knowledge | §4 | Integrated; Q196/Q197 |
| 4 | Task Lifecycle & Governance | §5 | Integrated; Q213/Q214 |
| 5 | AI Orchestration | §6 | Integrated; Q227/Q228 |
| 6 | Developer Experience | §7 | Integrated; Q237 and verified checkpoint |
| 7 | Infrastructure Interfaces & Cost | §8 | Integrated; Q249 and verified checkpoint |
| 8 | Architecture Consolidation | §9 | Q256 original preparation; Q257–269 dispositions and corrected candidate; Q270–271 re-review accepted and final release approved, effective on verified integration |

The historical Phase 2 workshop method required per-block approval. For new work, clarify genuine unresolved decisions, consolidate after the PO confirms answers complete, and apply the effective scoped grant and distinct effect guards in §5.4 and Documentation Rules; no routine per-block confirmation. Proceed with approved routine work without redundant confirmations. See [Documentation Rules](DOCUMENTATION_RULES.md) and the [Phase 2 Starter Prompt](AIDevEnv_Phase2_Starter_Prompt.md). The accepted TASK-001 retrospective (§11) is input to later design decisions, not automatically a new product requirement or a technology choice.

## 2. System Context & Boundaries

### 2.1 Logical system context

Functional, responsibility and interaction boundaries are distinct. Functional capability ownership does not imply technical implementation or physical deployment ownership. The same person may perform multiple human roles initially; role distinctions do not require multi-user infrastructure.

```mermaid
flowchart TD
  PO["Product Owner"]
  subgraph AE["AIDevEnv — governed development capabilities"]
    UX["Developer interaction"]
    OR["Orchestration & task management"]
    KN["Project knowledge"]
    QG["Quality governance & authorization"]
    DC["Delivery coordination & cost control"]
  end
  MP["Managed projects — project-owned products and knowledge"]
  DEP["External project dependencies — scoped access"]
  SVC["External services — AI, source control, workspaces"]
  INF["Infrastructure operator/provider — verified environment outcomes"]
  RH["Approved release handover"]
  H["Human authorization & initiation"]
  DD["Project-specific deterministic delivery"]
  PR["Production — no AI agents"]
  PO <--> UX
  UX <--> OR
  OR <--> KN
  OR <--> QG
  QG <--> DC
  OR <--> MP
  KN <--> DEP
  OR <--> SVC
  INF -->|"Verified prerequisites / outcomes"| AE
  DC -->|"Release evidence and references only"| RH
  RH --> H
  PO --> H
  H --> DD
  DD --> PR
```

Arrows represent logical interactions or exchanges, not credentials, unrestricted access, guaranteed connectivity or selected mechanisms. The production path is physically and logically protected according to SEC-09; no agent access or execution in production is authorized. See §3 for logical trust controls and information flows, §5 for the remaining detailed task/authorization contracts.

### 2.2 Actor and responsibility boundaries

| Actor or capability owner | Accountable responsibility | Interface / limit |
| --- | --- | --- |
| Product Owner | Objectives, scope, critical decisions, explicit approvals, risk acceptance and termination | Reviewable decisions and evidence; authorization is distinct from actual permissions |
| AIDevEnv | Developer interaction, logical orchestration, scoped context and tasks, quality governance, authorization coordination, controlled delivery, cost control and recoverable project/task state | Governed collaboration; no automatic ownership of managed products or external services |
| Managed project | Its functional and technical product requirements, project-specific knowledge, tests, quality objectives, deployment and application-specific recovery procedures | Explicit task scope and authorized changes; no implicit cross-project grants |
| External Project Dependency | Its own authoritative source, interface and deliverable evidence | Explicitly declared, necessary and authorized relationship; no full onboarding required for scoped read-only use |
| External Service | Contracted or otherwise authorized capabilities such as models, source control and supporting workspaces | Consume approved functionality without assuming control of provider operation; provider choices and actual integration assessed later |
| Infrastructure operator/provider (reference installation: separate infrastructure project) | Provisioning, hosting, host migration and infrastructure evidence | AIDevEnv verifies required capabilities and contributes workload needs, recoverable task/project state and its part of environment isolation; no mandatory project coupling (§8) |
| Production delivery operator / process | Separately authorized human-initiated deterministic execution using the approved release and project-specific procedure, initially | No AI agents in production; no implied deployment authorization from a development or integration approval |

The infrastructure project may itself be a Managed Project while supplying external/shared outcomes to AIDevEnv. These relationships are independent of access and task authorization. Application-specific monitoring and diagnostics remain application-owned; common operational information standards and cross-application evaluation remain Desired / Target (SCOPE-03/04).

### 2.3 Managed Projects and external dependencies (Q161)

Distinguish Managed Project, External Project Dependency and External Service for context and responsibility selection. A scoped, explicitly authorized read-only use of an external project does not require complete managed-project onboarding. If a project itself is to be changed, establish the required project and task context, applicable policies and explicit authorization before the change; the accepted urgent-task minimum context and prioritized follow-up gap rules remain applicable (DEC-124). A dependency declaration, project hierarchy, an inventory entry or mere repository proximity cannot grant read, write or execution access, including transitively.

This decision does not select a project registry, physical repository topology, profile schema, access mechanism or technical onboarding flow; see §4 and OI-001/025.

### 2.4 External outcomes and acceptance (Q162)

Each contributing project is responsible for its deliverable and authoritative evidence. AIDevEnv records only what is required to assess its own acceptance: the referenced outcome/requirement, accountable contributor, due milestone, actual status or decision and reference to the authoritative evidence/revision, including outstanding gaps. Reference evidence rather than reproducing it or assuming supplier ownership. This is a logical information contract, not a chosen storage schema.

- Milestone 1: applicable internal Mandatory / Initial outcomes and current-host External Dependency/Shared prerequisites, after verified environment isolation and separately authorized setup.
- Milestone 2: remaining mandatory new-host reconstruction, recovery and migration outcomes from their accountable projects. Outstanding mandatory outcomes remain due, not waived, passed or reclassified.

A shared cross-project acceptance-management capability is an optional future architectural possibility if demonstrated need warrants it; it is not a new requirement or selected design. Section 8 defines outcome/capability and evidence boundaries without requiring a formal coupled project interface (Q238–240); OI-026 retains concrete reference-installation dependencies, recovery inputs and acceptance evidence. Actual isolation, capacity, reconstruction and runtime evidence have not been established by the workshop.

### 2.5 Production release handover (Q163)

AIDevEnv provides a common logical release-handover contract to the separately controlled, project-specific deterministic delivery procedure. It contains or references the approved release/revision, relevant quality evidence and unresolved/accepted deviations, applicable deployment prerequisites and the authoritative project-specific procedure. Exact schema, transport and validation mechanism remain open; reference evidence rather than duplicating it.

The handover conveys no credentials, production data, production access or deployment authorization. Integration and staging approvals do not authorize production. A human separately authorizes and initiates the approved deterministic production path initially; no AI agents enter or execute in production (SCM-07, SEC-09, DEC-077/078). Any optional future external orchestration remains constrained by SCM-18 and SEC-09. Project-specific delivery procedures remain owned by the respective projects; their development and non-production rehearsal are subject to scoped authorization. Detailed trust controls and task/approval contracts follow in §§3 and 5.

### 2.6 Traceability and remaining design work

| Accepted logical decision | Decision record | Requirement / acceptance references | Remaining issue / destination |
| --- | --- | --- | --- |
| Explicit project and external dependency distinction; proportionate onboarding | DEC-134 / Q161 | DX-12; CTX-05–12; DOC-14; DEC-124; AC-06, AC-92 | OI-001/025, §4; OI-015, §3 |
| Decentralized evidence ownership; own acceptance status and references | DEC-135 / Q162 | INF-04–08; DEC-109/114; AC-15, AC-73, AC-79, AC-87 | OI-026, §8; OI-007/015, §3 |
| Standard logical release handover; project-owned deterministic production procedure | DEC-136 / Q163 | SCOPE-01; SCM-07/15; SEC-09/12; DEC-113/123; AC-10, AC-15, AC-65, AC-69 | OI-007/015, §3; OI-012/024, §5 |
| Block 1 consolidation and checkpoint preparation | DEC-137 / Q164 | Phase 2 scope; §1.2 | No issue closed; no implementation authorization |

Block 1 settles the high-level boundaries only; all unresolved project issues retain their actual status and phase routing. Technical feasibility, schemas, isolation evidence and concrete pilot tests are not demonstrated.

## 3. Security & Trust Boundaries

### 3.1 Authorization and enforcement (Q174, Q180)

AIDevEnv coordinates a common logical authorization decision covering the authorized role, task, project, environment and permitted operation. Actual enforcement occurs independently at each resource or execution boundary; policy decisions, granted capabilities and actual effects are distinct. The applicable approved policies and human authorization constrain the decision; a model, context document, dependency, output, quality override or tool capability cannot enlarge it. Routine operations within scope may proceed autonomously; sensitive, destructive, privilege-expanding or otherwise unauthorized operations require applicable explicit authorization. Unknown or conflicting policy, identity, scope or evidence does not grant permission. No particular central service, policy engine or custom implementation is implied.

```mermaid
flowchart TD
  PO["Product Owner / approved policies"] --> AZ["Logical authorization decision"]
  TASK["Verified task, role, project, environment, operation"] --> AZ
  AZ --> AG["AI orchestration / agents"]
  AG --> GUARD["Independent enforcement at resource boundary"]
  AZ -->|"Applicable authorization"| GUARD
  GUARD -->|"Authorized operation only"| DEV["Development / optional test"]
  GUARD -->|"Distinct staging context and policy"| ST["Staging"]
  GUARD --> EXT["Scoped repository / dependency / external service access"]
  GUARD --> AUTH["Controlled credential mechanism"]
  AG --> H["Approved release handover"]
  H --> HUMAN["Separate human authorization and initiation"]
  HUMAN --> DET["Project-owned deterministic production procedure"]
  DET --> PROD["Production — agent-free"]
```

The arrows express responsibilities and permitted logical interactions, not connectivity or privileges. No AI access to the production trust boundary (including via a shared host or indirect execution path). If an AI operation cannot be independently constrained or its required data flows cannot be protected, block that operation. A separately authorized controlled human or deterministic alternative may fulfill the operation only if all applicable controls remain effective; verify the actual result. Do not mark unmet mandatory outcomes passed, replace enforcement with prompt promises, or use the alternative to widen access. See §5 for scoped grant lifetime, revocation, interruption, approval and handover contracts.

### 3.2 Environment roles and release validation (Q175, Q177)

| Logical environment | Responsibility | AI / authorization boundary |
| --- | --- | --- |
| Development | Development, functional tests, review, prepare release and deployment procedures | Scoped agent work and routine automation under approved task context |
| Optional dedicated test | Additional test needs when development is insufficient | Separate applicable non-production scope and data policy; no mandatory initial additional environment |
| Staging | Rehearse production-like installation, migration and deployment; validate installation using synthetic/non-production inputs | Distinct task and authorization context; default project practice is deterministic deployment and validation, with AI assistance for preparation or validation when deterministic checks are insufficient. Prefer AI assistance outside the environment; explicitly permitted staging-specific operations remain configurable (SCM-07), never inferred from development or integration approval |
| Production | Operate the released product through approved deterministic execution and authorized humans | Agent-free; separate human approval and initiation initially; production data and secrets never become AI inputs; §2.5 |

Functional tests belong in development or, if warranted, a dedicated test environment. Staging checks focus on successful deployment/installation and production-path rehearsal, not an additional ordinary development environment. Prefer reliable reproducible script-based validation when available; use scoped AI-assisted validation as a complement when deterministic checks are unavailable or insufficient, only with permitted non-production data and explicit staging authorization for activities inside staging. The default is not a universal ban on authorized staging operations: contrasting configurable policies and denial of unauthorized sensitive operations remain required (DEC-113). Staging evidence supports but cannot grant production approval. Retain the approved release/revision, procedure reference and permitted validation evidence for §2.5 handover. No hosting topology or initial extra environment selected.

### 3.3 Information classification and credentials (Q176, Q178)

Use risk-proportionate information classification based on origin, category, sensitivity, project policy and task context. More granular classification is appropriate when risk requires it; no universal per-file or per-field catalog is implied.

| Information flow | Logical permission boundary |
| --- | --- |
| Ordinary open-source code, non-sensitive test information | Allowed only for approved task, project and provider/model policy |
| Protected project information | Only within applicable explicitly permitted processing and disclosure boundaries; otherwise deny |
| Unknown classification | Hold the affected transfer or action pending clarification |
| Production data, credentials and other secrets | Must not be transferred to AI models or external AI providers in any environment, including ancillary interfaces, diagnostic uploads and attachments; enforce the outbound and persistence boundary. Secret values excluded from prompts, handovers, logs and persistent development artifacts (SEC-12); only the narrow authentication exception below. |
| Purpose-bound provider-owned authentication credential | Narrow exception only through controlled authentication to the intended provider authentication endpoint (SEC-10/12; DEC-123); never model input, never application/production secrets or unrelated endpoints |

A functional authorization is not knowledge of credentials. Separate the scoped task authorization, technical identity executing the operation and controlled credential mechanism. Reuse appropriately purpose- and environment-bound technical identities where effective; temporary credentials are preferred where justified and supported, not necessarily a new identity for every task. Revocation of task authorization must be effective independently of identity/credential lifetime. Controlled credential renewal, revocation and recovery remain required; do not embed credentials in task/project artifacts. Assess actual enforcement and provider-specific flows in Phase 3; in Phase 4 specify Security Reviewer/DevOps-owned synthetic-marker checks of model requests, ancillary provider channels, persistence and intended versus wrong authentication endpoints (AC-66–68). Execute only under separate applicable authorization; no real secrets or production data. Do not claim that any current provider or tool implements these protections.

### 3.4 Threat model and response (Q179)

Common AIDevEnv threats and logical controls are described here; project owners supplement them with project-specific risk analysis and controls where justified (including security-sensitive applications). The model is an initial logical assessment, not demonstrated technical effectiveness or a comprehensive project-specific threat inventory.

| Threat / affected boundary | Logical control and evidence focus |
| --- | --- |
| Unauthorized action, excessive privileges, stale/revoked task authorization | Independently enforce scope, current authority and sensitive-operation gates; deny unauthorized or revoked operations |
| Untrusted instructions in context, dependency or tool output | Verified authority and scoped retrieval; untrusted content cannot change policy or permissions |
| Exposure of protected data, credentials or authentication misrouting | Classification and controlled data/credential path; synthetic negative tests and recovery/renewal evidence |
| Cross-project or cross-environment access, indirect production execution | Explicit dependencies and separate environment identities/execution paths; negative tests including shared-host privileged paths |
| Bypassed review/integration gates, stale or manipulated revisions/dependencies | Verify exact approved refs, scope, review and approval evidence; stop on mismatches |
| Suspected violation or ambiguous effect | Stop affected activities, record safe evidence, notify appropriate owner, assess alternatives and recommend; only authorized protective or remediation actions |

Existing task, approval, change and incident traceability supports response; no dedicated initial security audit, comprehensive command/file-access logging or incident platform is implied (DEC-083/084). Phase 3 assesses concrete mechanisms and risks; Phase 4 defines tests using synthetic/non-production inputs. §4 handles trust of contextual information, §5 task revocation and interruption, §6 agent responsibilities, §7 notification, §8 infrastructure ownership and recovery. Quality risk acceptance cannot override security constraints.

### 3.5 Future administration boundary (Q181)

SCOPE-02 is Mandatory / Target, not an initial implementation deliverable. Future authorized AI-assisted administrative execution in non-production is permitted only where effective scoping prevents indirect or direct production access or execution, including privileged shared-host operations that could affect production. If isolation or privilege boundaries cannot guarantee this, no AI access to those operations; prepare/review eligible non-sensitive instructions outside the production boundary and use separately authorized humans or deterministic processes. Production remains agent-free, with no protected production data sent to AI. Optional / Future Extension SCM-18 remains distinct from SCOPE-02 and requires separate selection and approval. No administration capability, host change, live production validation or implementation is authorized by this design.

### 3.6 Traceability and remaining evidence

| Logical decision | Decision record | Requirement / acceptance references | Remaining assessment |
| --- | --- | --- | --- |
| Common authorization, enforcement and controlled fallback | DEC-143, DEC-148 / Q174, Q180 | SEC-02–04/06/08/13–15; DX-09/11; AC-10/65/69–71 | OI-007/015; task contracts §5; Phase 3/4 |
| Environment roles and staging validation | DEC-144 / Q175, Q177 | SCM-07; INF-05–06; SEC-01/04/09/13; AC-10/15/65/69 | OI-007/015; compare configurations, verify isolation before setup; Phase 3/4 |
| Classified data and controlled technical identities | DEC-145–146 / Q176, Q178 | SEC-05/07/10–12; AC-66–68 | OI-004/013/015; provider/auth mechanisms and synthetic evidence |
| Common threat model and project-specific risk controls | DEC-147 / Q179 | SEC-01–15; AC-65–71 | OI-015; §§4–8, Phase 3/4 |
| Future administrative scope | DEC-149 / Q181 | SCOPE-02; SEC-03/08/09/13; SCM-18; AC-65/72 if applicable | OI-021 logical question resolved on verified Q183 checkpoint integration; technical verification under OI-007/015, no implementation |
| Block 2 acceptance | DEC-150 / Q182 | SEC-01–15; approved Baseline 1.0.0 unchanged | Technical feasibility and acceptance evidence not demonstrated; see Open Issue Log §14 |

The common and external/shared evidence ownership established in §2.4 applies. Isolation prerequisites remain due before Milestone 1 setup; new-host isolation and remaining outcomes are due at Milestone 2. No baseline requirement or acceptance scenario is waived. The use of a deterministic repository maintenance helper (DEC-142) is a local workshop practice, not evidence of the implemented logical architecture or tool choice for the product.

## 4. Project Context & Knowledge

### 4.1 Logical context hierarchy and ownership (Q184, Q191)

A flexible single-parent hierarchy comprises a shared platform policy context, optional intermediate grouping/domain contexts and managed project contexts. Each non-root context has exactly one parent, with no inheritance cycles. A grouping context may hold shared standards and conventions without becoming a managed software project or requiring all managed-project artifacts. The platform standards context is logically distinct from the managed AIDevEnv product context; layers and responsibilities do not dictate one repository per node. A managed project may also provide a parent context. Explicit dependency relationships are independent of hierarchy and may cross branches of it; ownership and authority follow §2.3 and CTX-05–12.

```mermaid
flowchart TD
  ROOT["Shared platform context — common policies, roles, standards, templates"]
  GROUP["Optional domain / grouping context"]
  P1["Managed project A"]
  P2["Managed project B"]
  P3["Managed AIDevEnv project"]
  T["Scoped task context"]
  ROOT -->|"Inheritance"| GROUP
  ROOT -->|"Inheritance"| P3
  GROUP -->|"Inheritance"| P1
  GROUP -->|"Inheritance"| P2
  P1 -.->|"Explicit dependency; not inheritance or access grant"| P2
  P1 -->|"Relevant authorized information"| T
  P2 -.->|"Scoped authorized dependency information only"| T
```

Arrows represent logical context inheritance, directed dependencies and selection only. They are not permissions, file paths or chosen deployment topology. Dependent projects own their directional dependency declarations and required access scopes; the dependency target owns its exposed interface/facts. Parent views reference or derive from those declarations without competing authority. Access to a dependency, including transitive dependencies or a coordinated write across projects, is allowed only within the independently enforced task scope (§3.1).

**Repository representations to assess (CTX-03; AC-06):**

| Candidate representation | Advantages | Trade-offs and limitations |
| --- | --- | --- |
| Separate repositories with explicit context and revision references (preferred Phase 3 investigation hypothesis, Q191) | Preserve independent project releases, ownership and independently scoped repository access; support existing independent projects | Context resolution and cross-repository changes need explicit references, verifiable policy baselines and coordinated integration; no implied atomic multi-repo update |
| Monorepo with logical context metadata | Common revision and coordinated changes within that repository; fewer repository references for shared content | Coupled repository lifecycle, potentially more complex scoped access and selective retrieval; releases may require additional conventions |
| Parent repository with submodules / explicit linked repositories | Independent target histories and pinned relationships can represent a coordinated revision set | Additional Git lifecycle, checkout/update/permission complexity; submodule linkage is not rule inheritance or access authorization |

Assess compatibility with flexible hierarchy, existing projects, rule resolution, access isolation, exact revision recovery, multi-repo failure handling, operational effort and cost in Phase 3. Independently versioned repositories remain the preferred investigation hypothesis, not a selected topology or mandatory repository-per-context mapping. Technical feasibility and evidence remain OI-001 (Phase 3 / Phase 4); no repository creation or restructuring.

### 4.2 Rule resolution and scoped knowledge (Q185, Q194)

The following logical contract distinguishes applicable scope, authority and effective rule; it does not prescribe a schema, serialization, central runtime or physical store.

| Information | Responsibility and resolution |
| --- | --- |
| Mandatory policies | Applicable shared/parent/project mandatory constraints accumulate; no narrower context, task, dependency, role adaptation or default may weaken them. Unresolvable conflict blocks affected activity and is reported |
| Inherited defaults | Most specific permitted default applies; an intentional override is explicitly identifiable and traceable to its inherited source, scope and effective value. Approved scoped rules apply routinely without redundant per-task approvals |
| Additive guidance | Supplements applicable rules within authorized scope; no conflicting addition may override a higher-priority constraint |
| Policy baseline | Task records applicable policy sources, exact revisions, scope/classification and effective rules/overrides or stable references to their resolution; relevant changes trigger impact assessment and renewed authorization where required (§5) |
| Role/skill/instruction adaptations | Shared definitions reused; local adaptations limited to permitted project/descendant scope, not sibling or shared definitions, without weakening mandatory constraints (§6) |

Resolution follows authorized ancestry, rule classifications and explicit permitted adaptations, not retrieval order or arbitrary document proximity. Missing or conflicting policy evidence must be resolved before affected work. Task scope and actual enforcement remain distinct (Chapter 3). Rules, templates and task-specific operating instructions have distinct responsibilities; document text, metadata, generated output, examples and contextual data do not themselves grant authority (SEC-14).

Use centrally maintained versioned templates with controlled project-specific adaptations/extensions (DOC-12). Refer to applicable template identity/revision and permitted adaptation where needed; documents created from a template are project-owned artifacts, not live copies of template content. A new template revision does not automatically rewrite earlier documents or require a blanket migration; assess impact and authorize required changes. Applicable mandatory policies remain effective regardless of template lifecycle.

### 4.3 Knowledge artifacts, metadata and source authority (Q187, Q188)

| Artifact | Logical responsibility |
| --- | --- |
| README | Concise entry and human/AI orientation |
| Project Inventory | Catalogue of existing artifact identities, locations, purpose, scope, owners and authority/use; not a duplicate of detailed content |
| Project Profile | AI-oriented compact map of responsibilities, components/capabilities, interfaces/dependencies, relevant knowledge/data/test sources, gaps and revision references; not a competing product specification or access grant |
| Product Documentation / User Documentation | Current approved functional and technical product definition / separately maintained user-facing information appropriate to the audience |
| Requirements, decisions, open issues and change history | Approved requirements where applicable; historical rationale, stable decision/status references, unresolved questions and traceable change records; no silent history rewrite |
| Task context | Individual authorized requirements, policy baseline, plan, state, scoped references and handovers (§5), not shared product state |
| Descriptive metadata | Compact document identity/type, scope, version/status, and relevant discovery cues (topics, brief summary, references when useful); not a duplicate substantive document or evidence of granted permissions |

Keep one authoritative location for each kind of information and distinguish approved intended state, observed facts, estimates, gaps and review results. Document/implementation discrepancies need explicit resolution (DOC-13). A common minimum metadata model supports selective retrieval and is extensible by artifact type/project under mandatory policies. Markdown front matter is the preferred representation for Markdown metadata, not a mandated platform-wide technology or final schema. Avoid duplicate maintenance of identical header and front-matter values. Describe enough to locate relevant material, not restate its contents. Actual governing repository ref, commit/blob/revision and source authority must be verified independently; a self-declared version or status does not establish approval, integrity or authorization. Existing document headers are not migrated by this decision. No additional inventory format or storage/index technology is prescribed.

Each managed project has a stable profile entry point (reference name PROFILE.md) that can link to independently maintained thematic profile fragments where justified by size, responsibilities and use. Single document or modular presentation does not change the logical contract; neither a .profile/ folder nor specific metadata syntax is selected. Inventory and source references remain traceable; avoid redundant machine-readable copies of the same inventory before justified (DEC-028). Missing, uncertain and outdated information must be explicit, not inferred as verified.

### 4.4 Selective, reproducible task context (Q186, Q189)

```mermaid
flowchart TD
  T["Task and independently authorized scope"]
  V["Verify authority, scope, refs, effective policies"]
  F["Deterministic preselection — metadata, profile, inventory, revisions"]
  AI["AI semantic selection / gap identification"]
  R["Retrieve needed authorized content or sections"]
  CT["Reference-based task context and handover"]
  T --> V --> F --> AI --> R --> CT
  CT -.->|"Expand only when needed and authorized"| V
```

The task records source identity, authoritative owner/reference, resolved revision or content digest as applicable, effective policy baseline and relevant location/section/ID references. Selective retrieval uses relevant portions of verified sources rather than retaining whole projects, complete conversations, historical example collections or redundant document copies; unchanged verified references may be reused. Context assembly initially combines deterministic checks/filtering (e.g. identities, scope, metadata, revisions and policy resolution) and AI-assisted semantic selection of genuinely necessary information. AI may request additional context within authorization, never change the independently enforced access scope. Metadata is subject to source verification and the trust rules of §3. Context gaps or relevant revision/policy changes require clarification or impact assessment before affected work resumes. Trace actual historical sources and do not silently substitute an outdated revision for current governing context.

A scoped, authorized snapshot may supplement references where necessary for reliable recovery, for example when an external source cannot be reliably versioned or recovered. Preserve origin, captured revision/time precision and limitations, subject to protected-data controls, without reconstructing missing facts or duplicating entire sources by default. No context tool, indexing service or retrieval implementation selected. Assess actual selective access to metadata and document sections, cost, retention and reproducibility in Phase 3; in Phase 4 specify Documentation Specialist/DevOps-owned AC-38/41 profile/context selection and related task recovery checks for later authorized verification.

### 4.5 Profiling lifecycle and maintenance (Q190)

During initial creation/onboarding establish README, inventory and a sufficiently grounded project profile. For existing projects with incomplete documentation, profiling and documentation consolidation must be the first task in the absence of a more urgent task (DOC-14). Urgent work before full remediation requires minimum affected-scope, dependency, risk and control understanding; stop if insufficient, preserve mandatory approval/security controls, record and promptly prioritize remaining gaps (DEC-124, AC-92). No implicit requirement for all managed projects to be fully profiled before any urgent work; no full onboarding of an authorized read-only external project dependency solely for scoped use. Establish the project-owned quality baseline where feasible at onboarding, with the assessment and comparison responsibilities in §5.4.

Maintain the profile incrementally with relevant authorized task changes: identify changed authoritative artifacts/revisions deterministically where possible, assess semantic impact, prepare targeted profile/documentation updates and include them in task review before integration. Distinguish stale/gap evidence from approved current information. No unnecessary full scan per unchanged task. A controlled full rebuild from verified current sources is possible when warranted (major changes, stale/uncertain profile, improved AI capabilities or more efficient profiling/retrieval); review the candidate against authoritative facts, preserve provenance and prior history, and integrate only through approved change governance. A regenerated profile cannot silently alter requirements, resolve documentation discrepancies, or modify other projects. Formats, validation mechanisms and performance evidence remain OI-025.

### 4.6 Language and controlled shared learning (Q192–195)

Distinguish dialogue language from persistent project language. Dialogue follows the language of the user's last actual prompt, not quoted material, source code or document excerpts alone; fallback to last unambiguous dialogue language or applicable explicit user preference, and respect explicit overrides. Documentation/project language is a configurable persistent project convention inherited from the applicable default (English under current baseline) with controlled exceptions; maintain current project consistency and use configured language for relevant current source-code comments. A change of project language requires a conscious decision and impact/effort assessment, then an explicitly authorized migration of affected current project artifacts including relevant source-code comments. Preserve original historical records and independent review evidence; technical identifiers, API contracts and external artifacts are not automatically translated. No multilingual duplication required; no change to AIDevEnv's existing German dialogue / English documentation or active settings payload by this architecture decision.

Capture useful lessons initially at the relevant project/task scope; generalizable improvements may be proposed with evidence, provenance, benefit and impact. Shared policy, role, template or guidance changes require an explicitly approved separate shared AIDevEnv change, including applicable impact assessment of descendants and active tasks. No automatic promotion, shared context contamination or sibling modification. A central cross-project collection of improvement proposals is a Desired / Future Extension architecture option (Q195), not an additional product requirement, central knowledge engine or approved implementation.

### 4.7 Traceability and remaining evidence

| Logical decision | Decision record | Requirement / acceptance references | Remaining assessment |
| --- | --- | --- | --- |
| Logical hierarchy; independent repository alternatives | DEC-153, DEC-159 / Q184, Q191 | CTX-01–03/05–06/09–12; AC-06/36/39 | OI-001; Phase 3 comparison incl. cost, feasibility and isolation; Phase 4 evidence |
| Explicit rule overrides, policy/template governance | DEC-154, DEC-161 / Q185, Q194 | CTX-04/07–08/13–14; DOC-12; AI-13; AC-06/27/37–38/44 | OI-013/014; §5 task contracts, §6 role/skill/instruction contracts |
| Reference-based context, metadata and hybrid selection | DEC-155/156/158 / Q186–187, Q189 | CTX-14–17; AI-05–06/08; DOC-08/10; SEC-14; AC-38/40–41 | OI-013/014/025, §§5–6; Phase 3/4 |
| Modular profile and incremental/full rebuild lifecycle | DEC-157 / Q188, Q190 | CTX-15–17; DOC-10/14–15; AC-40–43/45/92 | OI-025; Phase 3 formats/feasibility and Phase 4 tests |
| Language and controlled shared learning | DEC-160, DEC-162 / Q192–193, Q195 | CTX-04/07–08/13; DOC-01–03/06/12; AC-07/44 | OI-013/014; §6; no new requirement |
| Block 3 acceptance | DEC-163 / Q196 | Approved Baseline 1.0.0 unchanged | OI-001/013/014/025 remain open; logical design accepted, no runtime acceptance |

Existing decision/issue logical minimum fields and history rules (DEC-122, Master Requirements §4.4) apply: stable identity, actual date/timestamp precision, status, context, decision/rationale and relevant references; current issue owner where applicable, phase, baseline-blocking flag and resolution/action. Final schemas/status transitions and task handover contract remain §5/§6, not duplicated here. Detailed implementation, tooling, enforcement and evidence remain later-phase work. No new or reclassified product requirement, mandatory outcome waiver or technical readiness claim.

## 5. Task Lifecycle & Governance

### 5.1 Task definition, work packages and adaptive workflow (Q200, Q203)

A task is a stable, individually identifiable authorized work context with objective, type, scope, applicable policies/requirements, expected deliverables and explicit task-specific completion criteria. Its definition and authorization are distinct: capturing/activating a work item does not authorize implementation, integration, protected publication or production delivery. Keep approved product knowledge in project-owned artifacts (§4.3); task context references it and records the work, evidence and approvals. An overall task may coordinate work packages/subtasks with stable identities, parent association, objective, assigned responsibility, scoped inputs/outputs, dependencies, own progress/results and completion conditions. Package delegation stays within explicit applicable authorization; no access enlargement through hierarchy, dependency or delegation. Additional approval only when required by scope, risk, changed conditions or a mandatory control. Independent follow-on work needs its own task identity and authorization; arbitrary recursive hierarchy is not required (DEC-058). Parallel independent activities remain Desired / Initial (AI-16–17), subject to safe isolation and authorization.

Use common logical workflow building blocks, assembled proportionately by purpose, complexity, risk and impact, not a rigid identical pipeline with redundant steps. Assess applicable mandatory reviews, approvals and quality controls; record applicability and reasons for omitted steps. Task-specific work sequence, prerequisites, assigned roles, expected evidence and completion criteria are explicit. Reassessment/rework changes the affected plan or gate evidence and requires appropriate renewed review/approval where material. Master Requirements §6 and DEC-120 establish the required control dependencies, not a fixed engine:

```mermaid
flowchart TD
  C["Capture & refine task / requirements"] --> RR["Applicable independent requirements review"]
  RR --> RA["Bind reviewed scope and substantive PO decisions"]
  RA --> P["Plan scope, workflow, work packages, checks"]
  P --> PA["Verify effective implementation grant / prerequisites"]
  PA --> X["Authorized execution, verification, docs/profile"]
  X --> IR["Applicable independent implementation review"]
  IR --> IA["Bind final eligible candidate / verify publication grant"]
  IA --> PUB["Authorized branch publication and effect verification"]
  PUB --> IG["Verify current integration grant / exact eligible candidate"]
  IG --> INT["Authorized integration / applicable delivery"]
  INT --> F["Verify task-specific completion criteria"]
  F --> CL["Completed"]
  X -.->|"Rework or exception"| P
  IR -.->|"Rework within valid approved scope only"| X
  IR -.->|"Material impact"| G["Reassess and return to earliest affected review / approval gate"]
  INT -.->|"Partial or ambiguous effects"| RX["Stop affected; reconcile and assess recovery"]
  RX -.->|"Valid authorization / assessed plan"| X
```

Arrows express logical ordering where applicable, not one mandatory sequence of technical agents. The material-impact guard returns to the earliest applicable affected review or authorization, not necessarily task capture; affected work waits until the renewed controls are satisfied. A contingent grant can be issued before review but only becomes effective after applicable independent requirements review, scope, plan and predicates are satisfied. The PO decides substantive requirements/criteria, final-prompt content, material architecture choices and scope or explicitly delegates bounded routine detail; no new approval for faithful compilation, plan refinement and scoped work packages. Independent implementation review remains required for relevant changes (AI-18/19, SCM-12), simplified editorial review permitted. The diagram depicts dependent gates where applicable, including distinct publication and integration; recorded grants may precede their effective use (§5.4). A non-code task need not integrate or deploy. Production remains separate, agent-free, deterministic and explicitly approved/human-initiated initially (§2.5/§3). Staging has distinct task/authorization context (§3.2). Initial adaptive selection and common state (AI-20, TASK-11/17) are distinct from SCOPE-07 Mandatory / Target reusable task-type workflow definitions (AC-91); no custom workflow engine or one runtime per logical role implied.

### 5.2 Compact common status semantics (Q198, Q212 as refined with Q213)

Use independent dimensions and minimal persisted logical state values with actual results, applicability, cause, validity and provenance as separate information. The status vocabulary below is the accepted logical model, not selected machine enums/schema or technical state engine. A state may be represented or derived deterministically from the applicable verified facts, but never inferred solely from chat history or file existence. Record transitions and their guards/evidence. Per-work-package and per-resource/target state remain visible; aggregate status may not obscure partial, failed or uncertain effects.

| Dimension | Logical values and meaning |
| --- | --- |
| Task lifecycle | Draft (captured/prepared), Open (active work context, not a blanket authorization), Completed (task-specific completion criteria verified including applicable approvals), Terminated (premature conclusion; not success). Completed/Terminated are terminal for execution of that task; new authorized task for further work. |
| Execution | Idle (no active or suspended execution; readiness derived from prerequisites), Running (active), Suspended (affected execution held until explicit resume conditions are satisfied). Preserve reason(s), required action, current effects and applicable recovery/authorization conditions, rather than distinct Waiting, Blocked or Interrupted status values. |
| Approval | Pending (applicable requested decision outstanding), Approved (valid grant subject to conditions), Rejected (decision not granted), Invalid (previous grant no longer effective; reason and history distinguish revocation, supersession, expiry or material invalidation). Applicability, absence of request and validity conditions recorded separately. |
| Integration | Pending, In Progress, Integrated (actual approved change verified), Partial (some required target effects achieved, others outstanding/failed), Failed, Uncertain (actual effect not reliably determined). Preserve per-repository actual refs/results, pending changes and failed attempts; a partial result can also contain failed/uncertain operations. |
| Delivery | Separate per authorized target environment, using shared status semantics where meaningful; no assumption that integration, staging validation or production deployment are equivalent. Applicability and authority each distinct. |
| Workflow | Current applicable task-specific step(s), responsibility, prerequisite/result and next action, not separate lifecycle states for every step. |

```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Open: activate defined task
  Draft --> Terminated: terminate
  Open --> Completed: criteria and applicable approvals verified
  Open --> Terminated: authorized early termination and safe stop
  Completed --> [*]
  Terminated --> [*]
```

Execution may move Idle to Running only when current scope, approval, prerequisite and policy guards allow; routine completed execution returns Idle, with actual result/evidence. Running or Idle may be Suspended for an expected wait, missing prerequisite, blocked dependency, interruption, authorization withdrawal or recovery requirement. Suspended is not itself a permission to execute: record reason(s), affected scope, next action, resume conditions and whether actual effects need reconciliation, including safe-stop progress if active work has not stopped yet. Resume only after these conditions and current authority are verified (§5.5); readiness is derived, not a persisted Ready state. An approval request, rejection or invalidation need not terminate the task, but cannot allow affected unauthorized work. Terminal lifecycle does not erase existing results, issues, history or uncertain effects, and cannot be revived by old status/checkpoint. A termination/revocation directive immediately blocks pending affected starts even while active work is stopping (§5.7). Actual state and claimed state must be reconciled before resuming; no artificial success or blind transition.

An expected approval wait, unforeseen obstruction and interrupted execution retain different reasons/next actions (e.g. wait for explicit approval, resolve dependency, verify interrupted effects and recover), not extra execution status values. Not Applicable is an applicability determination, not a state; not-requested approval is absence of an outstanding request. No separate Ready, Waiting, Blocked, Interrupted, Not Requested, Revoked, Superseded or Expired execution/approval state is needed beyond the accepted semantics and provenance. Quality result, override, exception and execution event information remain separately traceable (§5.4).

### 5.3 Task information contract and handover (Q199, Q205)

Distinguish compact current verified state from traceable historical events, decisions and referenced supporting evidence. This does not mandate separate physical files, an event-store, database or replay of every event. Persist current state and consistent results regularly in Git in accordance with TASK-03/09/14, using scope-appropriate protected-data controls (§3). Never require full chat histories for recovery or agent handover.

| Logical information group | Minimum responsibility / content |
| --- | --- |
| Task definition | Stable identity and parent/related task references, objective/type, project/dependency/environment/operation scope, applicable requirements and completion criteria, deliverable and risk/quality context |
| Current task state | Lifecycle and execution, suspension cause/next action/resume conditions, current workflow step(s), work packages and their actual results/status, approval and integration/delivery dimensions by applicable scope |
| Authoritative inputs | Referenced current/pinned source and policy baselines (verified identity, resolved revisions/digests, relevant artifact locations/IDs), applicable scope and controlled context selection (§4.4) |
| Governance and results | Applicable controls, references to approval/gate/override records, actual verification and results, open issues/gaps/uncertainty, approved deviation and relevant docs/profile changes |
| Recovery checkpoint | Stable identity, coherent persisted task state plus referenced work/results/revisions, authority and handover evidence; validity/completeness and actual external effects |
| Task history / evidence | Stable event/decision/review/approval/evidence identities or references, actual timestamp precision and responsible role/actor, relevant state transitions, rationale, outcomes/failures and recovery/termination actions; preserve original history and status changes, no unnecessary duplication |

Persist a structured AI-optimized handover for relevant role or model changes: task and (if applicable) work-package identity, sender/receiving responsibility and scoped assignment, expected deliverables/results, relevant task/source/policy/authorization references, previous outcomes and evidence, unresolved issues/uncertainties, required next actions and applicable controls. Reference existing authoritative task state and evidence rather than copying all content; add recipient-specific information needed to continue. Stable references and selected revisions support agent/model replacement; verify actual current context/authorization before action. The handover describes scope, never grants additional access; no protected data or credentials in persisted artifacts. A human-oriented approval summary can be derived from relevant evidence, not a duplicate full agent transcript or second independent source of truth. Final storage, serialization, schemas and agent-specific responsibility boundaries remain OI-013/014 and §6.

### 5.4 Authorization, approvals, quality and interaction (Q201, Q202, Q204)

Distinguish substantive decisions (meaningful alternative, commitment or exception), explicit grants (permission scoped to activity, validity and predicates), and notifications (actual results without required acknowledgment). Quality checks and authorization guards are not PO decisions. The PO may grant task and plan/work-package authority conditionally in one interaction, keeping substantive decisions and delegated bounds separately identifiable (TASK-12). Effective implementation requires satisfied independent requirements review, binding to reviewed requirements, scoped plan/criteria and actual prerequisites. Faithful compilation of final prompt and routine architecture/plan/package detail with no uncovered material choice proceed automatically. In-scope failures may be corrected and rechecked; missing mandatory independent review blocks, and quality overrides cannot substitute for it. New material choices, scope/criterion/risk changes or non-delegable authorizations return to PO.

Optional product capability: an explicit revocable standing publication and integration grant may cover defined project/task change classes, repository/ref classes, public content, metadata/history, intended effects, prerequisites, exclusions and stop rules. No actual grant follows from the capability or from a task/permission/PASS. Stricter policy may retain exact per-release approval. Before any publicly accessible object, branch or other effect and again before main integration, bind the exact final eligible candidate (§6.5), expected base/ref, content/history/metadata and expected effects to the intersection of live task authority, distinct applicable effect authority, last effective mandatory rules and stricter inherited/local policy, actual technical permission and verified prerequisites. Classify authority-changing paths and downstream triggers (CI, deployment, services) before disclosure; exclude self-relaxing changes, unapproved or unknown material effects, protected data, production and new cost/access. The candidate cannot authorize its own relaxed treatment. Branch-only authority cannot advance main; if required checks run on the published revision, wait for their actual result; recheck live predicates before main and verify actual effect after each write. Revocation between effects stops pending effects without rollback; reconcile uncertain/partial effects under current scoped recovery authority (§5.5–5.7). No automatic retry on ambiguity. No new user approval for eligible routine effects; where a decision is needed provide risk-proportionate evidence and recommendation. No production or security exception implied.

| Authorization record information | Logical meaning |
| --- | --- |
| Identity and decision | Stable approval/gate reference, explicit approver/authority and actual date/time precision, grant/denial/current validity and rationale where relevant |
| Scope and targets | Permitted role, task/work package, project/repository/ref/environment, operation/effect, change classes and metadata/history boundaries, exclusions and exact final eligible candidate/revision bindings at effect (§3.1) |
| Preconditions / evidence | Applicable requirements, plan, reviewed change set and quality/evidence references, dependencies, risks, permitted exceptions, and required effects |
| Validity | Conditions that must remain satisfied (including relevant unchanged facts/policies), optional risk-based time limit, scope of recovery alternatives if expressly included; no blanket expiry or repeat approval solely for elapsed time |
| Invalidation / revision | Cause, effective event, affected scope; revocation, substantive change, supersession, expiry or conflict requires reassessment and renewed approval as applicable. Preserve original record and actual effects; no retroactive proof of consent |

A valid authorization never substitutes for independent technical enforcement (§3), current provider/data rules, applicable review or mandatory approval of another activity. Material change to an approved change set or relevant risk/policy requires appropriate renewed verification and authorization; no blanket permission from task status. Quality risk acceptance is not access permission:

| Quality gate information | Required logical distinction |
| --- | --- |
| Criterion and applicability | Mandatory control process and relevant project/task-specific objective; why applicable, risk-based review depth, expected evidence and scope |
| Actual verification | Executed/not executed, observed result and evidence (e.g. pass, fail or unknown); preserve truthful result, never convert a failure to pass |
| Quality override | Separate explicit PO decision identifying affected criterion, actual verification, risk, recommendation, rationale, applicable scope, follow-up, review/revocation and reassessment conditions (SCM-17) |
| Continuation decision | Derived from applicable satisfied criteria or valid scoped accepted risk and all independent authorization/security guards; otherwise block affected activity |

Project-wide overrides remain permitted only when explicitly approved, applicable, reviewable and revocable; default task scope, reassess material risk changes (DEC-075). The managed project owns its quality objectives and quality baseline. Onboarding (§4.5) requires the orchestrator to assign a qualified specialist responsibility (e.g. Test Engineer) to establish the observed quality baseline where feasible: reuse applicable verified evidence or record feasible observations, undefined/unverified/unmet objectives, existing gaps, uncertainties or why evidence is unavailable, and prioritized improvement proposals. Use an existing suitable project test/quality record; no new file type or universal threshold required. Applicable changes must assess changed and affected functionality against the applicable baseline, distinguish pre-existing gaps from newly introduced regressions, and route unmet criteria through SCM-11/17 and the quality gate above. Existing gaps alone do not automatically block authorized development; full remediation is not required. A prior risk acceptance cannot silently cover a new or materially changed regression (SCM-10/16/17, AC-55/56/62/92). Persist risk-proportionate evidence with exact scope/revisions/change and expected/actual effects, traceable review/verification and documentation references and deviations/risks. Present the human-oriented decision package with relevant alternatives/recommendation when a PO decision or grant is required; use evidence by reference for eligible routine continuation. Required independent review responsibility remains distinct from implementation, role selection in §6; no dedicated technical agent or provider implied by this contract.

### 5.5 Consistent persistence, critical effects and recovery (Q206–208)

Persist coherent recovery points at relevant work steps, handovers, approvals, material changes and appropriate intervals during longer activities. A logical checkpoint connects current task state, actual persisted supporting work/results, applicable policy/approval and handover/evidence references to exact verifiable revisions across involved repositories or authorized sources. Verify completeness and recoverability; incomplete/unverified checkpoint cannot be used as if valid. No fixed checkpoint interval, guaranteed maximum work-loss interval, commit per minor action or technical cross-repository atomic transaction mandated. Respect version-controlled task persistence and separate authorization/public disclosure boundaries; use scoped authorized artifact references rather than storing secrets or production data.

Risk-proportionate pre/post evidence for critical or non-reliably-repeatable effects: persist intended operation, authorized scope, applicable approval, expected base/effect and prerequisites before execution; after execution independently verify and persist observed actual effects/revisions and result. Routine eligible activities can be grouped. If outcome is uncertain, stop affected actions, reconcile actual external state and do not blindly repeat or assume rollback. Reuse unchanged verified context while applicable; changed refs select affected sources and exact dependent evidence, not automatic full replay. Deterministic checks of refs/digests and known effects are preferred over repeated AI rereading; the local verified checkpoint helper is reference evidence only, not a chosen product implementation.

```mermaid
flowchart TD
  U["Explicit user-triggered resume"] --> C["Load latest valid coherent checkpoint"]
  C --> V["Verify current authority, policies, approvals, refs and actual effects"]
  V --> D{"Current state reconciled and scope valid?"}
  D -->|"Yes"| A{"Expected effect already verified?"}
  A -->|"Yes"| S["Record actual result; skip duplicate action"]
  A -->|"No; pending eligible work"| N["Resume within valid scope"]
  S --> N
  D -->|"Conflict / unknown / invalid; not terminated"| E["Hold affected work; report facts, alternatives and required decision"]
  D -->|"Terminated"| T["Terminal: preserve result; further work requires new task"]
  E -.->|"Reconciled and valid renewed authorization if needed"| V
```

Recovery starts only with explicit user trigger in the Initial Scope (TASK-16); a second routine approval is unnecessary when compatible current state, authorization, checkpoint completeness, applicable controls and effect verification are established. Reassess relevant scope/revision/policy/quality changes and request renewed authorization where necessary. Distinguish already achieved exact effect, eligible pending operation, partial effect, conflict and unknown outcome; a prior successful effect is not executed again, nor is an ambiguous operation blindly retried. Reapply only when safely established as eligible within current valid scope. If persisted state is inadequate, retain evidence, report the gap, reconcile from authorized sources or obtain a new recovery decision, not invented facts or outdated fallback. No automatic restart/recovery, fixed checkpoint interval or dedicated background manager required initially. Recovery after host loss relies on authorized persisted inputs, external credentials used only through approved mechanisms, and shared infrastructure outcomes; specify a non-production loss rehearsal in Phase 4 with old host assumed unavailable without disabling it (DEC-114, AC-11/12/50–52); §8 handles infrastructure responsibilities and the operator/DevOps evidence assignment. Execute only after separate authorization. Evaluate proportionate recovery of the latest valid authorized checkpoint, including needed unpublished work, under OI-012/013/015/026; prefer frequent permissible Git persistence and existing approved means, accept possible intervening work loss, no fixed interval or universal zero-loss guarantee. Public branch pushes and publicly accessible objects are publication and require the applicable distinct disclosure/effect guards; protected recovery checkpoints are separate from public integration. No routine merge or notification for every internal step.

### 5.6 Multi-repository integration and recovery boundaries (Q209)

For coordinated change, record participating repositories, target branches, actual base and reviewed/approved candidate revisions, task/dependency scope, ordered integration steps/prerequisites, expected effects, criteria and independently verified actual effects per repository. Bind the exact final eligible change set and revisions to the applicable explicit effect grant under §5.4 and §6.5; each repository/effect independently satisfies its guards. Material changes require renewed applicable review/authority (SCM-04/05/13). Publication controls and normal branch-based work remain; PR optional initially. Separate production approval and deterministic production path remain (§3.2).

Plan foreseeable, scoped recovery alternatives where useful, with explicit separate authorization of eligible recovery effects if the PO agrees. A general task/integration approval is not unrestricted rollback or permission to write other repositories. Partial failure or uncertain effect stops affected further integration, including dependent operations; reconcile actual refs/status per target, document verified partial effects and unknowns, evaluate recovery alternatives and recommend; execute recovery only if current authorization explicitly covers that exact case/operation and all guards hold, otherwise seek decision. Do not assume atomicity of multi-repository changes or blanket automatic rollback. Unaffected separately authorized work may continue only if proven independent; aggregate result cannot conceal partial/failed/unknown effects. No automatic retry of an ambiguous write. Verify actual remote state and record resulting effects/revisions before further action or closure.

### 5.7 Completion, termination and scope revocation (Q210, Q211)

Successful completion occurs only when all applicable agreed task-specific completion criteria including necessary reviews/approvals, deliverable persistence and applicable integration/delivery verification are satisfied. If an applicable quality deviation is authorized, preserve actual results and accepted risk; no false success. No separate routine closure approval when closure criteria do not require one; where explicitly required, obtain it. Record actual outcome, evidence references, unresolved issues/follow-up, final applicable revisions and current state. Non-code tasks may complete without an integration/deployment irrelevant to their scope. No automatic next phase or independent follow-on work.

On explicit task termination, immediately prevent pending affected operations from starting; stop active work at safe points, record actual effect or uncertain stop status and preserve results, pending criteria, outstanding requirements, risks, related work packages and follow-up. Request and record PO rationale, identity and actual timestamp precision; termination is distinct from success and does not approve incomplete work, integrate it, delete results, automatically roll back, or cancel approved requirements. Further work needs a new authorized task, not resurrection from an earlier checkpoint.

Revocation of specific approval, role/scope or authorization stops affected and dependent activities; block new affected actions immediately and safe-stop active execution. Independently authorized demonstrably unaffected activities may continue, otherwise conservatively suspend potential affected scope. Preserve actual effects and revocation reason, current state (Suspended while applicable, authorization Invalid) and required recovery/renewal; no continuation until valid renewed authority as required. A scope revocation does not automatically terminate all tasks, approve remediation or erase evidence. Chapter 3 enforcement and §5.5 recovery guard apply. No automatic rollback or unsupported assertion that remote effects have stopped.

### 5.8 Traceability and remaining evidence

| Logical decision | Decision record | Requirement / acceptance references | Remaining assessment |
| --- | --- | --- | --- |
| Minimal independent status dimensions and task/work-package structure | DEC-165/170 / Q198, Q203, Q212–213 | TASK-01–02/06/10–11/17–18; AC-46/47/53/54 | OI-012/014; technical state/transition semantics verification; Phase 3/4 |
| State/history, scoped adaptive workflows, reference handover | DEC-166/167/172 / Q199–200, Q205 | AI-05–08/18–20; TASK-03–05/07–08/11–13/17; SCOPE-06–07; AC-16/35/47/49/53/91 | OI-013/020/024, §6; schemas/mechanisms, Phase 4 initial/target evidence |
| Approval interactions, validity, quality result/override | DEC-168/169/171 / Q201–202, Q204 | TASK-02/12; SCM-09–13/15–17; SEC-08/13; AC-48/55–59/61–64 | OI-012/014/024; independent review responsibilities §6; Phase 3/4 |
| Coherent checkpoints, critical intent/effects, recovery | DEC-173/174 / Q206–208 | TASK-03–04/09/14–16; CTX-14; AI-08; AC-11/12/50–52 | OI-006/012/013; §7–8; Phase 3 controls/Phase 4 recovery evidence |
| Multi-repo integration and recovery | DEC-175 / Q209 | TASK-06/15; SCM-04–05/13–14; AC-59/60/65 | OI-012/024; Phase 3/4; no atomicity requirement |
| Completion, suspension/termination/revocation | DEC-176/177 / Q210–211 | TASK-07/15/17–18; SEC-08/13/15; SCM-11/17; AC-51–54/63 | OI-012/020/024; technical control and evidence |
| Block 4 acceptance | DEC-178 / Q213 | Baseline 1.0.0 unchanged | OI-012/013/014/020/024 remain open; logical design accepted, no runtime acceptance |

No new or waived requirement or implementation readiness assertion. Notifications and overview remain Desired / Target (§7; OI-023); agent responsibility and independent role/skill/instruction/tool boundaries continue in §6, detailed technical mechanism/schema, workspace isolation, feasibility and tests in Phases 3–4. The TASK-001 retrospective motivates these accepted logical choices; it is not itself implementation evidence.

## 6. AI Orchestration

### 6.1 Orchestration and logical role separation (Q215, Q221–224)

The Orchestrator is accountable for task coordination: select an adaptive workflow, resolve prerequisites, allocate scoped assignments, coordinate delegation and dependencies, monitor current task state, consolidate results and evidence, communicate decisions and approval requests, and orchestrate authorized routine steps. Delegate specialist work to the relevant specialist responsibility instead of performing it as the Orchestrator. Use deterministic tools for orchestration's own routine checks and actions where suitable. Do not overwrite a specialist's professional result or independent findings; clarify discrepancies through the responsible roles and the applicable decision or review process.

Use the centrally defined logical roles from Master Requirements §4.2 (AI-04/11/13). Each specialist assignment explicitly identifies exactly one logical role, with scope, effective role contract and accountable output. Do not combine independent or other specialist responsibilities in one assignment simply to reduce apparent agent count. Select only the applicable roles for the actual task (AI-20); the catalogue of ten roles does not require ten technical agent instances or every role in every workflow. A reused technical mechanism or model may carry out separate assignments only if each distinct responsibility, scope, evidence and required independence is actually maintained. Effort reduction comes primarily from avoiding unnecessary steps and applying tools/scripts wherever deterministic execution is appropriate, not from erasing role boundaries.

A specialist identifies the need for additional expertise and requests it from the Orchestrator with its purpose, dependencies and expected result. The Orchestrator coordinates the additional scoped assignment if the approved plan and boundaries permit it; obtain authorization if the scope changes. A specialist may use assigned capabilities and tools within the role scope without independently delegating to new agents. Direct Product Owner dialogue with specialists within an assigned task context is supported (AI-12), with relevant outcomes, decisions and approval evidence recorded in the shared task context; the Orchestrator retains overall coordination and state responsibility. Neither direct dialogue nor a support request permits bypassing approvals, expanding access or silently changing task scope.

Parallel execution is adaptive, not the default for all independent-looking work. Assess actual dependencies, conflicting writes, review independence, isolation, scope, model/resource availability, cost, complexity and expected time/quality benefit. Schedule independent analyses concurrently where justified; serialize or explicitly coordinate conflicting interface/repository changes; evidence-dependent review follows the applicable candidate or requirements refinement. Both cross-project task concurrency and within-task agent parallelism remain Desired / Initial (AI-16/17). Independently traceable state and explicit multi-repository coordination remain mandatory where applicable. No background scheduling subsystem or new permissions are implied.

```mermaid
flowchart TD
  PO["Product Owner"]
  OR["Orchestrator — coordinate, assign, consolidate"]
  S1["Specialist assignment — one applicable role"]
  S2["Additional specialist — one applicable role"]
  RV["Independent review assignment — applicable role"]
  CAP["Scoped reusable capabilities and tools"]
  CTX["Verified project/task context, contracts, handover and evidence"]
  PO <--> OR
  PO <-.-> S1
  PO <-.-> RV
  OR <--> S1
  OR <--> S2
  OR <--> RV
  S1 --> CAP
  S2 --> CAP
  RV --> CAP
  OR --> CAP
  OR <--> CTX
  S1 <--> CTX
  S2 <--> CTX
  RV <--> CTX
```

This diagram illustrates logical interactions, not arbitrary peer delegation, complete shared context replication, or selected runtime instances. Dotted links represent direct PO dialogue in assigned scope; the same scoped option applies to all applicable specialists. Context retrieval and writes are subject to §§3–5; use authorized references and recipient-specific handover rather than a full conversation. Independent review sees the reviewed target and relevant evidence, not the creator's conclusions as authoritative instructions.

### 6.2 Mechanism-neutral capabilities (Q216)

Define the logical responsibility and required capability before selecting its realization. Terms are logical descriptions, not provider-specific runtime names.

| Concept | Logical meaning and boundary |
| --- | --- |
| Role | Accountable, separately identifiable responsibility with defined output and boundaries; an assignment is not a permanent technical agent. |
| Capability | What must be achievable to fulfill a responsibility, including inputs, outcomes, constraints and evidence; may combine mechanisms. |
| Agent | Separately addressable AI reasoning/execution responsibility where independent reasoning, context or assignment is needed. Model configuration applies when AI is used. |
| Skill | Reusable guidance or capability package; may use instructions, tools or scripts. Not a grant of independent authority. |
| Instruction | Behavior, task framing, rules and context guidance; not sufficient to enforce a permission boundary. |
| Hook | Event-bound invocation or control at defined lifecycle points; validate existing authorization, do not create it or infer approval from invocation. |
| Tool / script | Implemented capability; prefer existing deterministic tools/scripts for reproducible routine actions, verification, structured metadata/diff/ref retrieval and processing when AI reasoning is unnecessary. |

Select the least complex adequate mechanism based on actual demonstrated capability, quality, independence, scope enforcement, reliability, maintainability and cost. AI reasoning covers judgment, alternatives, semantic analysis and other tasks where deterministic operation is inadequate; use reviewed reliable deterministic routines rather than repeatedly generating one-off commands for equivalent work. No assumption of dedicated technical agents for all roles, a new orchestration engine, generic hook infrastructure or custom tooling. All mechanisms remain subject to §3; prompts, configuration labels, hooks or model instructions are not enforcement proof. Evaluate existing mechanisms and fallback under the accepted security boundary before considering custom implementation. This is the logical application of the TASK-001 retrospective, not a mandated platform or new requirement.

### 6.3 Role and assignment contracts (Q224–225)

The central versioned role contract describes one logical role. Reference shared policy, reusable standards, skills and instructions rather than copying all their content into each role. Controlled project-specific adaptations follow §4; mandatory inherited policies and security/approval controls remain effective. Model/provider configuration is separate (§6.4). Keep the role contract compact, with enough explicit framing to ensure consistency and reliable selective retrieval; no mandatory file format or provider prompt-assembly implementation.

| Logical information | Required purpose |
| --- | --- |
| Role identity and revision | Stable role, effective version/provenance and allowed project-specific adaptations. |
| Purpose and responsibility | Accountable function, expected outcome, boundaries and non-responsibilities. |
| Capabilities | Required abilities, relevant reusable instruction/skill/tool references and conditions for use. |
| Inputs and outputs | Necessary context/evidence and standard result contract with role-specific deliverable format or template references. |
| Quality and governance | Role-specific criteria, applicable independent review, constraints, authority boundaries and escalation/handback conditions. |

A role assignment binds the effective role contract to a specific task/work package, assignment purpose, scope and approved targets/revisions, permitted mechanisms/dependencies, necessary context/evidence references, expected output and completion criteria under §5. It does not create access or override the task approval. Use relevant effective refs and record deviations; successor or model replacement can reconstruct the assignment from persistent material. Results use a common core of identifiable assignment/role, actual outcome, deliverables and revisions, evidence or finding references, limitations/unresolved items and necessary next action, with role-specific deliverables/templates as appropriate. Reuse the §5.3 handover and current task state/evidence contracts instead of inventing a second state vocabulary or copying entire artifacts. The Orchestrator consolidates relevant outcomes without making unsupported success claims or substituting its own professional output. Concrete role/assignment/result schemas, resolution and enforcement mechanisms remain Phase 3/4 assessment.

### 6.4 Model and provider strategy (Q217–220)

Provider/model independence is a logical design constraint (AI-10 Mandatory / Initial), not proof of actual portability or multi-provider operation (AI-02 Desired / Initial). Separate provider/model-specific configuration and authentication mechanisms from role, task and persistent document semantics. Each AI agent needing model configuration has an effective configured default (AI-03). Resolve centrally maintained role/default configuration and explicit authorized project/task overrides according to §4, avoiding redundant configuration copies. Record effective selected provider/model and relevant override/deviation with reason and applicable scope, without embedding secrets or unnecessary provider details into product artifacts.

The PO and Orchestrator may select a suitable alternative within explicitly approved provider/model, security, cost and task boundaries (AI-15); no additional routine consent inside a valid approved selection scope. If suitability, authorized data flow, availability or forecast cost is inadequate/uncertain, apply §3/§5 stop and escalation; selection outside approved boundaries requires the PO's decision. No automatic routing, unapproved subscription, uncontrolled fallback, hidden quality downgrade or spend commitment. Prefer models suited to the role, complexity, expected quality, risk, time and cost. §8 addresses aggregate budgets and usage controls.

For independent AI reviews, use a different model from the reviewed activity as the accepted architectural standard (Q217 B/Q218 A). A same-model review remains possible under AI-19 only as a justified, explicitly PO-approved exception with independently maintained review responsibility and context; document the applicable scope and rationale. Merely switching agent instances or models does not establish independence; verify actual model identity and independent evaluation. The model-change standard is a logical choice implementing the unchanged baseline, not a requirement to use multiple providers or a revision of AI-19. PO's positive experience with model changes is practical observation, not measured project proof. Additional benefit of changing provider is an unverified hypothesis, not a required switch or approved purchase.

Phase 3 assesses actual available models, replaceability, role-config/default and override support, data/auth flows, cost and limitations. Phase 4 proposes representative comparable tasks with known requirement gaps and implementation defects, independent review contexts, same-model versus different-model and, where allowed/available, different-provider cases; compare relevant identified and missed findings, false positives, useful recommendations, quality, effort, time and cost. Control relevant inputs, independence and candidate differences; distinguish model diversity from provider diversity. Scope detailed tests and any provider expenditure separately. Do not infer proof, provider choice or readiness from this comparison plan.

### 6.5 Independent review and finding resolution (Q217–218, Q226)

Apply Master Requirements AI-18/19, SCM-09–17 and §5.1/5.4. A proportionate Requirements Reviewer independently challenges the development task's requirements, objectives, proposed directions, alternatives, assumptions, completeness, consistency, risks and acceptance criteria before the authorization to implement becomes effective. Relevant implementation changes have an independent review responsibility distinct from implementation, including relevant code, tests, documentation and controlled changes; depth is risk-proportionate, including the permitted simplified editorial review where applicable. Use the actual target and effective criteria, evidence and relevant authoritative context; ensure findings and judgments are independently identifiable and avoid treating the creator's interpretation as authority. A different model is the standard described in §6.4; different-provider benefit remains to be verified. No guarantee that every defect will be found.

Use a fresh, scoped assignment and eligible reviewer configuration distinct from implementation under §6.4; delegate automatically when supported. Record requested/dispatched/observed model/configuration, scope, target, evidence and actual limitations, without claiming inaccessible backend identity or technical context isolation. If the required model, independence or evidence cannot be established, hold the dependent action; no silent downgrade.

The reviewer records traceable findings with stable identity, reviewed scope/revision A, relevance/severity, criterion, rationale/evidence, uncertainty and recommendation. Preserve original reports and severity. The responsible specialist responds to each finding, corrects within valid scope, records actual verification or reason for disagreement; the Orchestrator coordinates without rewriting the independent result. Freeze and bind A, report, complete cumulative actual delta and evidence to final eligible B. Map every changed part to a finding or permitted bounded adjustment; any unmapped change needs applicable independent review and any missing scope authority. Only Minor/Observation findings with localized, cumulatively non-material corrections and satisfied applicable initial independent review may proceed without further independent review; classify the ENTIRE A-to-B delta against requirements/criteria, behavior/tests, security, authorization, disclosure, dependencies and combined impact. Verify B proportionately (deterministic checks or responsible role) and record actual method and limitations; do not claim B independently reviewed if only A was reviewed. Blocker/Major, material correction, mixed findings with material portions, reviewer-required material follow-up, independently reviewable or uncertain cumulative delta require independent verification of the material corrections and affected areas (targeted if bounded, full if extent uncertain). After independent mixed/material re-review, retain prior evidence, bind the exact newly reviewed target and coverage, and assess every further cumulative delta from that target with no unchecked material change carried forward. Return to earliest affected gate where material; escalate only substantive scope/risk/exception decisions. Missing mandatory independent review cannot be waived; explicit eligible residual-risk acceptance is separately traceable. No repeated check on unchanged valid evidence.

### 6.6 Traceability and remaining evidence

| Logical decision | Decision record | Requirement / acceptance references | Remaining assessment |
| --- | --- | --- | --- |
| Specialist assignment, orchestration, delegation/direct interaction and adaptive parallelism | DEC-180/184–187; Q215, Q221–224 | AI-01/04–09/12/14/16–17/20; TASK-05–07/10; AC-27–29/31–32/35 | OI-002/006/020/023; actual role separation, scheduling/control and isolation; Phase 3/4 |
| Mechanism-neutral reusable capabilities and compact modular role/result contract | DEC-181/188; Q216, Q225 | AI-04–08/11/13; CTX-04/07/13; TASK-05/07/13; COST-12; AC-27/49/64/84 | OI-002/013/014/015; mappings, effective configuration, reuse and scoped safeguards |
| Model selection, review model diversity and overrides | DEC-182/183; Q217–220 | AI-02–04/10/15/18–19; SEC-10–12; COST-04/12; AC-30/33–34/67/84 | OI-004/024; actual feasibility, quality/model/provider comparison and cost |
| Independent review, findings and risk-oriented re-review | DEC-182/189; Q217–218, Q226 | AI-18–20; SCM-09–17; TASK-02/07/12; AC-33–35/55/57–59/61 | OI-024/014/020; independently identifiable findings and quality gates/evidence |
| Block 5 acceptance | DEC-190; Q227 | Baseline 1.0.0 unchanged | OI-002/004/013/014/020/024 remain open; logical design accepted, no runtime acceptance |

The logical orchestration decisions are accepted; no provider/model, agent framework, physical role/artifact format, hook implementation or runtime is selected. Technical capability, enforcement, quality and cost evidence remain open. Developer interaction, workspace continuity and target notifications/overview follow in §7; aggregate cost and infrastructure interfaces in §8; consolidate architecture, issue dispositions and Phase 3 questions in §9 without automatic phase transition.

## 7. Developer Experience

### 7.1 Client-independent interaction and verified context (Q229)

The PO can work from iPad and desktop against the same authoritative project, task state and revisions, including source, diffs, tests, documentation, progress and approvals (DX-01/04–06, AC-01). Client-specific presentation and mechanisms may differ; equivalent relevant development capabilities and access to evidence are mandatory, not identical interfaces. The preferred IDE and existing browser-based client are Desired / Initial preferences (DX-02/03); actual client selection remains Phase 3. Do not prescribe a custom UI, management service or additional client technology.

On reconnect, device change or new session, identify the most recently applicable authorized working context and verify its current project/task identity, scope, authoritative refs/revisions, relevant persisted state and valid approvals (§§4–5). Present the selected context unambiguously, ask only where ambiguous, conflicting, stale or not authorized; do not silently select another project or task. Reconstruct from persistent inputs rather than conversation history, manual archives or local-client-only state. Selection/reconstruction of context is not initiation of a task or permission to resume execution. A suspended task requires the controlled explicit user-triggered resume under §5.5; old approval cannot be resurrected. If already running and safely supported, show its current verified state rather than starting duplicate execution.

Client-independent task continuation is Desired / Initial (DX-10); prefer existing safe capabilities when justified by cost/complexity. If not delivered, controlled pause and mandatory recovery from persisted state remain sufficient (AC-01/03/12/21). Continuing work without a connected client remains subject to existing scope, approval, stop, security and resource controls. No dedicated scheduler, automatic restart or queue is required initially; equivalent capability does not mean uninterrupted execution or a particular client. Single-user initial scope remains.

### 7.2 Logical workspace and explicit manual intervention (Q230, Q233)

A task-specific logical workspace identifies the task/work package, participating repositories, authorized targets/refs and revisions, working material and applicable scope, independent of the client. Where multiple tasks or assignments are active, select the technical isolation appropriate to dependency, write overlap, risk, consistency, security and recovery requirements (§§3, 5–6). A shared actual project workspace/checkout for compatible sequential work or demonstrably safe read-only/independent work is permissible; when conflicts or security risks cannot be excluded, isolate affected mutable work or sequence it instead. Technical separation, checkout/worktree or alternative mechanisms and resource effects remain to be evaluated; no mandatory new workspace instance for every task. Agents interact with actual project workspaces, not routine archive upload/copy-back. Workspace identity does not grant authorization or permit cross-project access.

Normal development is instruction-driven; no routine manual source modifications by the user (DX-08). Manual intervention is a consciously and explicitly initiated exceptional activity (DX-09). The normal workflow assumes no undeclared manual edits; avoid continuous monitoring/polling or repeated checks solely for hypothetical manual changes. When the PO requests manual intervention, identify affected task/workspace/targets and relevant scope/authorization, safely suspend affected execution and prevent conflicting writes before intervention; unrelated demonstrably independent authorized work can continue. Record the manual change and actual state/effects using the existing task/change evidence; determine impact and applicable review/approval before the user-triggered controlled continuation.

Keep checks at essential applicable boundaries such as recovery/resumption, reviewed revision/approval validation and integration (§5.4–5.6); prefer minimal deterministic ref/revision/workspace/diff verification. This minimizes special manual-change checks without removing mandatory authorization, integrity or review guards. An unexpected observed mutation or conflicting/stale state must be reconciled, not presumed harmless because no intervention was declared. For undeclared or uncertain changes, stop affected work where necessary and resolve actual scope and effects; no silent overwrite or unauthorized adoption. No requirement for continuous file watching, real-time same-artifact collaboration or additional manual intervention process where no such event occurs.

### 7.3 Task-centered instructions, evidence and approvals (Q231, Q232)

Use natural instruction-driven interaction. The Orchestrator interprets the user's instruction within the verified context: clarification, correction, question, authorized continuation or new/separately scoped task. Clarify ambiguity rather than infer new authorization; initiate a new task record or scoped work package only when appropriate under §5. Relevant instructions, changed requirements and decisions follow applicable refinement, review, approval and persistence gates. A user message is not blanket implementation consent. Direct interaction with assigned specialists remains available under §6.1 and does not bypass shared state or approvals.

Provide layered access to existing authoritative artifacts and evidence, without forcing a particular UI:
- Overview: relevant task/result summary, progress, outstanding actions, risks, limitations and decision/approval needs; actual verified state rather than presumed success.
- Detail: traceable findings, relevant changes, tests, explanation, review outcomes and decision/approval context (including options, consequences and recommendation where required, DX-11).
- Original evidence: authorized source, diffs, test results, documentation, reviewed revisions, decisions and relevant persisted artifacts by reference, not redundant full transcripts or copies.

Enable equivalent access from iPad and desktop; use scoped retrieval, compact summaries and appropriate detailed views when requested. Preserve applicable approvals, independent review and security boundaries even if the user intervenes. Reuse the §5 approval, evidence and state contracts and §6 specialist outputs. No second source of truth for progress or decision state; no custom UI or publication inferred from user interaction; authorized automatic effects follow §5.4. Existing onboarding scenarios (DX-12) continue under §4 and approved scope, without unnecessary project restructuring.

### 7.4 Notifications and cross-project overview (Q234–236; Desired / Target)

Notifications are event-based and configurable at appropriate scope, using current verified state and relevant events from §5 (DX-13). The target capability should convey action required (decision or approval), inability to continue, completion, and material risk or forecast budget-limit alerts. Critical forecast/stop controls remain separately required under COST and §8; a notification is not a substitute for actually suspending affected activity. Routine steps or agent transitions do not trigger active notifications by default. Allow less urgent events to be summarized to avoid noise; distinguish necessary event delivery from optional configuration, avoid repeated notifications of unchanged status where feasible, and preserve relevant actual status/required next action. No notification delivery failure may grant authority to proceed or be treated as user acknowledgment. Use minimal permitted information and a reference to the authorized task context; no protected data/secrets, unapproved destinations or new access through a message. Channels and actual delivery/latency/availability remain later evaluation; active notification even without connected client is Desired / Target, not a Milestone 1 requirement.

The target consolidated cross-project task overview (DX-14) is action-oriented: prioritize required decisions/approvals and blocked/suspended work requiring attention, show active work and completed tasks with relevant results, assigned roles/agents and meaningful progress. Support project-specific filtering and details by reference, restricted to authorized projects/tasks. Derive displays from verified current task state, reason, next action, outcome and event references; do not define additional task statuses, progress authority or implicit access through hierarchy. An overview does not itself permit action on any task. Existing mandatory per-task access to evidence and progress (DX-05) remains Initial even if the consolidated overview is deferred. Do not mandate a dedicated dashboard or other custom service.

Notifications direct the PO to the relevant verified task context. Decisions and approvals occur in that context through existing controls (§5.4), not directly in the notification channel; message delivery, read receipt or acknowledgment is not authorization. Interactive notification-channel approvals may be considered later only through a separately justified and approved extension with equivalent scope, identity, evidence and approval controls. This is not a new requirement or selected implementation.

```mermaid
flowchart TD
  IP["iPad client"]
  DT["Desktop client"]
  UX["User interaction — instructions, evidence, decisions, approvals"]
  TC["Orchestration and shared verified task context"]
  WS["Actual project workspace and artifacts — scoped isolation"]
  NT["Notifications and cross-project task overview — Desired / Target"]
  IP <--> UX
  DT <--> UX
  UX <--> TC
  TC <--> WS
  TC --> NT
  NT -. "Reference to task context, not approval" .-> UX
```

Arrows express logical responsibilities and interaction, not prescribed UI or separate service instances. Use scoped context and real evidence, not client-local transcripts. Notifications/overview are optional for Initial delivery in accordance with their Desired / Target classification.

### 7.5 Traceability and remaining evidence

| Logical decision | Decision record | Requirement / acceptance references | Remaining assessment |
| --- | --- | --- | --- |
| Verified context selection and equivalent client capabilities; pause/recover vs optional continuation | DEC-192; Q229 | DX-01–06/10; AI-08; TASK-03–04/15–16; AC-01/03/12/21/52 | OI-003/006; Phase 3 clients and controls, Phase 4 device-switch/recovery evidence |
| Workspace and explicitly initiated manual intervention with minimal essential checks | DEC-193/196; Q230, Q233 | DX-04/06/08–09; SEC-02/04/08; AI-09/16–17; TASK-06/14–16; SCM-02–04/08; AC-04/05/20/24/31–32/51/59/64 | OI-006/012/015; isolation mechanisms and actual conflict/recovery tests |
| Task initiation and layered evidence/decision interaction | DEC-194/195; Q231–232 | DX-04–05/08/11–12; AI-01/12/20; TASK-01–02/05/07/10; SCM-15; AC-20/22–23/28/47–48/61 | OI-003/020/024; client feasibility, approval and evidence tests |
| Event-based notifications, actionable overview and task-context-only approvals | DEC-197–199; Q234–236 | DX-05/11/13–14; TASK-01–02/07/11/17; COST-09; SEC-08/12; AC-22/25–26/83 | OI-023; Desired / Target notification/overview feasibility, channels, filters and later selected delivery evidence |
| Block 6 acceptance | DEC-200; Q237 | Baseline 1.0.0 unchanged | OI-003/006/023 remain open; logical design accepted, no runtime acceptance |

The logical interaction, context and workspace contracts are accepted. No client, workspace implementation, notification channel, dashboard, background execution service or new interface is selected or authorized. Aggregate cost controls, infrastructure/application evidence interfaces and operational responsibility follow in §8; overall risks, traceability and Phase 3 questions in §9.

## 8. Infrastructure Interfaces & Cost

### 8.1 Decoupled infrastructure capability and evidence boundary (Q238–239)

AIDevEnv defines its product-neutral needs for a usable, secured development and operational environment: required execution capabilities, authorized access and separation (§3), workspace functionality/continuity (§7), resource and recoverability prerequisites (§5), dependency boundaries, and necessary evidence. How infrastructure is supplied, provisioned and operated is independent of the product. AIDevEnv does not require the existence of a separate infrastructure **project**, a project-to-project API, mandated readiness report/file, synchronous orchestration, specific provisioning tool or particular infrastructure topology. A local or externally operated environment may satisfy the same applicable product needs. Do not prescribe provisioning implementation or provide a general infrastructure manager in AIDevEnv.

Distinguish generic product architecture from the approved concrete reference-installation acceptance scope. The separate infrastructure provisioning project remains the reference-installation contributor and additional pilot under DEC-099–101/109. The approved INF-01–14 external/shared requirements, agreed DigitalOcean fresh-droplet reconstruction, current-host prerequisite verification, 1–2 h restoration target excluding production application data, migration/cutover/retirement approvals and common budget remain binding for that baseline; none is removed, reclassified or treated as an internal AIDevEnv provisioning capability. Other adopters may supply suitable infrastructure independently; the logical product does not require them to reproduce the PO's installation method. No new hosting decision, permission or actual installation authorized.

Verify applicable infrastructure prerequisites from trustworthy, authorized evidence appropriate to each outcome. Evidence may include existing reviewed operator documentation, actual safe prerequisite or capability tests, referenced evidence from the accountable reference project or other valid sources. No universally mandatory report schema, source system or coupled handshake. Distinguish the required capability, observed outcome, evidence/revision and uncertainty; a profile declaration or provider claim is not proof of actual isolation or enforcement. Mandatory first-time checks, current-host isolation before setup, independent security enforcement and any applicable acceptance tests remain necessary (§§2–3).

Keep reusable verified environment information and/or evidence references in the applicable profiling context (§4.5), logically an Environment Profile, not a mandated new artifact or duplicate authority. Include only relevant environment identity/scope, available execution capabilities, restrictions and resource bounds, prerequisite/evidence provenance and conditions for validity, gaps and required follow-up. Record only non-sensitive information or authorized references; never credentials or production data. Reuse valid previously verified evidence rather than performing full infrastructure checks on every task. The PO can explicitly trigger the relevant partial re-profile when conditions change; perform targeted reassessment if relevant changed conditions, observed conflicts, expired/inapplicable or insufficient evidence are detected. Continue necessary scope/revision/authorization/security checks at applicable boundaries and stop affected activity if required capabilities or evidence cannot be verified. No routine full polling or assumption that the absence of a user change report guarantees an unchanged safe environment. Details of profile representation, evidence collection, actual validation and capacity remain OI-007/025/026.

```mermaid
flowchart TD
  AE["AIDevEnv — required capabilities, workload and recovery needs"]
  EP["Applicable environment profile — verified facts and evidence references"]
  INF["Independent infrastructure operator/provider"]
  APP["Application project — application installation, recovery and operations"]
  PO["PO — scoped approvals, accepted reference outcomes"]
  AE <--> EP
  INF -->|"Available capabilities / authorized evidence"| EP
  APP -->|"Application-owned prerequisite / evidence references"| EP
  PO --> AE
  PO --> INF
  PO --> APP
```

Arrows represent logical outcome and evidence relationships, not mandatory technical communications, direct live access, infrastructure provisioning or an access grant. The reference-installation infrastructure project is one possible operator; evidence may be supplied by the PO or other authorized sources. Production remains outside the AI execution/data boundary.

### 8.2 Recovery, external outcome ownership and acceptance (Q240)

AIDevEnv owns recoverable project/task information, persistent handover, relevant policy/approval and evidence references, actual source revisions, and controlled task recovery independent of original chat, agent or host (§§4–5). The infrastructure operator owns reproducible installation and infrastructure/service restoration, identities, external prerequisites and authorized provisioning configuration. Application projects own application-specific installation, operating configuration and verifiable production data backup/recovery. Maintain independently useful information and procedures at the responsible authority; no central copy of all application artifacts or mandatory generalized project-wide recovery coordinator. Operator/provider arrangements and application ownership may vary for other installations.

For the approved reference installation, verify the shared complete restoration outcome INF-04/08 through coordinated accountable evidence, including usable development/services and coherent task/project state. Use valid authorized external inputs, repository refs and approved credential mechanisms; rehearse assuming old host unavailable without disabling it. The infrastructure project measures complete restoration on fresh droplet against 1–2 h excluding restoration of production application data; AIDevEnv contributes recovery evidence and detects stale/conflicting or already-applied effects (§5.5). Production data recovery procedures, application function/data integrity, incremental migration and controlled retirement remain separately owned and evidenced; separate applicable approvals for migration, live cutover and old host retirement, no automatic rollback mandate. No production agents or protected data to AI, no permission to operate or disable real hosts.

Reuse §2.4 logical outcome/evidence contract for the reference installation: required outcome/ID, accountable contributor, due milestone, verified status and authoritative evidence reference/gaps. Milestone 1 current-host applicable mandatory internal and external/shared prerequisites, including verified isolation before any separately authorized setup; Milestone 2 remaining mandatory fresh-host reconstruction, recovery and migration outcomes, no waiver or false pass (DEC-109/114). Mapping and verification of external outcomes are not mandatory runtime collaboration or internal provisioning. Actual source-specific inputs, environment readiness, timing, safe interrupted provisioning, capacity and migration evidence remain for the responsible projects, Phase 3 assessment/Phase 4 evidence plan and actual execution only after authorization.

### 8.3 Resource and workload suitability (Q247)

Consider relevant verified capacity and resource bounds in the applicable profile (§8.1) when selecting task/role/model/workspace and safe parallelism (§§5–7). Choose feasible work, sequence or suspend where resources or isolation cannot support concurrent work, and escalate relevant capability changes rather than automatically allocating new capacity. The operator owns continuous infrastructure administration, service monitoring, sizing and capacity expansion; AIDevEnv does not require a separate continuous infrastructure monitoring/autoscaling mechanism. Representative workload and applicable concurrency assessments (including no uncontrolled production interference) and relevant targeted checks remain mandatory for the reference installation (INF-13, AC-78), as do verified isolation and security controls. Use safe non-production evidence and authorized non-sensitive resource information, not unchecked production access or production data. Re-profile changed limits, assess actual operating effort and cost. Shared hosting remains Desired / Initial where all required security, capacity and operational outcomes can be proven; separate hosting alternative retained. No selected topology, resource expansion or spend authorization.

### 8.4 Cost visibility, budget and usage boundaries (Q241–246)

Maintain a common logical cost view for the approved environment; no complex initial billing subsystem or detailed per-task accounting requirement. The PO initially maintains cost information as simply as possible to gain representative usage experience. Prefer reliable available provider evidence; manual provider-level records/estimates and existing provider controls are acceptable where sufficiently current, traceable and reliable for required budget checks. Reconcile estimates/commitments with reported actuals; no false precision or assumed provider budget enforcement. Automated collection/consolidation is a Desired / Future Extension **architectural option** (Q241/Q244), not a new requirement or deferral of Mandatory / Initial COST-03/07/09. Actual detailed project/task attribution remains Desired / Future Extension COST-08.

| Logical cost information | Purpose |
| --- | --- |
| Applicability and allowance | Effective configured period, common ceiling, approved migration or exception scope, validity and evidence; separate expense/commitment approval where needed. |
| Provider and recurring costs | Identify monthly costs per provider including known fixed subscriptions, infrastructure and required recurring services; actuals and remaining commitments. |
| Variable usage and costs | Reported incurred amounts, relevant usage/metering, estimated unreported consumption, expected upcoming cost and separately pending commitments. Avoid double counting overlap. |
| Reliability | Observation/reporting period, provenance, estimates and lag/uncertainty; reconcile with available actuals, identify missing data. |
| Forecast and remaining available amount | Account for fixed and variable actual/estimated consumption, unpaid/pending commitments and foreseeable incremental cost within applicable period; optional controlled reserve or sublimits. |

Fixed recurring/committed costs reduce the available common budget before discretionary flexible use; a common total does not assume all providers are metered or allow transferring already committed subscription capacity. Optional configurable provider/task sub-budgets or reserve, not rigid monthly allocations per provider or mandatory separate budget per task. The reference normal total is CHF 150/month; during an explicitly approved migration CHF 250 total/month including regular costs and overlap (not additive), automatically return to CHF 150 on migration end. Separate prior explicit expenditure approval above applicable ceiling; no separate expenditure approval within it when the operation is otherwise authorized. Assess software licence status separately from price. Any non-open-source development software requires an explicitly justified and approved exception and separate budget assessment (COST-10, AC-85), including zero incremental expenditure for a free proprietary tool. Paid exceptions require separate budget; commercial AI/hosting services permitted within their normal rules. Cost allowance never authorizes subscriptions/contract changes, task execution, procurement, environment changes, migration, cutover or retirement. Other deployments may configure their own budget while the reference baseline is unchanged.

Distinguish financial cost and usage/capacity limitations (subscriptions/quotas, model access, tokens/rate limits, infrastructure resources). A non-incremental-cost subscription task may still exhaust available usage; an unavailable or unsuitable model is not automatically replaced by a lower-quality model or a new cost-bearing service. Apply §6.4 scoped alternatives and escalate if no suitable authorized option. Model/tool selection considers quality, risk, actual cost and capacity, with deterministic routine actions/reuse preferred when suitable. Avoid redundant context, unnecessary workflows, calls and speculative optimization. Provide meaningful risk-proportionate estimates for foreseeable costly tasks and commitments; not a mandatory per-order budget or exhaustive per-call accounting.

Use configurable early warnings for consumption pace and forecast, optional reservation for remaining activities, and review high-intensity early-month work consciously. No fixed daily or weekly allocations or assumed uniform throughput; intensive periods may be appropriate within available approved scope. Before further incremental cost-incurring work, assess remaining total including pending commitments, forecast and uncertainty with sufficiently current information (DEC-110/111). Warn in time and stop affected further cost-incurring activity at forecast breach or unresolved material uncertainty; preserve current results and surface options (e.g. reconciliation, deferral, safe authorized alternative or explicit additional spending approval). No silent quality downgrade, unapproved commitment, automatic cost limit breach or claim of provider hard-limit guarantees. Proven independent authorized work without affected incremental spending may continue if safe. Reuse §5 state and approval controls; warnings and stop remain Mandatory / Initial even if input data are initially manually supplied and active external notifications/overview remain Desired / Target (§7.4). Technical mechanism for budget evaluation, provider latency, enforceability and stop evidence remains Phase 3/4; use simple adequate controls and dependable existing tools rather than a bespoke cost platform.

During the introduction/pilot prefer flexible consumption options and short-cancellable contracts; evaluate usage, actual costs, role quality, limitations and operational effort before larger commitments or long-term contracts. Such commitments require demonstrated benefit and explicit authorization; no purchase, price assumption or provider selection now. Phase 3 compares coherent alternatives including relevant infrastructure, subscriptions, variable model usage, terms/licensing, enforcement/lag, capacity and operating effort. Phase 4 proposes representative low/high usage and costly-task, quota/forecast/unknown-consumption, warning/stop, actual reconciliation and migration-ceiling scenarios (AC-13/81–86) subject to approved scope; gain cost experience before selecting further automation. No need to impose provider-specific hard controls where not supported, but inability to satisfy required budget safeguards must be surfaced, not silently waived.

### 8.5 Application-owned operations and compatible standards (Q248)

Operational monitoring and application-specific diagnostics remain application-owned (SCOPE-03 Mandatory / Initial). Shared technology-independent standards for comparable operational information and cross-application evaluation (SCOPE-04 Desired / Target) are a logical compatibility objective; applications own implementing, providing and operating their agreed information and interfaces. AIDevEnv may assist development of those standards/functions in scoped authorized non-production work but does not become a central production monitoring or diagnostics service. Exact common conventions, information formats and evaluation mechanisms remain for later assessment/approval. Use permitted non-sensitive/non-production or appropriately synthetic evidence; production data and secrets must not be sent to AI, and production remains agent-free. No privilege expansion or application access from an operational standard. No Initial cross-application platform, runtime collection or selected implementation.

### 8.6 Traceability and remaining evidence

| Logical decision | Decision record | Requirement / acceptance references | Remaining assessment |
| --- | --- | --- | --- |
| Infrastructure capability/evidence independence and selective profile reuse | DEC-202/203; Q238–239 | SCOPE-01; INF-01–08/10–14; CTX-16–17; SEC-08/09/12; AC-10/15/77/87 | OI-007/008/025/026; current-host isolation before setup, actual capability/evidence and reference project inputs |
| Independent recovery ownership with reference staged acceptance | DEC-204; Q240 | INF-01–04/07–11/14; TASK-03–04/14–16; AC-11/12/14–15/73–76/79/87 | OI-008/010/011/012/026; reference project verification, recovery timing and migration evidence |
| Simple manual cost information first, future automated collection, common flexible envelope, estimates, paced warnings/stop and contract preference | DEC-205–210; Q241–246 | COST-01–12; AI-10/15/20; DX-11/13; AC-13/81–86/88 | OI-004/005/011; provider visibility/enforceability, model limits, actual costs, terms and representative initial tests |
| Profile-based resource-aware coordination, operator capacity | DEC-211; Q247 | INF-05–06/12–13; AI-16–17/20; COST-06/12; AC-77–78/84 | OI-006/007/009; capacity, interference/isolation evidence, alternative topology comparison |
| Application-owned operation and compatible Target standards | DEC-212; Q248 | SCOPE-03–04; SEC-09/12; AC-17/80 | OI-019; formats and later Target evidence, no Initial central service |
| Block 7 acceptance | DEC-213; Q249 | Baseline 1.0.0 unchanged | OI-005/007–011/019/026 remain open; logical design accepted, no infrastructure, spending or runtime acceptance |

Complete the overall responsibility/contract/evidence model, risks, issue dispositions and Phase 3 comparisons in §9. Separate actual reference-installation outcomes from product features, and preserve all Mandatory / Initial, Desired / Initial, Target and Future classifications. No automatic Phase 3 transition or implementation.

## 9. Architecture Consolidation & Traceability

### 9.1 Consolidated responsibility and interaction model (Q250)

Sections 2–8 carry the effective logical designs and their traceability. The maps below connect their responsibilities and evidence rather than create a separate specification or additional platform components. All responsibility names are logical; the actual mechanism, physical boundary and feasibility require Phase 3/4 assessment.

```mermaid
flowchart TD
  PO["Product Owner — decisions, authority, risk"]
  UI["Developer interaction (§7)"]
  OR["Orchestration and task governance (§§5–6)"]
  KN["Project context and knowledge (§4)"]
  SP["Specialist roles and independent review (§6)"]
  EN["Scope/authorization and independent enforcement (§3)"]
  CT["Persistent task/artifact/evidence contracts (§5)"]
  COST["Cost and usage control (§8)"]
  WS["Authorized actual workspaces and repositories"]
  EXT["Independent infrastructure operator and app projects (§8)"]
  RE["Approved release handover (§2.5)"]
  HUM["Separate human production authorization"]
  PR["Deterministic production path — no agents"]
  PO <--> UI
  UI <--> OR
  OR <--> KN
  OR <--> SP
  OR <--> CT
  OR <--> COST
  SP <--> CT
  OR --> EN
  SP --> EN
  EN --> WS
  EXT -->|"Verified prerequisites and scoped evidence references"| KN
  OR -->|"Approved release and evidence refs only"| RE
  PO --> HUM
  RE --> HUM
  HUM --> PR
```

Arrows express logical responsibility and exchanges, not access paths or separate services. Direct PO dialogue with an assigned specialist remains possible (§6.1); evidence retrieval and all work remain scoped. Production receives only the separately authorized deterministic delivery path. The infrastructure/app relationship is outcome-based, not required runtime integration. The environment profile is logical information within profiling, not an extra authority or mandatory artifact.

| Responsibility | Accountable outcome and evidence | Contract / boundary |
| --- | --- | --- |
| Product Owner | Scope, explicit authorization, critical decisions, valid risk overrides, termination, applicable acceptance and final dispositions | §§2, 5.4/5.7, 7.3; grants distinct from enforcement and actual effects |
| Orchestrator | Adaptive task/work-package, scoped assignment, coordination/state, delegation, consolidation and evidence linkage, cost-aware selection | §§5–6, 8.4; not professional specialist work, not independent review judgment |
| Specialist role | Scoped role-specific work/result, traceable target/revision, relevant gaps and handover | §§5.3, 6.1–6.3; one role per assignment, use tools within approved scope |
| Independent review responsibility | Independently identifiable requirement/implementation findings, reviewed target, evidence, recommendations and re-review | §§5.4, 6.4–6.5; default different model, explicit justified same-model exception, no reviewer self-approval |
| Knowledge/documentation responsibilities | Current authoritative product/user docs, profiles, inventory, decisions, issue and change records; provenance and gaps | §4, §5.3–5.4; not chat transcripts or duplicate product authority |
| Resource/execution boundary | Actual identity, permissions and allowed operation, deny/stop evidence, credential isolation | §3; not reliant on prompts, quality override or UI gesture alone |
| AIDevEnv/reference operator/application owners | AIDevEnv recoverable task/project state and capability needs; independent operator infrastructure and capacity; app-owned installation/data recovery/operations | §§2.4–2.5, 8.1–8.5; evidence/status by accountable contributor for reference milestones, no mandatory coupled project/API |
| Developer interaction | Equivalent relevant client capability, verified task context, authorized evidence and approval access | §7; no dedicated UI, client state not authority; Target notification/overview distinct |
| Cost-control responsibility and PO | Current per-provider cost evidence, forecast/commitments/lag, configured limits, warnings and controlled stop; authorize exceptions only explicitly | §8.4; manual input permitted, mandatory controls unchanged, no automatic procurement |

### 9.2 Consolidated contract and classification index

The successor authorization and finding contracts in §§5.1/5.4–5.7/6.5 govern current uses of the indexed approval/evidence terms (DEC-308–310); the original classification and responsibility mappings are unchanged. Verify effective policy, not merely the existence of this document.

| Logical contract | Definition and authoritative location | Guard / expected assessment |
| --- | --- | --- |
| Context, dependency, applicable policy baseline and metadata | §§4.1–4.5; project hierarchy, declared dependency owner, policy resolution, refs, authoritative documents/profile evidence | No inferred permissions through hierarchy; compare repository representations and retrieval/rebuild evidence |
| Role, assignment and result | §§6.1–6.4; compact shared role contract, task scope, exact target, capability/selected model and result refs | No implicit access/model grant, role separation, replaceability and actual capability tests |
| Task and authorization | §§5.1–5.4; state dimensions, intent/current state, approval and quality-override evidence | State not authorization; preserve distinct grants; no redundant status vocabulary or false pass |
| Review findings and quality | §§5.4, 6.5; scope/revision, criterion, evidence, findings, dispositions, residual uncertainty, re-review | Separate creator/reviewer, necessary correction/approval, actual effects and proportionate re-review |
| Handover, persistence, recovery and integration | §§5.3/5.5–5.7; stable IDs/refs, state/history/effect checkpoints, recovery validity and per-target actual outcome | Persistent Git-based recovery, no missing transcript or ambiguous retry; explicit user-triggered resume; scope-specific stop/termination |
| Release and environment separation | §§2.5, 3, 5.6; approved release, evidence and procedure reference, separate production authorization and deterministic execution | Production agent-free; no production data/secrets transferred to AI models or external AI providers (including ancillary channels); auth-only narrow exception at intended provider authentication endpoint, never model input |
| Client/workspace and interaction | §7; verified task context, logical workspace, explicit manual intervention, layered evidence and task context for approvals | Equivalent client access, no routine manual editing, scoped isolation and controlled recovery; no notification-channel approval |
| Environment, external outcomes and cost | §§2.4, 8; capability/evidence, profile validity, reference contributors, due milestone, cost actuals/estimate/commitment/lag/limits | No mandatory project coupling; external evidence not waiver; independently enforce authorization and verify prerequisites; required forecast/warning/stop |

The baseline classifications govern deliveries. Mandatory / Initial includes actual authorized access/approval enforcement, recoverable task state/handovers, equivalent client capability, evidence visibility, model/provider replaceability, role and review responsibilities, centrally inherited shared conventions where applicable (CTX-07), and cost control; reference-installation external/shared outcomes remain assigned through both milestones. Desired / Initial includes IDE/client preferences, actual multi-provider support, compact orchestration context, parallel/concurrent execution and independent client continuation, and shared hosting preference where all constraints are met. Explicit PO-approved justified deferral is needed if Desired / Initial is not delivered as applicable (DEC-098/104). SCOPE-02 authorized non-production administration and SCOPE-07 reusable task-type definitions remain Mandatory / Target; SCOPE-04 and DX-13/14 remain Desired / Target. COST-08 attribution is Desired / Future Extension. DX-07 dynamic development-environment provisioning and SCM-18 outside-production orchestration are Optional / Future Extensions; evaluate only if selected/authorized, maintain independent operator, scope and agent-free production boundaries, no dynamic provisioner required initially. Additional architectural opportunities (shared acceptance management, centralized learning proposal collection, educational examples, automated collection of cost data) remain separately scoped optional/desired future proposals in their respective decisions, not newly approved product requirements. The single-user model does not require multi-user infrastructure. The open-source development software default and explicitly approved non-open-source exceptions remain, independent of price (AC-85); separately budget justified paid exceptions and record zero incremental expenditure where applicable. Commercial AI and hosting may be eligible under authorized budgets.

GitHub is the approved current source control platform (SCM-01), not a newly selected general architecture technology; branch-based development with optional PR in the initial one-person model and effective explicit integration authority bound to the exact final eligible candidate remain (§§5.4/5.6/6.5). Product/provider choices, concrete schema, effective control implementation and runtime evidence do not follow from logical design approval. No new requirement may be inferred from this consolidation.

### 9.3 Compact full-ID traceability (Q251)

The primary catalogue below assigns each of the 150 existing Requirement IDs and 92 existing Acceptance Criterion IDs exactly once to a responsible logical design group; ranges are inclusive and retain the original identifiers. Requirements and scenarios remain in Master Requirements §4 and §8; decision/rationale links in §§2–8 and the Decision Log remain authoritative for their purpose. Groups are an index for full-ID coverage and evidence planning, not one-to-one exhaustive requirement-to-test relinking. Cross-cutting scenario-to-requirement links in the approved baseline continue to apply even if a scenario is indexed in a different group; read actual requirement classes, constraints and expected scenario evidence from the baseline. The coordinating-session preparation checks ID coverage and unchanged baseline rows; the independent reviewer must verify substantive relevance, omissions, contradictions and classifications. Logical coverage is not measured feasibility, runtime acceptance, delivery or proof that any AC passed.

| Primary responsibility group | Requirement IDs | Acceptance IDs | Logical architecture | Remaining assessment / evidence |
| --- | --- | --- | --- | --- |
| Scope and life cycle | SCOPE-01, SCOPE-05–06 | AC-15–16, AC-18, AC-53 | §§1–2, 5.1/5.7, 7.3, 8.2 | OI-020/026; current-host and non-code representative tasks; single-user scope. |
| Reusable task types (Target) | SCOPE-07 | AC-91 | §§5.1, 6.1, 7.3 | OI-020; Initial adaptation, Target reusable definitions distinct. |
| Security, authorization, production boundary and future administration | SEC-01–15, SCOPE-02, SCM-07, SCM-18 | AC-04, AC-10, AC-19, AC-64–72 | §§2.3/2.5, 3, 5.4/5.6–5.7, 6.4, 8.1 | OI-004/007/015/021/026; reference isolation before setup, synthetic evidence, controlled staging; Target administration and optional deployment orchestration distinct. |
| Application operational ownership and compatible standards | SCOPE-03–04 | AC-17, AC-80 | §§2.1–2.2, 8.5 | OI-019; application-owned Initial responsibility and Desired / Target standards/evaluation. |
| Clients, workspaces, task interaction and onboarding | DX-01–06, DX-08–12 | AC-01, AC-20–24 | §§4.3–4.5, 5.4–5.5, 6.1, 7.1–7.3 | OI-003/006/020/025; client equivalence, recovery obligatory, safe session-independent continuation only if delivered. |
| Future environment options and Target visibility | DX-07, DX-13–14 | AC-25–26, AC-90 | §§7.4, 8.1/8.3, 9.2 | OI-006/023/026; optional provisioning extension and desired Target notifications/overview, no Initial engine. |
| Role contracts, assignment, delegation and adaptive orchestration | AI-01, AI-04, AI-11–14, AI-20 | AC-27–29, AC-35 | §§4.2, 5.1/5.3, 6.1–6.3, 7.3 | OI-002/013/014/020; one role per specialist assignment, task-specific selection; no forced technical instance. |
| Model/provider choice, defaults and replaceability | AI-02–03, AI-10, AI-15 | AC-02, AC-30 | §§3.3/3.6, 6.4, 8.4 | OI-002/004/005; mandatory replaceability vs desired initial multi-provider, authorized overrides and plausible access. |
| Scoped context, handover and replacement | AI-05–08 | AC-03, AC-49 | §§4.3–4.5, 5.3/5.5, 6.1/6.3–6.4 | OI-012/013/025; recover independently of original agent/chat; avoid duplicate context. |
| Cross-repo coordination and conditional concurrency | AI-09, AI-16–17 | AC-05, AC-31–32 | §§4.1/4.4, 5.1/5.6, 6.1, 7.2, 8.3 | OI-006/012; mandatory coordinated integration, concurrency Desired / Initial and isolation. |
| Quality, requirements and independent implementation review | AI-18–19, SCM-06, SCM-09–12, SCM-16–17 | AC-33–34, AC-55–58, AC-62–63 | §§4.3/4.5, 5.1/5.4, 6.4–6.5 | OI-014/020/024/025; independent review and finding/disposition, risk-based controls, legacy onboarding and explicit override. |
| Knowledge, hierarchy, documents and profiles | CTX-01–17, DOC-01–15 | AC-06–08, AC-36–45, AC-92 | §§2.3, 3.1/3.4, 4, 5.3–5.4, 6.3, 7.3, 8.1 | OI-001/013–015/025; compare repository representations; metadata/provenance, urgent task with minimum scope and follow-up. |
| Task state, authorization, resumability and completion | TASK-01–18 | AC-12, AC-46–48, AC-50–52, AC-54, AC-75 | §§3, 4.4, 5, 6.3, 7, 8.2 | OI-006/012–014/020/024; valid checkpoints, explicit resume/termination, relevant task approvals, safe persistence. |
| Source/change and integration controls | SCM-01–05, SCM-08, SCM-13–15 | AC-09, AC-59–61, AC-89 | §§1.1, 2.5, 5.1/5.4–5.7, 6.5, 7.2–7.3, 9.2 | OI-012/014/024; GitHub current source control, branch/optional PR initially, exact final eligible scope and applicable effect grants, partial effects. |
| Infrastructure and reference recovery/migration | INF-01–14 | AC-11, AC-14, AC-73–74, AC-76–79, AC-87 | §§2.4–2.5, 3, 5.5–5.6, 7.2, 8.1–8.3 | OI-007–011/026; operator/app accountability and shared evidence; verified current host then fresh-host restoration/migration. |
| Cost, usage, provider economics and controlled cessation | COST-01–12 | AC-13, AC-81–86, AC-88 | §§5.4, 6.2/6.4, 7.4, 8.4 | OI-004/005/011; mandatory cost visibility, forecast/warning/stop, optional later per-task attribution and collection automation. |

**Evidence staging:** Phase 3 assesses actual current feasibility, alternatives, cost/licensing and limitations (design/economic evidence, e.g. CTX-03, COST-06, INF-10/13); Phase 4 selects tentative architecture and representative detailed tests with accountable evidence assignments. Milestone 1 checks applicable mandatory current-host/internal and external/shared outcomes, including isolation before setup; Milestone 2 remaining mandatory fresh-host reconstruction/recovery/migration outcomes (AC-15/73/79/87). Neither milestone is passed here. Target/Future evidence becomes due only at its applicable delivery and separately authorized scope; no silent Desired / Initial deferral. No production operation needed or authorized to assess the security design.

### 9.4 Main cross-cutting risks and unresolved evidence

| Risk / uncertainty | Logical mitigation and remaining verification | Issue / responsibility |
| --- | --- | --- |
| Apparent tool permission rather than effective scoped enforcement; indirect production access/credential disclosure | Independent resource controls, role/task/environment scope, deny/stop, synthetic secret and alternate staging tests, verify isolation before existing-host setup | OI-007/015/026; security and operator |
| Inappropriate delegation/review, model lock-in or access restrictions | Exact role/assignment/model config and independent findings, model diversity with scoped same-model exception; evaluate existing mechanisms and actual permitted subscription/API routes without assuming portability | OI-002/004/024; orchestration/review |
| Stale or untrusted project knowledge, conflicting inherited policies or cross-project leakage | Scoped ref-based context, explicit provenance/mandatory policy, targeted profile maintenance/full rebuild and urgent-task minimum; compare hierarchy and verify actual controls | OI-001/013–015/025; knowledge/security |
| Inconsistent checkpoint, conflicted write, partial integration, duplicate effect, unsafe continuation | Minimal distinct state, coherent refs/evidence, controlled resume/stop/reconcile and multi-repo actual verification; assess safe re-entry and revocation tests | OI-006/012/020/024; task/workspace/SCM |
| Inadequate iPad/desktop capability, inaccessible evidence or unsafe concurrency | Verified task context, equivalent capabilities, controlled pause/resume, adaptive workspace; verify client switch and representative workload | OI-003/006/009; developer interaction/operator |
| Unreliable cost reporting/quotas, premature vendor commitment or lack of budget controls | Manual reliable data/forecast/commitments and warnings/controlled stop, model alternatives only if authorized/adequate, evaluate lag/actual access, pilot learning, no premature spending | OI-004/005/011; PO/cost |
| Unverified reference infrastructure recoverability or migration readiness | Independent operator and app outcomes, safe fresh-host rehearsal, explicit reference milestone evidence, controlled cutover/retirement and no production AI | OI-007–011/026; reference operator/app/AIDevEnv |
| Over-engineering, unnecessary proprietary lock-in or confusing Desired/Target/Future with mandatory Initial | Compare least-complex adequate mechanisms, preserve classifications and evidence, no assumed custom engine/monitor/overlay; separate pilot selection and Target delivery | OI-002/018–020/023; architecture/PO |

These are consolidation risk statements referring to existing issues, not new issue IDs, verified incidents or closing dispositions. Current OI-001–026 dispositions are in Open Issue Log §14; OI-017/021/022 closed at their recorded scope, 23 open. OI-016 remains parked conditional only (no HVMcpServer retrieval/resumption without separate authorization and demonstrated relevance). OI-018 remains Phase 4 pilot selection; the related-applications scenario is a candidate, not the mandatory first pilot. Capture independent Review Findings separately; no automated issue closure or change to approved requirements.

### 9.5 Phase 3 comparison and evidence questions (Q255)

Assess at least three **coherent end-to-end setups**, using Master Requirements §11 scenarios A (minimize incremental cost using existing subscriptions where legitimately compatible), B (balance cost, productivity and operational complexity), C (maximize sustainable productivity within overall budget). These are comparison profiles, not preselected products or permission to purchase. Do not equate products, subscriptions, APIs or features across providers; verify current dated official documentation, actual relevant availability, licensing/terms and authorization to use in the proposed tooling. Distinguish documented, observed within separately authorized scope, inferred/estimated and unknown information; record sources/date/version, constraints and confidence; historic observations are not current proof. Read-only research and economic assessment only unless separate scope authorizes a particular safe verification. No external account probes, subscriptions, data disclosure, infrastructure changes or pilots implied.

First apply mandatory eligibility gates: required isolation, agent-free production, purpose-bound controlled credentials and permitted data, effective scoped authorization independent of prompts, traceable independent reviews/approval/recovery, relevant equivalent clients and actual workspaces, required model/provider replaceability, mandatory cost visibility/forecast/warning/stop and applicable open-source rule/budget. Preserve reference external/shared outcomes and due milestones; do not make AIDevEnv own provisioning. Classify each criterion as supported with evidence, unsupported/conflict, or unresolved; unresolved mandatory evidence is a blocker for final acceptance, not a compensable score. Desired / Initial trade-offs need explicit PO decision for any justified deferral; Target/Future are separate potential capabilities. Exclude a demonstrably violating alternative or require a valid change decision rather than hiding a failure. No weighted productivity/cost score can offset a mandatory failure.

For eligible or promising-but-unverified alternatives, compare qualitatively and quantitatively with appropriate assumptions/ranges: logical coverage, technical feasibility and limitations, role/model quality and diversity, replaceability/interoperability, developer experience, operational and implementation effort, infrastructure/resource/cost envelopes, licensing and contract commitments, maintainability/recovery, security and vendor lock-in. Include incremental and total recurring cost, one-time costs and overlap/usage variability as applicable, not only subscription price. Do not claim exact future costs or choose providers without evidence/PO decisions. A numerical weighting is optional only if separately useful/agreed after meaningful criteria and evidence are known; no fixed scoring model from this phase.

| Comparison area | Phase 3 questions and later evidence | Issue references |
| --- | --- | --- |
| Orchestration and roles | Existing IDE frameworks/external coordination/minimal file-driven mechanisms; independent roles, reusable skills/hooks/tools vs custom code, effective enforcement, adaptive workflow and scoped handover. Compare actual support for one role per assignment and independent review, not number of agent instances. For implementation, testing and code review separately, assess feasible automation after approval, responsible roles, retained evidence and justified limitations on a routine and a security-sensitive change; deterministic checks do not replace independent judgment. | OI-002/013/014/020/024 |
| Clients and workspaces | iPad/desktop equivalent capabilities on same real workspace, supported client/IDE preferences, client-independent continuation vs controlled pause/recover; task isolation, explicit manual changes, safe concurrent tasks. | OI-003/006 |
| Context and repository representation | Compare independent repositories with metadata, monorepo, submodules or justified alternatives; inheritance/dependency separation, selective ref/digest retrieval, metadata/profile lifecycle and controlled onboarding. Assess actual retrieval efficiency and provenance. | OI-001/013–015/025 |
| Model/provider and review suitability | Document subscription vs API entitlement, per-role defaults/authorized overrides, portability and credentials/auth data-flow restrictions. Compare feasible models; propose Phase 4 representative known-defect and requirement-gap reviews with independent contexts, same-model exception vs different models and authorized different-provider hypothesis; estimate quality, false positives, effort/time and costs. | OI-004/024 |
| Security, integration and recovery | Actual trust controls, privilege paths, staging separation, protected synthetic inputs and verification path; scoped change-set integration, checkpoint/coherent recovery, safe stop/revoke, conflict/partial effects; actual current-host prerequisites before setup. | OI-007/012/015/026 |
| Infrastructure/app operator interfaces | Product capability/evidence independence; reference-installation provisioning prerequisites, realistic capacity, recoverability on fresh host, data and cutover/retirement proof assignments; no new provisioner. Application-owned standardization and Target notifications/overview assessed separately. | OI-008–011/019/023/026 |
| Cost and sustainability | Actual per-provider access/cost and terms, subscriptions vs usage, fixed/variable/committed estimates and lag, warning/controlled stop feasibility, quality/resource effort, total monthly and migration ceilings; manual-first learning/future options; no commitments. | OI-004/005/009/011 |

OI-016 may be considered only if the comparison establishes a justified dependency and the PO separately authorizes relevant historical HVMcpServer evidence access; no restart. Phase 3 must supply documented evidence gaps, candidate setup trade-offs and recommendations for Phase 4, not implementation or a final selected architecture. Phase 4 selects the tentative architecture and specifies the pilot, detailed tests and accountable evidence; Phase 5 plans implementation; execution requires separate authorization. Bounded earlier checks require their own explicit approval and do not establish formal acceptance. See the draft [Phase 3 Starter Prompt](AIDevEnv_Phase3_Starter_Prompt.md) for conditional handoff; do not invoke until Phase 2 closes and PO explicitly initiates Phase 3.

### 9.6 Independent review and conditional Phase 2 release (Q250, Q252–254, Q256–271)

The original private candidate 0.8.0 was independently reviewed under Q252–256. The [original Architecture Review Report](AIDevEnv_Phase2_Architecture_Review_Report.md) is retained unchanged as historical evidence. AR-001–012 were disposed by Q257–268 (DEC-221–232); Q269 authorized the corrected private candidate 0.9.0 and focused independent re-review, not public release. The [focused independent Re-Review Report](AIDevEnv_Phase2_Architecture_ReReview_Report.md) verifies both original logical blockers corrected, the remaining clarifications and later-phase evidence routes, no remaining logical blocker and no need for a full re-review. Both independent reports retain their original status, scope and limitations; PO-confirmed different-model evidence is recorded in DEC-228/235, not technical routing proof. No requirement or scenario changed.

ARR-001 (inherited redundant document revision in the inventory) is accepted under Q270 and corrected at the release checkpoint; the focused documentation check verifies the row, reference and preserved Q150/Q155 payload provenance. No additional product issue, requirement or logical architecture change. The Q271 release finalizes governance/handoff references and conditional status only, preserves independently reviewed §§2–8 and the consolidated logical contracts in §9, and accepts both unchanged reports for publication subject to exact disclosure assessment and authorized PO-controlled application.

Q264 and Q271 evidence route: preserve and index both historical reports, separate decisions and model evidence, verify actual public accessibility during integration. The Phase 1 Judge Report remains indexed in its adapted historical public edition; no duplicate, mutation or unauthorized private historical retrieval. Private review prompts, manifests, patches, checks and transport packages are not repository artifacts. The [Phase 2 Completion Summary](AIDevEnv_Phase2_Completion_Summary.md) records the release, conditional closure and actual verification requirements (DEC-234–237). Q271 explicitly authorizes direct reviewed transport and PO-controlled publication/integration without another routine chat approval; before applying, inspect the exact reviewed content and disclosure scope. Effective release/closure requires verification against actual GitHub refs/tree, document versions, accessible review evidence and unchanged requirements tag. No verification-only commit or automatic later-phase transition. If actual result differs, stop affected work.

The approved Phase 3 Starter Prompt may be invoked only by explicit PO initiation after verified effective Phase 2 closure. No purchases, deployment, environment changes, production access, new project, final technology or implementation are authorized.
