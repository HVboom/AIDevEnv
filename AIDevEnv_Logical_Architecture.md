# AIDevEnv — Logical Architecture

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Logical Architecture |
| Version | 0.2.0 |
| Last Updated | 2026-12-20 |
| Status | Phase 2 working architecture — Blocks 1–2 accepted (Q164, Q182); controlled checkpoint integration required |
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
| 2 | Security & Trust Boundaries | §3 | Accepted Q182; integration required |
| 3 | Project Context & Knowledge | §4 | Next after verified Block 2 integration |
| 4 | Task Lifecycle & Governance | §5 | Open |
| 5 | AI Orchestration | §6 | Open |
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
| Future administrative scope | DEC-149 / Q181 | SCOPE-02; SEC-03/08/09/13; SCM-18; AC-65/72 if applicable | OI-021 logical question resolved on Q182 checkpoint integration; technical verification under OI-007/015, no implementation |
| Block 2 acceptance | DEC-150 / Q182 | SEC-01–15; approved Baseline 1.0.0 unchanged | Technical feasibility and acceptance evidence not demonstrated; see Open Issue Log §14 |

The common and external/shared evidence ownership established in §2.4 applies. Isolation prerequisites remain due before Milestone 1 setup; new-host isolation and remaining outcomes are due at Milestone 2. No baseline requirement or acceptance scenario is waived. The use of a deterministic repository maintenance helper (DEC-142) is a local workshop practice, not evidence of the implemented logical architecture or tool choice for the product.

## 4. Project Context & Knowledge

Reserved for Block 3; no design decision recorded here yet.

## 5. Task Lifecycle & Governance

Reserved for Block 4; no design decision recorded here yet.

## 6. AI Orchestration

Reserved for Block 5; no design decision recorded here yet.

## 7. Developer Experience

Reserved for Block 6; no design decision recorded here yet.

## 8. Infrastructure Interfaces & Cost

Reserved for Block 7; no design decision recorded here yet.

## 9. Architecture Consolidation & Traceability

Reserved for Block 8. Consolidate the responsibility, information and contract models, acceptance links, risks, open issues and Phase 3 assessment questions without duplicating accepted requirement or decision content. No automatic Phase 3 transition or implementation.
