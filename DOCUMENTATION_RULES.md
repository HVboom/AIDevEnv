# AIDevEnv — Documentation Rules

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Governance / Documentation Rules |
| Version | 1.0.24 |
| Last Updated | 2026-12-26 |
| Status | Local conventions applied in private Phase 3 review candidate; existing authority unchanged until approved release |
| Owner | Majo (Product Owner) |
| Purpose | Standardize AIDevEnv working documents while testing the conventions for later platform-wide adoption. |

## 1. Applicability

These conventions apply to current AIDevEnv documentation (DEC-027–029). Block 4 confirmed cross-project minimum standards and permitted inherited defaults (DEC-054), described below. Detailed final templates, schemas and enforcement remain open (OI-014). The parked HVMcpServer checkpoint is a separate-project reference; do not reformat or change it without separate approval.

The terms **must**, **should** and **may** distinguish required local conventions, preferred defaults and permitted options. They do not alter the product requirements or their classification.

## 2. General conventions

| Topic | Rule |
| --- | --- |
| Language | Documentation must be in English unless explicitly agreed otherwise; workshop discussion is in German. |
| Format | Markdown is the inherited default for human-readable documentation. AI-optimized artifacts may use appropriate different formats if mandatory minimums are met. AIDevEnv currently uses Markdown as a working format. |
| Structure | Use a descriptive title, a standard metadata header, meaningful numbered sections where useful, and the document-specific content defined below. |
| Naming | Retain established names and stable identifiers. Use clear, consistent names for new artifacts; widely recognized entry points such as README.md are acceptable. Detailed repository organization remains open. |
| Versioning | Record document version and last-updated date. Keep previous saved revisions; increment versions for approved working checkpoints and record material changes. A working checkpoint is not a released requirements baseline. |
| Authoritative working location | The authority transition under Q149 was verified on 2026-12-20 at commit a07f411a083b1f839f5fc9533bc0f6f8810d8b0c. The single current authority is https://github.com/HVboom/AIDevEnv on verified governing main. ChatGPT Space /AIDevEnv is historical only; preserve historical revisions and separately authorized restricted evidence. Verify current ref/commit, artifact revisions and approvals before acting; stop on uncertainty, never fall back to Space as current authority. ChatGPT Project remains the workshop environment. |
| References | Use stable requirement, decision and issue IDs and relative file links where available. Do not infer authorization from a link or dependency. |
| Approval | Label each document's applicability and approval status explicitly. Distinguish a draft, an approved working decision or convention, a verified result, and an approved baseline. |
| Consistency and redundancy | Give each kind of information a clear authoritative source. Use references or brief orientation summaries rather than duplicating detailed specifications, versions or log history. Correct inconsistencies through explicit review. |
| History | Do not silently rewrite or delete earlier decisions, issues or their recorded state. Use linked subsequent decisions and preserve earlier text and reasons. Never invent missing historical metadata. |
| Maintenance | Update the affected living documents and logs together after confirmed changes. Update the inventory when artifact identity, purpose, scope, responsibility or authority changes. |
| Security | Do not store passwords, access tokens, secrets, private keys, production data or unnecessary sensitive information in documentation or persistent development/task records. Do not transfer production data or secrets to AI models or providers regardless of environment, except the controlled authentication-only endpoint path below (never model input). Controlled purpose-bound provider-owned authentication credentials may be used only at the intended provider authentication endpoint; no secret values in AI inputs or persistent artifacts (SEC-10/12; DEC-123). Reference authorized recovery or credential-management procedures without exposing protected data. |

## 3. Common document header

Every maintained AIDevEnv Markdown document must begin with a title and the following metadata fields, in the same order. Cross-project standards require corresponding semantic metadata; other permitted formats may represent it differently. Additional document-specific fields may follow when useful.

| Field | Value / meaning |
| --- | --- |
| Project | Project to which the document belongs |
| Document Type | Purpose-oriented classification |
| Version | Current document or synchronized checkpoint revision |
| Last Updated | ISO date (YYYY-MM-DD) of the last material update |
| Status | Current document state and approval context |
| Owner | Accountable human owner or role |
| Purpose | Concise reason for the document and its intended responsibility |

Do not change historic timestamps or status values inside logs merely because a document header is updated. Missing legacy information must be visibly marked (for example, Not separately recorded, Not yet recorded or Not yet assigned). Preserve original recorded field values during format normalization.

## 4. Document-specific structure

