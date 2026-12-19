# AIDevEnv — Independent Requirement Judge Report

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Independent Phase 1 requirements review report |
| Version | 0.1.1 |
| Last Updated | 2026-12-19 |
| Status | Adapted public copy of historical independent review — not approved baseline |
| Owner | Majo (Product Owner) |
| Purpose | Assess the candidate for explicit requirements release and determine whether a successor can review it from the documents alone. |
| Review date | 2026-12-19 |
| Reviewer model | Codex, GPT-6 family. Exact variant and any difference from the workshop model are unverified. |
| Reviewed candidate | Baseline Candidate 0.11.0, Phase 1, Block 10 |
| Review authority | DEC-107–108 and the approved Requirement Judge Starter Prompt, version 0.11.0 |

**Public-edition note:** Original independently authored report version 0.1.0, Space revision 0, preserved unchanged in /AIDevEnv. This publication adaptation under Q105/Q108 removes 18 internal Space file identifiers only (plus this explicit provenance note and version/status metadata). The original logical paths, source revisions, evidence, substantive findings, dates and approval context are preserved. This is not a new independent review.

## 1. Executive summary

**Ready after resolution of specified findings.** I recommend withholding the 1.0.0 requirements release until the Product Owner has settled two points in the existing Requirements Workshop.

1. **RJ-001 — What can be accepted on the current host?** AIDevEnv can be set up and validated there after isolation is verified and setup is authorized. It remains unclear whether the first usable solution can also be formally accepted while mandatory migration outcomes are outstanding. Define which obligations remain due at the later migration milestone.
2. **RJ-002 — When does migration spending require separate approval?** COST-11 and the proposed AC-86 evidence suggest different approval triggers. The difference matters even for a migration that stays within CHF 150. Agree one trigger and apply it consistently.

| Blocker | Major | Minor | Recommendation | Total | Prevent release in this assessment |
| ---: | ---: | ---: | ---: | ---: | --- |
| 1 | 8 | 5 | 2 | 16 | RJ-001 and RJ-002 |

The candidate is sufficiently self-contained to review. All **150** requirements are classified and each has a direct link to at least one of the **90** proposed acceptance scenarios. A link can still point to evidence that would pass even if part of the requirement failed. The most consequential examples concern spending limits, stopping work, environment-specific authorization, recovery, model replacement, device parity and control of shared policies.

All required documents and all requirement families were covered. The remaining findings can be assigned to the indicated phases after workshop assessment. The review did not independently verify products, providers, source repositories, infrastructure, prices or deployed behavior. No scenario or test was run. The findings express reviewer judgement and confer no approval.

## 2. Source register and method

I resolved the exact paths in the authoritative Space folder `/AIDevEnv`. I read the README, Inventory and Profile first, followed by the review instructions and the underlying documents. Each complete read matched the listed persistent file ID, stored file ID, revision and size. I checked each document header and the end of each read. All nine documents were dated 2026-12-19. I rechecked their identities, revisions, sizes and modification times in Space immediately before issuing this report. All nine were unchanged. The output path was unoccupied.

The first identifier in each row is the persistent Space file identity. The second identifies the observed stored file. Storage revisions are independent of document versions. Line numbers refer to the listed revisions and include the headers.

| Key and exact authoritative path | File identities | Storage revision | Document version | Authority and approval at review | Content actually reviewed | Result |
| --- | --- | ---: | --- | --- | --- | --- |
| **R** [/AIDevEnv/README.md](README.md) | `[internal Space identifier omitted]`<br>`[internal Space identifier omitted]` | 9 | 0.11.0 | Active Phase 1 navigation. Overall release pending. | §§1–7, lines 1–56 | Verified |
| **I** [/AIDevEnv/PROJECT_INVENTORY.md](PROJECT_INVENTORY.md) | `[internal Space identifier omitted]`<br>`[internal Space identifier omitted]` | 3 | 0.11.0 | Active project catalogue. Authority and intended use by artifact. | §§1–4, lines 1–40 | Verified |
| **P** [/AIDevEnv/PROFILE.md](PROFILE.md) | `[internal Space identifier omitted]`<br>`[internal Space identifier omitted]` | 6 | 0.11.0 | Derived reference profile. Candidate only. | §§1–5, lines 1–91 | Verified |
| **J** [/AIDevEnv/AIDevEnv_Requirement_Judge_Starter_Prompt.md](AIDevEnv_Requirement_Judge_Starter_Prompt.md) | `[internal Space identifier omitted]`<br>`[internal Space identifier omitted]` | 0 | 0.11.0 | Approved task instructions. Governs this review only. | §§1–7, lines 1–80 | Verified |
| **G** [/AIDevEnv/DOCUMENTATION_RULES.md](DOCUMENTATION_RULES.md) | `[internal Space identifier omitted]`<br>`[internal Space identifier omitted]` | 6 | 0.11.0 | Approved local rules and common minimums/defaults. Detailed enforcement open. | §§1–8, lines 1–121 | Verified |
| **M** [/AIDevEnv/AIDevEnv_Master_Requirements.md](AIDevEnv_Master_Requirements.md) | `[internal Space identifier omitted]`<br>`[internal Space identifier omitted]` | 11 | 0.11.0 | Accepted Blocks 1–9 and questions 77–81. Overall baseline pending. | §§1–12, including §§3.1–3.4, classification, §§4.1–4.11, diagram, lifecycle, layers, all of §8 including §§8.1–8.2 and the resume prompt, lines 1–839 | Verified |
| **D** [/AIDevEnv/AIDevEnv_Decision_Log.md](AIDevEnv_Decision_Log.md) | `[internal Space identifier omitted]`<br>`[internal Space identifier omitted]` | 10 | 0.11.0 | Living record. Status applies per decision. | §§1–13, DEC-001–108 including legacy records and refinements, lines 1–217 | Verified |
| **O** [/AIDevEnv/AIDevEnv_Open_Issue_Log.md](AIDevEnv_Open_Issue_Log.md) | `[internal Space identifier omitted]`<br>`[internal Space identifier omitted]` | 10 | 0.11.0 | Living record of open and closed issues. | §§1–13, OI-001–026 including all handoffs, lines 1–193 | Verified |
| **C** [/AIDevEnv/AIDevEnv_Change_Log.md](AIDevEnv_Change_Log.md) | `[internal Space identifier omitted]`<br>`[internal Space identifier omitted]` | 10 | 0.11.0 | Checkpoint history. Current specifications and decisions govern. | Baseline reference and all 11 entries from 0.2.0 through 0.11.0 including 0.2.1, candidate status and next checkpoint, lines 1–371 | Verified |

