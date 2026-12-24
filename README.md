# AIDevEnv

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Navigation / README |
| Version | 1.0.17 |
| Last Updated | 2026-12-24 |
| Status | Phase 2 final logical architecture release approved (Q271), effective on verified integration; Phase 1 complete; TASK-001 closed |
| Owner | Majo (Product Owner) |
| Purpose | Provide a concise entry point for human collaborators and AI agents. |

## 1. Project Overview

AIDevEnv is a personal, reproducible, AI-assisted software development environment for independent and explicitly related projects. It is intended to support coordinated AI agents, durable project knowledge and task state, controlled delivery and recoverable project/task information on a separately provided reproducible infrastructure, without requiring a particular AI model, provider, tool or repository architecture.

## 2. Objectives

- Support development from iPad and desktop against the same project context.
- Preserve project knowledge, decisions and task progress independently of individual chat sessions and AI models.
- Support scoped, coordinated specialized agents and human-controlled approvals.
- Keep development, staging and production strictly separated, with agent-free production, deterministic production operations, verified infrastructure prerequisites and sustainable common recurring cost.
- Use AIDevEnv itself as an initial practical reference for documentation and knowledge management.

Detailed requirements, constraints, priorities and acceptance criteria belong in the [Master Requirements](AIDevEnv_Master_Requirements.md), not in this README.

## 3. Project Status

Phase 1 — Requirements Engineering is complete. Requirements Baseline 1.0.0 approved (DEC-125); adapted public edition `v1.0.0-public` preserved. Q149 authority and Q155 independent recovery accepted. Repository Bootstrap closed under Q158 upon verified final integration at main 90b1ebffda66f981b06c66a0b20b1cf88b98cb26 (see [Task Document](AIDevEnv_TASK_001_Repository_Bootstrap.md)). The Product Owner explicitly initiated Phase 2; Block 1 System Context & Boundaries was integrated and verified (Q164, Q168–169). Block 2 Security & Trust Boundaries was integrated and verified (Q182, Q183). Block 3 Project Context & Knowledge was integrated and verified (Q196, Q197). Block 4 Task Lifecycle & Governance was integrated and verified (Q213, Q214). Block 5 AI Orchestration was integrated and verified (Q227, Q228). Block 6 Developer Experience & Interaction was integrated and verified (Q237). Block 7 Infrastructure Interfaces & Cost was integrated and verified (Q249). Block 8 original candidate 0.8.0 (Q256) independently reviewed; Q257–269 dispositions and corrected 0.9.0 independently re-reviewed. Q270/271 accept ARR-001 correction, review result and final Logical Architecture Baseline 1.0.0 release; effective only on verified exact integration. See [Architecture Review](AIDevEnv_Phase2_Architecture_Review_Report.md), [Focused Re-Review](AIDevEnv_Phase2_Architecture_ReReview_Report.md) and DEC-221–237. GitHub main remains the authority. See [Phase 2 Completion Summary](AIDevEnv_Phase2_Completion_Summary.md) for conditional closure and [approved Phase 3 Starter Prompt](AIDevEnv_Phase3_Starter_Prompt.md) (blocked until effective closure and explicit PO initiation). See [Logical Architecture](AIDevEnv_Logical_Architecture.md) for current scope and block status, and the [Phase 2 Decision Log](decisions/AIDevEnv_Phase2_Decision_Log.md) for the recorded choices. No implementation or later phase authorization.

## 4. Getting Started

1. Read this README to understand the project and current scope.
2. Consult the [Project Inventory](PROJECT_INVENTORY.md) for artifact purpose and authority, and the AI-oriented [Project Profile](PROFILE.md) for targeted context selection; select relevant material.
3. Follow the [Documentation Rules](DOCUMENTATION_RULES.md) for maintaining project files.
4. Read the relevant current requirements, confirmed decisions and open issues before proposing changes.
5. Read the [Phase 1 Completion Summary](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Phase1_Completion_Summary.md) and [Repository Bootstrap Task Document](AIDevEnv_TASK_001_Repository_Bootstrap.md) as applicable for release/closure evidence; for Phase 2 release recovery verify the [Phase 2 Completion Summary](AIDevEnv_Phase2_Completion_Summary.md), Logical Architecture and Phase 2 Decision Log. Use the approved [Phase 3 Starter Prompt](AIDevEnv_Phase3_Starter_Prompt.md) only after verified effective closure and explicit PO initiation. Do not restart completed phases or repeat accepted workshop decisions. Obtain approval before altering scope or undertaking execution.
6. Historical review evidence: [Judge Report](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Requirement_Judge_Report.md) (adapted public copy omitting only internal Space identifiers; original historical report unchanged in Space) and [review instructions](AIDevEnv_Requirement_Judge_Starter_Prompt.md) for candidate 0.11.0. The [Task Requirements Review](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_TASK_001_Requirements_Review.md) remains original independent evidence; its historical pending status is superseded by the current task approval record Q119, not by rewriting the reviewer’s report.

The ChatGPT project remains the workshop environment. The authority transition under Q149 was verified on 2026-12-20 at commit a07f411a083b1f839f5fc9533bc0f6f8810d8b0c. The single current authority is https://github.com/HVboom/AIDevEnv on verified governing main. ChatGPT Space /AIDevEnv is historical only; preserve historical revisions and separately authorized restricted evidence. Verify current ref/commit, artifact revisions and approvals before acting; stop on uncertainty, never fall back to Space as current authority. Initialize with this README, Inventory, PROFILE and relevant policies and Task Document. [Project Instructions](AIDevEnv_ChatGPT_Project_Instructions.md) 0.3.0 is the approved compact settings payload; independent fresh-session application verified with limitations accepted Q155.

## 5. Project Documentation

The [Project Inventory](PROJECT_INVENTORY.md) is the catalogue of project artifacts and their purpose. The core requirements, decision, issue and change documents are linked from that inventory. [Repository maintenance scripts](scripts/README.md) are local reusable tools, not product implementation or execution authorization. Phase-specific decision records now reside in `decisions/` (continuous DEC IDs); one cross-phase Open Issue Log remains active. Historical original reports retain their prior relative links: consult the pinned pre-move revision when following those links. [PROFILE.md](PROFILE.md) is a compact AI-oriented knowledge map, distinct from Product and User Documentation. Living Product Documentation and User Documentation are distinct future deliverables; this README and the approved Requirements Baseline do not replace them.

## 6. Working Principles

- Discuss in German; maintain project documentation in English unless explicitly agreed otherwise.
- Distinguish requirements, proposals, assumptions, constraints and confirmed decisions.
- Keep stable identifiers and historical records; do not silently change an approved decision.
- Ask numbered clarification questions, wait until the product owner confirms answers are complete, and seek explicit approval for each workshop block.
- Do not implement, modify repositories or infrastructure, or change production without separate explicit approval.

## 7. Related Projects

HVMcpServer Project Checkpoint is a reference from a separate parked project, retained unchanged in Space and excluded from this public edition per Q104; no public file link is provided. It is not an approved component of AIDevEnv and must not be resumed without explicit approval. The separate infrastructure provisioning project is an additional pilot; AIDevEnv initially uses the existing development environment after verification of isolation and later migrates to the new environment. Infrastructure provisioning and host migration are external/shared responsibilities (Master Requirements §4.7, §4.11; DEC-099–102). Other applications are prospective beneficiaries; exact project architecture and pilot task selection remain open. No project or repository has been created for infrastructure.