Use the following content conventions in addition to the common header. They are initial local templates, not immutable platform-level schemas. Requirements that have not yet been reviewed may retain their existing structure until classification is explicitly confirmed.

| Document Type | Minimum content / structure |
| --- | --- |
| README | Project overview, objectives, current status, getting started, documentation references, working principles and related projects where relevant |
| Project Inventory | Artifact relative path, purpose, type, scope, owner and authority/usage; maintenance rules; no duplicate per-artifact version numbers |
| Project Profile | AI-first compact identity, responsibilities, capability/component/interface/dependency map, source/document/test references, boundaries, gaps/uncertainty and provenance; not a specification or authorization grant |
| Documentation Rules | Applicability, general rules, common header, document-type structures, maintenance and revision rules |
| Requirements | Stable ID, clear requirement, type, priority, scope, responsibility (Internal, External Dependency, Shared), approval status and traceable acceptance criteria when agreed; explicit pending classification where applicable. External/shared requirements reference accountable project/service and evidence; priority does not make them internal deliverables. |
| Decision Log | Stable ID, timestamp (actual recorded precision; workshop day-level permitted), status, context, decision, rationale for new decisions, relevant references; separate short title optional if decision description clear; additional effective dates/links when a decision evolves |
| Open Issue Log | Stable ID, recorded date where available, status, context, decision needed, references, intended phase and resolution; record explicit current baseline-blocking status, intended phase, decision/action or resolution reference and owner where applicable; preserve history |
| Change Log | Version, date, approved checkpoint/change context, summary of material changes, references and resulting status |
| Product Documentation | Authoritative current functionality, architecture, interfaces and business rules; relevant context, constraints and evidence |
| User Documentation | Intended audience, usage, workflows, examples and troubleshooting |

Product Documentation and User Documentation must remain distinct from the README, requirements, decision history and task records. The detailed future structures for these document types remain subject to the workshop; the initial examples do not mandate creation of empty documents.

## 5. Review and maintenance workflow

1. Identify relevant artifacts and their responsibilities using the Project Inventory and select relevant context using PROFILE.md.
2. Before starting or resuming work, verify the canonical GitHub authority, actual current governing reference/commit and required artifact identities/revisions, approval statuses and consistency. Refresh any changed working copy. Review governing requirements, decisions and issues; stop and inform the product owner if a required revision or authority cannot be verified. An explicitly authorized pre-transition recovery may read the GitHub candidate without treating it as authority.
3. Clarify questions with the product owner, distinguish proposals from confirmed decisions, and obtain explicit approval before changing substantive content or commitments.
4. Update affected artifacts and records; preserve existing IDs, original historical field values, rationale and references.
5. Verify consistent headers, versioning, links, references, statuses and unchanged unrelated content. Do not fabricate unavailable historical facts.
6. Maintain the inventory and Change Log as appropriate; record new decisions and open issues in their respective logs. Update affected Product Documentation, User Documentation and Project Profile and include them in applicable review before integration approval.
7. Write changes back only to the verified current authority within explicitly approved scope. Use authorized Git operations on the verified base ref/commit and approved branch, preserving history and logical names. Candidate review must precede applicable integration approval; assess all publicly accessible content, metadata and reachable history before any public upload, including development branches. Do not expose protected information; material changes require renewed applicable approval. Resolve revision conflicts before overwriting, stop on ambiguous or failed outcomes and verify actual persisted files, commit/ref, versions and approval status. No force push, history rewrite, deletion, infrastructure or implementation change without distinct explicit authorization. Report verified results and outstanding issues.

Distinguish document versions, Requirements Baseline versions, Git refs/commits/tags and historical Space revisions. Preserve original 1.0.0 Space history; v1.0.0-public identifies the adapted public import, not an exact original byte copy. Maintain the four active core working documents (Master Requirements, current phase Decision Log, Open Issue Log and Change Log) at a consistent approved checkpoint revision; update supporting documents when affected. Closed phase decision logs retain their history and are not repeatedly revised. The v0.2.1 checkpoint introduced the common header; v0.5.0 adds the eighth AIDevEnv document, PROFILE.md. The Change Log records checkpoint changes; the Master Requirements records the workshop position and resume instructions. The separate HVMcpServer reference retains its original metadata.

## 6. Evolution

