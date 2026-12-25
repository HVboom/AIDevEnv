# AIDevEnv — Technology & Economic Assessment

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Technology and economic assessment |
| Version | 0.1.0 |
| Last Updated | 2026-12-25 |
| Status | Block 1 framework accepted (Q272–278); private checkpoint prepared subject to exact publication/integration approval and verification |
| Owner | Majo (Product Owner) |
| Purpose | Compare coherent technical setups and economic viability against the approved requirements and logical architecture; prepare decisions and evidence plans for Phase 4. |

## 1. Assessment Framework

### 1.1 Governing basis and objective

Requirements Baseline 1.0.0 (DEC-125; public tag `v1.0.0-public`) and Logical Architecture Baseline 1.0.0 (Q271, DEC-236–237; effective closure verified in DEC-238) govern this assessment. Use [Master Requirements](AIDevEnv_Master_Requirements.md) §§3–4, 8, 11, [Logical Architecture](AIDevEnv_Logical_Architecture.md) §§2–9, particularly §§9.2–9.5, [Open Issue Log](AIDevEnv_Open_Issue_Log.md) §14, and the approved [Phase 3 Starter Prompt](AIDevEnv_Phase3_Starter_Prompt.md). [Phase 3 Decision Log](decisions/AIDevEnv_Phase3_Decision_Log.md) records accepted decisions and approval boundaries.

Develop at least three coherent end-to-end alternatives, not preselected products:

| Setup | Objective |
| --- | --- |
| A — Cost Optimization | Minimize incremental cost by using existing subscriptions where legitimately feasible and available open-source mechanisms. |
| B — Balanced Solution | Balance total cost, productivity, quality, flexibility and operational complexity. |
| C — Productivity Optimization | Maximize sustainable productivity within the common budget and all mandatory constraints. |

Setups may share components and differ by model/provider access, workspace, orchestration, mechanisms or economic model. Compare product combinations rather than assuming a product must realize all logical responsibilities alone. Assess existing dependable functionality, including deterministic scripts and tools, before proposing custom implementation. Do not select a final technology or pilot in Phase 3.

### 1.2 Workshop organization (Q272–273)

The following sequence is accepted. Later blocks are comparison topics, not claims of completed evaluation.

| Block | Title | Coverage and principal issue routes |
| --- | --- | --- |
| 1 | Assessment Framework | Criteria, evidence, current assumptions, comparison method and workshop allocation. Accepted Q278; private checkpoint; verify integration before resuming. |
| 2 | AI Orchestration | Existing IDE frameworks, external coordination and minimal file-driven coordination; scoped roles, skill/instruction/hook/tool mechanisms, adaptive workflows, reference handover, independent roles and proportionate implementation/testing/code-review automation. OI-002/013/014/020/024. |
| 3 | Developer Experience | iPad and desktop, actual shared task context/workspaces, interruption/recovery, evidence and approvals, isolation/concurrency; Target notifications/overview separately. OI-003/006/023. |
| 4 | Context & Knowledge | Independent repositories with metadata, monorepo, submodules or justified alternatives; policy/dependency resolution, profile and metadata, controlled onboarding, reproducible retrieval. OI-001/013–015/025. |
| 5 | AI Models & Providers | Actual subscription/API access, authorized default and override, replaceability, model and provider diversity, quality/economics, data/auth boundary and Phase 4 review experiment design. OI-004/024; related OI-002/005/015. |
| 6 | Security, Quality & Recovery | Actual enforcement beyond prompts, staging, scoped reviews/approvals, exact integration/reconciliation, valid task checkpoints including proportionate unpublished work recovery, stop/resume/revoke. OI-007/012/014/015/020/024/026. |
| 7 | Infrastructure | Workload/resource/capability evidence, external/shared reference outcomes, staged restoration/migration, app-owned standards and compatibility at Target only if authorized. OI-007–011/019/026; OI-023 for Target visibility. |
| 8 | Economics & Sustainability | Provider-level actual/estimated/committed costs, usage profiles/quotas, licensing, warning/controlled stop, concurrency, workload and time/maintenance, total and overlap costs. OI-004/005/009/011. |
| 9 | Consolidation & Recommendations | Complete comparable setups A/B/C, evidence and exclusions, remaining uncertainty, risks and Phase 4 recommendations including pilot/evidence proposals (OI-018 remains for Phase 4 decision). |

Cross-cutting gates and economics apply from the first technology comparison onwards. Reuse shared evidence across blocks; avoid restarting an accepted topic without a relevant discrepancy or changed evidence. OI-016 remains parked, accessible only upon justified need and separate PO authorization. The current issue status and timing remain authoritative in Open Issue Log §14. Subsequent comparison sections will be added to this one modular assessment as accepted, not as empty placeholders or separate product specifications. The phase-specific decision log records rationale, approval and changes. Maintain the other affected governance/navigation documents per Documentation Rules.

### 1.3 Technology scope and reference assumptions (Q274–275)