**Boundaries.** The listed `/AIDevEnv/HVMcpServer_Project_Checkpoint.md` was not opened. I found no boundary dispute requiring its historical contents. The Inventory (I §2), DEC-018, DEC-105 and O §13 establish its parked status. J supplies instructions only. No prior conversations, conversation memory, personal context, external documents, websites or other outside sources were used as evidence. Neither technical isolation nor model or provider independence was verified.

**How to read the evidence.** M §4 is the requirements authority. D supplies decision status and refinements. O supplies current issues and later handoffs. C records history. R, I and P route readers to those sources. G governs documentation. M §§5–7 are illustrative and M §8 contains proposed scenarios. DEC-103 accepted AC-89–90 for the candidate and DEC-104 accepted the validation strategy. Neither establishes successful verification.

## 3. Review coverage

### 3.1 Identity, classification and traceability

I counted definitions separately from references, expanded inclusive ranges and inherited prefixes in lists, and checked references against the defining tables. For example, the reference “AI-01–04, 10” in AC-02 denotes five IDs. I then compared the expected evidence with the obligation, including scope, priority, ownership and later clarifications.

| Check | Observed result |
| --- | --- |
| Requirement definitions in M §§4.1–4.10 | 150 unique IDs in ten gap-free families. All rows contain type, priority, scope, responsibility and an accepted block status. 125 requirements, 22 constraints and 3 preferences. |
| Scenarios in M §8 | AC-01–90 are unique and consecutive. 355 distinct scenario-to-requirement pairs. All 90 scenarios resolve to existing requirements. All 150 requirements have links. Of the 53 with just one link, 43 are Mandatory / Initial. AC-89 covers SCM-01 and AC-90 covers DX-07. |
| Decisions in D | DEC-001–108 are unique and consecutive. 105 Accepted, 3 Deferred (DEC-016–018). The References fields contain 424 distinct decision-to-requirement pairs. Every requirement appears in an accepted decision's references. A broad reference does not establish a separate rationale for every clause. |
| Issues in O | OI-001–026 are unique and consecutive. 25 open and OI-017 closed. The References fields contain 260 explicit issue-to-requirement pairs covering 131 requirements. This excludes general phrases such as “All requirements” in OI-022. I did not count the absence of an open issue on a settled matter as a defect. |
| Reference integrity | No undefined formal requirement, AC, DEC or OI identifier found in the nine inputs. All 44 relative Markdown link occurrences resolve to listed paths, including the parked reference checked by name only. Section references were read in context. See RJ-009 and RJ-012–014 for interpretation risks. |
| Change history | C records 81 requirements at 0.2.0, 150 at 0.10.0 and 150 at 0.11.0. The last checkpoint increased the scenario count from 88 to 90. Current counts agree with C, 0.11.0. Historical text preservation is a recorded claim. Earlier snapshots were outside this review. |

| Priority and scope in M §4 | Internal | External Dependency | Shared | Total |
| --- | ---: | ---: | ---: | ---: |
| Mandatory / Initial | 118 | 9 | 7 | **134** |
| Desired / Initial | 7 | 1 | 0 | **8** |
| Mandatory / Target | 2 | 0 | 0 | 2 |
| Desired / Target | 3 | 0 | 0 | 3 |
| Desired / Future Extension | 1 | 0 | 0 | 1 |
| Optional / Future Extension | 2 | 0 | 0 | 2 |
| **All** | **133** | **10** | **7** | **150** |

The eight Desired / Initial entries are DX-02, DX-03, DX-10, AI-02, AI-06, AI-16, AI-17 and INF-12. DEC-098 requires explicit approval of justified deferrals, including preferences. SCOPE-02 and SCOPE-07 remain Mandatory / Target. DX-13, DX-14 and SCOPE-04 are Desired / Target. COST-08 is Desired / Future Extension. DX-07 and SCM-18 are Optional / Future Extension. No numbered row is classified Out of Scope. The textual boundaries on production access, implementation and multi-user scope still apply.

