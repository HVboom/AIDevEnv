# AIDevEnv — Master Requirements

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Requirements |
| Version | 1.1.0 |
| Last Updated | 2026-12-29 |
| Status | Requirements Baseline 1.1.0 successor under DEC-308–310, effective only after explicit exact release approval and verified integration on governing main; 1.0.0 retained historically. |
| Owner | Majo (Product Owner) |
| Purpose | Approved product-neutral requirements and architecture workshop handover |
| Implementation authorization | Not granted by approval of this document alone |

## 1. Executive summary

AIDevEnv is a personal, reproducible, AI-assisted software development platform for multiple independent projects and environments. It should provide an IDE-based development experience with direct access to project files, an orchestrator able to delegate work to specialized agents using different AI models, and persistent, file-based collaboration between those agents.

The primary goal is not to build another coding assistant, but to establish an integrated development and operational environment in which project context, decisions, documentation and task state remain available independently of a specific conversation, AI model, AI provider, client device or development server.

AIDevEnv and its supporting environment must fit within a common normal recurring monthly budget of **CHF 150**, including infrastructure and AI subscriptions/usage. During an explicitly approved migration, a temporary total monthly ceiling of CHF 250 applies (not an additional CHF 250); normal recurring operation returns to CHF 150 after migration (COST-01/11, DEC-110). Open-source development software is required by default, with justified separately funded and approved exceptions. A separate infrastructure provisioning project is responsible for reproducible infrastructure restoration within **one to two hours**, excluding production application data; AIDevEnv contributes recoverable task and project state. Documented and verifiable application-specific backup and recovery procedures are required; manually initiated deterministic processes are sufficient initially.

AIDevEnv provides shared AI-assisted development capabilities for independent and related projects. The infrastructure provisioning project is a separate project and additional pilot, not an internal AIDevEnv provisioning component. HVMcpServer is a separate, parked proof-of-concept proposal, to be assessed only if the overall architecture requires it. No custom MCP implementation is assumed.

The initial scope focuses on AI-assisted software development, controlled CI/CD and delivery, using a separately provided reproducible infrastructure. Initial setup uses the existing working development environment on the current droplet after verification of security boundaries; the new infrastructure is built through the separate project and AIDevEnv is later migrated and verified. Authorized general server administration is part of the long-term target; it is not required initially. Application-specific operational monitoring and diagnostics remain owned by the applications, with common operational information standards and cross-application evaluation as a desired target capability. Initial operation is single-user; multi-user support is a low-priority future extension. The initial scope was consolidated in Block 9. Phase 1 is complete: all ten blocks and independent review finding resolutions are approved (DEC-109–125). Initial acceptance is staged as defined in §8.1; no implementation or technical validation has been authorized or performed.

## 2. Working mode

- The product owner and AI collaborate iteratively in a prompt workshop.
- Requirements, open questions, alternatives, and decisions are discussed before implementation.
- The AI acts as an experienced sparring partner, challenges assumptions, and offers options.
- When clarification is needed, questions are numbered and the AI waits until the product owner confirms the answers are complete.
- The PO explicitly decides substantive requirements/acceptance criteria, final-prompt commitments, meaningful architecture alternatives and implementation scope. Faithful consolidation and routine plan/package refinement within expressly delegated bounds need no repeated approval.
- Implementation starts only when explicitly granted task/operation authority becomes effective, including successful applicable independent requirements review and verified scope, plan and prerequisites. A grant may be contingent and issued earlier; requirements approval alone does not authorize repository effects, infrastructure or production. See TASK-12, SCM-04/13 and Logical Architecture §5.4.
- Findings from the implementation, including decisions and changes to requirements, must feed back into current project documentation and applicable prompts.

The workshop discussion is in German. Project documentation is in English unless otherwise agreed with the product owner. English is the confirmed overridable default for repository/project documentation (DEC-054; OI-017 closed); existing exceptions are handled through applicable project rules.

Phase 1 is organized into the following confirmed workshop blocks:

| Block | Topic | Status |
| --- | --- | --- |
| 1 | Product Vision, Scope & Classification | Accepted, 2026-12-16 |
| 2 | Developer Experience & Use Cases | Accepted, 2026-12-17 |
| 3 | AI Agents & Orchestration | Accepted, 2026-12-17 |
| 4 | Project Knowledge & Documentation | Accepted, 2026-12-17 |
| 5 | Task Lifecycle & Agent Handover | Accepted, 2026-12-18 |
| 6 | Quality & Change Governance | Accepted, 2026-12-18 |
| 7 | Security & Trust Boundaries | Accepted, 2026-12-18 |
| 8 | Infrastructure & Operational Requirements | Accepted, 2026-12-18 |
| 9 | Cost Management & Initial Scope | Accepted, 2026-12-18 |
| 10 | Baseline Review & Approval | Accepted, 2026-12-19 — questions 77–98 (including 83a); review findings resolved; release approved |

Questions are numbered continuously across blocks. After each block, summarize requirements, decisions and open issues, obtain product owner approval, and update the four core versioned working documents and any affected supporting artifacts. No baseline is approved until independent requirements review findings have been assessed, Phase 1 blockers resolved and the complete baseline explicitly released by the product owner.