The starting point is the existing VS Code/code-server, ChatGPT/Codex context, existing DigitalOcean development environment and GitHub source control (SCM-01). OpenAI and Anthropic are explicit candidates (AI-02); alternative providers and open-source mechanisms may be considered where relevant. Include Anthropic from the beginning of orchestration screening and compare actual private-use access paths and economics in Block 5. The PO reports positive experience with Anthropic models in a different context. This motivates inclusion; it is not evidence of private entitlement, feature parity, quality superiority or selected provider. Do not assume that a commercial account or office integration is available privately.

The PO confirmed no known changes to the previously reported environment and financial starting point (Q274). Use Master Requirements §§3.2–3.4 as reported planning inputs, not verified account pricing, host capacity, current isolation or provider/connectivity evidence. GitHub read access observed in Phase 3 initialization verifies that specific session/account path only; it is not approval for writes or proof of the target architecture. Verify current official documentation and applicable actual access boundaries as relevant; do not probe unrelated accounts, repositories, credentials or runtime environments without separate authorization.

### 1.4 Four-stage assessment method (Q278; DEC-219)

1. **Technology screening:** identify actual relevant alternatives, mechanisms and scope; record official sources, edition/version/date, limitations and obvious eligibility/budget conflicts early. Prefer a short evidence-based list over exhaustive product catalogues. Explicitly record relevant excluded or unresolved alternatives and reasons.
2. **Mandatory eligibility:** evaluate each applicable mandatory condition against the complete proposed setup, its required complementary mechanisms and accountable external/shared outcomes. A product lacking a capability may remain a component if a concrete permitted mechanism can supply it; a complete setup with a demonstrated mandatory conflict cannot be treated as eligible. Classify each criterion using the statuses below.
3. **Comparative assessment:** compare promising eligible or unresolved candidates using traceable evidence and justified ranges. Compare actual capabilities, effort, simplicity, quality, security, access/portability, operational and resource limitations, cost/usage, maintenance and vendor lock-in. Do not compensate a mandatory failure with a superior price or productivity. No arbitrary numeric weighting (Q255); optional weighting requires separate agreement if useful after criteria/evidence are understood.
4. **Consolidation:** assemble at least three coherent profiles, check all applicable requirement/acceptance IDs against Logical Architecture §9.3 and the baseline, retain responsible contributors and timing, explain unresolved evidence/risks, and propose decisions and detailed Phase 4 verification. An unresolved mandatory criterion may be carried as an explicitly blocked or promising-but-unverified alternative for assessment, never credited as passed for final acceptance.

| Eligibility status | Meaning |
| --- | --- |
| Supported with evidence | Specific applicable capability supported by adequate evidence for the stated assessment scope; distinguish documented feasibility from observed operation and acceptance. |
| Unsupported / conflict | Demonstrated absence or contradiction with a required condition in the proposed realization. Exclude the conflicting setup or revise it and reassess; no implicit relaxation. |
| Unresolved | Relevant evidence insufficient, applicability uncertain, implementation/enforcement not established, or test needed. Unknown is not pass. |

Evidence and applicability are separate dimensions. For each assessed capability/candidate retain the relevant requirement, acceptance, issue and logical-contract refs; priority/scope/responsibility; mechanism or concrete dependency; status, source URL/title, access or verification date and relevant version/edition/plan; evidence type and limitations; assumptions/uncertainty; residual gaps and accountable follow-up phase. Prefer official current documentation and appropriate credible sources; identify estimates/inferences and historical observations rather than treating them as current proof. Where runtime evidence is required, documented functionality is not enough for acceptance. No paid trials, installs, live control tests, infrastructure changes or credential disclosure in this read-only workshop. Separately authorized bounded checks only if needed; formal pilot/testing and evidence ownership are defined in Phase 4, implementation planning in Phase 5, execution separately authorized.

### 1.5 Mandatory screening areas

This index is not a reduction of the 150 requirements or 92 acceptance scenarios. Use the complete baseline/classifications and grouped full-ID traceability in Logical Architecture §§9.2–9.3 for applicability and completeness. The following high-level gates are evaluated before comparative trade-offs:

