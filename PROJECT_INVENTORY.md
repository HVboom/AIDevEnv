# AIDevEnv — Project Inventory

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Inventory / Artifact Catalogue |
| Version | 1.0.16 |
| Last Updated | 2026-12-24 |
| Status | GitHub authoritative catalogue — Phase 2 Block 7 checkpoint |
| Owner | Majo (Product Owner) |
| Purpose | Catalogue project artifacts, their purposes, scope, ownership and authority without duplicating their detailed content. |

## 1. Scope and use

This inventory is the current human- and agent-readable catalogue of AIDevEnv artifacts. Use it alongside [PROFILE.md](PROFILE.md) for task-relevant context, not as an access-control list or a substitute for the underlying documents. Names and paths are relative artifact paths of this repository; the phase-specific decision directory is a local convention, not a platform-wide repository topology.

The inventory remains a Markdown catalogue (DEC-028); the authoritative GitHub collection includes the approved MIT LICENSE alongside documentation. Artifact version, approval status and detailed content remain in the artifact itself; do not duplicate that metadata here. Owner denotes current accountability; AI collaborators may draft changes under the product owner's approval.

## 2. Document inventory

| Artifact / Path | Purpose | Document type | Scope | Owner | Authority / Usage |
| --- | --- | --- | --- | --- | --- |
| [LICENSE](LICENSE) | MIT license notice for own publicly released code and documentation | License | AIDevEnv | HVboom | License decision DEC-131; approved published MIT license |
| [README.md](README.md) | Orientation and entry point for people and agents | Navigation | AIDevEnv | Product Owner | Starting point; references authoritative sources rather than duplicating specifications |
| [PROJECT_INVENTORY.md](PROJECT_INVENTORY.md) | Catalogue artifacts, purposes and responsibilities | Inventory | AIDevEnv | Product Owner | Current catalogue; does not grant access or define repository topology |
| [PROFILE.md](PROFILE.md) | Compact AI-optimized project map and relevant knowledge sources | Project Profile | AIDevEnv | Product Owner | Derived context-selection map; references authoritative artifacts; not an access grant or architecture prescription |
| [DOCUMENTATION_RULES.md](DOCUMENTATION_RULES.md) | Local rules and structural conventions for maintaining project documentation | Governance | AIDevEnv | Product Owner | Binding local conventions and confirmed platform-level minimums/defaults; detailed templates and enforcement remain open |
| [AIDevEnv_Master_Requirements.md](AIDevEnv_Master_Requirements.md) | Requirements, constraints, priorities, responsibility, workshop progress and proposed validation | Requirements | AIDevEnv and provisional external/shared dependency references | Product Owner | Approved Requirements Baseline; confirmed decisions retain status; external infrastructure requirements retained pending authorized transfer; no implementation authorization |
| [decisions/AIDevEnv_Phase1_and_Bootstrap_Decision_Log.md](decisions/AIDevEnv_Phase1_and_Bootstrap_Decision_Log.md) | DEC-001–131: decisions and rationale from Phase 1 and Repository Bootstrap | Historical Decision Log | Phase 1 / Bootstrap | Product Owner | Preserved decisions; interpret effective status and explicit later supersession; closed for new entries |
| [decisions/AIDevEnv_Phase2_Decision_Log.md](decisions/AIDevEnv_Phase2_Decision_Log.md) | Phase 2 decisions, rationale and references to earlier decisions | Decision Log | Phase 2 | Product Owner | Current phase decision authority, not implementation authorization |
| [AIDevEnv_Logical_Architecture.md](AIDevEnv_Logical_Architecture.md) | Product-neutral logical design, chapter contracts including task state/authorization/handover/recovery, orchestration/role contracts, developer interaction and independent infrastructure/cost boundaries, responsibilities, traceability and workshop resume point | Logical Architecture | Phase 2 | Product Owner | Accepted content by block subject to controlled persistence; not product implementation or technology selection |
| [AIDevEnv_Open_Issue_Log.md](AIDevEnv_Open_Issue_Log.md) | Open and resolved questions, review phases and resolution references | Governance | AIDevEnv | Product Owner | Authority for tracked open issues and their documented status; not a list of accepted requirements |
| [AIDevEnv_Change_Log.md](AIDevEnv_Change_Log.md) | Changes to the documentation since its initial draft | Traceability | AIDevEnv | Product Owner | Historical record of documented changes; does not override current specifications or decisions |
| [AIDevEnv_Requirement_Judge_Starter_Prompt.md](AIDevEnv_Requirement_Judge_Starter_Prompt.md) | Task-specific instructions for independent document-only candidate review | Review prompt | Phase 1, Block 10 | Product Owner | Approved review task instructions, not a specification or general platform role definition; judge may create separate report only |
| [AIDevEnv_Requirement_Judge_Report.md](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Requirement_Judge_Report.md) | Independent source-only candidate review, findings and evidence | Historical review report | Phase 1 candidate 0.11.0 | Product Owner | Historical independent evidence; adapted public copy removes only internal Space file identities; original unchanged in Space; resolve dispositions through Decision Log |
| [AIDevEnv_Phase1_Completion_Summary.md](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Phase1_Completion_Summary.md) | Phase 1 outcomes, release, findings disposition and handover | Completion summary | Phase 1 | Product Owner | Derived release/handoff summary; requirements/decisions remain authoritative in their own documents |
| [AIDevEnv_Phase2_Starter_Prompt.md](AIDevEnv_Phase2_Starter_Prompt.md) | Context initialization and logical architecture workshop instructions | Workshop starter prompt | Phase 2 | Product Owner | Phase 2 initiation completed; resume with current Logical Architecture and active phase Decision Log; no technology/implementation authorization |
| [AIDevEnv_TASK_001_Repository_Bootstrap.md](AIDevEnv_TASK_001_Repository_Bootstrap.md) | Persistent task definition, progress, task decisions, approvals, evidence and handover for the Repository Bootstrap reference task | Provisional Task Document | AIDevEnv-TASK-001 | Product Owner | Closed TASK-001 record and historical evidence, including recovery dispositions; effective Q158 closure verified; provisional, not a platform-wide standard |
| [AIDevEnv_TASK_001_Requirements_Review.md](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_TASK_001_Requirements_Review.md) | Independent task requirements review and authorized follow-up evidence | Independent Task Review Report | AIDevEnv-TASK-001 | Product Owner | Independent review evidence and handover; not requirements approval or execution authorization; preserve the original assessment and trace dispositions in the Task Document |
| [AIDevEnv_TASK_001_Implementation_Review.md](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_TASK_001_Implementation_Review.md) | Independent implementation review of initial exact candidate; findings, evidence and recommendation | Independent Implementation Review Report | AIDevEnv-TASK-001 | Product Owner | Original independent report, not approval or access grant; dispositions and actual execution in continuing Task Document |
| [AIDevEnv_TASK_001_Post_Transition_Recovery_Review.md](AIDevEnv_TASK_001_Post_Transition_Recovery_Review.md) | Independent post-transition recovery, findings and evidence | Historical independent review report | AIDevEnv-TASK-001 | Product Owner | Original report unchanged, Q156; preserve independent findings; dispositions Q155 in Task Document; not approval or authorization. Original reviewer format retained for provenance |
| [AIDevEnv_ChatGPT_Project_Instructions.md](AIDevEnv_ChatGPT_Project_Instructions.md) | Versioned compact ChatGPT project instructions for reproducible context initialization, controlled repository write-back and critical sparring | Governance / Project Instructions | AIDevEnv | Product Owner | Approved payload 0.3.0 Q150; independent fresh-session verification accepted with limitations Q155; metadata revision 0.3.1 does not require reapplication; not authorization or a platform-wide template |

