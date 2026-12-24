# AIDevEnv — Logical Architecture

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Logical Architecture |
| Version | 0.4.0 |
| Last Updated | 2026-12-24 |
| Status | Phase 2 working architecture — Blocks 1–4 accepted (Q164, Q182, Q196, Q213); controlled checkpoint integration required |
| Owner | Majo (Product Owner) |
| Purpose | Define product-neutral responsibilities, boundaries, information, interactions and contracts that satisfy the approved Requirements Baseline. |

## 1. Architectural Purpose & Principles

### 1.1 Authority and scope

AIDevEnv provides governed AI-assisted development capabilities across independent and explicitly related projects. It coordinates authorized work, knowledge, quality assurance and delivery without assuming ownership of the managed products, external infrastructure or production execution.

The approved Requirements Baseline 1.0.0 ([Master Requirements](AIDevEnv_Master_Requirements.md), DEC-125, adapted public edition tag `v1.0.0-public`) remains authoritative. This architecture describes logical responsibilities rather than a product, framework, deployment topology or implementation choice. The diagram in Master Requirements §5 is a working hypothesis, not a binding design. Nothing in this document authorizes implementation, infrastructure operations, expenditure, production access, protected disclosure or additional repository access.

Preserve all classifications and requirements, including the distinction between Mandatory / Initial model/provider replaceability (AI-10) and Desired / Initial multi-provider operation (AI-02), initial single-user operation (SCOPE-05), and staged acceptance (DEC-109). Support existing deterministic mechanisms before considering custom software; assess alternatives and trade-offs rather than assuming that every logical capability needs its own process, agent or component. Technology and economic assessment remain Phase 3; pilot selection and detailed tests Phase 4.

### 1.2 Workshop and document organization

Use the following sequence, accepted under Q159. Q160 establishes one structured architecture document with minimal necessary redundancy, distinct chapter responsibilities, stable references and selective retrieval. Split a chapter into a separately registered document only when justified and approved. Record rationales and approvals in the [Phase 2 Decision Log](decisions/AIDevEnv_Phase2_Decision_Log.md), not as duplicated history here; maintain unresolved matters in the [Open Issue Log](AIDevEnv_Open_Issue_Log.md).

| Block | Topic | Chapter | Status |
| --- | --- | --- | --- |
| 1 | System Context & Boundaries | §2 | Integrated; Q164/Q168–169 |
| 2 | Security & Trust Boundaries | §3 | Integrated; Q182/Q183 |
| 3 | Project Context & Knowledge | §4 | Integrated; Q196/Q197 |
| 4 | Task Lifecycle & Governance | §5 | Accepted Q213; integration required |
| 5 | AI Orchestration | §6 | Next after verified Block 4 integration |
| 6 | Developer Experience | §7 | Open |
| 7 | Infrastructure Interfaces & Cost | §8 | Open |
| 8 | Architecture Consolidation | §9 | Open |

The approved workshop method applies: clarify genuine unresolved decisions, consolidate after the PO confirms answers complete, obtain explicit approval per block, and preserve separately traceable publication and integration gates. Proceed with approved routine work without redundant confirmations. See [Documentation Rules](DOCUMENTATION_RULES.md) and the [Phase 2 Starter Prompt](AIDevEnv_Phase2_Starter_Prompt.md). The accepted TASK-001 retrospective (§11) is input to later design decisions, not automatically a new product requirement or a technology choice.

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
  INF["Infrastructure project — verified environment outcomes"]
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
| Infrastructure project | Reproducible provisioning, hosting, host migration and infrastructure evidence | AIDevEnv consumes verified prerequisites and contributes workload needs, recoverable task/project state and its part of environment isolation |
| Production delivery operator / process | Separately authorized human-initiated deterministic execution using the approved release and project-specific procedure, initially | No AI agents in production; no implied deployment authorization from a development or integration approval |

The infrastructure project may itself be a Managed Project while supplying external/shared outcomes to AIDevEnv. These relationships are independent of access and task authorization. Application-specific monitoring and diagnostics remain application-owned; common operational information standards and cross-application evaluation remain Desired / Target (SCOPE-03/04).

### 2.3 Managed Projects and external dependencies (Q161)

Distinguish Managed Project, External Project Dependency and External Service for context and responsibility selection. A scoped, explicitly authorized read-only use of an external project does not require complete managed-project onboarding. If a project itself is to be changed, establish the required project and task context, applicable policies and explicit authorization before the change; the accepted urgent-task minimum context and prioritized follow-up gap rules remain applicable (DEC-124). A dependency declaration, project hierarchy, an inventory entry or mere repository proximity cannot grant read, write or execution access, including transitively.

This decision does not select a project registry, physical repository topology, profile schema, access mechanism or technical onboarding flow; see §4 and OI-001/025.

### 2.4 External outcomes and acceptance (Q162)