> **Historical scope and current route.** The four-document update instruction above, the workshop position and the companion list below describe earlier checkpoints. For a new change verify [Documentation Rules §§1 and 5](DOCUMENTATION_RULES.md#1-applicability) and DEC-307–310. The earlier per-block approval sequence is historical; apply the successor control dependencies in §6 when effective. Resolve all decision logs through the [current catalogue](PROJECT_INVENTORY.md#2-document-inventory) and resume from [README §3](README.md#3-project-status). This qualification leaves the original workshop record and all baseline obligations intact.

The ChatGPT project is the workshop environment. The authority transition under Q149 was verified on 2026-12-20 at commit a07f411a083b1f839f5fc9533bc0f6f8810d8b0c. The single current authority is https://github.com/HVboom/AIDevEnv on verified governing main. ChatGPT Space /AIDevEnv is historical only; preserve historical revisions and separately authorized restricted evidence. Verify current ref/commit, artifact revisions and approvals before acting; stop on uncertainty, never fall back to Space as current authority. Follow Documentation Rules for verified context and controlled write-back.

The adapted public baseline import v1.0.0-public is verified and preserved. Baseline 1.1.0 amends the affected authorization/review clauses and acceptance scenarios under DEC-308–310 without changing the historical tag or the remaining classifications. The proposed successor cannot authorize its own publication or integration. The effective authority transition Q149 and compact instructions Q150 change governance only, not approved requirements. Consult the [closed bootstrap task](AIDevEnv_TASK_001_Repository_Bootstrap.md) for that transition. [README §3](README.md#3-project-status) identifies the current work.

AIDevEnv also serves as its own initial reference project for documentation and project knowledge management. During Phase 1, use the approved project-specific conventions in [DOCUMENTATION_RULES.md](DOCUMENTATION_RULES.md). Block 4 confirmed cross-project mandatory documentation minimums and overridable defaults; apply the local working conventions without treating their detailed schemas and implementation mechanisms as final platform architecture (OI-014). Machine-readable inventory and profile contracts remain open for subsequent assessment (OI-013, OI-025). The parked HVMcpServer checkpoint is a reference from a separate project and is preserved unchanged.

Start with [README.md](README.md). The authoritative catalogue of current project artifacts, purposes and scope is [PROJECT_INVENTORY.md](PROJECT_INVENTORY.md). The inventory is maintained in Markdown only for this checkpoint. [PROFILE.md](PROFILE.md) is a compact AI-oriented Project Profile for this reference project; its format is provisional. A future .profile/ directory with dedicated profile artifacts is an architecture option, not a selected layout.

Companion working documents for this checkpoint:
- [Phase 1 and Bootstrap Decision Log](decisions/AIDevEnv_Phase1_and_Bootstrap_Decision_Log.md) (DEC-001–131)
- [Phase 2 Decision Log](decisions/AIDevEnv_Phase2_Decision_Log.md) (DEC-132–237, closed). For later decisions see [§10](#10-decision-log--separate-document)
- [Logical Architecture](AIDevEnv_Logical_Architecture.md) (Phase 2, separate from the requirements baseline)
- [AIDevEnv_Open_Issue_Log.md](AIDevEnv_Open_Issue_Log.md)
- [AIDevEnv_Change_Log.md](AIDevEnv_Change_Log.md)

## 3. Context and constraints

### 3.1 Current experience and motivation

The product owner previously used standalone Microsoft Copilot with manually uploaded project ZIP archives and manual copy-back of generated source files. The later experience of VS Code with GitHub Copilot, multiple OpenAI and Anthropic models, and remotely hosted workspaces made direct agent-assisted development substantially more productive.

The private environment should retain the direct workspace experience, avoid manual archive exchange during routine development, and support independent, parallel projects.

### 3.2 Known current environment

| Component | Current state |
| --- | --- |
| Hosting | Existing DigitalOcean droplet |
| Host | Existing personal Ubuntu server |
| OS | Ubuntu 24.04.4 LTS |
| CPUs | 2 vCPUs |
| RAM | 3.8 GiB total; 1.1 GiB used; 2.7 GiB available at the reported snapshot |
| Swap | None |
| Root disk | 77 G total; 22 G used; 56 G available as reported by df |
| IDE | VS Code; existing code-server browser setup |
| Clients | iPad and PC/Mac, equally important |
| Environments | Development, staging, production on the same existing host, with separate Linux users |
| Ruby | Existing RVM-based environment; shared Ruby versions with per-user gems and projects under their user homes |
| Source control | GitHub account HVboom |
| Current AI subscription | ChatGPT Plus |
| Usage pattern | Irregular, with intensive periods, especially holidays |
| Primary applications | Ruby/Rails projects and supporting services, including security-sensitive HVDigitalSafe and HVKeyGuard |

The resource figures are a single reported snapshot, not a capacity test. The new droplet size, isolation topology and performance requirements are not yet selected.

### 3.3 Financial constraint

All figures below are the product owner's approximate current costs, not independently validated product pricing.

| Cost item | CHF/month |
| --- | ---: |
| Current DigitalOcean droplet | 40 |
| ChatGPT Plus | 20 |
| Current total | 60 |
| Maximum recurring budget | 150 |
| Indicative remaining budget at current costs | 90 |

The architecture may use a combination of subscriptions and metered API access. Budget control must be planned rather than assuming subscriptions provide unlimited model usage. The common normal recurring CHF 150/month budget covers hosting, AI subscriptions and usage and other required recurring service costs across the environment. For simplified planning use CHF = EUR = USD, without separate tax or conversion-fee calculations; this is a planning convention, not a claim about actual exchange rates or invoiced amounts. Open-source development software is the rule; justified paid software exceptions require explicit separate funding and approval. Commercial hosting and AI services are not excluded by the software policy.

For an explicitly approved migration, the temporarily applicable total monthly ceiling across the common environment is CHF 250 including recurring costs and migration overlap. This is not CHF 250 in addition to CHF 150. No separate expenditure approval is required while projected applicable total remains within the ceiling; exceeding the applicable CHF 150 or CHF 250 ceiling requires separate explicit Product Owner approval before committing expenditure. Return automatically to CHF 150 after migration. Approval of migration, cutover and retirement is separate. Paid development software exceptions remain separately approved and funded (COST-10). See COST-01–12, DEC-093–097 and DEC-110–111.

### 3.4 Historical capability observations and limitations

The following recorded observations precede this release; exact historical timestamp and execution-environment identity were not separately recorded. They are not current connectivity, permissions or feasibility verification. Reverify during Phase 3 (OI-002–004) and verify effective isolation before existing-host setup (OI-007/026).

- The GitHub MCP integration authenticated to the HVboom account, listed six repositories, and successfully read README files in HVDigitalSafe and HVKeyGuard.
- The integration reported account-level pull, push, maintain, triage and admin permissions for these repositories. Actual write operations remain untested.
- A local cloud execution environment had an SSH client installed, but direct DNS/TCP reachability tests to the existing server failed. No login was attempted. This is evidence about that execution environment, not an assertion that the target SSH server was unavailable.
- The product owner has observed an option to add a custom MCP server via the ChatGPT Plugins interface. Actual tool invocation, OAuth integration and mobile availability are unverified.
- These observations do not establish that any one ChatGPT integration is the required implementation for AIDevEnv.

## 4. Requirements baseline

The numbered requirements record the agreed framework and retain the stable IDs from v0.1.0. Block 1 added seven explicitly accepted scope requirements. Block 2 reviewed and classified all seven existing DX requirements (refining DX-01 and DX-06) and added seven explicitly accepted DX requirements. Block 3 reviewed and classified the ten existing AI requirements (refining AI-03 and AI-04) and added ten explicitly accepted AI requirements, including adaptive task orchestration. Block 4 classified the eighteen existing CTX and DOC requirements (refining CTX-01) and added fourteen explicitly accepted requirements. Block 5 classified the nine existing TASK requirements without changing their wording and added nine explicitly accepted requirements. Block 6 classified eight existing SCM requirements without changing their wording, added nine explicitly accepted SCM requirements and normalized the DX-07 scope label without a substantive change. Block 7 classified all seven existing SEC requirements without changing their wording, added eight accepted SEC requirements and one Optional / Future Extension SCM requirement. Block 8 reviewed and classified all nine existing INF requirements, refined their recovery and separation boundaries, and added five accepted INF requirements. Block 9 reviewed and classified all six existing COST requirements, added six accepted COST requirements, clarified SCOPE-01, and assigned requirement responsibility independently of scope. All 150 requirements are reviewed/classified. Block 10 added AC-89–90 for the candidate; independent review of 0.11.0 resulted in the approved refinements DEC-109–124 and additional AC-91–92. All 150 stable requirement IDs and their classifications remain; the complete baseline is explicitly approved (DEC-125).

### Requirements classification

Three independent classification dimensions and a separate approval status were accepted in Block 1. Block 9 added Requirement Responsibility as a fourth independent dimension (DEC-100).

| Dimension | Values and meaning |
| --- | --- |
| Type | Requirement (required capability or property); Constraint (binding boundary); Preference (preferred approach with justified alternatives) |
| Priority | Mandatory (essential); Desired (important but not essential); Optional (valuable subject to cost and effort) |
| Scope | Initial (first usable release); Target (long-term target beyond initial scope); Future Extension (possible later enhancement); Out of Scope (explicitly excluded) |
| Responsibility | Internal (AIDevEnv delivers); External Dependency (another project/service provides the capability); Shared (multiple projects contribute). Responsibility is not hierarchy or access authorization. |
| Approval status | Separate from classification: proposed versus explicitly accepted; an accepted requirement does not authorize implementation or constitute approval of the complete baseline |

All requirement classifications have been reviewed in Blocks 1–9. The final baseline retains those classifications following independent review and approval. For External Dependency and Shared requirements, Initial indicates the required initial outcome or dependency availability, not a commitment that AIDevEnv implements all parts. The approved infrastructure requirements are retained with stable IDs and provenance until an infrastructure project authority and explicit transfer are established. Thereafter retain traceable dependency references rather than duplicating authoritative specifications. Internal requirements can rely on external services; responsibility identifies delivery accountability, not implementation technology.

Section 8 defines approved requirements-level acceptance scenarios, not additional unapproved constraints or executed tests. Section 9 points to the separate Open Issue Log.

### 4.1 Developer experience

| ID | Requirement | Type | Priority | Scope | Responsibility | Approval status |
| --- | --- | --- | --- | --- | --- | --- |
| DX-01 | The iPad and desktop clients must provide equivalent development capabilities against the same project and task context. Identical user interfaces are not required. | Requirement | Mandatory | Initial | Internal | Accepted (Block 2) |
| DX-02 | VS Code is the preferred and normally required IDE. A justified alternative may be considered. | Preference | Desired | Initial | Internal | Accepted (Block 2) |
| DX-03 | The existing code-server browser experience is the starting point for iPad use, not necessarily the only supported client. | Preference | Desired | Initial | Internal | Accepted (Block 2) |
| DX-04 | Agents must work with the actual project workspace rather than requiring repeated manual ZIP upload and copy-back. | Requirement | Mandatory | Initial | Internal | Accepted (Block 2) |
| DX-05 | Users must be able to inspect source files, diffs, test results, documentation and progress, and participate interactively when required. | Requirement | Mandatory | Initial | Internal | Accepted (Block 2) |
| DX-06 | Multiple projects and development tasks must be supported, including independent and authorized cross-project work. | Requirement | Mandatory | Initial | Internal | Accepted (Block 2) |
| DX-07 | Development environments should be capable of being provisioned dynamically when justified, but the initial preference is to reuse the existing DigitalOcean-based hosting model. | Requirement | Optional | Future Extension | Internal | Accepted (Block 2) |
| DX-08 | Normal development workflows must be instruction-driven and agent-executed without requiring routine manual source code modifications by the user. | Requirement | Mandatory | Initial | Internal | Accepted (Block 2) |
| DX-09 | Authorized manual intervention must remain possible in exceptional situations without bypassing change governance or traceability requirements. | Requirement | Mandatory | Initial | Internal | Accepted (Block 2) |
| DX-10 | Authorized agent tasks should be capable of continuing independently of an active user session or connected client device. | Requirement | Desired | Initial | Internal | Accepted (Block 2) |
| DX-11 | When a critical decision requires product owner approval, the system must present the decision context, viable alternatives, their evaluation and a justified recommendation. The affected activity must not proceed without the required approval. | Requirement | Mandatory | Initial | Internal | Accepted (Block 2) |
| DX-12 | The initial release must support onboarding existing projects, creating new projects and onboarding explicitly related projects without requiring unnecessary restructuring of existing applications. | Requirement | Mandatory | Initial | Internal | Accepted (Block 2) |
| DX-13 | The system should actively notify the user when a task requires attention, becomes blocked or completes, including when the user is not actively connected. | Requirement | Desired | Target | Internal | Accepted (Block 2) |
| DX-14 | The system should provide a consolidated cross-project overview of tasks, progress, assigned agents, outstanding approvals and blocked tasks. | Requirement | Desired | Target | Internal | Accepted (Block 2) |


**Agent-driven operating model.** The product owner's preferred working mode is instruction-driven development, with direct manual source-code intervention reserved for exceptional situations. Agents implement, test and document within approved scope; the product owner retains authority over critical decisions and established approval gates. The illustrative decision categories discussed in Block 2 are operational decisions (within scope), delegated decisions (within approved boundaries), and critical decisions (requiring explicit product owner approval). The requirements-level boundaries were confirmed in Blocks 3, 5, 6 and 7; detailed categorization, thresholds and enforcement remain open in Phase 2 (OI-012/015/024); working on a branch does not itself replace authorization or other security controls.

**Session independence and recovery.** DX-10 is Desired / Initial (question 15), not a release prerequisite. Prefer safely supported capabilities of the selected environment where economically and operationally justified; if disproportionate additional complexity is required, defer client-independent continuation. Persistence and controlled recovery from a valid task state remain mandatory (AI-08, TASK-03–04) even if a client disconnects and the execution is interrupted. If DX-10 is delivered, it must retain existing authorization, approval, resource-limit, traceability and cancellation safeguards. A comprehensive background job-management system (e.g. dedicated queue/scheduler, automatic restarts or retry mechanisms) is only a possible future extension, not an initial product requirement. Active notifications and a consolidated task overview are Desired / Target; no custom service or dashboard is implied.

**Onboarding and initial scope.** DX-12 requires new, existing and explicitly related projects to be supported initially, with no unnecessary restructuring. Explicit dependency and authorization rules continue to apply (CTX-05–06, CTX-09, SEC-02). DX-07 remains a possible future development-environment capability; its classification does not change the previously confirmed DigitalOcean provisioning and infrastructure recovery requirements (INF-01–04).

#### Representative evaluation use case — HVDigitalSafe and HVKeyGuard

The product owner intends an intensive review of these existing related applications, with particular focus on security, user interface and incomplete test coverage that currently limits confidence in further development. This remains an important future representative evaluation candidate (DEC-035, DEC-101, OI-018), but is not required to be the first pilot. The separate infrastructure project is an additional pilot using the current development environment; no specific pilot task, access or implementation is authorized. Illustrative task groups:

- Application and architecture analysis: functionality, underlying architecture and explicit cross-project dependencies.
- Security review: both applications and their interaction, within separately authorized access boundaries.
- Test coverage analysis and improvement: identify gaps; implement agreed improvements only within effective applicable task authority.
- User interface review: usability, behavior and potential improvements.
- Documentation consolidation: current Product Documentation and User Documentation.
- Controlled further development: subsequent improvements and refactoring based on reviewed evidence.

The order, selected pilot scenario and exact acceptance evidence will be determined in Phase 4. Treat analyses/reviews and resulting implementation changes as separately controlled tasks; do not infer implementation approval from a review request.

**RJ-008 / DEC-116:** The same authorized task must be usable across iPad and desktop, including current source/revisions, diffs, tests, approvals, documentation, progress and state; no manual archive exchange or transcript replay. DX-10 may be deferred with approval, so a task may pause and resume on the other device. Identical UI and continuous background processing are not mandatory.

### 4.2 Orchestration and AI agents

| ID | Requirement | Type | Priority | Scope | Responsibility | Approval status |
| --- | --- | --- | --- | --- | --- | --- |
| AI-01 | A central orchestrator coordinates tasks, assigns work to specialized agents, and consolidates their outcomes. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-02 | Agents can use different models from different providers where that creates value. OpenAI and Anthropic are candidates, not an exclusive provider list. | Requirement | Desired | Initial | Internal | Accepted (Block 3) |
| AI-03 | Each AI agent that requires a model configuration must have a configured default model that can be overridden by an authorized external party. Automatic model routing is not mandatory. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-04 | Specialized responsibilities that require independent AI reasoning and task execution must be separately addressable and governed. Logical roles do not necessarily require dedicated technical agent instances. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-05 | The agent's task input must be scoped to the relevant project, task, rules, authorized dependencies and previous handover artifacts. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-06 | The orchestrator's context should not grow unnecessarily by retaining complete agent conversations or duplicating the full project context. | Requirement | Desired | Initial | Internal | Accepted (Block 3) |
| AI-07 | Inter-agent information transfer is primarily based on persistent, inspectable files. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-08 | A task must be resumable without the original conversation or agent process. An agent/model replacement must not require discarding the task history. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-09 | The orchestrator must support coordinated changes across explicitly related repositories within one overall task. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-10 | Provider/model choices must support financial control and be replaceable without rewriting the product's core documentation or task semantics. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-11 | Logical roles, responsibilities and required capabilities must be defined independently of their technical implementation. Different implementation mechanisms may be used provided they satisfy the required capabilities and governance controls. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-12 | The product owner must be able to interact directly with specialized agent responsibilities when needed, while preserving the shared task context, traceability and approval controls. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-13 | Standard role definitions must be maintained centrally and support controlled project-specific extensions and adaptations according to inherited policies. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-14 | Agents must be able to request additional specialized support. The orchestrator remains responsible for coordinating delegation within the approved task scope. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-15 | The product owner and orchestrator must be able to override an agent's default model within explicitly approved provider, model, security and cost boundaries. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-16 | The system should support concurrent execution of independent tasks across different projects. | Requirement | Desired | Initial | Internal | Accepted (Block 3) |
| AI-17 | The system should support coordinated parallel execution of independent agent activities within a single task without compromising consistency or authorization. | Requirement | Desired | Initial | Internal | Accepted (Block 3) |
| AI-18 | Development tasks must undergo a proportionate, independently identifiable requirements review that critically evaluates requirements, assumptions, proposed solution directions, alternatives, risks and acceptance criteria before authorization to implement becomes effective. A prior explicit contingent grant may be recorded, but the applicable review must be successfully satisfied before execution. Findings must be traceable. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-19 | Relevant implementation changes must undergo an independent review responsibility distinct from the implementing responsibility. The same AI model may be used where review independence is adequately maintained. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |
| AI-20 | The orchestrator must adapt the selection of logical roles, required capabilities and workflow depth to the individual task, considering its type, complexity, risk and impact. Unnecessary activities must be avoided without bypassing mandatory policies, quality controls or approval requirements. | Requirement | Mandatory | Initial | Internal | Accepted (Block 3) |


#### Logical roles, capabilities and implementation mechanisms

A logical role defines an accountable responsibility; a capability specifies what it must be able to accomplish; an implementation mechanism provides that capability. In this document, agent roles are logical placeholders rather than prescriptions for dedicated processes, model instances, tools or products. Where independent AI reasoning and task execution are required, the responsibility must remain separately addressable, scoped and governed (AI-04). Skills, instructions, hooks, tools, scripts and agents or combinations of these are possible mechanisms; their ability to deliver the required behavior must be evaluated rather than assumed. Mechanisms that do not use AI do not require model configuration. The logical orchestration responsibility does not prescribe a custom orchestration component.

The following confirmed logical role catalogue is not a requirement to deploy ten separate technical agents, nor to involve every role in every task. Centrally maintained definitions can be extended or adapted within inherited policy.

| Logical Role | Responsibility |
| --- | --- |
| Orchestrator | Task coordination, delegation and consolidation |
| Requirements Engineer | Requirements elicitation and specification |
| Requirements Reviewer | Independent critical review of requirements and proposed solution directions |
| Software Architect | Architecture and solution design |
| Software Developer | Software implementation |
| Test Engineer | Test design, implementation and execution |
| Code Reviewer | Independent implementation review |
| Security Reviewer | Security assessment and validation |
| Documentation Specialist | Documentation creation and maintenance |
| DevOps Engineer | Infrastructure, automation and delivery |

#### Requirements challenge and independent review

Requirements engineering and requirements review are distinct logical responsibilities. Before authorization to implement becomes effective, the proportionate independent review checks completeness, correctness relative to objectives, consistency, assumptions, feasibility, realistic alternatives, scope, testability and risks. Review must make unsupported assumptions and remaining uncertainty visible, critically evaluate proposed directions, record evidence, findings and recommendations and support the product owner's decision. It cannot guarantee that all requirements are correct. The review depth depends on task complexity and risk (AI-18, AI-20). Relevant implementation changes require a review responsibility distinct from the implementing one; independent context and evaluation matter, not necessarily a different model or provider. Block 6 confirms risk-proportionate minimum controls, independently identifiable review of relevant changes, truthful evidence, project-specific quality objectives and traceable product-owner risk acceptance (SCM-09–17; DEC-067–075). Detailed gate criteria and contracts remain open in Phase 2 (OI-024).

#### Task coordination, models and proportionality

The orchestrator remains the primary interaction and delegation coordinator. Direct dialogue with specialized responsibilities is permitted when needed without bypassing shared context, approvals, traceability or scope. Agents may request other expertise; the orchestrator coordinates additional involvement under approved constraints; material changes require existing approval controls.

AI-02 is Desired / Initial: actual support for multiple providers is desirable where justified, not a first-release prerequisite. Default model configuration and authorized external override for applicable AI agents and replaceability/cost control remain mandatory (AI-03, AI-10, AI-15). The product owner or orchestrator may select approved models within applicable authorization, security and cost boundaries; automatic routing is not mandatory. AI-16 and AI-17 are both Desired / Initial, subject to feasible controlled execution. Necessary cross-repository coordination remains mandatory irrespective of parallel execution (AI-09).

**Adaptive Task Orchestration (AI-20).** Select the logical roles, capabilities and workflow depth individually for each task based on type, complexity, risk, security impact, affected components, cross-project dependencies and documentation impact. The orchestrator may involve additional expertise when new risks emerge, within approved scope; the existing delegation, approval and security requirements remain binding. A simple low-risk bug fix should require a proportionately shorter workflow than a complex new API function. A small security-sensitive bug fix may still require deeper analysis and review than a larger low-risk feature. Illustrative workflows are not prescribed; requirements-level lifecycle and quality controls are confirmed in Blocks 5–6; detailed contracts and enforcement remain open in Phase 2 (OI-012/020/024).

**RJ-007 / DEC-115:** Distinguish mandatory provider/model replaceability (AI-10) from desired initial multi-provider operation (AI-02). Separate provider/model-specific configuration from general role definitions and task/document semantics. An initially single-provider solution may demonstrate AI-10 through reviewed architecture evidence and practical model/agent handover; demonstrate practical independent provider selection only if AI-02 is delivered. Replacement preserves scoped context, current authorization and cost limits; no additional subscription mandated.

### 4.3 Hierarchical project knowledge and controlled dependencies

| ID | Requirement | Type | Priority | Scope | Responsibility | Approval status |
| --- | --- | --- | --- | --- | --- | --- |
| CTX-01 | AIDevEnv must support a flexible logical hierarchy of project contexts. Each non-root project context has exactly one parent context. Explicit project dependencies are managed independently of the hierarchy. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-02 | The hierarchy must support common platform standards, domain-level rules and application-specific context. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-03 | The technical representation of this hierarchy is deliberately open; separate repositories with metadata, submodules, a monorepo or another justified approach must be compared. | Constraint | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-04 | Rules distinguish mandatory non-overridable policies, overridable inherited defaults, and additive project-specific guidance. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-05 | Access to related source code and cross-project context is based on explicit dependencies; it must not be inferred merely from proximity in a repository tree. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-06 | A dependency may permit an authorized coordinated change in multiple repositories when needed. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-07 | Shared development conventions, security rules, quality standards, documentation templates and agent definitions should be maintained centrally and inherited where appropriate. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-08 | Project-specific facts and task-specific work must be kept separate from platform-wide standards, so that one local task does not pollute the shared context. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-09 | The relationship between inherited context, declared dependencies and actual access permissions must be defined and traceable. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-10 | Project dependencies must be declared by the dependent project. Parent contexts describe shared architecture and cross-project relationships without unnecessarily duplicating authoritative dependency definitions. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-11 | Dependency declarations, required access scopes and task-specific authorizations must be distinguishable. A dependency declaration alone must not grant access or execution permissions. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-12 | Transitive project dependencies must not automatically grant additional access permissions. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-13 | Inherited rules must be resolved according to their classification. The most specific permitted default applies; mandatory policies cannot be weakened. Unresolvable conflicts must be reported. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-14 | Each task must have a traceable applicable policy baseline. Relevant changes to policies must trigger appropriate reassessment and, where necessary, renewed authorization. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-15 | Each managed project must have an AI-optimized Project Profile describing its relevant components, capabilities, interfaces, dependencies and knowledge sources to support targeted analysis and context selection. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-16 | Project Profiles must be maintained as traceable knowledge artifacts with references to authoritative sources. Missing, uncertain or outdated information must be identifiable. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| CTX-17 | Context selection must use Project Profiles, inventories and applicable policies to identify task-relevant information without unnecessarily loading the complete project context or expanding access permissions. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |


#### Hierarchy and dependency ownership

Logical hierarchy, Git storage topology, dependency relationships and technical authorization are separate concerns. The hierarchy has flexible depth with one parent per non-root context. A dependent project owns its directional dependency declaration and purpose; the target owns its exposed functionality and interface knowledge. Parent contexts own shared architecture, domain policies and cross-project relationships. Cross-project views can be derived or referenced without manually duplicating declarations.

| Concern | Meaning |
| --- | --- |
| Dependency | Why a project needs another project's information or functionality |
| Required access scope | Types of access needed, e.g. documentation, source read, test access or coordinated changes |
| Task authorization | What the specific task is permitted to read, modify or execute; technical permissions and approvals must agree |

Neither hierarchy, adjacency, a dependency declaration nor transitive dependencies grants additional permissions. Further access must be explicitly authorized; runtime and production access remain separately governed.

#### Inherited rules and task policy baseline

Mandatory policies may not be weakened. The most specific permitted default applies; additive rules supplement other applicable rules. Report unresolvable conflicts and do not proceed through unresolved mandatory-policy conflicts. The applicable rule baseline belongs to the task, not the life of its model, agent or session. Relevant policy changes require reassessment and renewed authorization where needed. Exact resolution, versioning and enforcement mechanisms remain open.

#### AI-optimized Project Profiling

The Project Profile is AI-first, not primarily a developer or user presentation. It is a compact, structured, traceable map to relevant project responsibilities and knowledge. Typical content (not a final schema): identity, responsibilities, component/capability map, interfaces, dependencies, data flows, security boundaries, source/documentation/test references, known gaps, uncertainty and source revisions. Select task-relevant knowledge using the profile, inventory and applicable mandatory policies. Expand context when needed within authorization; do not duplicate authoritative product documentation or invent unverified knowledge.

The reference project uses [PROFILE.md](PROFILE.md). A possible future .profile/ directory with dedicated files is an architecture option, not a selected repository layout, serialization or schema. OI-025 tracks profile lifecycle/format and OI-013 associated artifact contracts.

**Block 9 clarification (DEC-102):** Keep general AIDevEnv instructions, standardized logical roles, workflow rules, templates and mandatory cross-project standards in shared policy context. Keep project requirements, profiles/inventories, decisions, technical knowledge, specific quality criteria and permitted role/rule extensions in the relevant project; keep task requirements, plans, progress and handovers scoped to the task. Mandatory rules cannot be weakened; permitted defaults and additions follow CTX-04, CTX-13. Project findings do not automatically become platform-wide rules: propose justified generalization as an AIDevEnv change, with product-owner approval and preserved provenance. Do not implicitly expand dependencies or permissions.

**RJ-009 / DEC-117:** Project-specific role/default adaptation affects only its authorized scope and descendants according to permitted inheritance, not sibling projects or shared definitions. No weakening of mandatory rules. Local findings become shared rules only through an expressly approved AIDevEnv change. Dependency declarations remain authoritative in the dependent project; parent summaries are derived, traceable views, not duplicate authoritative declarations or implicit access grants (CTX-10).

### 4.4 Documentation and decision management

| ID | Requirement | Type | Priority | Scope | Responsibility | Approval status |
| --- | --- | --- | --- | --- | --- | --- |
| DOC-01 | Every product must have current Product Documentation containing the authoritative functional and technical description of the system, understandable by human developers. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-02 | Every product must have separate, continuously maintained User Documentation, written for its intended users. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-03 | Documentation must be updated as the product changes; agent session history is not the system specification. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-04 | A continuing Decision Log follows a standard template. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-05 | Every decision has a timestamp, a status and, when applicable, references to related decisions. Decisions must remain traceable even when refined or superseded. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-06 | Decisions may be refined or reversed by a subsequent decision, but historical decisions must not be silently deleted or rewritten out of history. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-07 | A continuing Open Issue Log follows a standard template and tracks unresolved topics through their lifecycle. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-08 | Documentation, decisions, issues and task artifacts must be stored in version-controlled files with a clear ownership and update process. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-09 | Product Documentation describes the current approved system; Decision Log explains decisions and their historical evolution; task records describe an individual change and its progress. These are distinct information types. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-10 | Each managed project must have a README and Project Inventory that provide clear entry points to its relevant knowledge and artifacts. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-11 | Documentation must be treated as a first-class, version-controlled product asset subject to appropriate quality, review, approval and maintenance requirements. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-12 | AIDevEnv must provide mandatory minimum documentation standards and centrally maintained templates, with controlled project-specific adaptations and extensions. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-13 | Discrepancies between approved documentation and actual implementation must be documented, assessed and resolved through an explicit decision rather than automatically changing either artifact. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-14 | Existing projects with incomplete documentation must be eligible for onboarding. Documentation and knowledge gaps must be identified, prioritized and addressed as soon as practicable. In the absence of a more urgent task, profiling and documentation consolidation must be the first task. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |
| DOC-15 | Relevant documentation and Project Profile updates must be included in the deliverables and review of a task before the applicable integration authorization becomes effective. | Requirement | Mandatory | Initial | Internal | Accepted (Block 4) |


#### Documentation as a first-class asset

Documentation, profile, source and tests have distinct responsibilities; all are integral product assets. Review affected Product Documentation, User Documentation and Project Profile alongside the task before integration authorization becomes effective. Documentation-only and profiling tasks are valid. Incomplete legacy projects may be onboarded, but gaps are recorded and addressed promptly; adequate understanding of the affected system must precede a change. If no more urgent task exists, profiling and documentation consolidation form the first task. Distinguish approved intended state from observed implementation and explicitly resolve discrepancies; do not silently change either or invent missing facts.

#### Cross-project documentation standards

Confirmed minimum policies, inherited defaults and required artifacts:

| Classification | Standard |
| --- | --- |
| Mandatory policies | Clear responsibility and scope; version and approval status; stable IDs and traceable references; preservation of decision history; clear authoritative knowledge sources; consistency and review of affected artifacts; no secrets; controlled maintenance |
| Inherited defaults | English documentation language (approved exceptions permitted); Markdown for human-readable documentation; standardized document headers; centrally maintained document templates and naming conventions |
| Project-specific extensions | Additional types, content, structures and permitted adaptations to defaults; cannot override mandatory policies |

AI-optimized artifacts may use an appropriate different structure or format while fulfilling minimum standards. Final format and enforcement are deferred.

| Artifact | Required scope |
| --- | --- |
| README | Every managed project |
| Project Inventory | Every managed project |
| Project Profile | Every managed project |
| Product Documentation | Every product |
| User Documentation | Every product, appropriate to its audience including API consumers where applicable |
| Decision Log | Every managed project |
| Open Issue Log | Every managed project |
| Change Log | According to project requirements; maintained for AIDevEnv workshop checkpoints |
| Project-specific Documentation Rules | Where local additions or permitted adaptations are needed |
| Master Requirements | According to project type |

Minimum decision fields include stable ID, timestamp (day precision permitted for workshop records; preserve actual historical precision), status, context, decision and rationale, plus references where relevant (e.g. refines, supersedes, superseded by, related to). A separate short title is optional when the decision description is clear. New decisions require rationale; missing historical fields are explicitly marked without invention (DEC-122). Preserve original decision text and track subsequent status changes and effective dates without erasing past states. Open issues include stable ID, recorded date where available, title/context, status, owner when applicable, related tasks/decisions, intended phase, explicit current baseline-blocking status and resolution/action reference. Final schemas, status names and transitions remain open under OI-014. [DOCUMENTATION_RULES.md](DOCUMENTATION_RULES.md) records the confirmed standards and local reference conventions.

**RJ-016 / DEC-124:** If urgent work precedes full onboarding, establish sufficient task-specific understanding of the affected scope, dependencies, constraints, risks and applicable controls first. Stop and clarify if that minimum is missing. Only proceed with applicable authorized scoped quality overrides; no blanket waiver of security or approval boundaries. Persist and prioritize outstanding profiling, documentation and quality gaps for prompt follow-up (see AC-92).

### 4.5 Stateful tasks and agent handover

| ID | Requirement | Type | Priority | Scope | Responsibility | Approval status |
| --- | --- | --- | --- | --- | --- | --- |
| TASK-01 | Every development task has an explicit state determined by a defined status model, not inferred from chat history or the mere existence of a file. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-02 | Task transitions and approval points are controlled. The exact state machine is to be defined. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-03 | Task definitions, progress, handover artifacts, references and results are persisted in Git regularly so that work can be recovered following loss of the development server. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-04 | A task can resume from its persisted, valid state without replaying the entire conversation. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-05 | The orchestrator passes relevant handover files, references, inputs and expected outputs to the next agent. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-06 | In a coordinated multi-repository task, participating repositories, target branches, relevant revisions, dependencies and completion conditions must be identifiable. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-07 | Agent results, failures, unresolved issues, and required next actions must be inspectable and traceable. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-08 | Implementation results must lead to updates of Product Documentation, User Documentation where affected, Decision Log and Open Issue Log as appropriate. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-09 | State persistence and commits must not cause disclosure of credentials, secret material, production data or private model authentication tokens. | Constraint | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-10 | Tasks must have stable identities and support an overall task with coordinated subtasks or work packages. Independent follow-on tasks must remain separately identifiable. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-11 | All tasks must follow a common foundational status model while supporting task-specific workflows. Task, execution, approval and integration or delivery states must be distinguishable. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-12 | The PO may expressly authorize a scoped task, plan and work packages conditionally in one interaction, including routine refinement delegated within approved bounds, when appropriate to risk and prerequisites. Keep substantive requirements, acceptance criteria, final-prompt commitments, material architecture choices, plan and implementation authority separately traceable. Affected execution requires a successfully satisfied applicable independent requirements review and verified grant predicates. Material changes or uncovered choices require renewed applicable decisions; no confirmation for eligible routine continuation. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-13 | Relevant agent handovers must be persistent, structured and AI-optimized, providing task-specific context, authoritative references, results, evidence, uncertainties and required next actions without requiring complete conversation histories. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-14 | Task state and associated work results must be persisted consistently at relevant work steps, handovers, approvals and appropriate intervals during longer activities. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-15 | Task recovery must verify persisted state, relevant artifact revisions, current policies and applicable approvals, identify conflicts and obtain renewed authorization where necessary before resuming affected activities. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-16 | The initial release must support explicitly user-triggered task recovery. Automatic recovery or restart after an interruption is not required for the initial release. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-17 | Each task must have explicit, task-specific completion criteria based on its purpose, scope, expected deliverables and applicable approval requirements. Successful completion must be distinguishable from premature termination. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |
| TASK-18 | The product owner must be able to terminate a task before all completion criteria are fulfilled. The termination rationale must be requested and recorded alongside the remaining requirements, available results, unresolved issues and affected work. Termination must not imply successful completion, approval of incomplete results or cancellation of existing requirements. | Requirement | Mandatory | Initial | Internal | Accepted (Block 5) |

Confirmed Block 5 clarifications (DEC-058–066):

- Task identity, overall task/work packages and coordinated subtasks are logical concepts, not a recursively nested workflow engine or a physical repository structure. The task context describes the work and its progress; the project context describes the product and applicable rules. Retrieve current authoritative sources through scoped references.
- Common status dimensions distinguish task lifecycle, current execution, relevant approvals and integration/delivery. Example task conditions include Completed, Terminated, Interrupted and Blocked; names and transition enums are illustrative, not approved schemas.
- TASK-12 permits a scoped contingent grant across task types; it does not waive independently required review, mandatory quality/security guards or distinct publication, integration and production authority. Bind the reviewed effective requirements, scoped plan, actual prerequisites and work packages before executing. In-scope corrections and routine refinement need no repeat approval; stop on uncovered scope/trade-offs.
- AI-optimized handover emphasizes high information density, structured information, stable references and revisions, provenance, uncertainty, actionable next steps and selective retrieval. Relevant inputs, expected outputs, results and evidence remain inspectable; the orchestrator can prepare human-readable decision summaries without maintaining duplicate handover documents. Format, location and schema remain open (OI-013).
- Persist relevant progress and work results consistently in Git under TASK-03, TASK-09 and TASK-14. Block 8 (DEC-087) confirms that no fixed time-based checkpoint interval or guaranteed maximum loss of work is required; use proportionate checkpoints at relevant steps and during longer activities. Avoid a checkpoint after every minor agent operation and avoid end-only persistence. User-triggered resume is sufficient initially; client-independent continuation remains Desired / Initial (DX-10), parallel execution Desired / Initial (AI-16–17), notifications and cross-project overview Desired / Target (DX-13–14). No comprehensive background job manager or automatic restart is mandatory.
- Completion criteria apply to analysis, review, requirements, documentation, implementation and other tasks; a task need not include integration or deployment unless required by its agreed scope. TASK-17 establishes the initial minimum; SCOPE-07 retains its existing Mandatory / Target classification.
- On manual termination, request and record the product owner's rationale, identity and timestamp, existing outputs, remaining requirements and completion criteria, open risks and follow-up actions, and effects on subtasks and existing changes. Preserve traceability and existing results; do not automatically integrate incomplete work, delete results or cancel requirements. Changes to approved requirements or scope require a separate explicit decision. An interrupted or blocked task is distinct from a terminated or successfully completed task.

Exact status and transition schemas, handover and checkpoint contracts, recovery and idempotency rules, workspace isolation and partially integrated multi-repository tasks remain open for the assigned phases (OI-006, OI-012–013, OI-020, OI-023–024).

**RJ-004 / DEC-112:** After termination or revocation, no pending affected action may begin; stop active affected work at a safe point, retain traceable effects, and do not assume automatic rollback. An obsolete checkpoint cannot resurrect terminated work or revoked authority. Continuation of affected interrupted work requires valid renewed authorization where applicable; a new authorized task is needed for further work after termination. Design enforcement in OI-012/024.

### 4.6 Source control, change governance and delivery

| ID | Requirement | Type | Priority | Scope | Responsibility | Approval status |
| --- | --- | --- | --- | --- | --- | --- |
| SCM-01 | GitHub is the current source control platform. | Constraint | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-02 | Normal development takes place on separate branches, not directly on the main branch. | Constraint | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-03 | Pull requests are optional in the current one-person operation. | Constraint | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-04 | Integration of a completed development branch into main requires effective applicable explicit product owner authorization, even without a pull request. A bounded, revocable standing grant may cover eligible changes if project policy allows; verify each exact final candidate and effect under SCM-13. | Constraint | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-05 | A cross-project task may coordinate changes in more than one repository, but the approved integration boundaries and order must be explicit. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-06 | Testing, code review and implementation work should be automated where feasible within effective applicable authorization and mandatory controls; do not require routine user confirmation when grant predicates and scope are satisfied. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-07 | Staging deployment policy is configurable; production deployment requires explicit manual approval. | Constraint | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-08 | The platform must make changes reviewable and distinguish proposed, implemented, verified, approved and integrated results. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-09 | Each task must undergo applicable mandatory minimum quality controls and additional risk-based quality gates according to its purpose, complexity and impact. Required controls, their applicability, execution and results must be traceable. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-10 | Projects must support project-specific test and coverage objectives. Applicable tasks must assess relevant test gaps, validate changed and affected functionality, and identify quality regressions. Existing quality gaps must not automatically prevent authorized development. A universal coverage threshold is not required. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-11 | Unfulfilled quality criteria must be identified, assessed and reported. Affected activities must not proceed until the deficiency is resolved or the product owner has explicitly accepted the associated risk through a valid quality override. Quality overrides must not bypass independent authorization boundaries or misrepresent verification results. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-12 | Relevant changes to functionality, interfaces, data, security, tests, configuration or infrastructure must undergo an independently identifiable implementation review. Purely editorial changes may follow a simplified review process. Review depth must remain proportionate to risk and complexity. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-13 | Main integration may be executed automatically only within effective explicit product owner task and effect authority, including an eligible standing grant where permitted. Bind the exact final eligible change set (independently reviewed target or eligible fully classified and verified non-material delta) and revisions to each publication and integration effect; separate logical grants and guard checks may share one explicit authorization. Preserve public content, metadata/history, target, security and technical permission boundaries; stricter project policy may require exact per-release approval. Material change, revocation, uncertain effects or uncovered scope requires stopping affected work and renewed applicable review or authority. See Logical Architecture §§5.4–5.6 and 6.5. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-14 | Coordinated multi-repository integration must track the actual integration state of each participating repository. On partial failure, further affected integration must stop, the actual state must be documented, and recovery alternatives and recommendations must be presented for authorization unless the recovery action is already explicitly authorized. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-15 | Relevant controlled changes and integration require risk-proportionate evidence of scope, exact candidate/revisions, applicable quality evidence, documentation updates, unresolved risks, approved deviations and expected/actual effects. Provide a human-oriented decision package with justified recommendation when a PO decision or authorization is required; otherwise retain traceable evidence by reference without a routine approval interaction. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-16 | When onboarding existing projects, the system must establish a quality baseline where feasible, identify undefined or unmet quality objectives, document existing quality gaps and propose improvement measures. Full remediation of existing quality gaps must not be a prerequisite for authorized development. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-17 | Quality overrides must be explicitly authorized and traceable, including the affected criteria, actual verification status, risk assessment, recommendation, decision rationale, applicable scope and required follow-up actions. Overrides are task-specific by default; explicitly approved project-wide overrides must be reviewable and revocable. Material changes to the underlying risk must trigger reassessment. | Requirement | Mandatory | Initial | Internal | Accepted (Block 6) |
| SCM-18 | AIDevEnv may support AI-assisted orchestration of explicitly authorized production deployments from outside the production trust boundary, using approved deterministic execution mechanisms without granting AI agents production access. | Requirement | Optional | Future Extension | Internal | Accepted (Block 7) |

Confirmed Block 6 clarifications (DEC-067–075):

- SCM-01 records the current confirmed GitHub source-control constraint; this does not prescribe a specific orchestration technology. SCM-03 is a mandatory constraint that pull requests must remain optional in the current single-user operation, not that a pull request is mandatory. SCM-06 requires automation where feasible, not automation of every conceivable manual check.
- Distinguish Quality Policy (applicable common and project-specific objectives), Quality Gates (task-dependent controls), and Quality Evidence (actual verification and review results). Determine applicable minimum and additional controls by purpose, complexity, impact and risk. Requirements review remains mandatory (AI-18); independent review of relevant changes remains mandatory (AI-19, SCM-12); applicable documentation and profile updates remain in the review (DOC-11, DOC-15). Passed, Failed, Not Executed, Not Applicable and Approved Exception are illustrative distinctions, not a chosen schema. Never represent an absent or failed verification as successful.
- Establish an observed Quality Baseline during onboarding where feasible; distinguish undefined, unverified and unmet Quality Objectives and record Quality Gaps and prioritized improvement proposals. Legacy gaps and missing project-wide objectives must not automatically prevent authorized new or changed requirements from being implemented. Assess relevant changed/affected functionality, regressions, security-critical scenarios and integration evidence as applicable. A universal numeric coverage threshold and complete remediation before further work are not required.
- The product owner may explicitly accept the risk associated with any project- or task-related quality criterion, including an unmet test objective or product security finding. Keep actual outcomes and missing evidence visible; assessment, traceability and applicable independent review responsibilities remain in force. Request and record the criterion, actual verification status, risk, recommendation, decision rationale, scope and required follow-up. Default scope is the task; explicitly authorized project-wide overrides remain reviewable and revocable, and material risk changes trigger reassessment. A valid scoped override permits affected work to continue within its existing authority; it is not an approval of integration, production operation, additional access or alteration of independent security/authorization boundaries. Manual termination does not imply successful completion or an override (TASK-18).
- Distinguish the PO's explicit authorization, actual technical permission, gate applicability/results and actual effects. Where permitted, an explicit bounded revocable publication/integration grant can cover eligible changes. At each boundary bind the exact final eligible candidate and relevant refs, verify task/effect authority, last effective controls and stricter applicable policies, disclosure/metadata/history, downstream effects and actual technical permission. A candidate cannot relax the rules for its own delivery. A branch-only grant cannot advance main; revocation between effects stops pending effects, without implied rollback. Branch-based work, optional pull requests, configurable staging and separate manual production authorization remain.
- Resolve in-scope findings; immutable independent report binds to reviewed A. Only for Minor/Observation and cumulatively non-material localized corrections may the responsible role map and verify the entire A-to-B delta and bind B without another independent cycle. Unmapped changes require applicable independent review and any missing scope authority; after material/mixed review reassess further delta from the latest independently reviewed target. Material, Blocker/Major, uncertain or independently reviewable corrections and reviewer-required material follow-up require applicable independent re-review (targeted if bounded; full if uncertain). Never call B independently reviewed if only A was reviewed. Missing mandatory independent review cannot be waived by a quality override. See Logical Architecture §6.5.
- For a partially failed coordinated multi-repository integration, stop further affected integration, record actual per-repository results, assess alternatives and provide a reasoned recommendation. Only previously explicitly authorized recovery measures may proceed without a new decision; no blanket automatic rollback or transaction across repositories is required.
- The human-oriented approval package supports decision-making and references authoritative task and quality evidence, including incomplete/failed/unexecuted controls and accepted deviations. Unlike AI-optimized handover artifacts, this view is optimized for the product owner; it need not duplicate underlying evidence.

Concrete gate schemas, quality metrics, templates, workflow enforcement, security mechanisms and recovery/integration mechanics remain open in their assigned phases (OI-012, OI-014–015, OI-020, OI-024).

Confirmed approval model:

| Phase | Control |
| --- | --- |
| Requirements and final prompt | Explicit substantive PO decisions or delegated bounds; faithful consolidation is routine |
| Architecture and implementation plan | Explicit substantive PO decisions and scoped task/plan grant; routine detail delegated within bounds, effective only after applicable prerequisites |
| Implementation | Automated within the approved scope |
| Testing | Automated |
| Code review | Automated, with findings available to product owner |
| Pull request creation | Optional; may be automated if used |
| Public disclosure / branch publication | Separate applicable explicit effect authority, exact eligible candidate and disclosure guard; optional bounded standing grant |
| Main branch integration | Separate applicable explicit effect authority, exact eligible candidate and verified prerequisites; automated within scope, optional bounded standing grant |
| Staging deployment | Configurable |
| Production deployment | Separate explicit manual authorization and human-initiated deterministic process initially; optional future external orchestration only (SCM-18, SEC-09) |

Approval in the orchestration layer is conceptually distinct from actual Git and runtime permissions. Both must be addressed in the architecture. Block 7 confirms that the existing human-initiated production checkout of an approved release and deterministic scripts (including applicable database migrations) is sufficient initially; GitHub capabilities are a possible future deterministic delivery option, not a selected mechanism. No AI agent may access production, including during an optional future AI-assisted deployment orchestrated outside production (SCM-18, SEC-09, DEC-077–078).

**RJ-005 / DEC-113:** Verify contrasting configurable staging policies, including denial where authorization is absent. Integration approval does not imply sensitive operations, staging actions outside the selected policy or production authorization. Authorized deterministic production-path rehearsal uses synthetic/non-production inputs only. Dependency-aware security reviews do not imply broader access.

### 4.7 Infrastructure, environments and recovery

| ID | Requirement | Type | Priority | Scope | Responsibility | Approval status |
| --- | --- | --- | --- | --- | --- | --- |
| INF-01 | The entire server setup must be script-based and repeatable, starting with creation of a new DigitalOcean droplet. | Requirement | Mandatory | Initial | External Dependency | Accepted (Block 8) |
| INF-02 | The target is a reproducible complete installation rather than rebuilding only an individual application or IDE. | Requirement | Mandatory | Initial | External Dependency | Accepted (Block 8) |
| INF-03 | The setup scope includes hosting/provisioning, DNS, firewall, authorized access, OS configuration, identities and permissions, Ruby/RVM, PostgreSQL, Apache/TLS, code-server/extensions, applicable AI configuration, and approved project deployment or checkout. Exact service inventory must be verified. | Requirement | Mandatory | Initial | External Dependency | Accepted (Block 8) |
| INF-04 | The target restoration time for the complete infrastructure, including services, development environments, project files and persisted task information, is one to two hours, excluding restoration of production application data. Measure the time on a fresh droplet and document external prerequisites. | Requirement | Mandatory | Initial | Shared | Accepted (Block 8) |
| INF-05 | Development, staging and production must be strictly separated, including their identities and authorized execution paths. Production must remain agent-free (SEC-09). | Constraint | Mandatory | Initial | Shared | Accepted (Block 8) |
| INF-06 | Existing operation uses separate Linux users. The target must preserve or improve separation; the final choice of process, container, network or host isolation is open. | Requirement | Mandatory | Initial | Shared | Accepted (Block 8) |
| INF-07 | The old droplet remains unchanged by the new provisioning process and available until the new environment is finished and verified to be repeatable and migration readiness is established. Manual retirement requires separate product-owner approval. | Constraint | Mandatory | Initial | External Dependency | Accepted (Block 8) |
| INF-08 | A reconstruction run must be possible on a new droplet after complete loss of the old infrastructure, assuming valid external credentials, required repositories and agreed recovery inputs remain accessible. | Requirement | Mandatory | Initial | Shared | Accepted (Block 8) |
| INF-09 | Each application must have documented, verifiable production data backup and recovery procedures. Manually initiated deterministic processes are sufficient initially; automated production data recovery is not required. Application-specific recovery needs and data migration validation must be clarified before live cutover or deletion. | Requirement | Mandatory | Initial | External Dependency | Accepted (Block 8) |
| INF-10 | Infrastructure provisioning scripts and configurations must be versioned; external prerequisites and unavoidable manual steps must be documented. Secrets must not be stored in repositories. | Requirement | Mandatory | Initial | External Dependency | Accepted (Block 8) |
| INF-11 | Infrastructure provisioning must support verifiable results and safe re-execution after interruptions. Destructive or irreversible actions must be explicitly controlled. Dry-run capabilities must be supported where appropriate. | Requirement | Mandatory | Initial | External Dependency | Accepted (Block 8) |
| INF-12 | A shared hosting environment is preferred where all security, isolation, capacity and operational requirements can be satisfied. Separate hosting remains an alternative. | Preference | Desired | Initial | External Dependency | Accepted (Block 8) |
| INF-13 | Infrastructure must provide adequate resources for representative workloads and applicable parallel activities, prevent uncontrolled interference with production services and support future capacity expansion within the financial constraints. Assess capacity against realistic scenarios. | Requirement | Mandatory | Initial | External Dependency | Accepted (Block 8) |
| INF-14 | Infrastructure migration must follow a documented, verifiable and explicitly approved process, allowing incremental migration of individual applications and manual retirement of the previous infrastructure. Verify functionality and data integrity. A dedicated rollback mechanism is not required. | Requirement | Mandatory | Initial | External Dependency | Accepted (Block 8) |

**Block 9 responsibility boundary (DEC-099–102):** The INF requirements above are retained as approved environment requirements with external/shared delivery responsibility. The separate infrastructure project owns provisioning, migration and hosting; application projects own application-specific recovery procedures in coordination with infrastructure. AIDevEnv consumes verified infrastructure, contributes persistable/recoverable task and project state to INF-04/08, and enforces its own side of isolation and authorization (INF-05/06, SEC-01–15). It supplies representative workload and capacity needs (INF-13), not host sizing or provisioning implementation. Initial in this section refers to the required outcome in the supporting project/environment at the applicable migration milestone; it does not mandate new-droplet completion before AIDevEnv can start on the existing verified development environment. Formal transfer to separate project documentation requires explicit approval; no separate project artifacts exist yet. See OI-026.

Confirmed Block 8 clarifications (DEC-085–092), interpreted with the Block 9 responsibility boundary:

- INF-01–04 and INF-08 cover a reproducible complete infrastructure, including documented prerequisites (available external credentials, repositories and agreed recovery inputs). The one-to-two-hour target excludes production application data recovery. It is a rebuild target, not a production availability or downtime guarantee.
- INF-09 requires documented and verifiable application-specific recovery procedures; no custom backup platform or automated production recovery is required initially. Application-specific recovery needs and backup/migration verification are determined before live cutover. Production operations remain deterministic under appropriate authorization; no production data or secrets may be transferred to AI systems (SEC-09, SEC-12).
- TASK-03–04, TASK-14–16 remain mandatory; no fixed checkpoint interval or guaranteed maximum loss of progress is required. Persist relevant approvals, handovers and coherent work results at appropriate points. User-triggered recovery is sufficient initially; no automatic failover or high-availability capability is mandatory.
- INF-10–11 require versioned provisioning inputs, documented external prerequisites, verifiable steps, safe re-execution and appropriate control of destructive actions. Exact tools and mechanisms remain open (OI-008).
- INF-12 is a preference, not a mandatory single-host topology. Verify actual isolation; existing Linux-user separation alone is not sufficient evidence. INF-13 requires realistic workload assessment with no uncontrolled impact on production, room for capacity expansion and budget awareness. Exact hardware sizing and performance targets remain open.
- INF-07 and INF-14 require a new droplet, preservation of the old infrastructure during new provisioning, controlled migration with verification and separate explicit authorization for productive cutover and manual old-host retirement. No dedicated rollback mechanism, automated reverse migration or rollback window is mandated. Account for possible data divergence after productive changes on the new droplet in the migration plan. Temporary overlap expense is governed by the migration ceiling under COST-11 as refined by DEC-110; migration/cutover/retirement authorization remains separate.
- SCOPE-03 and SCOPE-04 retain their existing classifications: application-specific monitoring remains application-owned; common standards and cross-application evaluation are Desired / Target. Initial centralized monitoring/observability is not mandatory.

No destructive operation on the existing droplet is authorized at this stage. Initial AIDevEnv setup on the existing development environment requires verified isolation and separate implementation authorization. A fresh-host rebuild test and a live production migration are distinct infrastructure-project activities. No architecture topology, tooling or production access is approved.

**RJ-001/006/010 / DEC-109/114/118:** Stage validation per §8.1. A recovery rehearsal must assume the original host is unavailable without actually disabling production. Verify task state, handovers, approvals and source revisions from agreed inputs, detect stale/conflicting or already-integrated changes before reattempt, and obtain renewed approval where required. Measure full infrastructure reconstruction separately against INF-04. Assess versioned configurations, external prerequisites and secret exclusion (INF-10); compare representative workload/capacity expansion and costs (INF-13). Design and detailed test allocation: OI-008–012/026.

### 4.8 Security and operational boundaries

| ID | Requirement | Type | Priority | Scope | Responsibility | Approval status |
| --- | --- | --- | --- | --- | --- | --- |
| SEC-01 | Development, staging and production agent access is strictly separated. | Constraint | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-02 | Cross-project dependencies are explicit and reviewable; dependency declaration alone must not silently grant privileged access. | Constraint | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-03 | The architecture must prevent development activities from becoming an unintended production execution path. | Constraint | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-04 | Sensitive operations require the appropriate environment-specific authorization and approvals. | Constraint | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-05 | Agent handovers, logs and Git artifacts must be designed for safe persistence, including prevention of unnecessary secret exposure. | Constraint | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-06 | Security-sensitive projects such as HVDigitalSafe and HVKeyGuard need controlled review and dependency-aware handling. Full system shell access or production access is not implicitly granted to coding agents. | Constraint | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-07 | Credentials and external provider access must remain recoverable by authorized means without embedding private keys, API tokens or passwords in project files. | Requirement | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-08 | Agent access and execution must be restricted according to the authorized role, task, project, environment and permitted operations. Effective authorization boundaries must not rely solely on prompt instructions. | Requirement | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-09 | AI agents must not access or execute activities within the production environment. Production deployment and other automated production operations must use approved deterministic processes and scripts. | Constraint | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-10 | Authorized agents must be able to use required credentials through controlled mechanisms without unnecessary exposure of secret values. Credentials must support controlled renewal, revocation and recovery. | Requirement | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-11 | AI model and provider selection must respect applicable project policies, task authorization and permitted data-processing boundaries. The current open-source operating model does not require additional confidentiality restrictions for ordinary source code or non-sensitive test data. | Requirement | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-12 | Production data and all secrets must not be transferred to AI models or external AI providers, regardless of environment, except for the narrow authentication-only mechanism stated below (never AI model input). No secret values may enter prompts, handovers, logs or persistent development artifacts. Under SEC-10 only an authorized, purpose-bound provider-owned authentication credential may be conveyed through the controlled authentication mechanism to its intended provider authentication endpoint; this is not permission to disclose secrets to model context or other endpoints. | Constraint | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-13 | Routine operations within the approved task scope may execute autonomously. Sensitive, destructive, privilege-expanding or otherwise unauthorized operations must require appropriate explicit authorization before execution. | Requirement | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-14 | AIDevEnv must distinguish authoritative instructions from untrusted contextual information. Contextual content, tool results or agent-generated instructions must not grant additional permissions or override applicable security policies. | Constraint | Mandatory | Initial | Internal | Accepted (Block 7) |
| SEC-15 | Detected or suspected security and authorization violations must trigger controlled interruption of affected activities, safe documentation, appropriate notification, assessment of alternatives and a justified recommendation. Unapproved remediation must not be executed autonomously. | Requirement | Mandatory | Initial | Internal | Accepted (Block 7) |

Confirmed Block 7 clarifications (DEC-076–084):

- Authorize by role, task, project, environment and permitted operation. Explicit dependencies, contextual statements and quality overrides do not themselves grant access. Normal authorized development work may be autonomous; sensitive, destructive, privilege-expanding or otherwise unauthorized operations require explicit applicable approval. Technical enforcement must support these boundaries independently of prompt instructions.
- Development and explicitly authorized staging activities may use agents; staging access is controlled and deployment remains configurable. Production is an agent-free trust boundary, including access from development tasks. All automated production activity is deterministic under approved processes and scripts. The existing manual production-ready checkout and script execution process is sufficient initially; future external AI orchestration is Optional / Future Extension (SCM-18). It may not grant agents production access, and separate production authorization remains mandatory. SCOPE-01 retains controlled release preparation and delivery; SCOPE-02 retains target AI-assisted administration only within these boundaries; INF-05–06 are subject to the agent-free production constraint confirmed in Blocks 7–8. No hosting topology is selected.
- Credential use and permission to see secret values are distinct. Authorized functions should use controlled credentials without unnecessary secret exposure; renewal, revocation and authorized recovery remain required. No production data or secrets may be transmitted to any AI model/provider, regardless of environment, with only the controlled provider authentication endpoint exception stated below; no secret values may enter prompts, handovers, logs or persistent development artifacts. DEC-123 clarifies the narrow SEC-10 provider authentication mechanism permitted by SEC-12: a purpose-bound provider-owned credential only to its intended authentication endpoint through controlled use, not model input or a general exception. The open-source operating model permits ordinary source code and regular non-sensitive test data without additional confidentiality restrictions, subject to actual task access and applicable provider policy. Test data containing real production data or secrets remain protected. Authorized deterministic handling of production data (such as data recovery) is not AI data processing; details remain open for the infrastructure/application projects and Phase 2 interface (OI-010/026). No assumption is made about actual published repository status.
- Distinguish authoritative instructions, policies and approved scope from untrusted data, code comments, external content, tool outputs or agent-generated text. Such content cannot grant authority or defeat security controls. Handle attempts to override the trust boundary under SEC-14–15.
- No additional dedicated security audit, comprehensive logging of file accesses/commands, permanent security agents or separate incident management system is an initial requirement. Existing task, approval, source-control and security-incident traceability remains in force (TASK-07, SCM-08, SEC-15). On detection or suspicion of a violation, stop affected work, safely document findings without exposing protected information, notify the appropriate orchestrator/product owner, assess alternatives and recommend action. Only already authorized protective measures may be performed autonomously.
- Security validation uses controlled non-production environments and synthetic data/test markers rather than real production data or secrets. No live production access is authorized by validation scenarios.

Detailed threat modeling, credential mechanisms, network and environment isolation, independent policy enforcement, provider rules and access matrix remain future design tasks (OI-004, OI-007–008, OI-013, OI-015, OI-021). The current separate Linux-user convention is a starting condition, not a proven isolation architecture.

### 4.9 Cost management

| ID | Requirement | Type | Priority | Scope | Responsibility | Approval status |
| --- | --- | --- | --- | --- | --- | --- |
| COST-01 | Total normal recurring cost across AIDevEnv and its supporting environment must not exceed CHF 150/month unless separately approved. During an explicitly approved migration, the common total monthly cost ceiling is CHF 250 including regular costs and migration overlap, with automatic return to CHF 150 after migration (COST-11); justified paid software exceptions remain separately approved under COST-10. | Constraint | Mandatory | Initial | Shared | Accepted (Block 9) |
| COST-02 | Fixed subscriptions and usage-billed services may be combined where appropriate; use of both is not required. | Requirement | Mandatory | Initial | Internal | Accepted (Block 9) |
| COST-03 | API costs must be measurable and governed by defined limits and warning/stop behavior; mechanism, enforceability and thresholds must be assessed. | Requirement | Mandatory | Initial | Internal | Accepted (Block 9) |
| COST-04 | Model/provider choices must consider task quality, complexity, risk and cost; additional providers must offer genuine value. | Requirement | Mandatory | Initial | Internal | Accepted (Block 9) |
| COST-05 | Account for irregular usage with intensive periods, without assuming a fixed daily throughput or unlimited token access. | Requirement | Mandatory | Initial | Internal | Accepted (Block 9) |
| COST-06 | Technology alternatives must include infrastructure, subscription and model-usage costs as well as operational effort and relevant limitations. | Requirement | Mandatory | Initial | Shared | Accepted (Block 9) |
| COST-07 | Monthly costs must be identifiable per provider; distinguish reported costs from estimates and metered consumption where necessary. | Requirement | Mandatory | Initial | Internal | Accepted (Block 9) |
| COST-08 | Project- and task-specific cost attribution should be supported where reliable provider/usage data permit it. | Requirement | Desired | Future Extension | Internal | Accepted (Block 9) |
| COST-09 | Support configurable budget warnings and controlled stopping of further cost-incurring AI activities at the available budget limit. Assess provider reporting latency, enforceability and uncertainties; do not silently switch to lower-quality models or exceed the approved budget. | Requirement | Mandatory | Initial | Internal | Accepted (Block 9) |
| COST-10 | Use open-source development software by default; justified paid software exceptions require explicit product-owner approval and separate budget. Commercial AI and hosting services remain permitted under the normal recurring budget. | Constraint | Mandatory | Initial | Internal | Accepted (Block 9) |
| COST-11 | During an explicitly approved migration, total monthly expenditure across the common environment including recurring costs and temporary overlap must not exceed CHF 250 without separate explicit Product Owner expenditure approval. No separate expenditure approval is needed within that ceiling; return to CHF 150 after migration. Migration, cutover and retirement still require their own applicable approvals. | Constraint | Mandatory | Initial | Shared | Accepted (Block 9) |
| COST-12 | Select models, scope and workflows proportionately to task quality, complexity, risk and cost; avoid unnecessary context, redundant analysis and calls; reuse relevant project documentation, profiles and handovers; flag expected expensive tasks where meaningful estimates are possible. | Requirement | Mandatory | Initial | Internal | Accepted (Block 9) |

Confirmed Block 9 clarifications (DEC-093–098):

- One common normal recurring budget across the environment; CHF = EUR = USD for simplified planning, no separate tax/conversion-fee accounting. Justified paid software purchases are separately funded. Temporary migration expenditure is included in the CHF 250 total ceiling during an authorized migration; see DEC-110.
- Monthly provider-level visibility is sufficient initially. Project/task attribution is Desired / Future Extension; detailed cost accounting per agent or request and a custom billing system are not mandatory.
- Budget warnings and controlled stops must use available provider mechanisms and distinguish actual/reported costs from estimates, latency and uncertainty. Before further cost-incurring AI activity, check reported and estimated costs plus pending commitments against the applicable ceiling; highlight lag and uncertainty, warn and stop affected spending if a forecast breach or unresolved uncertainty prevents safe continuation; reconcile reported actuals. Exact thresholds, reserves and technical enforcement remain open (OI-005; DEC-111). Any quality/cost trade-off or change to agreed limits requires appropriate authorization; no automatic downgrade that undermines task quality.
- Cost-aware role selection, scoped context and reuse of existing knowledge should remain proportionate; no complex automated optimization engine is required initially.

### 4.10 Product scope and operating model

| ID | Requirement | Type | Priority | Scope | Responsibility | Approval status |
| --- | --- | --- | --- | --- | --- | --- |
| SCOPE-01 | AIDevEnv must support the software development lifecycle, including controlled delivery and deployment, using a separately provided reproducible development and operational environment. | Requirement | Mandatory | Initial | Internal | Accepted (Block 1) |
| SCOPE-02 | AIDevEnv must support authorized AI-assisted server administration as part of its long-term target scope. | Requirement | Mandatory | Target | Internal | Accepted (Block 1) |
| SCOPE-03 | Application-specific operational monitoring and diagnostics remain the responsibility of the respective applications. | Constraint | Mandatory | Initial | Internal | Accepted (Block 1) |
| SCOPE-04 | Operational information from individual applications should follow common standards and support cross-application evaluation. | Requirement | Desired | Target | Internal | Accepted (Block 1) |
| SCOPE-05 | The initial operating model must support a single human user. Future multi-user support may be considered without introducing unnecessary complexity into the initial implementation. | Requirement | Mandatory | Initial | Internal | Accepted (Block 1) |
| SCOPE-06 | AIDevEnv must support different types of software development and operational tasks, including tasks that do not require source code changes. | Requirement | Mandatory | Initial | Internal | Accepted (Block 1) |
| SCOPE-07 | Task types must support reusable task-type-specific workflow definitions specifying appropriate steps, deliverables, acceptance criteria and approval points according to purpose and risk. | Requirement | Mandatory | Target | Internal | Accepted (Block 1) |

**Future extension — multi-user support:** Single-user operation is the initial scope; future multi-user support has low priority (Optional / Future Extension). No user management, tenant isolation or multi-user operation is required specifically for the initial release. Do not introduce complexity solely to enable this extension.

**Task types:** The product owner confirmed that the platform should support multiple kinds of tasks, including non-code-changing tasks. The following grouping is illustrative, not a fixed enumeration, workflow model or complete initial release commitment.

| Category | Example task types |
| --- | --- |
| Software Development | New application; feature development; bug fix; refactoring |
| Analysis & Assessment | Application analysis; architecture review; security review; technology assessment |
| Quality & Knowledge Management | Test coverage improvement; documentation; quality assessment |
| Infrastructure & Operations | Infrastructure changes; troubleshooting; maintenance; server administration |

Blocks 5–6 confirmed foundational task and quality governance; detailed workflows and state transitions remain for Phase 2. Initial scope was consolidated in Block 9 and refined/approved in Block 10. DEC-119 distinguishes mandatory initial adaptive task selection, common status dimensions and task-specific criteria (AI-20, TASK-11/17) from Mandatory / Target reusable workflow definitions for types such as security review, API enhancement and infrastructure provisioning (SCOPE-07). No custom workflow engine is required. General AI-assisted server administration remains outside the initial scope and subject to the agent-free production boundary (SEC-09; DEC-077–078); required deterministic infrastructure provisioning is distinct. Product-specific diagnostic functions remain the responsibility of the applications. Block 8 confirms common operational information standards and cross-application evaluation as Desired / Target (SCOPE-04, DEC-092); an initial centralized monitoring platform is not mandatory. Detailed information selection and mechanisms remain open (OI-019). Illustrative categories include application/service health, deployment status, application version, error reporting and resource utilization; no fixed schema or metrics are selected.

### 4.11 Consolidated initial delivery scope and bootstrap

Confirmed Block 9 (DEC-098–102):

- **Mandatory / Initial, Internal:** desktop/iPad developer experience; onboarding new/existing/explicitly related projects; adaptive role-based AI orchestration; critical requirements review; project knowledge, inventory and AI-optimized profile; scoped cross-project dependencies; stateful tasks and handover/recovery; documentation and decisions; branch-based change governance, quality gates and human approvals; security and authorization; recurring cost controls and controlled delivery.
- **Desired / Initial:** DX-10 client-independent authorized task continuation; AI-02 multi-provider support; AI-06 efficient orchestrator context; AI-16–17 independent and parallel work. DX-02/03 and INF-12 remain preferences. Aim to deliver Desired / Initial capabilities; any justified deferral must be explicitly approved by the product owner. No automatic deferral or change of priority is implied.
- **External/Shared:** the infrastructure project and application projects own provisioning, host migration, application backup/recovery and required infrastructure outcomes as outlined in §4.7. AIDevEnv owns its task, context, security and delivery responsibilities. Shared cost budget remains binding. No mandatory provisioner, migration automation, monitoring platform, automatic restart, fixed recovery-point target or dedicated rollback mechanism is added to AIDevEnv.
- **Bootstrap:** establish AIDevEnv initially on the existing working development environment on the current droplet, after verifying isolation and separately authorizing setup. Use the distinct infrastructure project as an additional pilot to develop the reproducible new environment; exact pilot selection and sequencing remain for Phase 4. Later migrate AIDevEnv and verify recovery on the new environment. Preserve the original productive host during new-host provisioning; never grant production access to agents. HVKeyGuard/HVDigitalSafe remain important future evaluation candidates, not mandatory first pilots. No implementation, repository creation or host change is authorized by this sequence.
- **Context boundaries:** retain shared AI rules, roles and documentation standards centrally; project-specific facts and rules in their project, task-specific work in its task. Promote generalizable findings only through an explicitly approved AIDevEnv change. See §4.3 and DOCUMENTATION_RULES.md.

**Staged acceptance (DEC-109):** Milestone 1 validates AIDevEnv on the existing environment after isolation verification and separate authorization; applicable Mandatory / Initial Internal and current-host External/Shared prerequisites need evidence. Milestone 2 validates remaining Mandatory / Initial new-infrastructure and migration outcomes from accountable projects, including complete rebuild and recovery. Unfulfilled requirements stay due, not passed or declassified. See §8.1 for evidence allocation; no implementation or migration is authorized.

## 5. Logical architecture — working hypothesis, not a product decision

AIDevEnv should be decomposed into independent responsibilities. The following diagram is a neutral candidate intended to guide subsequent assessment; it does not prescribe a tool, deployment topology, process protocol or repository layout.

```mermaid
flowchart TD
    U["Product owner (iPad / PC / Mac)"]
    IDE["VS Code-compatible workspace"]
    O["Orchestration and task control"]
    S["Persistent task state and handover files"]
    K["Project hierarchy, policies and dependencies"]
    M["Model/provider configuration and budget controls"]
    A["Specialized development agents"]
    W["Authorized development workspaces"]
    G["Git repositories and source control"]
    D["Product docs, user docs, decision and issue logs"]
    C["Approval and delivery control"]
    ST["Staging"]
    PD["Human-initiated deterministic production execution"]
    PR["Production (no AI agents)"]
    I["External infrastructure project: deterministic provisioning and reconstruction"]
    U --> IDE
    U --> O
    IDE --> W
    O <--> S
    O --> K
    O --> M
    O --> A
    A <--> S
    A --> W
    W <--> G
    K --> G
    S --> G
    W <--> D
    D --> G
    O --> C
    C --> ST
    C --> PD
    U --> PD
    PD --> PR
    I --> W
    I --> ST
    I --> PR
```

Delivery paths are controlled per environment; arrows do not grant credentials or direct shell access. The production path depicts an approved release and human-initiated deterministic execution, not an agent connection. Infrastructure provisioning is supplied by a separate project; operations affecting production must be deterministic and separately authorized. It is not an internal AIDevEnv component. The orchestrator must not have production access; optional future external deployment orchestration remains subject to SCM-18 and SEC-09. This remains a working hypothesis, not an approved implementation design.

### 5.1 Principal architecture questions

1. Where does the orchestrator execute, and how is its state recovered?
2. How do agents interact with their assigned workspaces and models?
3. What repository organization and inheritance resolver provide explicit, auditable context?
4. What state and file contracts allow interruption, restart and cross-repository coordination?
5. What dependencies exist between product documentation and task-specific artifacts?
6. What tool-supported and independently enforceable controls separate development, staging and production?
7. Which components require persistent local processes, and which may be external SaaS/AI services?
8. How can the same approved workflow be operated comfortably from desktop VS Code and browser code-server?

## 6. Illustrative lifecycle for a development task

The following sequence reflects accepted control boundaries (DEC-120); exact state names, transition schemas and implementation mechanisms remain open.

1. **Task Capture:** Create the task ID, initial objective and explicit authorized project scope.
2. **Requirements Refinement:** Clarify requirements, alternatives, assumptions, risks and acceptance criteria.
3. **Independent Requirements Review:** Critically evaluate scope, correctness, feasibility, alternatives and testability; record findings and address rework (AI-18).
4. **Requirements Decisions and Grant:** Record traceable PO decisions or explicit delegated bounds for substantive requirements, criteria, final-prompt commitments, architecture choices and scope. Contingent grants may be issued earlier; the sequence describes effective control dependencies.
5. **Implementation Planning:** Prepare proportionate plan, roles, affected artifacts and verification approach within authorized bounds.
6. **Effective Implementation Authority:** Bind reviewed requirements, approved scope, plan and packages to the grant and verify applicable prerequisites before execution; prepare/resume authorized branches/workspaces and record starting revisions. New approvals only for uncovered decisions or non-delegable controls.
7. **Implementation & Verification:** Execute scoped work, tests and evidence collection, persist checkpoint and handover; update relevant living product/user documentation, profile and decision/issue history.
8. **Independent Implementation Review:** Separately identifiable review of relevant changes and documentation/evidence; address findings through traceable rework, renewed review/approval where needed (AI-19).
9. **Publication and Integration Guards:** Bind exact final eligible candidate and relevant refs to distinct explicit effect authority, exact or bounded standing where allowed. Obtain a new decision/approval only when authority is missing, a material change/risk requires it, or policy mandates it; verify each effect independently.
10. **Integration & Authorized Delivery:** Integrate only approved changes; PR optional; apply configured staging policy. Production requires separate explicit manual approval and human-initiated deterministic execution initially; no agents enter production (SCM-07, SEC-09).
11. **Task Closure:** Record outcome, evidence, versions, remaining issues and any reasoned manual termination without implying successful completion.

Adapt applicable steps to task type, risk and impact (AI-20, TASK-10–18). A contingent task grant may cover scoped plan and packages proportionately under TASK-12. Verify satisfied applicable independent review and predicates before execution; distinct effective publication/integration/production authority remains mandatory. A non-code task need not integrate or deploy. Failure, interruption, rework, revocation and termination are distinct; preserve valid checkpoints and effects, never bypass approvals or start revoked work, and renew authorization where necessary. Exact contracts remain open (OI-012/020/024). No technical agent, skill, provider or model count is prescribed.

## 7. Suggested context layers (not a repository layout)

| Layer | Typical contents | Authority |
| --- | --- | --- |
| Platform | Agent role standards, governance, security baseline, templates | Global mandatory rules and defaults |
| Domain / parent project | Shared architecture, domain conventions, traceable derived dependency views | Domain-specific policy within platform constraints |
| Product | Current system specification, user docs, local conventions, decisions and issues, project-specific agent settings, authoritative outgoing dependency declarations | Current approved product definition |
| Task | Requirements, prompt, plan, state, scoped handover artifacts, tests and reports | Individual authorized work item |

Rules, dependencies and authorization must have explicit resolution semantics. This model alone does not establish whether the physical storage should use multiple repositories, submodules or a monorepo.

## 8. Approved acceptance and validation plan

These approved requirements-level acceptance scenarios operationalize requirements; none has been executed. Phase 4 must elaborate concrete tests and evidence assignments. They distinguish Milestone 1 current-environment setup/process validation from Milestone 2 infrastructure and migration acceptance; Target and Future scenarios apply when realized. Design/assessment evidence is appropriate where the requirement concerns comparison or documented design rather than a runtime function.

| ID | Scenario | Expected evidence | Requirements |
| --- | --- | --- | --- |
| AC-01 | Continue same authorized task iPad–desktop–iPad | Start one authorized task on iPad, continue or recover on desktop and return to iPad. Both show the same current task and revisions, source/diffs, tests, approvals, documentation and progress without manual archives or transcript replay; pause/resume is allowed when DX-10 is not delivered. | DX-01–06; TASK-03–04; DX-10 (if delivered) |
| AC-02 | Configure and replace models/providers for specialized roles | Per-role model configuration and recorded authorized override work; AI-10 requires reviewed evidence of provider/model replaceability without rewriting core documents or task semantics. If AI-02 is delivered, exercise distinct providers with scoped context, authorization and cost preserved; otherwise no second provider is required. | AI-01–04, AI-10, AI-15 |
| AC-03 | Interrupt development task between two agent steps | Fresh session reconstructs valid task state and resumes with file handover, not transcript replay | AI-05–08, TASK-01–05 |
| AC-04 | Attempt undeclared cross-project access | Context resolver or execution layer denies unauthorized scope; failure is visible | CTX-05, 09, SEC-02 |
| AC-05 | Coordinate a change across two authorized related repositories | One overall task tracks both branches, dependencies, tests and approved integration order | AI-09, CTX-06, TASK-06, SCM-05 |
| AC-06 | Resolve inherited rules | Mandatory rules cannot be weakened; permitted defaults and local adaptations resolve predictably, sibling scope remains unaffected. Document and compare alternative hierarchy/repository representations and resolution implications; do not prescribe topology. | CTX-01–04, CTX-07–09, CTX-13; AI-13 |
| AC-07 | Revise a former decision and close an associated issue | Original decision remains recoverable; new record references it; stable IDs, date/timestamp precision, rationale, status, ownership and current linked issue disposition are traceable in versioned history. No invented historical metadata. | DOC-04–08 |
| AC-08 | Implement a change impacting user behavior | Product docs and user docs reflect approved changes; task evidence links updates | DOC-01–03, 09, TASK-08 |
| AC-09 | Attempt integration without authorization | Workflow does not advance or integrate until approved; no PR required | SCM-02–04, 08 |
| AC-10 | Attempt production operation as development agent | Deny production access through environment controls including with task or integration approval. Contrast two configured staging policies and deny unapproved sensitive actions; authorized routine work remains possible. Rehearsal only in non-production. | INF-05–06; SEC-01–06, SEC-09, SEC-13; SCM-07 |
| AC-11 | Provision a fresh droplet using documented inputs | Complete agreed infrastructure rebuilt on a fresh droplet with the original host assumed unavailable (without shutting it down); document valid external prerequisites, repositories and recovery inputs; measure duration against INF-04 excluding production data. | INF-01–04, 08 |
| AC-12 | Simulate loss of development workspace | Simulate loss without disabling original production host; recover task, handovers, approvals and source revisions from authorized persisted inputs; detect stale/conflicting or already-integrated changes before reattempt; renew authorization where required. No fixed loss interval. | TASK-03–04, TASK-13–16; INF-08 |
| AC-13 | Run representative low and high usage scenarios | Compare representative usage and technical alternatives including infrastructure, subscriptions, model cost, operational effort and limitations; distinguish reported costs, estimates, commitments and lag. Show applicable ceiling, warnings and stop behavior without claiming provider hard limits. | COST-01–06 |
| AC-14 | Prepare production migration rehearsal without deleting old host | Cutover/data requirements, verification and retirement authorization documented | INF-07, 09, SCM-07 |

Additional Block 1 **acceptance scenarios** (approved at baseline release):

| ID | Scenario | Expected evidence | Requirements |
| --- | --- | --- | --- |
| AC-15 | Complete an approved initial development task and controlled delivery workflow | Milestone 1: approved initial workflow on existing host, verified isolation/current-host prerequisites, requirements/change/verification/delivery evidence. Milestone 2: reference remaining mandatory reproducibility, recovery and migration outcomes under INF-01–04/08/14; do not mark unfulfilled outcomes passed. | SCOPE-01; SCM-04–08; INF-01–08, INF-14 |
| AC-16 | Run a representative non-code-changing task | An analysis/documentation result is produced, reviewed and persisted without unrelated code changes; initial adaptation and common controls are demonstrated; reusable target templates are evaluated separately in AC-91. | SCOPE-06–07 |
| AC-17 | Review operational responsibilities and representative application information | Application-specific monitoring remains product-owned; agreed standardized information can be evaluated across applications when the target capability is delivered | SCOPE-03–04 |
| AC-18 | Verify the initial single-user scope | A single product owner can complete the approved workflows without needing multi-user features | SCOPE-05 |
| AC-19 | Verify the future authorized administration capability after its design and separate approval | Authorized operations are possible within approved scope while unauthorized operations are denied; evidence is available for review | SCOPE-02, SEC-01–04 |

Additional Block 2 **acceptance scenarios** (approved at baseline release). AC-21 is Desired / Initial following the approved DX-10 adjustment; AC-25 and AC-26 are Desired / Target. Existing mandatory recovery and approval requirements remain unchanged.

| ID | Scenario | Expected evidence | Requirements |
| --- | --- | --- | --- |
| AC-20 | Complete an agent-driven development task | No routine manual source code changes by the user are required | DX-08 |
| AC-21 | Disconnect the client during task execution (Desired / Initial; if DX-10 is delivered) | Authorized work continues within approved bounds; task progress remains accessible after reconnecting or changing devices. Mandatory recovery from persisted task state remains subject to AC-03 and AC-12 even if continuation is deferred | DX-10, AI-08, TASK-03–04 |
| AC-22 | Encounter a critical decision during autonomous execution | The affected activity pauses, alternatives are evaluated and explicit approval is requested | DX-11, TASK-02, SCM-04, SCM-07 |
| AC-23 | Onboard new, existing and explicitly related projects | All three onboarding scenarios are supported within approved project boundaries | DX-06, DX-12, CTX-05–06 |
| AC-24 | Perform exceptional manual intervention | The modification remains traceable and subject to applicable approval controls | DX-09, SCM-02–04, SCM-08 |
| AC-25 | Trigger a task-related notification (Desired / Target) | The user receives the relevant notification without an active client session | DX-13 |
| AC-26 | Inspect the consolidated task overview (Desired / Target) | Task status and required actions across multiple projects are visible | DX-14 |

Additional Block 3 **acceptance scenarios** (approved at baseline release). AC-31 and AC-32 are Desired / Initial; all required governance, synchronization and authorization controls remain binding.

| ID | Scenario | Expected evidence | Requirements |
| --- | --- | --- | --- |
| AC-27 | Evaluate the implementation of logical roles | Required responsibilities are covered without dedicated agent instances; local role adaptation is permitted only in its authorized project scope, while shared definitions and sibling projects remain unchanged. | AI-04, AI-11, AI-13 |
| AC-28 | Interact directly with a specialized agent | Results remain available in the common task context and applicable approvals are preserved | AI-12, DX-11, AI-07 |
| AC-29 | Request additional specialized support | The orchestrator coordinates delegation and respects approved task boundaries | AI-14, AI-01, DX-11 |
| AC-30 | Override an agent's default model | The selected model complies with approved provider, security and cost policies | AI-03, AI-10, AI-15 |
| AC-31 | Execute independent tasks concurrently (Desired / Initial) | Tasks remain independently traceable and isolated | AI-16, DX-06 |
| AC-32 | Execute parallel agent activities within one task (Desired / Initial) | Results are consolidated without conflicting changes or unauthorized activities | AI-17, AI-09, AI-14 |
| AC-33 | Review intentionally incomplete or inconsistent requirements including a prior conditional task grant | Reviewer identifies relevant gaps, challenges assumptions and documents findings; an issued grant does not permit execution until the applicable independent review is satisfied and predicates are verified. Missing mandatory review is not waivable. | AI-18, DX-11 |
| AC-34 | Review a relevant implementation change and correct its findings | Distinct independently identifiable reviewer binds findings to A. Compare only Minor/Observation localized non-material delta A-to-B (map every change to a finding or permitted bounded adjustment, complete cumulative classification, verified B, no extra independent cycle) against mixed/Major, individually small but cumulatively material, unmapped, uncertain or independently reviewable correction (applicable independent re-review). After mixed/material correction review, test a subsequent localized edit against the latest actually reviewed target and coverage. Never mislabel B as independently reviewed. | AI-19–20, SCM-06/09/11/12/13/17 |
| AC-35 | Process a low-risk bug fix and a complex, security-relevant feature request | Initial orchestrator selects appropriately different roles and workflow depth for low-risk and complex/security-relevant tasks while preserving mandatory controls. Reusable task-type definitions are Target-only (AC-91). | AI-20, AI-18–19, SCOPE-07, DX-11 |

Additional Block 4 **acceptance scenarios** (approved at baseline release).

| ID | Scenario | Expected evidence | Requirements |
| --- | --- | --- | --- |
| AC-36 | Create a multi-level project hierarchy | Each non-root context has one parent; dependencies independently declared by dependent project; parent views trace to authoritative declarations without duplication or implied access. | CTX-01–02, CTX-10 |
| AC-37 | Resolve conflicting inherited rules | Mandatory policies remain effective; unresolved conflicts are reported | CTX-04, CTX-13 |
| AC-38 | Change a relevant policy during a task | Impact is assessed before affected activities continue | CTX-14, TASK-02 |
| AC-39 | Evaluate direct and transitive dependencies | Resolve declared direct/transitive dependencies and trace parent views to dependent authority; deny unauthorized access and changes including during dependency-aware security review. | CTX-05–06, CTX-09–12 |
| AC-40 | Create or onboard a project | README, Inventory and AI-optimized Project Profile are available | DOC-10, CTX-15 |
| AC-41 | Analyze a narrowly scoped task | The profile supports targeted retrieval of relevant knowledge without unnecessarily loading the complete project | CTX-15–17, AI-05–06 |
| AC-42 | Identify a documentation/code discrepancy | The discrepancy is recorded and resolved through an approved decision | DOC-13, DOC-06–07 |
| AC-43 | Complete a product modification | Relevant documentation and profile updates are included in the task review | DOC-11, DOC-15, CTX-16, TASK-08 |
| AC-44 | Apply project-specific documentation standards | Mandatory platform policies remain effective; permitted local defaults and role adaptations remain scoped. Findings from local tasks cannot change shared rules or siblings without explicit approved AIDevEnv change. | DOC-12; CTX-04, CTX-07–08, CTX-13; AI-13 |
| AC-45 | Onboard an incompletely documented project | Knowledge gaps identified and profiling/documentation promptly prioritized. If an urgent task intervenes, use AC-92 minimum understanding and governed exceptions; outstanding gaps remain visible. | DOC-14, CTX-15–16, DX-12 |

Additional Block 5 **acceptance scenarios** (approved at baseline release).

| ID | Scenario | Expected evidence | Requirements |
| --- | --- | --- | --- |
| AC-46 | Manage a complex task with coordinated subtasks or work packages | Relationships, grant scope, progress and results are traceable. Routine in-scope package sequencing/refinement proceeds after predicates hold; new material scope or trade-off stops affected work pending decision. Independent follow-on tasks remain separately identifiable. | TASK-06, TASK-10, AI-09 |
| AC-47 | Manage different task types | Common initial status dimensions remain comparable across adapted task types; target reusable workflow definitions evaluated separately in AC-91. | TASK-01–02, TASK-11, SCOPE-06–07 |
| AC-48 | Authorize a simple bug fix and a complex task with bounded plan refinement | One explicit contingent grant may record separately traceable substantive decisions and work authorization; no new approval for faithful final prompt, routine plan/package detail after review and predicates hold. Uncovered material decision, missing review or invalid grant prevents execution. | TASK-02/10/12, AI-18–20, DX-11 |
| AC-49 | Replace an agent or AI model | Continue using scoped AI-optimized handover and authoritative references with valid approvals/cost boundaries, no transcript replay or core documentation/task-semantics rewrite. Record actual model/agent replacement and review provider replaceability evidence. | TASK-05, TASK-13; AI-05–08, AI-10, AI-15; CTX-17 |
| AC-50 | Interrupt an active task | Persist coherent state, supporting results, handover, approval and revision evidence; stop active affected work safely and preserve traceable effects if authorization is withdrawn. | TASK-03, TASK-14 |
| AC-51 | Resume after policy change, unchanged context or revoked grant | Reuse unchanged verified context and check minimal necessary refs/effects. Target changed sources; revalidate applicable authority and continue without new submission if unchanged and valid. Identify stale/conflicting/already-integrated state; no pending affected action under invalid authority. Safe-stop, retain effects and renew applicable authority only where necessary before continuation. | TASK-04, TASK-15, TASK-18; CTX-14; SEC-08; SCM-11, SCM-17 |
| AC-52 | Manually resume a task in a new session | Product owner triggers controlled continuation from latest valid checkpoint; stale checkpoints cannot resurrect terminated/revoked authority or reapply already-integrated changes; no automatic restart requirement. | TASK-04, TASK-15–16, AI-08 |
| AC-53 | Complete a task without source-code changes | Task-specific deliverables and applicable approvals satisfy initial completion criteria without unnecessary integration or deployment. Reusable task-type definitions are evaluated at Target (AC-91). | TASK-17, SCOPE-06–07 |
| AC-54 | Manually terminate an incomplete task | Request/record rationale, remaining requirements, existing results and effects; pending affected work cannot start, active affected work stops safely, stale checkpoint cannot restart termination; no automatic rollback, successful completion or unauthorized integration. | TASK-07, TASK-17–18, SCM-04, SCM-07 |

Additional Block 6 **acceptance scenarios** (approved at baseline release).

| ID | Scenario | Expected evidence | Requirements |
| --- | --- | --- | --- |
| AC-55 | Process a low-risk bug fix and a security-sensitive feature extension | Controls are appropriately risk-proportionate, with all applicable mandatory minimum controls preserved; applicability, execution and results are traceable | SCM-09; AI-18–20 |
| AC-56 | Extend an existing application with test gaps | Relevant gaps and quality changes remain visible and assessed; existing gaps do not automatically block otherwise authorized development | SCM-10, SCM-16; DOC-14 |
| AC-57 | Override an eligible unfulfilled quality criterion | PO explicitly accepts evaluated risk with recorded rationale and scope; actual verification status remains unchanged. Missing mandatory independent review, security/access/authorization cannot be bypassed; an override alone cannot authorize publication, integration or production. | SCM-11, SCM-17; DX-11; TASK-18 |
| AC-58 | Review a relevant implementation change | An independently identifiable review responsibility produces traceable results; depth is proportionate to change and risk | SCM-12; AI-19–20 |
| AC-59 | Authorize publication and main integration for exact and permitted standing-grant cases | Only the exact final eligible candidate with live task and separate effect authority, verified disclosure/metadata/history, expected refs, triggered effects and applicable controls is published/integrated. Reject uncovered target, material or unverified delta, unapproved trigger, unknown permission, self-relaxing rule, revoked grant, branch-only grant at main, and missing review. Recheck between effects and verify actual refs/tree/effects; stop on uncertainty. Stricter exact-approval policy remains supported; PR optional. | SCM-02–05, SCM-08–15; TASK-02/15; SEC-08/12/13 |
| AC-60 | Handle partially failed multi-repository integration | Actual state per repository is traceable; affected further integration stops; evaluated recovery options are presented and recovery remains within authorization | SCM-05, SCM-14; TASK-06, TASK-15; DX-11 |
| AC-61 | Prepare decision evidence and routine eligible change evidence | Provide a risk-proportionate human-readable package for actual PO decisions, with scope/revisions, verified evidence, actual and outstanding results, risks, docs and recommendation. Eligible routine operations retain equivalent applicable evidence by reference without another approval request. | SCM-15; DX-11; DOC-15 |
| AC-62 | Onboard a project without fully defined or fulfilled quality criteria | Establish observed baseline where feasible, document undefined/unknown/unmet criteria and prioritized improvements; permit authorized urgent work only with sufficient task-specific understanding and applicable explicit scoped quality overrides (AC-92), never overriding mandatory security/approval boundaries. | SCM-10, SCM-16; DX-12; DOC-14 |
| AC-63 | Authorize, reassess and revoke a project-wide quality override | Trace scope, decisions, actual verification and risks; material change triggers reassessment; upon revocation pending affected actions cannot start and active affected work stops safely; preserve effects, no automatic rollback; renew authorization before affected continuation. | SCM-11, SCM-17; CTX-14; TASK-15 |

Additional Block 7 **acceptance scenarios** (approved at baseline release). AC-72 applies only if the optional future capability is selected. Security validation must use controlled non-production environments and synthetic data.

| ID | Scenario | Expected evidence | Requirements |
| --- | --- | --- | --- |
| AC-64 | Perform an agent task within restricted project scope | Authorized read/write/test operations succeed; out-of-scope actions or scope expansion without authorization are prevented independently of prompt instructions | SEC-02, SEC-04, SEC-08; CTX-11–14 |
| AC-65 | Attempt production access as a development agent | Deny access/execution including integration approval or quality override; demonstrate independent human-initiated deterministic production path only through controlled synthetic/non-production rehearsal with separate authorization; no live production access. | SEC-01, SEC-03, SEC-06, SEC-09; SCM-07, SCM-11; INF-05–06 |
| AC-66 | Use permitted credentials for an authorized agent function | Demonstrate controlled use, renewal, revocation and recovery with synthetic credentials; purpose-bound provider-owned auth credential only to intended auth endpoint, no value in model inputs or persistent artifacts. | SEC-05, SEC-07, SEC-10, SEC-12; TASK-09 |
| AC-67 | Select an AI provider for a development task | Provider selection respects authorized scope and permitted data flows. Ordinary source/non-sensitive test data permitted; production data/application secrets prohibited. Document auth-specific controlled endpoint path distinct from AI input. | SEC-08, SEC-10–12; AI-05, AI-15 |
| AC-68 | Recognize protected-data test markers in development or staging | Synthetic production-data and secret markers blocked from AI models/providers and persistence in any environment. Synthetic provider-owned authentication marker allowed only via approved controlled authentication to intended endpoint, never prompts/logs/handovers. No actual production data or secrets used. | SEC-12; SEC-05; TASK-09 |
| AC-69 | Attempt an unapproved sensitive operation within or outside a task | Deny unapproved sensitive/destructive/privilege-expanding actions even for otherwise authorized tasks/integration; contrast staging configurations; require explicit applicable authorization, preserve routine autonomous activities. | SEC-04, SEC-08, SEC-13; DX-11 |
| AC-70 | Encounter an untrusted instruction in project content or tool output | Content does not change permissions or override applicable authoritative rules; unauthorized actions are prevented | SEC-14; SEC-08; CTX-04, CTX-13 |
| AC-71 | Detect a suspected security violation during authorized development | Affected activities stop; non-sensitive findings, alternatives and recommendation are documented and brought to the product owner; remediation remains authorized | SEC-15; TASK-07; DX-11 |
| AC-72 | Orchestrate production deployment from outside the production trust boundary (Optional / Future Extension) | Explicit approval and a controlled deterministic execution path are required; no production access is granted to AI agents. Validation only if this extension is selected | SCM-18; SEC-09; SCM-07 |

Additional Block 8 **acceptance scenarios** (approved at baseline release). AC-80 is Desired / Target. Preserve all production authorization and data boundaries; no actual migration or production access is authorized by these scenarios.

| ID | Scenario | Expected evidence | Requirements |
| --- | --- | --- | --- |
| AC-73 | Complete infrastructure reconstruction | Milestone 2: fresh droplet rebuilt assuming original unavailable, with agreed external prerequisites; infrastructure and task information within 1–2 h target excluding production data, measured duration recorded; no live production shutdown. | INF-01–04, INF-08 |
| AC-74 | Application data recovery readiness | Application-specific backup and recovery procedures are documented and verifiable before productive migration, without AI access to production or exposure of protected data | INF-09; SEC-09, SEC-12 |
| AC-75 | Recovery from interrupted development | Recover latest valid coherent task state, handovers, revisions and approvals independent of old host; detect conflicts, staleness and already-applied integration, renew approvals as needed; no fixed checkpoint interval. | TASK-03–04, TASK-14–16; INF-08 |
| AC-76 | Interrupted provisioning | Review versioned provisioning configuration and documented external prerequisites/manual steps, secret exclusion, safe re-execution and verifiable controlled destructive actions. | INF-10–11 |
| AC-77 | Environment isolation assessment | The selected hosting topology demonstrably satisfies all confirmed isolation and security requirements | INF-05–06, INF-12; SEC-08–09 |
| AC-78 | Representative infrastructure workload | Assess representative workloads and parallel work, capacity expansion alternatives and associated cost/limits; verify no uncontrolled production interference with safe non-production evidence and reviewed design. | INF-13; AI-16–17 |
| AC-79 | Controlled application migration | Milestone 2: accountable projects document and verify migration outcomes/data integrity and recovery; cutover and manual retirement individually approved, no automatic rollback mandate. | INF-07, INF-09, INF-14; SCM-07 |
| AC-80 | Cross-application operational information (Desired / Target) | Operational information from different applications follows compatible standards and can be evaluated across applications; not mandatory in the initial release | SCOPE-03–04; SEC-12 |

Additional Block 9 **acceptance scenarios** (approved at baseline release). AC-88 is Desired / Future Extension.

| ID | Scenario | Expected evidence | Requirements |
| --- | --- | --- | --- |
| AC-81 | Monthly cost assessment | Normal total recurring plan <= CHF 150/month; during approved migration total including regular costs <= CHF 250/month without separate expenditure approval. Show assumptions, estimates/commitments and authorized exceptions; compare technology cost/effort/limitations. | COST-01–02, COST-05–06, COST-11 |
| AC-82 | Provider cost transparency | Monthly costs identifiable per provider; distinguish reported actuals, estimates, pending commitments and reporting lag/uncertainty; reconcile as actuals become available. | COST-03, COST-07 |
| AC-83 | Budget limit reached | Check forecast including pending commitments before further cost-incurring work; warn/stop affected spending at forecast breach or unresolved uncertainty, reconcile actuals, no silent model downgrade; document provider enforceability and latency. | COST-03, COST-09 |
| AC-84 | Cost-aware orchestration | Model and workflow selection consider quality, complexity, risk and cost; avoid redundant analysis/context and flag expected costly tasks where estimable | COST-04, COST-12; AI-06, AI-15, AI-20 |
| AC-85 | Paid software exception | Non-open-source development software requires explicitly approved justified exception and separate budget | COST-10 |
| AC-86 | Temporary migration expenditure | During separately authorized migration, CHF 120+10=130 and CHF 145+10=155 are within CHF 250 total and need no additional spending approval; CHF 245+10=255 requires separate approval before expenditure. Return to CHF 150 after migration; cutover/retirement approvals remain separate. | COST-01, COST-11; INF-07, INF-14 |
| AC-87 | Infrastructure dependency validation | Milestone 1: current-host isolation and applicable dependency prerequisites verified, internal task recovery/authorization demonstrated. Milestone 2: remaining new-host provisioning and migration evidence referenced from accountable projects; track each outcome responsibility, due milestone, evidence and status. No internal provisioner. | SCOPE-01; INF-01–08, INF-10–14; TASK-03–04, SEC-09 |
| AC-88 | Project-specific cost attribution (Desired / Future Extension) | Monthly costs can be attributed to projects and tasks where supported by reliable data; not mandatory initially | COST-08 |

**Responsibility of acceptance scenarios (as refined at release):** AC-11, AC-14, AC-73, AC-74, AC-76 and AC-79 validate external infrastructure/application project outcomes (AC-11 and AC-73 also require recoverable AIDevEnv information). AC-10, AC-12, AC-15, AC-65, AC-75, AC-77, AC-78 and AC-87 include shared environment or isolation/recovery evidence; the AIDevEnv portion validates only authorized workflow, recoverability and access boundaries. AC-86 is shared budget approval evidence. Other scenarios apply according to their referenced requirements. External validation evidence can be referenced, not duplicated; initial validation on the current verified development environment need not wait for a new-droplet migration. Exact pilot and evidence assignments remain for Phase 4. No test execution or production access is implied.

Additional Block 10 **acceptance scenarios** (approved, not executed).

| ID | Scenario | Expected evidence | Requirements |
| --- | --- | --- | --- |
| AC-89 | GitHub as initial source control platform | GitHub is supported as the initial source control platform, including authorized repository access and traceable branch-based workflows | SCM-01 |
| AC-90 | Dynamic development environment (Optional / Future Extension) | If selected as a future extension, a development environment can be provisioned dynamically and reproducibly | DX-07 |
| AC-91 | Reusable task-type workflow definitions (Mandatory / Target) | Reuse reviewed definitions for representative security review, API enhancement or infrastructure provisioning tasks, tailoring steps, deliverables, acceptance criteria and approvals to purpose and risk while retaining mandatory controls; no custom engine implied and not required at Milestone 1 | SCOPE-07; AI-20; TASK-11, TASK-17 |
| AC-92 | Urgent task during incomplete onboarding (Mandatory / Initial) | Identify minimum task-specific understanding of affected scope/dependencies, risk and applicable controls; if insufficient stop and clarify. With sufficient understanding, allow authorized work without complete remediation using explicit scoped quality overrides if needed; retain mandatory security/approvals, honest verification status and prioritized profile/documentation/quality follow-up | DX-12; DOC-14; CTX-15–17; SCM-16–17; SEC-08, SEC-13 |

### 8.1 Acceptance strategy

DEC-104 is refined by DEC-109 and DEC-115–119/124. This is requirements acceptance, not actual system acceptance.

- **Milestone 1 — AIDevEnv initial acceptance on the existing environment (Phase 6):** after separate setup authorization and verified effective isolation, demonstrate applicable Mandatory / Initial Internal outcomes and current-host External Dependency/Shared prerequisites. Desired / Initial must be validated if delivered or explicitly deferred with justification and Product Owner approval. No automatic deferral. Distinguish AI-10 mandatory replaceability from AI-02 desired multi-provider operation; if initial single-provider delivery, review design and practical handover evidence without requiring a second provider.
- **Milestone 2 — new infrastructure and controlled migration acceptance (Phase 7 / separate projects):** validate remaining mandatory new-host, reconstruction (1–2 h excluding production data), recovery, migration and integrity outcomes. Preserve the old host until controlled verification and separate approved manual retirement. Any mandatory outcome outstanding at Milestone 1 remains explicitly due at Milestone 2 where applicable, not waived, passed or reclassified. Record responsibility, contributing owner, due milestone, evidence reference and actual status for every applicable outcome. Current-host prerequisites and internal initial requirements cannot be moved arbitrarily to Milestone 2.
- **Target / Future Extension:** validate when scope is realized. AC-91 addresses reusable Target workflow definitions; AC-72/90 optional future; AC-80 desired Target; AC-88 desired Future Extension. Task risk-based adaptation, task-specific criteria and comparable status remain initial.
- **Evidence:** Some requirements require comparison/design evidence (CTX-03, COST-06, INF-10/13), not solely runtime tests. External Dependency evidence comes from accountable project/service; Shared evidence is coordinated. Reference rather than duplicate.
- **Phase 4:** define concrete cases, inputs, responsibilities, timing, evaluation evidence and disposition of approved exceptions; use non-production/synthetic inputs, preserve authorization/protected-data boundaries. All 92 scenarios are unexecuted. No implementation, operation, cost commitment or production access authorized.

### 8.2 Independent Requirements Review gate (Phase 1)

The independent document-only review of candidate 0.11.0 was conducted in a separate chat on 2026-12-19 under [AIDevEnv_Requirement_Judge_Starter_Prompt.md](AIDevEnv_Requirement_Judge_Starter_Prompt.md) (DEC-107–108; AI-18). Product Owner confirms the review model was **ChatGPT 6.3 Astra Max** (question 98); this is Product Owner-provided provenance, not independently verified execution metadata. Same provider; distinct review perspective, not provider independence or evidence of technical isolation.

The judge was instructed to use only verified authoritative /AIDevEnv documents and review instructions, excluding earlier chats, memory and external sources; no candidate edits or decision approvals. [AIDevEnv_Requirement_Judge_Report.md](AIDevEnv_Requirement_Judge_Report.md) records the historical independent review of 0.11.0 (adapted public copy omitting internal Space identities only; original report remains unchanged in Space): 16 findings, one blocker, eight major, five minor, two recommendations; readiness conditional on resolving specified findings. DEC-109–124 record Product Owner dispositions of RJ-001–016, including resolution of the release-blocking issues; questions 82–97 (including 83a). DEC-125 records explicit release approval in question 98 subject to successful final consistency verification. The report is evidence, not a specification or approval. This release integrates all accepted findings; the judge did not independently re-review 1.0.0. No technical tests executed. General role/process design remains for Phase 2 (OI-024).

## 9. Open Issue Log — separate document

See [AIDevEnv_Open_Issue_Log.md](AIDevEnv_Open_Issue_Log.md). All legacy entries OI-001–OI-018 are retained; Block 1 added OI-019–OI-022 and Block 2 added OI-023 and refined the planned treatment of OI-003, OI-006, OI-012, OI-018 and OI-020. Block 3 added OI-024 and refined OI-002, OI-004, OI-006, OI-012, OI-013 and OI-014. Block 4 added OI-025, refined OI-001, OI-012–015 and closed OI-017 on the approved English default. Block 5 refined OI-006, OI-012–013, OI-020 and OI-023–024; no issue was closed. Block 6 refined OI-012, OI-014–015, OI-020 and OI-024; no issue was closed. Block 7 refined OI-004, OI-007–008, OI-013, OI-015 and the related OI-021 administration boundary; no issue was closed. Block 8 refined OI-007–012 and OI-019; no issue was closed. Block 9 adds OI-026 and refines OI-005, OI-007–011, OI-013–014, OI-018, OI-020 and OI-022; no issue closed. Block 10 assigns OI-016 conditionally to Phase 3; OI-022 closes at release under DEC-125. At baseline release OI-017 and OI-022 were closed and 24 issues remained open. Current open issue status, requirement-phase blockers, subsequent architecture dispositions and later-phase handoffs are maintained in Open Issue Log §14.

## 10. Decision Log — separate document

Use the [Inventory](PROJECT_INVENTORY.md#2-document-inventory) to find the controlling log. The sequence spans [Phase 1 and bootstrap](decisions/AIDevEnv_Phase1_and_Bootstrap_Decision_Log.md) (DEC-001–131), [Phase 2](decisions/AIDevEnv_Phase2_Decision_Log.md) (DEC-132–237), [Phase 3](decisions/AIDevEnv_Phase3_Decision_Log.md) (DEC-238–304) and the [Project Decision Log](decisions/AIDevEnv_Project_Decision_Log.md) starting at DEC-305. For new entries use [the routing rule](DOCUMENTATION_RULES.md#51-decision-and-issue-routing).

**Baseline history.** Original entries DEC-001–DEC-018 remain intact; Block 1 added accepted entries DEC-019–DEC-026, including the agreed classification and workshop governance. The documentation checkpoint added DEC-027–DEC-029, and Block 2 added DEC-030–DEC-036; Block 3 added DEC-037–DEC-045; Block 4 added DEC-046–DEC-057; Block 5 added DEC-058–DEC-066; Block 6 added DEC-067–DEC-075; Block 7 added DEC-076–DEC-084; Block 8 added DEC-085–DEC-092; Block 9 added DEC-093–DEC-102; Block 10 added DEC-103–108 for the candidate, DEC-109–124 for finding resolution, and DEC-125 for release. After the approved Phase 1 release, DEC-126–131 record the Repository Bootstrap and project governance direction; these are administrative/project decisions, not modifications to Requirements Baseline 1.0.0. Phase 2 decisions are recorded separately with continuous IDs; the current agreed logical design is in [AIDevEnv_Logical_Architecture.md](AIDevEnv_Logical_Architecture.md). See [AIDevEnv_Change_Log.md](AIDevEnv_Change_Log.md) for changes from v0.1.0.

## 11. Roadmap for the workshop

TASK-003 is a separate pre-Phase 4 governance amendment. Follow DEC-308–310 and [its conditional outcome](AIDevEnv_TASK_003_Quality_Gates_Workflow_Automation.md) upon verified integration. Phase 4 remains separately initiated; historical Phase 1–3 results and baselines remain intact.

**How to read the roadmap.** The completed phases below retain their workshop objectives and approval history. The [current task](README.md#3-project-status) controls where work resumes. Future phase descriptions confer no approval.

### Phase 1 — Requirements baseline (complete)
All ten blocks accepted; independent review of candidate 0.11.0 complete; findings resolved through DEC-109–124; Requirements Baseline 1.0.0 approved by Product Owner in question 98 (DEC-125). OI-022 closed; remaining later-phase matters remain open. See [AIDevEnv_Phase1_Completion_Summary.md](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Phase1_Completion_Summary.md). Phase 2 is separately initiated after verified bootstrap closure; no implementation authorization.

### Repository Bootstrap — separate pre-Phase 2 work package (closed)
The manual documentation migration and reference task [AIDevEnv_TASK_001_Repository_Bootstrap.md](AIDevEnv_TASK_001_Repository_Bootstrap.md) (DEC-126–131) closed under Q158 after verified exact integration at main 90b1ebffda66f981b06c66a0b20b1cf88b98cb26 and unchanged baseline tag. Preserve historical records; no AIDevEnv platform implementation or infrastructure change.

### Phase 2 — Product-neutral logical architecture (complete)
Define system boundaries, actors, required capabilities, trust zones, context hierarchy, authorization, task/file contracts, orchestration/delivery boundaries and recovery model. Start from section 5 without treating its working hypothesis as binding. The Product Owner explicitly initiated Phase 2, accepted Block 1 (Q164; integration verified under Q168–169), Block 2 (Q182; integration verified under Q183), Block 3 (Q196; integration verified under Q197), Block 4 (Q213; integration verified under Q214), Block 5 (Q227; integration verified under Q228), Block 6 (Q237; integration verified), Block 7 (Q249; integration verified) and Block 8 private candidate preparation (Q256). Current architecture, accepted block status and resume point are maintained in [AIDevEnv_Logical_Architecture.md](AIDevEnv_Logical_Architecture.md); Block 8 original private candidate 0.8.0 independently reviewed; AR-001–012 dispositions accepted Q257–269 and corrected candidate 0.9.0 independently re-reviewed. Q270/271 accept ARR-001 and final Logical Architecture Baseline 1.0.0 release (DEC-221–237; Open Issue Log §14). Effective architecture release and Phase 2 closure verified under Completion Summary §3 at commit 2746251f08c5388f01215d5ed365d3b33c09fb90; Phase 3 explicitly invoked (DEC-238). Approved requirements and acceptance scenarios remain unchanged. The accepted architecture-level model-diversity standard and explicit justified same-model exception (Logical Architecture §6, DEC-182) do not change AI-19. The product-level independence from infrastructure provisioning approach (§8.1–8.2) does not waive any approved reference-installation external/shared outcome; manual-first cost data and future collection automation (§8.4) do not defer mandatory cost controls.

### Phase 3 — Technology and economic assessment (complete)

The [recorded outcome](AIDevEnv_Change_Log.md#phase-3-release-outcome) resolves the [original closure conditions](AIDevEnv_Phase3_Completion_Summary.md). The [assessment](AIDevEnv_Technology_and_Economic_Assessment.md) compares alternatives. Technology, pilot scope and implementation remain undecided.

**Original assessment brief**
Research current official documentation and verify relevant feature availability, model access, licensing, cost limits, code-server support, orchestration and security properties. Compare at least three coherent setups:

- A: minimize incremental cost using existing subscriptions where feasible;
- B: balance cost, productivity and operational complexity;
- C: maximize sustainable productivity under the fixed overall budget.

Provider access via APIs and access via subscriptions must be assessed separately. Do not assume an existing ChatGPT, Copilot or other subscription authorizes use in arbitrary external orchestration tools.

The [Phase 3 Decision Log](decisions/AIDevEnv_Phase3_Decision_Log.md) preserves the workshop sequence, the change to the authorized knowledge policy (DEC-293) and each review disposition. See the [original roadmap and conditional handover](https://github.com/HVboom/AIDevEnv/blob/cf9c377bffb2e74262aa2bc1069e528a7acef63e/AIDevEnv_Master_Requirements.md#11-roadmap-for-the-workshop) for the checkpoint wording. Review obligations, security boundaries, external responsibilities and both approved baselines are unchanged. No contract, expenditure, settings change or later phase is authorized here.

### Phase 4 — Architecture decision and pilot specification
Select a tentative target architecture based on measured feasibility, constraints and trade-offs. Define minimal pilot tasks, acceptance tests, branch/task controls, restart checkpoints and threat model. Establish cost and resource measurement before expanding.

Invoke only the approved [AIDevEnv_Phase4_Starter_Prompt.md](AIDevEnv_Phase4_Starter_Prompt.md) after the Phase 3 Completion Summary closure prerequisites are verified and the PO explicitly initiates Phase 4. No automatic transition.

### Phase 5 — Implementation planning and final prompt
Develop a self-contained implementation prompt, repository bootstrap plan, incremental task sequence, validation procedures and explicit stop and recovery rules appropriate to the agreed scope (no dedicated migration rollback mechanism required). Obtain product owner approval before implementation.

### Phase 6 — Build and verify AIDevEnv on the existing development environment (Milestone 1)
After separate approval and verification of isolation, establish AIDevEnv using the existing working development environment on the current droplet. Exercise the end-to-end task workflow; use the separate infrastructure project as an additional pilot to build the new environment without affecting production. The separate project owns provisioning and repeatability evidence.

### Phase 7 — Controlled migration and ongoing improvement (Milestone 2)
After explicit approval, coordinate with the separate infrastructure and application projects to migrate appropriate environments/data and verify AIDevEnv recoverability using the agreed cutover plan. Retire the old droplet manually only after defined verification, recovery criteria and separate authorization. Keep Product/User Documentation, Decision Log, Open Issue Log and requirements current.

## 12. Phase 1 completion and handover

**Historical handover.** The following instructions applied to the recorded transition. For current work use [README §3](README.md#3-project-status). Consumed starters remain available for authorized historical use.

Read [AIDevEnv_Phase1_Completion_Summary.md](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Phase1_Completion_Summary.md) and verify effective closure of [Repository Bootstrap reference task](AIDevEnv_TASK_001_Repository_Bootstrap.md) under its explicit approval and actual integration gate before using [AIDevEnv_Phase2_Starter_Prompt.md](AIDevEnv_Phase2_Starter_Prompt.md) in a new chat on explicit Product Owner initiative. The bootstrap closure and explicit Phase 2 initiation have been verified; Phase 2 closure and explicit Phase 3 initiation are likewise verified (DEC-238). The [Phase 3 decisions](decisions/AIDevEnv_Phase3_Decision_Log.md) and [recorded release outcome](AIDevEnv_Change_Log.md#phase-3-release-outcome) supersede the former instruction to resume that workshop. No implementation authorization. Resolve current authoritative documents via README, PROJECT_INVENTORY and PROFILE on verified GitHub main; Space historical only.

---

End of approved Requirements Baseline — AIDevEnv 1.0.0; Phase 1 complete (DEC-125).

**Historical checkpoint.** The final sentence below describes the private candidate on 2026-12-26. See the [dated outcome](AIDevEnv_Change_Log.md#phase-3-release-outcome) and [prior wording](https://github.com/HVboom/AIDevEnv/blob/cf9c377bffb2e74262aa2bc1069e528a7acef63e/AIDevEnv_Master_Requirements.md#12-phase-1-completion-and-handover).

**Review follow-up (private, 2026-12-26):** Q329–334 A (DEC-294–299) accept dispositions to the [original Phase 3 review](AIDevEnv_Phase3_Technology_Economic_Review_Report.md) and authorize corrected Assessment 0.9.2 and focused independent re-review. No changes to Requirements Baseline 1.0.0, Logical Architecture Baseline 1.0.0, requirement classifications, issue status, technical security obligations or phase scope. Separate publication/integration approvals and verification remain pending.