Collect practical feedback as these conventions are used. Review proposed changes with the product owner and record material decisions in the Decision Log. Block 4 confirmed documentation minimums and inherited defaults below. Block 6 confirmed risk-proportionate quality and documentation controls, truthful evidence and scoped product-owner quality risk acceptance (SCM-09–17; DEC-067–075); detailed templates, gate schemas and enforcement remain open in Phase 2 (OI-014, OI-024). The inventory remains Markdown only; a machine-readable form is deferred for later assessment (DEC-028; OI-013). The physical repository topology and automated rule enforcement remain undecided. Block 7 confirms scoped authorization, authoritative versus untrusted context, agent-free production and protected data/secrets (SEC-08–15; DEC-076–084). Existing task/approval/change and incident traceability is maintained without requiring additional dedicated initial security audit.


## 7. Confirmed cross-project standards

Documentation is a first-class product asset. Documentation/implementation discrepancies require explicit assessment and resolution (DOC-11–13, DOC-15; DEC-054–056).

| Classification | Standard |
| --- | --- |
| Mandatory policies | Clear responsibility and scope; version and approval status; stable IDs and traceable references; preservation of decision history; clear authoritative knowledge sources; consistency and review of affected artifacts; no secrets; controlled maintenance |
| Inherited defaults | English documentation language (approved exceptions permitted); Markdown for human-readable documentation; standardized document headers; centrally maintained document templates and naming conventions |
| Project-specific extensions | Additional types, content, structures and permitted adaptations to defaults; cannot override mandatory policies |

AI-optimized artifacts may use an appropriate different structure or format while fulfilling minimum standards. Final format and enforcement are deferred. Decision metadata precision/title and current issue blocking/phase flags follow §4 and DEC-122.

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

When onboarding incomplete projects, identify, prioritize and promptly address gaps; profiling and documentation consolidation are the first task unless a more urgent task exists. For urgent tasks, establish minimum task-specific understanding before work, stop and clarify if insufficient, use only applicable scoped approved quality overrides, never bypass mandatory security/approvals, and persist prioritized follow-up gaps (DEC-124, AC-92). Detailed templates and governance mechanisms remain for later review.

**Block 9 context and responsibility rule (DEC-099–102):** Distinguish platform-wide AI instructions, standardized roles, cross-project mandatory policies, defaults and templates from project-specific requirements, decisions, profiles, technical knowledge, local quality objectives and permitted adaptations. Keep individual task plans, task status, evidence and handovers at task scope. Project findings must not automatically change shared rules: propose the generalizable improvement as an AIDevEnv change and obtain explicit approval. Preserve provenance, mandatory policies, authorized defaults and additive scope. External dependency responsibilities and references do not imply authorization; transfer authority to a distinct project only after explicit approval and preserve stable IDs/history. No final physical layout or schemas selected.

**Independent review rule (project-local; DEC-107–108, applied at 1.0.0):** An independent Requirement Judge uses only verified current authoritative project documents and the authorized review instructions. Prior conversations, conversation memory and external sources are not review evidence. Missing facts must be reported as documentation gaps; no modification of reviewed artifacts or automatic approval. Save the separate review report with source identity/revision references, finding IDs, evidence, severity, recommendation and phase assignment. The report is independent review evidence, not a baseline or decision record; only the Product Owner can authorize resulting changes. Generalize the role/process only through a later approved AIDevEnv decision.

## 8. AIDevEnv profile convention

[PROFILE.md](PROFILE.md) is the approved initial reference artifact name. Optimize for AI context selection: high information density, explicit references, compact structures, grounded facts, gaps and uncertainty. Do not invent code paths, interfaces, relationships or architectural decisions. The profile is not a substitute for authoritative requirements/specifications or an access grant. A future .profile/ directory with dedicated files is an architecture option under OI-025, not a prescribed structure.

## 9. Phase 2 project-local organization (Q160, Q165–167)