**Historical navigation:** Original independent review reports, Phase 1 release summary and closed Task Document retain their original bytes and prior relative paths. Use the linked pre-move commit for those historical sources when resolving their old Decision Log references; current decision paths above are authoritative for current work. No duplicate redirect file or replacement historical report.

**Private review transport:** Prior temporary Git bundles remain in historical Space. Subsequent private transport copies are outside the authoritative repository and are not current documentation; no Space writes. See Task Document for evidence and disposition.

**Excluded historical reference (not a file in this public collection):** HVMcpServer_Project_Checkpoint.md remains unchanged in the authorized Space location /AIDevEnv, Q104. It belongs to a separate parked project; do not reactivate or infer access. See the Task Document publication manifest. Private review bundles are temporary task evidence, never part of the public Git tree or an additional documentation authority.

## 3. Repository maintenance tools

Local reusable tools integrated and verified under Q170–173/Q182–183; not AIDevEnv product implementation, platform-wide topology or authority to execute. Retrieve only for relevant maintenance tasks.

| Artifact / Path | Purpose | Type | Scope | Owner | Authority / Usage |
| --- | --- | --- | --- | --- | --- |
| [scripts/README.md](scripts/README.md) | Script conventions, index and navigation | Tool governance | Local repository maintenance | Product Owner | Approved local conventions; no execution grant |
| [scripts/git/publish_checkpoint.sh](scripts/git/publish_checkpoint.sh) | Reproduce approved patch/tree and publish/integrate via authorized Git | Deterministic tool | Local checkpoint transport | Product Owner | Exact approved manifest and explicit apply required |
| [scripts/git/publish_checkpoint.md](scripts/git/publish_checkpoint.md) | Manifest contract, prerequisites, verification and recovery | Tool documentation | Local checkpoint transport | Product Owner | Companion tool documentation; limitations preserved |
| [scripts/test/git/publish_checkpoint_test.sh](scripts/test/git/publish_checkpoint_test.sh) | Disposable local fixture verification | Tool tests | Local checkpoint transport | Product Owner | No live repository access; not product acceptance evidence |

## 4. Potential inventory categories

The current inventory covers existing artifacts only. Planned educational reference material (Q167) is Desired / Future Extension for project documentation, not a product requirement. Proposed path `examples/ai-interactions/` is non-authoritative, excluded from normal context retrieval, accessible only for explicitly authorized learning/analysis; no such folder or artifacts exist or are authorized for publication. See Documentation Rules §9. The separate infrastructure provisioning project is an additional planned pilot and external/shared dependency, not an existing artifact or repository. Its own authoritative documentation and transfer of referenced requirements are pending separate authorization (DEC-099–102, OI-026). AI-oriented PROFILE.md is distinct from the inventory; possible future dedicated profile files (e.g. .profile/) are an architecture option under OI-025. Possible future categories for review are repositories, agent definitions, prompts and templates, project dependencies, infrastructure and services, and quality/test artifacts. Inclusion of these categories and any machine-readable representation is subject to later requirements and architecture review. Do not create placeholder entries for artifacts that do not exist. The historical Judge report and Phase 1 completion artifacts are included at release (DEC-106–108, DEC-125).

## 5. Maintenance

Update this inventory when an artifact is introduced, retired, renamed, moved or its purpose, scope, responsibility or authority changes. Do not duplicate per-document content, approval status or version numbers. Maintain references relative to the logical document collection and record material changes in the Change Log. Preserve historical context in the applicable log.