### 3.2 Requirement areas

The counts below cover every definition in each range. “Links” counts distinct pairs in the Requirements column of M §8. Evidence references in the last column highlight the comparisons most useful to the workshop.

| M section and complete range | Rows | Links | Evidence reviewed and assessment |
| --- | ---: | ---: | --- |
| §4.1 DX-01–14 | 14 | 28 | DEC-030–036, DEC-098 and AC-01, AC-20–26 cover direct work, exceptional intervention, approvals, onboarding and target features. AC-01 leaves same-task parity under-specified. AC-21 is conditional. See RJ-008 and RJ-016. |
| §4.2 AI-01–20 | 20 | 53 | DEC-037–045 and AC-02–03, AC-27–35, AC-49, AC-55 and AC-58 support adaptive logical roles and distinct reviews. Central definition control and provider replacement need stronger evidence. See RJ-007, RJ-009 and RJ-012. |
| §4.3 CTX-01–17 | 17 | 42 | DEC-046–053, DEC-102 and AC-04–06, AC-36–41, AC-64 and AC-70 separate inheritance, declared relationships, task authority and trust. Comparison of alternatives and controlled sharing are weakly evidenced. See RJ-009–010. |
| §4.4 DOC-01–15 | 15 | 20 | DEC-011–012, DEC-025–029, DEC-052–057, G §§3–8 and AC-07–08, AC-40–45, AC-61–62 distinguish specifications, logs, review and onboarding. AC-07 calls for historical evidence but does not show who controls each artifact or how changes are versioned under DOC-08. See RJ-014 and RJ-016. |
| §4.5 TASK-01–18 | 18 | 49 | DEC-058–066, DEC-087 and AC-03, AC-12, AC-46–54, AC-60, AC-63 and AC-75 support state, handover, recovery and reasoned termination. Active work and stale checkpoints need adverse cases. See RJ-004 and RJ-006. |
| §4.6 SCM-01–18 | 18 | 42 | DEC-067–078 and AC-09, AC-15, AC-55–65, AC-72 and AC-89 support branch governance, overrides, partial integration and separate production approval. AC-56 and AC-62 emphasize inherited gaps. Include changed-function regression evidence under SCM-10 in Phase 4. See RJ-004–005 and RJ-012. |
| §4.7 INF-01–14 | 14 | 47 | DEC-085–091, DEC-099–101 and AC-10–12, AC-14–15, AC-73–79, AC-86–87 distinguish provisioning, rebuild, data recovery and cutover. AC-76 omits evidence of versioned inputs. AC-78 omits evidence of affordable expansion. See RJ-001–002, RJ-006 and RJ-010. |
| §4.8 SEC-01–15 | 15 | 38 | DEC-076–084 and AC-10, AC-64–72, AC-74 and AC-77 cover technical denial, synthetic markers, credentials, untrusted context and incidents. AC-10 and AC-65 address production denial more directly than the dependency-aware review in SEC-06. See RJ-005 and RJ-015. |
| §4.9 COST-01–12 | 12 | 21 | DEC-093–098, M §3.3 and AC-13, AC-81–86 and AC-88 cover the shared ceiling, exceptions, cost visibility, stops and proportionality. A plan or delayed statement alone cannot establish the cap. See RJ-002–003 and RJ-010. |
| §4.10 SCOPE-01–07 | 7 | 15 | DEC-019–022, DEC-092, DEC-099–102 and AC-15–19, AC-35, AC-47, AC-53, AC-80 and AC-87 support single-user delivery and non-code work. The initial acceptance boundary and the additional target workflow outcome need clarification. See RJ-001 and RJ-011. |

### 3.3 Cross-cutting assessment

| Dimension | Evidence and judgement |
| --- | --- |
| Completeness | M §§4.1–4.11 cover functional work, operating constraints, recovery, security and cost. DOC-11–15, AI-10, AI-13 and INF-13 address maintainability and extension. Workload limits and actual delivery feasibility remain open under OI-003–009. |
| Consistency and correctness | DEC-087 resolves DEC-062's earlier open loss target. O §§10–11 narrow the original OI-010–012 and OI-015 wording. The candidate requires no fixed loss guarantee, rollback window or additional initial security audit. RJ-001–002 identify unresolved interpretations. |
| Clarity and verifiability | AC-59 and AC-60 specify observable responses to changed revisions and partial failure. AC-01, AC-02 and AC-06 illustrate weaker links. The findings distinguish missing outcomes from detailed test design assigned to Phase 4. |
| Scope and responsibility | Under DEC-099–102 the infrastructure project owns provisioning and host migration. Applications own their recovery. SCOPE-03 is coherent as an internal boundary preserving application ownership. AIDevEnv supplies its own isolation controls, recoverable state and workload needs. |
| Feasibility and proportionality | M §§3.2–3.4 record a 2-vCPU, 3.8 GiB host snapshot, no swap, and approximate CHF 40 + 20 recurring costs. That leaves about CHF 90 before additional recurring costs. Neither the snapshot nor the estimate establishes feasibility at peak demand. Logical roles, Desired / Initial concurrency, manual recovery and existing deployment procedures limit initial complexity. |
| Classification | The classifications reconcile with DEC-023, DEC-098, DEC-100 and DEC-104. SCM-03 mandates that a pull request remain optional. Mandatory context scoping under CTX-17 and COST-12 survives any deferral of AI-06. Mandatory replaceability under AI-10 survives any deferral of AI-02. |
| Safety and governance | M §§4.3–4.8 and DEC-069, DEC-075–084 preserve human authorization, independent reviews, safe persistence and agent-free production. Risk acceptance cannot create access, turn a failed check into a pass, or authorize integration or deployment. Test these boundaries using controlled non-production evidence only. |
| Acceptance and traceability | Twenty AC rows cite more than one priority/scope combination. Apply DEC-104 to the individual obligations. For example, AC-78 includes mandatory capacity and desired concurrency. AC-80 is a target exercise. AC-72, AC-88 and AC-90 cover future capabilities. See §3.4. |
| Phase readiness | M §§8.1–8.2, §§11–12, D DEC-103–108 and O §13 define a gated handoff. Requirements release, future solution acceptance, host setup and live cutover are separate decisions. I recommend resolving RJ-001 and RJ-002 before the first decision. |
| Context independence and handover | R §§3–5, I §§2–4, P §§1–5 and G §§2–8 were sufficient to locate the underlying authority. The review was possible without prior discussions. The limits of historical observations and illustrative instructions are covered in RJ-012–014 and §6. |