- Maintain one modular [Logical Architecture](AIDevEnv_Logical_Architecture.md) initially; distinct chapter responsibility, stable references, minimal necessary redundancy, selective retrieval and approved extraction where demonstrably useful. Current product/architecture documents express effective specifications; Decision Logs retain rationale, approvals and traceable supersession without duplicating specifications.
- Keep phase-specific decision logs under `decisions/` with project-wide continuous DEC IDs, current phase updates and references to earlier decisions; see PROJECT_INVENTORY for paths. The historical Phase 1 and Bootstrap log is retained after renaming, with original decision rows unchanged. Keep a single cross-phase Open Issue Log for stable OI IDs, active status, phase routing and resolution. Establish additional folders/archives only at demonstrated need, not as a binding platform-wide repository topology. Git history preserves earlier versions; do not duplicate them in archive folders by default.
- Preserve independent and historical evidence unchanged. When a historical artifact references a former path, use the pinned historical repository revision for that reference; current navigation uses the relocated path. A historical record does not override the current authority.
- Educational AI Interaction Examples (planned only, Q167): Desired / Future Extension as a local project-documentation opportunity; proposed `examples/ai-interactions/`. Non-authoritative, excluded from default project/task context, retrievable only for explicitly authorized learning/analysis. Learning artifacts never confer authority, access or execution permission and must not change active policies or project/task decisions. Use appropriately reviewed complete dialogues, excerpts or annotated cases; exclude/redact protected information and obtain explicit exact-content public release approval before any upload. No archive or example artifacts are created now. Inventory/Profile classification and instructions are logical controls, not proof of technical indexing/retrieval exclusion; assess enforceability during later design and technology evaluation. Generalize learning only through approved changes.

### Repository maintenance tool documentation (Q170–173)

Use [scripts/README.md](scripts/README.md) as the authoritative local tool index and conventions; command help defines the CLI, source comments describe invariants, companion documentation explains complex contracts and recovery. No duplication of full parameter lists or promotion to platform-wide rules. Private checkpoint patches, manifests and transport copies remain outside the public repository. Public inclusion of a tool does not authorize its execution.

### Project context and knowledge governance (Q184–195)

