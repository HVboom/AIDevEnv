# AIDevEnv

> **IMPORTANT SECURITY DISCLAIMER — NO SECURITY ASSURANCE**
>
> Security-related materials are provided AS IS, may be unsafe, and must not be relied on as security advice or a guarantee. Seek independent qualified assessment and test in your own environment. **USE AT YOUR OWN RISK.** Read the full [Security Disclaimer](SECURITY_DISCLAIMER.md) before using security-related material. The [MIT License](LICENSE) remains unchanged.

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Navigation / README |
| Version | 1.0.40 |
| Last Updated | 2026-12-31 |
| Status | Phase 4 active; Blocks 1–5 workshop decisions accepted; pilot, economic and staged acceptance strategy specified, no final technology selection or pilot execution. |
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

**Phase 3 closure.** The [recorded outcome](AIDevEnv_Change_Log.md#phase-3-release-outcome) confirms closure under the [original conditions](AIDevEnv_Phase3_Completion_Summary.md). Before relying on it, check the [evidence required for this revision](DOCUMENTATION_RULES.md#52-checkpoints-and-recovery). A verified branch may support scoped recovery while `main` still governs. The [Technology & Economic Assessment](AIDevEnv_Technology_and_Economic_Assessment.md) records a dated comparison. Technology selection and pilot execution remain open.

**Documentation.** The [WP3 outcome](AIDevEnv_Change_Log.md#wp3-integration-outcome) establishes the [rules in force](DOCUMENTATION_RULES.md#1-applicability). The [WP4 outcome](AIDevEnv_Change_Log.md#wp4-integration-outcome) confirms the corrections to navigation, dated evidence and issue routing. See [Open Issue Log §14](AIDevEnv_Open_Issue_Log.md#14-final-current-issue-disposition--baseline-100) for outstanding decisions, evidence and external responsibilities.

**TASK-002 closed.** The [verified closure outcome](AIDevEnv_Change_Log.md#task-002-final-integration-and-closure) preserves the preceding delivery evidence. The [task record](AIDevEnv_TASK_002_Documentation_Consolidation.md) is retained for authorized evidence/history.

**TASK-003 closed.** The [verified outcome](AIDevEnv_Change_Log.md#task-003-final-integration-and-closure) establishes effective DEC-308–310, Baselines and Documentation Rules 1.1.0 after exact approved integration; actual instruction receipt and scoped local standing grant have distinct predicates. The [task record](AIDevEnv_TASK_003_Quality_Gates_Workflow_Automation.md) retains the conditional preparation history. No product runtime proof.

**Phase 4 active.** Explicit PO initiation on 2026-12-30 after verified prerequisites; see [Architecture and Pilot Specification](AIDevEnv_Phase4_Architecture_and_Pilot_Specification.md) and [Phase 4 Decision Log](decisions/AIDevEnv_Phase4_Decision_Log.md). The independent infrastructure project is the primary realistic isolated pilot with adaptive evidence scope. Block 2 prefers native VS Code / GitHub Copilot, conditional alternatives only for demonstrated gaps or justified benefits, and economical eligible model access. Block 3 defines the tentative versioned project installation, optional shared standards, native agents/skills/hooks, GitHub Issues backlog, separate Request/Result contracts, adaptive workspaces and proportionate recovery. Block 4 specifies the first pilot development task (reproducible DigitalOcean droplet provisioning component without actual cloud effects), controlled existing-host bootstrap, staged M1/M2 and targeted acceptance evidence. Block 5 defines flexible common budget/reserve, provisional pilot allowance, economic warning/stop, cost/quality/effort measures and scoped reviewer suitability criteria, sequential-first Initial prioritization with no silent Desired deferrals. Next: final specification consolidation and independent review. Final technology, actual task implementation and live checks remain conditional or separately authorized. The approved [requirements](AIDevEnv_Master_Requirements.md) and [logical architecture](AIDevEnv_Logical_Architecture.md) remain the product baselines.

## 4. Getting Started

1. Read this README to understand the project and current scope.
2. Consult the [Project Inventory](PROJECT_INVENTORY.md) for artifact purpose and authority, and the AI-oriented [Project Profile](PROFILE.md) for targeted context selection; select relevant material.
3. Follow the [Documentation Rules](DOCUMENTATION_RULES.md) for maintaining project files.
4. Read the relevant current requirements, confirmed decisions and open issues before proposing changes.
5. Recover the active task from verified records and applicable approvals. If required evidence is missing, stop the dependent action. A prior starter prompt or a recorded plan cannot authorize execution.
6. For historical release, review or bootstrap evidence use the [catalogue](PROJECT_INVENTORY.md#2-document-inventory) and its pinned routes. Use the [current Phase 4 specification](AIDevEnv_Phase4_Architecture_and_Pilot_Specification.md) for recovery; the [Phase 4 starter](AIDevEnv_Phase4_Starter_Prompt.md) is consumed and retained as original assignment evidence.

The ChatGPT project is the workshop. Verified GitHub `main` governs under Q149. Space is historical. Check the [instructions](AIDevEnv_ChatGPT_Project_Instructions.md) and their [evidence limits](PROFILE.md#4-artifact-routing). Stop on unresolved authority or revision conflicts.

## 5. Project Documentation

The [Project Inventory](PROJECT_INVENTORY.md) is the catalogue of project artifacts and their purpose. The core requirements, decision, issue and change documents are linked from that inventory. [Repository maintenance scripts](scripts/README.md) are local reusable tools, not product implementation or execution authorization. Phase-specific decision records now reside in `decisions/` (continuous DEC IDs); one cross-phase Open Issue Log remains active. Historical original reports retain their prior relative links: consult the pinned pre-move revision when following those links. [PROFILE.md](PROFILE.md) is a compact AI-oriented knowledge map, distinct from Product and User Documentation. Living Product Documentation and User Documentation are distinct future deliverables; this README and the approved Requirements Baseline do not replace them.

## 6. Working Principles

- Discuss in German; maintain project documentation in English unless explicitly agreed otherwise.
- Distinguish requirements, proposals, assumptions, constraints and confirmed decisions.
- Keep stable identifiers and historical records; do not silently change an approved decision.
- Ask numbered genuine decisions, prefer interactive options and free-text/numbered fallback, and wait until the PO confirms answers complete. Selection alone is not approval. Follow effective scoped grants and applicable controls; no routine per-block confirmation under the successor.
- The [Security Disclaimer](SECURITY_DISCLAIMER.md) is a mandatory documentation standard for applicable projects, not a security or legal assurance and not permission to weaken security controls.
- Explicit effective task, publication/integration and technical authority remain distinct; no infrastructure or production change without separate approval. Verify exact effects, use targeted context refresh, and never infer authority from a candidate.

## 7. Related Projects

HVMcpServer Project Checkpoint is a reference from a separate parked project, retained unchanged in Space and excluded from this public edition per Q104; no public file link is provided. It is not an approved component of AIDevEnv and must not be resumed without explicit approval. The separate infrastructure provisioning project is the selected primary pilot (Phase 4); AIDevEnv initially uses the existing development environment after verification of isolation and later migrates to the new environment. Infrastructure provisioning and host migration are external/shared responsibilities (Master Requirements §4.7, §4.11; DEC-099–102). Other applications are prospective beneficiaries; the first pilot task is specified in the [Phase 4 specification §4](AIDevEnv_Phase4_Architecture_and_Pilot_Specification.md#4-concrete-infrastructure-pilot-and-acceptance-specification); exact infrastructure project requirements, implementation and effects remain separately authorized. No project or repository has been created for infrastructure.