### 3.4 What the links establish

A scenario can contribute evidence to several requirements, and an ID reference does not certify every clause. **Twelve Mandatory / Initial IDs occur only in mixed priority/scope scenarios**. They are DX-01, DX-04, DX-05, CTX-17, TASK-01, TASK-05, TASK-11, TASK-13, INF-13, COST-12, SCOPE-03 and SCOPE-06. Preserve their mandatory portions when an adjacent desired or later feature is omitted. For example, approved deferral of both AI-16 and AI-17 removes the corresponding parallel load from AC-78, while representative capacity evidence remains due.

M §8 explicitly assigns AC-11, AC-14, AC-73, AC-74, AC-76 and AC-79 to external outcomes. AC-11 and AC-73 also depend on recoverable AIDevEnv inputs. AC-10, AC-12, AC-15, AC-65, AC-75, AC-77, AC-78 and AC-87 draw on shared evidence. AC-86 is shared spending approval evidence. For AC-13 and AC-81 include the shared cost inputs under COST-01 and COST-06 and, where applicable, COST-11. Reference accountable evidence once and assess each contributor's obligation separately. No validation result is implied.

## 4. Findings

The evidence column records document facts. Risks and severity are reviewer assessments. Actions and phase allocations are proposals. The examples below are hypothetical and use no observed system behavior. “Blocks” refers exclusively to my recommendation on the **1.0.0 requirements release**. All findings require assessment. A “No” allows assigned follow-up without withholding that release.