See [Logical Architecture §4](AIDevEnv_Logical_Architecture.md#4-project-context--knowledge) for the approved product-neutral logical context hierarchy, rule provenance, compact common metadata (preferred Markdown front matter), modular profile lifecycle, reference-based selective retrieval, shared templates and language governance. Existing project document headers and active German-dialogue/English-documentation conventions remain unchanged; no automatic migration or new schema selected. Do not duplicate substantive knowledge or metadata, treat descriptive metadata as approval, or promote local findings to shared authority without an approved change. Template changes require impact assessment; no blanket rewrite of current or historical artifacts. Private transport ZIP structure follows [scripts/README.md](scripts/README.md#1-conventions).

### Task lifecycle and governance (Q198–213)

See [Logical Architecture §5](AIDevEnv_Logical_Architecture.md#5-task-lifecycle--governance) for distinct current task state and history/evidence, minimal status semantics, scoped approvals and quality override, reference handover, consistent checkpoints, recovery and closure contracts. Maintain traceable actual effects, relevant revisions and approval validity, not duplicate full transcripts or false success. Execution suspension carries reason and required continuation conditions rather than additional status values. This is a logical architecture contract; no physical task schema, repository layout, engine or implementation prescribed. Existing Task Document remains historical reference evidence; no automatic migration or rewriting.

### AI orchestration and role contracts (Q215–227)

See [Logical Architecture §6](AIDevEnv_Logical_Architecture.md#6-ai-orchestration) for modular role/assignment/result contracts, shared references and independent review findings/dispositions. Preserve role-specific outputs and actual independent findings, assigned role, relevant effective revisions and approval/exception provenance. Do not duplicate shared policy or full conversations, combine specialist responsibilities in a single assignment, treat a model switch as independent review proof, or replace reviewer judgment during consolidation. Concrete templates and mechanism mappings remain subject to assessment; existing artifacts are not migrated and no requirements or active project settings are changed.

### Developer interaction and evidence (Q229–237)

See [Logical Architecture §7](AIDevEnv_Logical_Architecture.md#7-developer-experience) for client-independent verified task context, layered evidence and task-centered interaction, explicitly initiated exceptional manual intervention with essential boundary checks, and Desired / Target event notifications/overview. Present concise verified state/evidence references with authorized access to original artifacts. Do not create a new progress authority or duplicate task statuses; preserve actual manual-change effects and review/approval provenance. Notifications reference the verified task context for decisions/approvals, without sensitive content or direct channel approval. No new UI or documentation format required.

### Infrastructure capability evidence and costs (Q238–249)

See [Logical Architecture §8](AIDevEnv_Logical_Architecture.md#8-infrastructure-interfaces--cost) for decoupled provisioning/operation, verified reusable environment profiling and targeted re-qualification, independent recovery ownership with reference-installation shared acceptance evidence, and simple manual-first cost data with actual/estimated/committed cost, reporting lag and required budget guards. Reference accountable outcome/evidence rather than duplicating infrastructure/app artifacts; generic product capability needs are distinct from the concrete reference-installation requirements. No mandated general coupled project interface, readiness report, new environment profile file or billing schema. Never store credentials or production data in AI context; future automated collection remains an option, not a change to mandatory cost controls. No claims of actual runtime isolation, recovery, cost enforcement or spend authorization.

### Architecture consolidation, review and handoff (Q250–256)

Maintain the single structured [Logical Architecture](AIDevEnv_Logical_Architecture.md) with compact primary full-ID traceability, contract/evidence references and risks. [Phase 2 Completion Summary](AIDevEnv_Phase2_Completion_Summary.md) is a derived handoff/closure record and [Phase 3 Starter Prompt](AIDevEnv_Phase3_Starter_Prompt.md) the conditional next-phase instructions. Do not duplicate the requirements or their evidence in these artifacts. A private review candidate is separately identified by exact base, versions/tree and manifest; not authoritative current state. Preserve independent reviewer findings, dispositions and material re-review provenance; no publication, release, closure or Phase 3 invocation inferred from candidate approval. No runtime acceptance claims for merely logical coverage.

## 10. Phase 3 project-local organization (Q272–278)

Maintain one modular [Technology & Economic Assessment](AIDevEnv_Technology_and_Economic_Assessment.md), added by accepted comparison blocks, and the [Phase 3 Decision Log](decisions/AIDevEnv_Phase3_Decision_Log.md) with continuous DEC IDs. Retain former phase logs and independent review reports unchanged. The assessment records actual comparison scope, evidence sources/dates/versions and applicability, eligibility and uncertainty, trade-offs, assumptions, candidate setups and next-phase evidence recommendations; the Decision Log retains accepted decisions, rationale and verified approval/integration boundaries. Use references to Requirements Baseline and Logical Architecture rather than duplicating them. No status inference from a candidate, no preselected product, no false runtime acceptance claim. Keep the single cross-phase issue log and update affected navigation and checkpoint records per §5. Preserve the existing private transport conventions; Block 1 approval is for framework and private preparation, not public publication or implementation. See Assessment §1 and DEC-238–245.

Block 2 accepted comparison evidence follows Assessment §2 and DEC-246–251. Maintain mechanism-specific documented support, explicit gaps and hypothetical reference-task comparison separately from runtime acceptance and final A/B/C setup eligibility. Q282 interactive decision preference is a local Project Instructions update and a Block 3 evaluation criterion against DX-11, not a new platform-wide UI or requirement. Verify actual settings application separately from repository integration. Q284 authorizes private checkpoint preparation only.

Block 3 (Assessment §3, DEC-252–258) records the verified prior checkpoint, actual current-session instruction evidence and binding personal reference-installation constraints separately from general product requirements and runtime evidence. Assess interactive SSH access and workspace consistency/isolation as distinct mechanisms. Keep accepted settings payload text and its observed application provenance separate from repository integration; no redundant reapplication when there is no discrepancy. Q291/Q292 authorize private preparation only; no new platform-wide rule or implementation.

Block 4 (Assessment §4, DEC-259–263) retains common authoritative instructions with minimal tool-specific adapters and file-first retrieval as comparison priorities; do not create competing knowledge copies, use automatic memory as authority, or migrate existing metadata formats. Historical DEC-262/Q297 established the technical memory gate and workshop exception; DEC-293 replaces them with the current authorized knowledge policy described below. No settings change or baseline amendment; Q298 authorizes private checkpoint preparation only.

Block 5 (Assessment §5, DEC-264–269) separates provider/model-specific configuration and evidence from logical role, task and document semantics. Document actual source/date and applicable plan/model/configuration, approval scope, access and economic assumptions, unresolved eligibility and independent review evidence; distinguish illustrative rates, measured actuals, estimates/commitments and model suitability. At Block 5 the memory gate and workshop exception were unchanged (subsequently superseded by DEC-293); no final technology selection. Q304 authorizes private preparation only.

Block 6 (Assessment §6, DEC-270–275) distinguishes documented mechanisms from actual technical enforcement, applicable quality criteria/results from approved overrides, and exact operation effects from authorization. Record scoped task checkpoint/recovery evidence, not protected data/credentials; public branch publication requires approval. Q310 explicitly confirms the external infrastructure project owns Development Server restoration, while AIDevEnv owns verified task recovery and prerequisite acceptance on available infrastructure; preserve shared evidence ownership. No new backup convention, tool or environment selected. Q310 authorizes private preparation only.

Block 7 (Assessment §7, DEC-276–281) retains reusable logical Environment Profile information/evidence references, not a mandated schema/file or continuous monitoring. Record relevant capability, accountable contributor, source/date/revision, actual verified status, validity and gaps; distinguish historical snapshot/estimate from current measured resource/isolation proof. Preserve external/shared reference outcomes and milestone evidence ownership; operator owns provisioning, monitoring, sizing and server restoration, AIDevEnv owns task recovery/prerequisite verification. Q316 authorizes private preparation only.

Block 8 (Assessment §8, DEC-282–287) applies existing cost and evidence conventions: distinguish reported fixed costs, illustrative versus measured consumption, metered/estimated unreported costs, commitments and actual bills, applicable plan/grant/eligibility, term/date/tax/lag and cash versus noncash credit, optional reserve versus shared limit, and human effort separately. Record licensing independently of price and separately traceable exception/authorization; Q321 B prefers reuse and no added fixed costs and reports existing browser access, not an end-to-end technical proof or paid-client approval. Q322 accepts refined assessment/private preparation only; no new cost ledger schema or requirement.

Block 9 (Assessment §9, DEC-288–292) consolidates the exact three complete setup hypotheses against LA §9.3 group/ID coverage, documentary mechanism versus actual evidence and applicability, costs/effort, exclusions and conditional recommendation; not technical acceptance or final selection. Q326 A approves a focused one-time independent Technology & Economic Review, Q328 A private candidate preparation only. Preserve candidate exact governing base/tree, artifact versions/full hashes, non-authoritative status, independent review report and model/context/authorized-source provenance and actual memory-control limitations per DEC-293. Returned findings require traceable PO disposition and appropriate focused re-review before exact public release approval/integration verification, effective closure and separate Phase 4 invocation. No automatic transition, general review mandate, implementation or settings change.

## 11. Knowledge-policy clarification for the revised private Phase 3 candidate

DEC-293 (Assessment §4.4) applies the same authorized knowledge policy to managed agents, workshops and independent reviewers. Inventory/profile identify task-relevant authoritative artifacts, not access rights; include only applicable instructions, authorized session/task evidence, approved file handovers/review artifacts and explicitly authorized external evidence. Do not retrieve, rely on or promote automatic memories, past chats, unrelated projects or unapproved files. Trace project-specific conclusions to source/ref/path/section/ID; identify gaps instead of inventing facts. Record feasible memory-disablement controls and limitations, not a universal tool/reviewer eligibility test or a guarantee of hidden-state exclusion. Technical data, authorization, security and access enforcement remains mandatory independently of prompts. Preserve original DEC-262/268/291 evidence; their memory-specific portions are superseded by DEC-293. Reviewed 0.9.1, corrected 0.9.2 and 0.9.3 remain private review evidence; release 1.0.0 becomes authoritative only after explicit approval and verified exact GitHub integration; compact Instructions 0.4.2 observed in reviewer and coordinator sessions, without settings-store/technical isolation proof. The separately invoked, different-model source-grounded review uses the revised procedure with no mandatory memory-off proof; report actual evidence/limitations and stop on missing required sources, unresolvable prohibited influence or mandatory conflict. No publication, change of settings or baseline amendment.

## 12. Phase 3 focused re-review follow-up

Q329–334 A (DEC-294–299) accept original TER-001–010 dispositions. Preserve original independent report bytes and assessment; record separate PO dispositions and focused re-review against frozen 0.9.2. Controlled input assembly for managed agents under AI-05, full implementation/test/affected-documentation freeze and independent review, exact pre-inference route checks, independently recoverable necessary checkpoint artifacts and risk-proportionate evidence apply as clarified in Assessment §§2/4–9; no baseline or authority expansion. Material changes return to earliest affected gate; localized post-review documentation changes need targeted review before exact release approvals. Original and subsequent review reports are distinct. No publication/integration, expense, implementation or phase closure.

**Phase 3 closure clarification, task-specific (DEC-301–304):** Both independent assessment reviews completed and original findings accepted; the PO declined a third independent assessment delta review for the two new Minor and two Observations. Record NOT EXECUTED, not PASS; coordinator checks of the exact localized documentary corrections and release metadata are not independent judgment. Q336 scoped explicit residual-risk acceptance required for this omission, without weakening any mandatory independent implementation/requirements or security gate. Q337 exact public-content authorization and Q338 separate integration/conditional closure require explicit approval and actual verification. Do not generalize this decision into a project-wide review exemption. The [Phase 3 Completion Summary](AIDevEnv_Phase3_Completion_Summary.md) defines the closure contract.