Each contributing project is responsible for its deliverable and authoritative evidence. AIDevEnv records only what is required to assess its own acceptance: the referenced outcome/requirement, accountable contributor, due milestone, actual status or decision and reference to the authoritative evidence/revision, including outstanding gaps. Reference evidence rather than reproducing it or assuming supplier ownership. This is a logical information contract, not a chosen storage schema.

- Milestone 1: applicable internal Mandatory / Initial outcomes and current-host External Dependency/Shared prerequisites, after verified environment isolation and separately authorized setup.
- Milestone 2: remaining mandatory new-host reconstruction, recovery and migration outcomes from their accountable projects. Outstanding mandatory outcomes remain due, not waived, passed or reclassified.

A shared cross-project acceptance-management capability is an optional future architectural possibility if demonstrated need warrants it; it is not a new requirement or selected design. Detailed interfaces, formal external specification transfer, recovery inputs and acceptance evidence remain open under OI-026 and §8. Actual isolation, capacity, reconstruction and runtime evidence have not been established by the workshop.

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
| Production data, credentials and other secrets | Prohibited as AI inputs in any environment; secret values excluded from prompts, handovers, logs and persistent development artifacts |
| Purpose-bound provider-owned authentication credential | Narrow exception only through controlled authentication to the intended provider authentication endpoint (SEC-10/12; DEC-123); never model input, never application/production secrets or unrelated endpoints |

A functional authorization is not knowledge of credentials. Separate the scoped task authorization, technical identity executing the operation and controlled credential mechanism. Reuse appropriately purpose- and environment-bound technical identities where effective; temporary credentials are preferred where justified and supported, not necessarily a new identity for every task. Revocation of task authorization must be effective independently of identity/credential lifetime. Controlled credential renewal, revocation and recovery remain required; do not embed credentials in task/project artifacts. Evaluate actual enforcement and provider-specific flows in Phase 3, and validate with synthetic markers in Phase 4 (AC-66–68). Do not claim that any current provider or tool implements these protections.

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

A scoped, authorized snapshot may supplement references where necessary for reliable recovery, for example when an external source cannot be reliably versioned or recovered. Preserve origin, captured revision/time precision and limitations, subject to protected-data controls, without reconstructing missing facts or duplicating entire sources by default. No context tool, indexing service or retrieval implementation selected. Assess actual selective access to metadata and document sections, cost, retention and reproducibility in Phase 3; verify AC-38/41 and related task recovery scenarios in Phase 4.

### 4.5 Profiling lifecycle and maintenance (Q190)

During initial creation/onboarding establish README, inventory and a sufficiently grounded project profile. Prefer profiling/documentation consolidation as the first task when no more urgent work exists. Urgent work before full remediation requires minimum affected-scope, dependency, risk and control understanding; stop if insufficient, preserve mandatory approval/security controls, record and promptly prioritize remaining gaps (DEC-124, AC-92). No implicit requirement for all managed projects to be fully profiled before any urgent work; no full onboarding of an authorized read-only external project dependency solely for scoped use.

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
  RR --> RA["Requirements approval"]
  RA --> P["Plan scope, workflow, work packages, checks"]
  P --> PA["Plan / implementation approval"]
  PA --> X["Authorized execution, verification, docs/profile"]
  X --> IR["Applicable independent implementation review"]
  IR --> IA["Applicable exact change / integration approval"]
  IA --> INT["Authorized integration / applicable delivery"]
  INT --> F["Verify task-specific completion criteria"]
  F --> CL["Completed"]
  X -.->|"Rework or exception"| P
  IR -.->|"Findings / material changes"| X
  INT -.->|"Partial or ambiguous effects"| RX["Stop affected; reconcile and assess recovery"]
  RX -.->|"Valid authorization / assessed plan"| X