| Finding ID | Severity | Title | Affected IDs | Source and section | Documented evidence | Impact or risk | Recommended action and reason | Intended phase | Blocks |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **RJ-001** | Blocker | Initial acceptance milestone | SCOPE-01, INF-04, INF-07, INF-09, INF-14, DEC-099–101, DEC-104–105, OI-022, OI-026, AC-15, AC-73, AC-79, AC-87 | M §§4.7, 4.11, 8, 8.1, 11. D §§12–13. O §§12–13 | Initial validation may precede migration. Mandatory initial evidence is due before solution acceptance. INF outcomes are due at applicable milestones. | Two readers could give opposite acceptance decisions for the same verified current-host delivery. | Define what may be signed off before migration and how outstanding obligations remain enforceable. See §4.1. | 1 | Yes |
| **RJ-002** | Major | Migration spending approval trigger | COST-01, COST-11, INF-07, INF-14, DEC-093–094, OI-005, OI-011, AC-81, AC-86 | M §§3.3, 4.7, 4.9, 8. D §12. O §12 | COST-11 and DEC-094 address exceeding the recurring limit. AC-86 asks for separate approval of additional migration costs without that qualification. | A migration within budget might incur an unapproved expense or an unnecessary approval step. | Confirm one authorization trigger and align the scenario and budget text. See §4.2. | 1 | Yes |
| **RJ-003** | Major | Spending cap under delayed reporting | COST-01, COST-03, COST-07, COST-09, DEC-093, DEC-095, DEC-096, OI-005, AC-13, AC-81–83 | M §§3.3, 4.9, 8. O §12 | AC-81 checks a plan. AC-83 checks restrictions at the limit and records latency. Neither shows the outcome when apparent headroom is already committed. | A late stop may look compliant while total normal recurring spend exceeds the cap. | Require evidence of control before new paid work and reconciliation afterwards. See §4.3. | 2–4 | No |
| **RJ-004** | Major | Stopping work after termination or revocation | TASK-15, TASK-18, SCM-11, SCM-17, SEC-08, DEC-066, DEC-075, OI-012, OI-024, AC-51, AC-54, AC-63 | M §§4.5–4.6, 4.8, 8. D §§8–9 | AC-54 checks recorded termination. AC-63 checks revocation for subsequent tasks. Neither observes pending activity on the affected task. | Work may continue or resume on invalid authority even though records appear correct. | Define the effect on pending, active and recovered steps and preserve already produced evidence. See §4.3. | 2 and 4 | No |
| **RJ-005** | Major | Environment and action approvals | SCM-07, SCM-13, SEC-04, SEC-06, SEC-09, SEC-13, DEC-077–081, OI-007, OI-015, AC-10, AC-15, AC-59, AC-65, AC-69 | M §§4.6, 4.8, 8. D §10 | AC-69 uses an action outside scope. AC-65 denies an agent and rehearses an approved path. Neither varies the staging policy or withholds a required approval inside an otherwise authorized task. | A broad task grant or an integration decision could accidentally suffice. | Exercise contrasting staging policies and separate approval denials in a safe rehearsal. See §4.3. | 2 and 4 | No |
| **RJ-006** | Major | Recovery without the original host | TASK-03, TASK-14–16, INF-04, INF-08, DEC-063, DEC-085, DEC-087, OI-010, OI-012, OI-026, AC-11, AC-12, AC-50–52, AC-73, AC-75 | M §§4.5, 4.7, 8. O §§11–12 | Workspace loss and a fresh host are covered. Expected evidence does not explicitly rule out reliance on the old host or exercise inconsistent recovered work and approval revisions. | A successful rehearsal could hide a missing externally recoverable result or permit stale work. | Show recovery from independent inputs and a safe response to conflicting revisions. See §4.3. | 2 and 4, then external validation | No |
| **RJ-007** | Major | Model override versus replacement | AI-02, AI-03, AI-08, AI-10, AI-15, DEC-042, OI-004, AC-02, AC-30, AC-49, AC-67 | M §§4.2, 8. O §§6, 10 | Two models may share a provider. AC-02 and AC-30 show configuration and override. AC-49 checks continuity but omits AI-10 from its references. | Successful configuration could mask dependence on provider-specific task semantics or documentation. | Demonstrate portability separately from multi-provider support. See §4.3. | 2–4 | No |
| **RJ-008** | Major | Equivalent access to the same task | DX-01–05, DX-10, DEC-030–032, OI-003, AC-01, AC-03, AC-21, AC-24 | M §§4.1, 8. O §5 | The only explicit AC for DX-01, DX-04 and DX-05 opens the same project and checks broad workflow access. AC-21 depends on desired continuation. | Both clients could pass while showing different task state or requiring a manual workspace exchange. | Compare one persisted task and its evidence in both directions without depending on disconnected execution. See §4.3. | 3–4 | No |
| **RJ-009** | Major | Control of shared knowledge | AI-13, CTX-07–08, CTX-10, CTX-13, DEC-047, DEC-050, DEC-102, OI-013–014, AC-06, AC-27, AC-36, AC-39, AC-44 | M §§4.2–4.3, 7–8. G §7. D §§7, 12 | AC-06 resolves inheritance and AC-27 checks role coverage. M §7 lists declarations at parent level. CTX-10 assigns ownership to the dependent project. | Local work might change a sibling’s rules or create a second authoritative declaration without failing these checks. | Make the derived parent view explicit and show local changes staying local until separately approved. See §4.3. | 2 and 4 | No |
| **RJ-010** | Minor | Missing evidence of design comparisons | CTX-03, COST-06, INF-10, INF-13, DEC-046, DEC-088, DEC-090, DEC-093, OI-001, OI-008–009, AC-06, AC-13, AC-76, AC-78, AC-81, AC-87 | M §§4.3, 4.7, 4.9, 8, 11. C 0.5.0 | AC-06 is the only link for CTX-03. Rule resolution cannot establish that alternative representations were compared. Cost and provisioning scenarios also omit parts of the documentary evidence. | Design and operational obligations could disappear from a runtime checklist. | Reference the topology comparison, alternative costs and operational effort, versioned prerequisites and capacity expansion assessment beside the relevant ACs. | 2–4 and infrastructure handoff | No |
| **RJ-011** | Minor | Additional target workflow capability | SCOPE-06–07, AI-20, TASK-11, TASK-17, DEC-045, DEC-059, DEC-065, OI-020, AC-16, AC-35, AC-47, AC-53 | M §§4.5, 4.10, 8. O §12 | All four AC rows citing SCOPE-07 mix target scope with initial duties. The initial minimum is explicit. The additional target outcome is unclear. | A reader could pull target work forward or mark it complete from initial evidence. | Give one example of a target-only outcome when refining OI-020. Preserve the existing minimum and classifications. | 2, revisit at target | No |
| **RJ-012** | Minor | Illustrative approval sequence | AI-18, TASK-02, TASK-12, SCM-09, DEC-039, DEC-060, OI-012, OI-024, AC-33, AC-48, AC-55 | M §§4.2, 4.5–4.6, 6, 8 | Step 2 persists an approved plan before step 3 records authorization. The example does not show the mandatory independent requirements review before approval. | Copying the example could shift review until after work starts. | Show draft, review, then approval before implementation. Keep combined interaction traceable as two approvals. | 1 editorial or 2 | No |
| **RJ-013** | Minor | Current facts versus older pointers | DX-11, AI-20, SEC-12, DEC-077, DEC-086, DEC-101, OI-007, OI-010, OI-015, AC-65, AC-77 | M §§3.2–3.4, 4.1–4.2, 4.8, 12. P §§3, 5 | §3.4 gives earlier capability observations without dated evidence pointers. Several current paragraphs still send the reader to completed Blocks 3–8. §12 abbreviates the existing-host prerequisite. | A successor could rely on old capabilities or assume isolation has already been verified. | Mark historical observations and unavailable provenance, point to the current issues and state that isolation evidence is still required before setup. | 1 handoff and 3 validation | No |
| **RJ-014** | Minor | Current log conventions | DOC-04–07, DOC-12, DEC-054, DEC-103–108, OI-014, OI-022, AC-07 | M §4.4. G §§3–4. D §§1, 13. O §§1–3, 13 | M lists a decision title and timestamp. G and current decision tables use a date and decision text. Blocking status is mainly narrative in O. | Reviewers must infer the current convention and reconstruct the release gate from refinements. | Clarify whether decision text and day precision suffice locally. Show current phase and blocking status when refining an issue. Preserve legacy values. | 1 or 2 under OI-014 | No |
| **RJ-015** | Recommendation | Credential boundary example | SEC-07, SEC-10–12, TASK-09, DEC-079–080, OI-004, OI-015, AC-66–68 | M §§4.5, 4.8, 8. G §2 | Controlled credential use and the broad prohibition on secret transfers both apply. The examples do not classify a provider’s own authentication exchange. | A future assessment could assume an undocumented exception or treat authentication and model input as identical. | Document recipient, purpose and allowable evidence in the provider assessment. Keep the prohibition in force. See §4.4. | 2–3 | No |
| **RJ-016** | Recommendation | Urgent onboarding case | DX-12, DOC-10, DOC-14, CTX-15–17, SCM-16, DEC-057, DEC-074, OI-020, OI-025, AC-40, AC-45, AC-62 | M §§4.3–4.4, 4.6, 8. G §7 | Urgent work may precede full consolidation. Adequate understanding and mandatory controls still apply. The scenarios exercise gaps and ordinary onboarding separately. | A pilot could confuse deferred consolidation with permission to act on unknown facts. | Add an urgent case with incomplete knowledge and show the minimum decision evidence, stop condition and retained follow-up. | 4 | No |