| Gate | Mandatory conditions / primary references |
| --- | --- |
| Security and authorization | Effective task/role/project/environment/operation boundaries not prompt-only; protected data/secrets excluded from AI model/provider transfer, including ancillary channels and persistence; narrow controlled purpose-bound provider authentication endpoint exception only, never model input. Agent-free production, deterministic separately human-authorized production operations, controlled staging and revocation. SEC-01–15, SCM-07, INF-05/06; LA §3. |
| Developer experience | Equivalent iPad and desktop capabilities in the same verified task context, actual project workspace, inspectable evidence and instruction-driven normal development, controlled exceptional manual intervention. DX-01/04–06/08/09/11–12; LA §7. Preferred code-server and independent background continuation are not mandatory Initial requirements (DX-03/10). |
| Role and model governance | Coordinated scoped specialized responsibilities and role separation, adequate task handover and authorized model default/override, replaceability Mandatory / Initial; actual multi-provider operation Desired / Initial (AI-02 vs AI-10). Independent review and different-model standard, justified explicitly approved same-model exception per DEC-182. AI-01–20 and LA §6; apply actual classifications. |
| Context, task and change governance | Authoritative context/provenance, approved hierarchy/dependency rules without implicit permissions, distinct task state/approvals, scope, branch-based source control on GitHub (PR optional initially), exact change-set approval and actual integration/partial-effect verification. CTX-01–17, DOC-01–15, TASK-01–18, SCM-01–05/08/13–15; LA §§4–5. |
| Quality and evidence | Mandatory applicable independent reviews, risk-proportionate quality and automation of implementation/testing/code review where feasible after approval, project-owned quality baseline and new-regression assessment, explicit scoped risk override only where allowed. AI-18/19, SCM-06/09–12/16–17; LA §§4.5/5.4/6.5. Automated checks do not replace independent judgment. |
| Persistence and recovery | Recoverable valid task state, references/evidence and authorized handovers without full chat replay; safe resume, reconciliation and termination; no public disclosure bypass for unpublished work. TASK-03–04/09/14–18, INF-04/08; LA §5; OI-012/013/015/026, AR-010. |
| Economics and licensing | Common normal monthly budget, approved migration ceiling only when applicable, distinguish quota/cost, reliable provider-level visibility, estimates/commitments/lag, forecasts, warnings and controlled stop. Open-source development-software rule, explicit justified non-open-source exception and separately approved paid expense independent of price. COST-01–12, AC-85, LA §8.4. |
| Infrastructure and responsibilities | Validate current-host separation/capacity before authorized setup; preserve reference-installation responsibilities and due Milestones 1/2 without mandatory product coupling to provisioning. Fresh-host restoration 1–2 h excludes production application data; separate application backup, cutover, retirement. INF-01–14, DEC-109/114, LA §§2.4/8; actual evidence remains due. |

Preserve Mandatory / Initial outcomes, distinguish Desired / Initial trade-offs (explicit PO-approved justified deferral), Mandatory / Target, Desired / Target, and Optional or Desired / Future Extension. Do not require future features for Milestone 1; do not waive required External Dependency/Shared outcomes. No additional gate, requirement reclassification or architecture decision follows from this index.

### 1.6 Economic evaluation (Q276–277)

Use three irregular-use reference profiles: **Light** (occasional use), **Regular** (regular development), and **Intensive** (intensive periods, e.g. holidays). Determine concrete workload/task mix, token/request/usage and quota assumptions only after actual pricing/access mechanisms and relevant reference tasks are known. Compare comparable scope and quality across profiles; express unknown or variable consumption and pricing in explicit ranges. No fixed daily throughput, unlimited allowance or model substitution assumption.

The approximate reported present planning values in Master Requirements §3.3 are CHF 40/month hosting and CHF 20/month ChatGPT Plus, CHF 60/month total, leaving CHF 90 within the common normal CHF 150/month budget at those costs. Reassess actual relevant pricing/terms rather than treating them as validated invoices. For an explicitly approved migration the temporary total monthly ceiling is CHF 250 including overlap, not additional to CHF 150; automatic return to CHF 150. Separate prior spending approval above the applicable ceiling; no spending is authorized in this assessment. Keep the agreed CHF=EUR=USD planning simplification, clearly not a claim about actual rates/invoices.

Compare recurring fixed/estimated/committed/variable costs, relevant one-time and migration overlap costs, provider reporting lag, usage quota versus billed cost, required warning/controlled stop, pending commitments across common allowance, maintenance, resource needs and contract flexibility. Manual-first cost information with adequate controls; automatic collection and project/task attribution remain future options. Include a zero-price proprietary development-software example and a justified paid exception as assessment cases without committing expenditure; evaluate licensing independently of price and explicitly identify approval/separate funding requirements (COST-10/AC-85). Commercial AI and hosting are distinct from development-software exceptions.

Compare the PO's own time and financial outlays separately. Quantify setup, routine operations, support/maintenance and potential productivity/time differences in hours or justified ranges where credible; otherwise state qualitative implications and uncertainty. Do not impute a CHF hourly rate or invent measured savings. Quality, security and effort remain visible independently of spend. The approved workload profile labels and time treatment are assessment conventions, not mandatory product implementation schemas.

### 1.7 Resume and boundaries

Block 1 decisions Q272–278 are accepted; the exact candidate remains private until separate scoped publication/integration approval and actual GitHub verification. Resume Block 2 only after that checkpoint is verified. Next unused question follows the current decision/approval record (Q279 at private checkpoint preparation). Do not infer publication authorization from Q278, the ZIP, a manifest or repository permissions. No technology is assessed or selected yet; no new requirement, issue status, pilot, spending, execution, installation, provider entitlement, production or repository-write authorization. Phase 4 remains separately initiated.
