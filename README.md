# AIDevEnv

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Navigation / README |
| Version | 1.0.30 |
| Last Updated | 2026-12-26 |
| Status | Phase 1 and Phase 2 complete; TASK-001 closed; Phase 3 release 1.0.0 — effective closure conditional upon approved exact integration and verification |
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

Phase 1 — Requirements Engineering is complete: Requirements Baseline 1.0.0 approved (DEC-125); adapted public edition `v1.0.0-public` preserved. Q149 authority transition and Q155 independent recovery accepted; Repository Bootstrap closed under Q158 with verified final integration (see [Task Document](AIDevEnv_TASK_001_Repository_Bootstrap.md)). Phase 2 — Logical Architecture is complete: Blocks 1–7 integrated, Block 8 independently reviewed and corrected; Q270–271 approved final Logical Architecture Baseline 1.0.0. Exact approved release integration and effective closure verified 2026-12-25 at commit [2746251](https://github.com/HVboom/AIDevEnv/commit/2746251f08c5388f01215d5ed365d3b33c09fb90) under [Phase 2 Completion Summary](AIDevEnv_Phase2_Completion_Summary.md) §3; both [Architecture Review](AIDevEnv_Phase2_Architecture_Review_Report.md) and [Focused Re-Review](AIDevEnv_Phase2_Architecture_ReReview_Report.md) preserved; see [Phase 2 Decision Log](decisions/AIDevEnv_Phase2_Decision_Log.md) and DEC-238.

The PO explicitly initiated Phase 3 using the approved [Phase 3 Starter Prompt](AIDevEnv_Phase3_Starter_Prompt.md). Blocks 1–8 accepted and exact integration verified (DEC-246/252/259/264/270/276/282/288). Block 9 accepted Q324–328 (DEC-289–292) for private independent review candidate: A native/file-driven, B OpenCode conditional lead, C native hybrid/thin or LangGraph; no final architecture or pilot. DEC-293 revises the knowledge policy for workshops, managed agents and reviews: mandatory authorized-source use and traceability, technical memory controls preferred not a universal gate, technical security/access and external Development Server restoration responsibility unchanged. Private 0.9.1 reviewed; Q329–334 A (DEC-294–299) authorize private corrected 0.9.2 and focused re-review. [Original review](AIDevEnv_Phase3_Technology_Economic_Review_Report.md) and [focused re-review](AIDevEnv_Phase3_Technology_Economic_ReReview_Report.md) retained byte-for-byte. The latter confirms all ten original findings resolved at assessment depth, with two new Minor findings and two Observations. Q335 A/DEC-300 accepts all verdicts and dispositions; private 0.9.3 corrections prepared and deterministically checked. PO declined the additional independent delta review and requested closure preparation (DEC-301); it was not executed. Conditional residual-risk acceptance and separate publication/integration approvals Q336–338, Decision Log §§13–15. [Technology & Economic Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) §§1–9 and [Phase 3 Decision Log](decisions/AIDevEnv_Phase3_Decision_Log.md) provide comparison and resume. [Phase 3 Completion Summary](AIDevEnv_Phase3_Completion_Summary.md) defines conditional release 1.0.0 and actual verification. Verify explicit Q336–338 and exact approved integration/remote effects before recognizing Phase 3 closure; use [Phase 4 Starter Prompt](AIDevEnv_Phase4_Starter_Prompt.md) only after those prerequisites and explicit PO initiation. This document does not itself grant publication or start the next phase. No technology/contract selection, settings change, implementation, spending or later-phase authorization.

## 4. Getting Started

1. Read this README to understand the project and current scope.
2. Consult the [Project Inventory](PROJECT_INVENTORY.md) for artifact purpose and authority, and the AI-oriented [Project Profile](PROFILE.md) for targeted context selection; select relevant material.
3. Follow the [Documentation Rules](DOCUMENTATION_RULES.md) for maintaining project files.
4. Read the relevant current requirements, confirmed decisions and open issues before proposing changes.
5. Read the [Phase 1 Completion Summary](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Phase1_Completion_Summary.md) and [Repository Bootstrap Task Document](AIDevEnv_TASK_001_Repository_Bootstrap.md) as applicable for release/closure evidence; for Phase 2 release recovery verify the [Phase 2 Completion Summary](AIDevEnv_Phase2_Completion_Summary.md), Logical Architecture and Phase 2 Decision Log. Phase 3 effective prerequisites and explicit PO initiation verified (DEC-238). Use the approved [Phase 3 Starter Prompt](AIDevEnv_Phase3_Starter_Prompt.md), current Technology & Economic Assessment and Phase 3 Decision Log to resume with applicable checkpoint verification. Do not restart completed phases or repeat accepted workshop decisions. Obtain approval before altering scope or undertaking execution. For Phase 3 completion verify the [Phase 3 Completion Summary](AIDevEnv_Phase3_Completion_Summary.md), both Phase 3 reports, decision dispositions and actual release branch/commit/tree before invoking the [Phase 4 Starter Prompt](AIDevEnv_Phase4_Starter_Prompt.md) on explicit PO initiative.
6. Historical review evidence: [Judge Report](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_Requirement_Judge_Report.md) (adapted public copy omitting only internal Space identifiers; original historical report unchanged in Space) and [review instructions](AIDevEnv_Requirement_Judge_Starter_Prompt.md) for candidate 0.11.0. The [Task Requirements Review](https://github.com/HVboom/AIDevEnv/blob/90b1ebffda66f981b06c66a0b20b1cf88b98cb26/AIDevEnv_TASK_001_Requirements_Review.md) remains original independent evidence; its historical pending status is superseded by the current task approval record Q119, not by rewriting the reviewer’s report.

The ChatGPT project remains the workshop environment. The authority transition under Q149 was verified on 2026-12-20 at commit a07f411a083b1f839f5fc9533bc0f6f8810d8b0c. The single current authority is https://github.com/HVboom/AIDevEnv on verified governing main. ChatGPT Space /AIDevEnv is historical only; preserve historical revisions and separately authorized restricted evidence. Verify current ref/commit, artifact revisions and approvals before acting; stop on uncertainty, never fall back to Space as current authority. Initialize with this README, Inventory, PROFILE and relevant policies and Task Document. [Project Instructions](AIDevEnv_ChatGPT_Project_Instructions.md) 0.4.1 is the compact replacement for oversized 0.4.0. PO confirmed successful application and exact current-session text observed (DEC-253); independent settings-store/fresh-session verification not claimed. Compact 0.4.2 payload observed as session instructions in independent review and coordinating session on 2026-12-26; no independent settings-store verification or technical isolation proof; repository alignment conditional upon exact release integration. No settings change requested.

## 5. Project Documentation

The [Project Inventory](PROJECT_INVENTORY.md) is the catalogue of project artifacts and their purpose. The core requirements, decision, issue and change documents are linked from that inventory. [Repository maintenance scripts](scripts/README.md) are local reusable tools, not product implementation or execution authorization. Phase-specific decision records now reside in `decisions/` (continuous DEC IDs); one cross-phase Open Issue Log remains active. Historical original reports retain their prior relative links: consult the pinned pre-move revision when following those links. [PROFILE.md](PROFILE.md) is a compact AI-oriented knowledge map, distinct from Product and User Documentation. Living Product Documentation and User Documentation are distinct future deliverables; this README and the approved Requirements Baseline do not replace them.

## 6. Working Principles

- Discuss in German; maintain project documentation in English unless explicitly agreed otherwise.
- Distinguish requirements, proposals, assumptions, constraints and confirmed decisions.
- Keep stable identifiers and historical records; do not silently change an approved decision.
- Ask numbered clarification questions, prefer interactive choices where available with free-text and numbered-text fallback, wait until the product owner confirms answers are complete, and seek explicit approval for each workshop block. Selection alone is not approval.
- Do not implement, modify repositories or infrastructure, or change production without separate explicit approval.

## 7. Related Projects

HVMcpServer Project Checkpoint is a reference from a separate parked project, retained unchanged in Space and excluded from this public edition per Q104; no public file link is provided. It is not an approved component of AIDevEnv and must not be resumed without explicit approval. The separate infrastructure provisioning project is an additional pilot; AIDevEnv initially uses the existing development environment after verification of isolation and later migrates to the new environment. Infrastructure provisioning and host migration are external/shared responsibilities (Master Requirements §4.7, §4.11; DEC-099–102). Other applications are prospective beneficiaries; exact project architecture and pilot task selection remain open. No project or repository has been created for infrastructure.