### 4.1 RJ-001 — Define what the initial acceptance covers

**Documented facts.** M §4 defines Initial as the first usable release. M §4.7 makes the INF obligations due at the applicable migration milestone. M §§4.11 and 8 expressly allow current-host setup after isolation verification and separately authorized validation before migration. DEC-104 requires Mandatory / Initial validation before acceptance of the initial solution. M §11 places setup in Phase 6 and controlled migration in Phase 7.

**Decision case.** Assume Phase 6 has produced all due internal evidence and isolation has been demonstrated. The new environment is repeatable, but application migration, integrity checks and the separate cutover and retirement approvals in AC-79 are pending. The candidate explains why work can start. It does not tell the Product Owner whether to record *first usable solution accepted* or *pilot validated, acceptance pending*. An unqualified acceptance would hide an unmet mandatory outcome. Requiring cutover solely to obtain that acceptance could make an otherwise usable platform wait on an external project.

**Proposed resolution.** Prefer staged acceptance. Specify that the Product Owner may accept the internal solution once its mandatory outcomes and all prerequisites due for its actual environment are demonstrated. Identify later external/shared obligations by ID, accountable contributor, due milestone and evidence reference. Keep those obligations outstanding and enforce them at the relevant milestone. An outstanding obligation never counts as passed. Keep effective isolation and separate authorization before setup, and application recovery readiness before live cutover.

**Alternative.** Reserve “initial solution accepted” for the combined outcome including the applicable external migration evidence. Record current-host results as interim validation only. This remains compatible with the bootstrap order if stated explicitly. The workshop should choose the meaning before 1.0.0 because it defines the commitment being released. OI-026 and Phase 4 can still determine detailed evidence and sequencing. No host operation or actual acceptance evidence is due for the Phase 1 decision.

### 4.2 RJ-002 — Decide when additional migration cost requires approval

**Decision case.** Assume normal recurring spending of CHF 120 in one month and a temporary CHF 10 overlap. CHF 130 remains within the ceiling. COST-11 does not specify an extra approval in that case, while AC-86 calls for separate approval of additional migration costs. At CHF 145 plus CHF 10 the total is CHF 155. Both readings require a separate spending decision in the latter case. These are illustrative figures, independent of the snapshot in M §3.3.

**Proposed resolution.** Follow the narrower trigger in COST-11 and DEC-094 unless the Product Owner intends a stricter rule. Record all temporary costs separately for visibility. Require explicit separate funding approval before committing to an overlap that would exceed the normal ceiling. If all overlap expenditure requires that approval, make this explicit in the numbered rule. Align M §§3.3, 4.7, 4.9 and AC-86, including whether the phrase “extraordinary expenses” has any scope outside COST-10–11. Financial approval remains distinct from migration, cutover and retirement authorization.

**Why this matters now.** Approval authority is a requirements decision. Provider reporting, thresholds and overlap timing can remain open. Record the chosen interpretation against the affected IDs, including evidence for both examples. The proposed AC wording alone cannot expand the confirmed constraint.

### 4.3 RJ-003–009 — Evidence to request in the assigned phases

These Major findings can be carried forward because the primary obligations already exist. Each proposed observation below distinguishes meaningful compliance from an apparently successful case. The workshop can assign it without choosing a technical solution or approving an additional product feature.

