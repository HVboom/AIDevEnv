# AIDevEnv — Project Decision Log

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Continuing project decisions |
| Version | 0.1.0 |
| Last Updated | 2026-12-28 |
| Status | PO decisions recorded for the first transition. Verify applicability under DEC-307. |
| Owner | Majo (Product Owner) |
| Purpose | Preserve decisions whose effect extends beyond a single phase, including decisions between phases. |

## 1. Scope

[Documentation Rules §5.1](../DOCUMENTATION_RULES.md#51-decision-and-issue-routing) governs routing. Use the [Inventory](../PROJECT_INVENTORY.md#2-document-inventory) to find all phase logs. The combined sequence continues after DEC-304. A decision date records the PO decision at day precision. Document publication, integration and actual effects require their own evidence.

## 2. Decisions

| ID | Date | Status | Context | Decision | Rationale | References |
| --- | --- | --- | --- | --- | --- | --- |
| DEC-305 | 2026-12-27 | Accepted | Q342 A · A conditional release cannot record its own subsequent verification. | Carry a verified phase closure into the next regular approved GitHub checkpoint. Until then rely on the authorized matching evidence for dependent closure claims. | Preserve recoverability without an endless series of verification commits or disclosure of private proof. | [Prior outcome](../AIDevEnv_Change_Log.md#phase-3-release-outcome), [recovery](../DOCUMENTATION_RULES.md#52-checkpoints-and-recovery), DEC-304 |
| DEC-306 | 2026-12-27 | Accepted | Q343 A · An enduring decision may arise between phases. | Retain phase logs and add this continuing project log. Share one DEC sequence, route by effect and preserve closed records. | Keep each decision discoverable once without reopening a phase, duplicating rationale or creating a phase prematurely. | Extends DEC-138, [routing](../DOCUMENTATION_RULES.md#51-decision-and-issue-routing), DEC-122 |
| DEC-307 | 2026-12-28 | Approved for scoped first use. General effect conditional. | Q348 A · TASK-002 design 0.4.0 §§4 and 7. The previous §5 synchronized four document revisions and assumed a current phase log. | Adopt the local type, maintenance, recovery and transition rules for the specified first set. Broader AIDevEnv effect requires separately approved and verified integration on governing main. | Avoid unrelated version changes while retaining history, meaningful review and recovery. A branch alone cannot establish the new project policy. | DEC-305, DEC-306, [applicability](../DOCUMENTATION_RULES.md#1-applicability), [TASK-002 scope](../AIDevEnv_TASK_002_Documentation_Consolidation.md#3-first-change-set) |