```

Arrows express logical ordering where applicable, not one mandatory sequence of technical agents. Requirements refinement and independently identifiable requirements review precede applicable requirements approval; plan/implementation authorization precedes changes; independently identifiable implementation review required for relevant changes, simplified editorial review permitted (AI-18/19, SCM-12). The allowed low-risk combined requirements and implementation-plan approval interaction preserves both recorded approvals and all prerequisites. A non-code task need not integrate or deploy. Production remains separate, agent-free, deterministic and explicitly approved/human-initiated initially (§2.5/§3). Staging has distinct task/authorization context (§3.2). Initial adaptive selection and common state (AI-20, TASK-11/17) are distinct from SCOPE-07 Mandatory / Target reusable task-type workflow definitions (AC-91); no custom workflow engine or one runtime per logical role implied.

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

Distinguish three human interactions: a decision selects a meaningful alternative or exception; an approval explicitly authorizes defined activity based on its satisfied prerequisites; a notification reports verified state/results and does not by itself require confirmation or grant permission. Proceed with already authorized routine operations without redundant acknowledgement. Where valid and prerequisites met, combine distinct approvals in one user interaction, retaining each independently traceable grant and actual scope, notably low-risk requirements/plan approvals (TASK-12), and exact protected publication and integration approvals where applicable. Do not combine in a way that anticipates missing review, grants production access, elides distinct mandatory gates, converts a status acknowledgment into approval, or broadens spending/permissions.

| Authorization record information | Logical meaning |
| --- | --- |
| Identity and decision | Stable approval/gate reference, explicit approver/authority and actual date/time precision, grant/denial/current validity and rationale where relevant |
| Scope and targets | Permitted role, task/work package, project/repository, environment, operation, affected changes and revision or exact candidate references as applicable (§3.1) |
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

Project-wide overrides remain permitted only when explicitly approved, applicable, reviewable and revocable; default task scope, reassess material risk changes (DEC-075). Legacy gaps remain visible and assessed; no universal coverage threshold or mandatory full remediation before eligible urgent work (SCM-10/16, AC-92). Present risk-proportionate human-readable approval package with exact scope/revisions/change and expected effects, traceable review/verification and documentation references, outstanding deviations/risks, relevant alternatives and justified recommendation. Required independent review responsibility remains distinct from implementation, role selection in §6; no dedicated technical agent or provider implied by this contract.

### 5.5 Consistent persistence, critical effects and recovery (Q206–208)

Persist coherent recovery points at relevant work steps, handovers, approvals, material changes and appropriate intervals during longer activities. A logical checkpoint connects current task state, actual persisted supporting work/results, applicable policy/approval and handover/evidence references to exact verifiable revisions across involved repositories or authorized sources. Verify completeness and recoverability; incomplete/unverified checkpoint cannot be used as if valid. No fixed checkpoint interval, guaranteed maximum work-loss interval, commit per minor action or technical cross-repository atomic transaction mandated. Respect version-controlled task persistence and separate authorization/public disclosure boundaries; use scoped authorized artifact references rather than storing secrets or production data.

Risk-proportionate pre/post evidence for critical or non-reliably-repeatable effects: persist intended operation, authorized scope, applicable approval, expected base/effect and prerequisites before execution; after execution independently verify and persist observed actual effects/revisions and result. Routine eligible activities can be grouped. If outcome is uncertain, stop affected actions, reconcile actual external state and do not blindly repeat or assume rollback. Deterministic checks of refs/digests and known effects are preferred over repeated AI rereading; the local verified checkpoint helper is reference evidence only, not a chosen product implementation.

```mermaid
flowchart TD
  U["Explicit user-triggered resume"] --> C["Load latest valid coherent checkpoint"]
  C --> V["Verify current authority, policies, approvals, refs and actual effects"]
  V --> D{"Current state reconciled and scope valid?"}
  D -->|"Yes"| A{"Expected effect already verified?"}
  A -->|"Yes"| S["Record actual result; skip duplicate action"]
  A -->|"No; pending eligible work"| N["Resume within valid scope"]
  S --> N
  D -->|"Conflict / unknown / invalid / terminated"| E["Hold affected work; report facts, alternatives and required decision"]
  E -.->|"Reconciled and valid renewed authorization if needed"| V
```

Recovery starts only with explicit user trigger in the Initial Scope (TASK-16); a second routine approval is unnecessary when compatible current state, authorization, checkpoint completeness, applicable controls and effect verification are established. Reassess relevant scope/revision/policy/quality changes and request renewed authorization where necessary. Distinguish already achieved exact effect, eligible pending operation, partial effect, conflict and unknown outcome; a prior successful effect is not executed again, nor is an ambiguous operation blindly retried. Reapply only when safely established as eligible within current valid scope. If persisted state is inadequate, retain evidence, report the gap, reconcile from authorized sources or obtain a new recovery decision, not invented facts or outdated fallback. No automatic restart/recovery, fixed checkpoint interval or dedicated background manager required initially. Recovery after host loss relies on authorized persisted inputs, external credentials used only through approved mechanisms, and shared infrastructure outcomes; test with old host assumed unavailable without disabling it (DEC-114, AC-11/12/50–52); §8 handles infrastructure responsibilities.

### 5.6 Multi-repository integration and recovery boundaries (Q209)

For coordinated change, record participating repositories, target branches, actual base and reviewed/approved candidate revisions, task/dependency scope, ordered integration steps/prerequisites, expected effects, criteria and independently verified actual effects per repository. Explicitly approve exact reviewed change set and relevant revisions; material subsequent changes require renewed verification/approval (SCM-04/05/13). Publication controls and normal branch-based work remain; PR optional initially. Separate production approval and deterministic production path remain (§3.2).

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

Reserved for Block 5; no design decision recorded here yet.

## 7. Developer Experience

Reserved for Block 6; no design decision recorded here yet.

## 8. Infrastructure Interfaces & Cost

Reserved for Block 7; no design decision recorded here yet.

## 9. Architecture Consolidation & Traceability

Reserved for Block 8. Consolidate the responsibility, information and contract models, acceptance links, risks, open issues and Phase 3 assessment questions without duplicating accepted requirement or decision content. No automatic Phase 3 transition or implementation.