| Finding | Example of discriminating evidence | Reason for later assignment |
| --- | --- | --- |
| RJ-003 | Start with CHF 140 of fixed and reported normal costs, CHF 8 of outstanding commitments and a proposed CHF 5 action. Show why further spend that would bring the month to CHF 153 is withheld. Include unknown or late costs, actual versus estimated totals, no silent downgrade, and a final reconciliation. If compliance cannot be established, record the feasibility gap. | COST-01 and COST-09 set the outcome. OI-005 assigns mechanisms, uncertainty and enforceability to Phases 2–3. Specify how to exercise the controls in the Phase 4 plan. |
| RJ-004 | With one subtask pending and one active, terminate the overall task. Show the last permitted effect, what stopped, which effects had already occurred, what remains unresolved and why an older checkpoint cannot restart terminated work. Separately revoke an override during an active task. Reassess the affected step before it proceeds. | TASK-18, SCM-11 and SCM-17 supply the authority rules. OI-012 and OI-024 own transition and gate behavior. Safe handling of an in-flight action need not imply automatic rollback or immediate cancellation of an irreversible effect. |
| RJ-005 | In a controlled non-production rehearsal, vary staging policy for the same reviewed change. Show that an otherwise authorized task still stops before an unapproved sensitive operation. With integration approval alone, withhold the separate production decision and show denial. Then show the approved human-initiated deterministic path. In a related-project case show dependency-aware review without wider access. | SCM-07, SEC-04, SEC-06, SEC-09 and SEC-13 already define the boundaries. OI-007 and OI-015 own the control model. Use synthetic markers and no live production access. |
| RJ-006 | Reconstruct using agreed external inputs with the old host unavailable to the exercise. Identify the latest coherent checkpoint, source/work revisions, handover, approvals and policies. Present a stale revision or an already integrated repository. Show conflict handling before any repeat action. Measure complete infrastructure duration separately from production data recovery. | DEC-085 and DEC-087 settle the recovery objectives. OI-010, OI-012 and OI-026 own the recovery contract. No fixed interval, maximum loss guarantee or production data recovery within two hours is implied. |
| RJ-007 | Trace a supported replacement through the same task and core documentation. Show that configuration can change while history, task meaning, authorization and cost controls survive. Use architecture evidence for provider replaceability if only one provider is delivered. If AI-02 is delivered, show actual distinct-provider use separately. | AI-10 is mandatory. AI-02 is desired. OI-004 and Phase 3 establish available options. A configuration override alone proves neither portability nor multi-provider delivery. |
| RJ-008 | Start a task on one client, review the same revision and pending decision on the other, inspect source, diff, test evidence, documentation and progress, then exercise the reverse direction. Show direct workspace use without routine archive exchange. Use a persisted pause if DX-10 is deferred. | DX-01 defines equivalent capability. OI-003 assigns compatibility to Phase 3. The evidence can be client-neutral and preserve the preference status of DX-02–03. |
| RJ-009 | Apply an allowed project role adaptation, trace its central source, show no change in a sibling project and refuse weakening of a mandatory rule. Show that a task proposal remains local until an authorized platform change. Trace an aggregated parent view to the dependent project's declaration. | CTX-10 and DEC-047 and DEC-102 settle authority. M §7 is illustrative. OI-013–014 can describe the representation and review trail without a new platform-wide rule. |

### 4.4 Interpretation safeguards

- **RJ-010.** CTX-03 is an architecture comparison obligation identified in C 0.5.0. AC-06 can verify rule behavior after any single choice. Cite a comparison record against CTX-03 and OI-001. For COST-06 use the alternatives evaluation in M §11, including operational effort and limitations. Neither comparison requires a product decision in Phase 1.
- **RJ-011.** Keep task-specific deliverables, completion and applicable approvals under TASK-11 and TASK-17 and AI-20 in the initial scope. The later description should identify the additional outcome intended by SCOPE-07. Do not infer an entire new workflow engine.
- **RJ-012–014.** The illustration in M §6 has lower authority than AI-18 and DEC-060. Similarly, forward references in M §4.1 on critical decisions, §4.2 on adaptive workflows and §4.8 on data handling should point to the current decisions or remaining issues. D §1 explicitly marks legacy precision and missing rationale. Do not backfill unrecorded dates, owners or decisions.
- **RJ-015.** Distinguish use of a controlled credential, visibility of its value and a transfer to a provider. AC-66 must not be read as an exception to SEC-12. If a proposed interaction depends on transferring a secret to an AI provider, treat compliance as unestablished and refer it for explicit assessment. Use only synthetic evidence.
- **RJ-016.** An urgent first task can retain a minimal inventory and profile showing uncertainty, document what is known about the affected area, and leave the consolidation task visible. Where adequate understanding or authorization is missing, urgency alone supplies neither.

## 5. Phase readiness and open issues

**Reviewer release conditions.** Resolve RJ-001 and RJ-002 explicitly and assess the other fourteen findings. The only open issue currently retained for the Phase 1 release decision is **OI-022**. It stays open until explicit release under DEC-105 and O §13. This report does not create new OI records or change their statuses. I found no reason to reopen the language decision or to make later technical design a prerequisite for 1.0.0.

The following grouping accounts for all 26 issue IDs once. The phase shown describes the remaining work after the refinements in O §§5–13. The evidence dependencies in the final column remain subject to their own approvals.

| Issue IDs | Current disposition | Remaining work and boundary |
| --- | --- | --- |
| OI-022 | Open, Phase 1 Block 10 | Product Owner assesses findings and reconciles scope and approval triggers before deciding on release. Closure only with that release. |
| OI-017 | Closed, Block 4 | DEC-054 confirms English as the overridable documentation default. No general legacy translation obligation. |
| OI-001, OI-002, OI-004, OI-005, OI-006, OI-025 | Open, Phases 2–3 | Compare hierarchy, orchestration, models, costs, workspace boundaries and profile lifecycle. Keep logical requirements independent of mechanisms. |
| OI-003 | Open, Phase 3 | Establish actual desktop and iPad compatibility and limits. Do not infer compatibility from the existing IDE description. |
| OI-007 | Open, Phases 2–3 and before setup | Establish effective current-host isolation. Separate users are a starting condition. Lack of proof prevents setup even after a requirements release. |
| OI-008, OI-009, OI-010, OI-011 | Open, external projects with Phase 2–4 input and pre-cutover work | Infrastructure owns repeatable setup, sizing and migration. Application owners supply backup, restoration and integrity evidence. Keep old-host protection, possible divergence, explicit cutover and separate manual retirement decisions. |
| OI-012, OI-013, OI-014, OI-015, OI-020, OI-024 | Open, Phase 2 | Define logical state and recovery, evidence contracts, documentation governance, security, task workflows and quality gates. Keep authorization and quality exceptions distinct. |
| OI-016 | Open, parked, conditional Phase 3 | Assess relevance only if a capability need and authorization exist. DEC-018 and DEC-105 confer no authority to resume HVMcpServer. |
| OI-018 | Open, Phase 4 | Specify pilot tasks and evidence. Infrastructure is an additional pilot. The two cited existing applications remain candidates without an access grant or a required first position. |
| OI-019 | Open, Phases 2–3 | Clarify target operational information and evaluation. Application diagnostics stay with the applications. |
| OI-021, OI-023 | Open, Phase 2 | Preserve target administration boundaries, notifications and overview. Mandatory incident response in SEC-15 remains applicable regardless of DX-13. |
| OI-026 | Open, Phase 2 and separate infrastructure project | Define interfaces, accountable evidence and authorized transfer. Retain INF IDs and authority in M until approved transfer. AIDevEnv contributes state recovery, isolation and workload needs. |

**Feasibility limits.** The logical responsibilities can be described coherently without ten deployed agents, a background scheduler, a billing platform or production AI access (M §§4.1–4.2, 4.8–4.9). Whether the existing host, chosen clients and an affordable provider arrangement can satisfy them together is unknown. Under M §11, Phase 3 should compare the three prescribed cost and productivity alternatives and distinguish subscriptions from API access. Phase 4 should specify evidence for representative intensive usage, including isolation, recovery and cost limits. If a mandatory outcome proves infeasible, return it for a Product Owner decision. A desired-feature deferral is insufficient to change a mandatory outcome.

## 6. Context independence and handover readiness

**Sufficient for this review.** R §3 identified the checkpoint. I §2 resolved document roles. P §§2–5 located capabilities, limits and references. M §§2, 8.2 and 12, D DEC-103–108, O §13 and C 0.11.0 agreed on the current gate and destination of the report. The documents supported a full review without workshop transcripts or access to related projects.

**Limits of the handover.** The two release decisions in §4.1 and §4.2 cannot be settled by inferring intent from the proposed scenarios. M §3.4 records historical observations, including limited read access and failed reachability checks in a particular environment. These establish no current permission, write capability or isolation result. D §1 makes missing historical context explicit. The original question numbers are navigation aids, not evidence for reconstructing unrecorded reasoning. No existing-host validation, service entitlement, specific pilot task or transferred infrastructure specification was inferred.

**Suggested local documentation follow-up.** On the next authorized update, reference each assessed RJ ID from the responsible decision or issue, identify any remaining external evidence owner and update the inventory and navigation to the verified report. Keep the original log descriptions and link their operative refinements. I §3 explicitly anticipates later inventory maintenance. Under DEC-102 and G §7, generalizing this review format or process would require a separate approved AIDevEnv decision.

## 7. Conclusion and Product Owner handoff

Return this report to the existing Requirements Workshop, Block 10, from **question 82** (M §12 and C 0.11.0, Next checkpoint).

1. Verify the current candidate and report identities. Address RJ-001 first, then RJ-002. Record the chosen interpretation and rationale or an explicit alternative for each.
2. Assess RJ-003–016 individually. Record whether to accept, amend, assign or reject each proposal, with a reason and a reference to the responsible issue or decision where applicable.
3. After explicit authorization, reconcile affected requirements, scenario wording, logs and navigation. Recheck the amended links and review any material change to the assessed scope. Keep OI-022 open until the explicit release decision.
4. If the Product Owner releases 1.0.0, follow DEC-106 for the four core documents, consolidated Change Summary, supporting updates and two completion artifacts. Repository transfer and Phase 2 remain separate authorization decisions.

**The Product Owner retains the release decision. This review authorizes no Phase 2 work, implementation, repository operation, project creation, infrastructure change or production access.**
