# AIDevEnv — Technology & Economic Assessment

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Technology and economic assessment |
| Version | 0.2.0 |
| Last Updated | 2026-12-25 |
| Status | Blocks 1–2 accepted (Q272–284); Block 1 integration verified; Block 2 private checkpoint subject to exact publication/integration approval and verification |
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
| 1 | Assessment Framework | Criteria, evidence, current assumptions, comparison method and workshop allocation. Accepted Q278; exact integration verified (DEC-246). |
| 2 | AI Orchestration | Accepted Q280–284; documented mechanism screening and two comparative reference tasks (§2); private checkpoint pending exact publication/integration and verification. OI-002/013/014/020/024. |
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

Block 1 decisions Q272–278 were accepted and its exact checkpoint integration was verified on 2026-12-25 (DEC-246, Q279); see §2 for the current assessment and resume point. No technology selection, spending, runtime tests or implementation authorization.

## 2. AI Orchestration & Execution

### 2.1 Scope and acceptance basis (Q280–281)

Compare five technology candidates and a minimal file-driven coordination approach. The PO approved comparing both hypothetical reference tasks: a routine Rails enhancement and a security-sensitive authorization change. Neither is an approved pilot or a real work package. Apply the mandatory gates in §1.5 and the current baseline, particularly AI-01–20 and SCM-06; LA §§3, 5, 6, 7.3, 9.3. The coordinator remains accountable for adaptive workflow selection, scoped assignment and consolidation; specialist assignments hold one independently identifiable logical role, not necessarily a dedicated permanent technical process. Skills, instructions, hooks, scripts and agents realize different capabilities and are not interchangeable security controls. The following comparison is documentary screening, not tests of actual account access, deployed behavior, independence, safety or performance.

### 2.2 Documentary mechanism evidence and limitations

Official documentation accessed 2026-12-25 (rolling online documentation, unless noted below). Exact installed versions, selected model IDs, applicable entitlement, runtime/plan support and deployment configuration are unresolved. URLs identify evidence at the time consulted, not frozen product versions. Status S = Supported with evidence for the narrow documented capability; U = Unresolved in the proposed AIDevEnv setup; X = Unsupported/conflict only for the stated mechanism, not necessarily all realizations using that component. No complete setup is declared eligible yet.

| Candidate | Documented capabilities (S, limited to cited mechanism) | Gaps / conflicts and follow-up | Indicative additional engineering effort |
| --- | --- | --- | --- |
| OpenAI Codex | Project-scoped custom agent definitions, role-specific instructions and model settings; command-line noninteractive execution, SDK and app-server interfaces for task lifecycle and approval handling [E2-01–02]. | Native subagents inherit the parent provider and permissions; X for assuming arbitrary cross-provider or independently narrower permissions solely from the custom-agent file. Separate scoped sessions or other enforced boundaries are alternatives to assess (U). Persist reference handover outside native session; confirm model override, supported integration, actual entitlement and isolation (Blocks 3–6). | Low–medium, depending on required external governance/session integration. |
| Anthropic Claude Code | Custom subagents with separate contexts, role instructions, tool access and model/permission configuration [E2-03]; other programmatic execution via Claude Agent SDK operated by the application [E2-04]. | Inherited permission rules for built-ins and separate contexts are not proof of reviewer independence or task-level authorization. Verify private entitlement, exact permitted auth and supported model configurations; separate reviewer invocation where required. File contracts and project-level gates remain U. | Low–medium. Equal candidate alongside OpenAI, no preference inferred from office use. |
| VS Code / GitHub Copilot | Custom agents, tool/model definitions and suggested handoffs [E2-05–06]. | Handoffs can carry conversation context rather than portable independent evidence; actual fields depend on runtime. Local harness is documented as deprecated with removal planned February 2027; Copilot handoffs have compatibility/experimental limitations. U for independent contexts, noninteractive workflow, stable runtime and actual code-server/iPad support. Do not equate editor configuration with enforceable approvals. | Low–medium if stable supported native capabilities suffice; may require additional coordination. |
| OpenCode | Configurable agents, permission rules, noninteractive CLI for script/CI use [E2-07–09]; documented model selection using provider/model in CLI example. | Permission evaluation is order-sensitive; a custom subagent's permissions are its own and not automatically a subset of its parent's permissions. X for assuming automatic least privilege by inheritance. Verify actual boundary and provider/model authorization, portable state, reviewer separation and runtime capabilities (U). | Low–medium; rules and coordination require careful validation. |
| LangGraph | Stateful deterministic/agentic graph nodes, checkpointers, stores and interrupt/resume for external input [E2-10–12]. | Requires an actual durable checkpointer, workflow/approval contract, agent adapters, execution boundaries, data-store controls and side-effect-safe resume. An interrupt does not authorize an operation or prove that independent findings cannot be overwritten. U for complete implementation, access and cost. | Medium–high; more custom workflow code/maintenance. |
| Minimal file-driven coordination | TASK-001 documented persistent task record, reviews, handovers, recovery and exact delivery; current deterministic checkpoint publication tool verifies exact patch/tree and ref. [E2-13–14]. | Historical manual reference and specific transport evidence, not proof of automated orchestration. Requires concrete coordinator, role/session invocation and authorization enforcement, cross-repository task coordination and interruption/reconciliation. U for automatic delegation, adaptive flow and full portability under model replacement. | Low–medium initially, may increase with automation, manual effort and maintenance. |

These estimates are qualitative coordinator assessments relative to integration needs, not measured development time or costs. S does not migrate from a specific capability to an entire setup. In particular, actual multi-provider operation is Desired / Initial (AI-02); model/provider replaceability and controlled default/override are Mandatory / Initial (AI-03/10/15). Neither multiple provider logos nor a native model selector establishes these requirements.

| Evidence ID | Official / project source and actual scope |
| --- | --- |
| E2-01 | [OpenAI — Subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents) — custom TOML, model setting precedence, inherited permission/provider/MCP boundary. |
| E2-02 | [OpenAI — Codex as a platform](https://developers.openai.com/blog/codex-as-a-platform) — open harness and integration surfaces (exec, SDK, app-server); model access and managed services distinct. |
| E2-03 | [Anthropic — Create custom subagents](https://code.claude.com/docs/en/sub-agents) — context, role configuration, model and tool/permission controls; subagents within a session. |
| E2-04 | [Anthropic — Agent SDK / managed-agent migration](https://platform.claude.com/docs/en/managed-agents/migration) — SDK process operated by application vs hosted managed runtime; not an assessment of Managed Agents. |
| E2-05 | [Microsoft — Custom agents in VS Code](https://code.visualstudio.com/docs/agent-customization/custom-agents) — customization, handoffs with preserved chat history; Local retirement notice. |
| E2-06 | [Microsoft — Custom agent file reference](https://code.visualstudio.com/docs/agents/reference/custom-agent-file-reference) — harness-specific field/tool applicability, Local retirement and Copilot handoff limitations. |
| E2-07 | [OpenCode — Agents](https://opencode.ai/docs/agents) — agent configuration and ordered permission rules. |
| E2-08 | [OpenCode — Permissions](https://opencode.ai/docs/permissions/) — global and subagent permissions, matching/overrides. |
| E2-09 | [OpenCode — CLI commands](https://opencode.ai/docs/cli/commands) — noninteractive execution and explicit provider/model example; not proof of entitlement. |
| E2-10 | [LangChain — LangGraph overview](https://docs.langchain.com/oss/python/langgraph/overview) — runtime primitives combining agentic and deterministic steps. |
| E2-11 | [LangChain — Persistence](https://docs.langchain.com/oss/python/langgraph/persistence) — thread checkpoints and cross-thread stores. |
| E2-12 | [LangChain — Interrupts](https://docs.langchain.com/oss/javascript/langgraph/interrupts) — persist state and resume with external input; actual durable execution must be configured and verified. |
| E2-13 | [TASK-001](AIDevEnv_TASK_001_Repository_Bootstrap.md) — closed manual reference, scoped reviews/approvals and persistent evidence; historical task, not a platform-wide implementation. |
| E2-14 | [Publication helper documentation](scripts/git/publish_checkpoint.md), Phase 2 Decision Log DEC-140/141, DEC-151/164 and Phase 3 DEC-246 — existing specific deterministic transport evidence; not proof of broader runtime controls. |

Open-source development-software eligibility and any proprietary exception must be verified separately (COST-10, AC-85); an open harness does not mean model access is free/authorized. No pricing, subscription entitlement, installed version, resource or cost acceptance claim is made. Block 5 verifies applicable access routes; Block 8 compares licenses, terms, total cost, time/maintenance, quotas and budget controls.

### 2.3 Cross-candidate mandatory gaps and evidence routing

| Logical capability / references | Current assessment and evidence needed |
| --- | --- |
| Assignments, central role definitions, controlled adaptations/delegation, adaptive workflow (AI-01/04–05/11/13–14/20; LA §§6.1–3) | Native configurable roles and programmable graph/file composition are promising documented mechanisms; U for centrally governed role/assignment/result contracts, authorized references, additional-support request routing, specialist scope and decision ownership across all candidates. Block 4 contracts/context and Block 6 enforcement; Phase 4 pilot evidence. |
| Persistent file reference handover, model replacement and coordinated multi-repo changes (AI-06–10; LA §§5–6; OI-002/013/020) | Native session continuation and graph checkpoints alone do not satisfy AI-07/08. A shared, traceable artifact/state contract plus authorized scoped file references is needed independently of tool session. U for resumability after loss/replacement and multi-repo consistency. Blocks 3–4/6; Phase 4 verification. |
| Model defaults and override, provider/model replacement and independent review diversity (AI-02/03/10/15/18–19; DEC-182; OI-004/024) | Documented model/agent settings or adapters are not evidence of authorized model access or reviewer independence. Verify actual provider/edition, controlled overrides and different-model review as standard; same-model exception only justified and explicitly approved. U for all end-to-end setups; Blocks 5–6 and Phase 4. Different model alone is not independence. |
| Direct PO dialogue, coordinated parallelism, workspace/permission isolation (AI-12/16–17; LA §§6–7; OI-003/006/015) | Native interaction/handoffs and external orchestration may realize these independently; U for same verified task context on iPad/desktop, scope, isolation and actual concurrency. AI-16/17 Desired / Initial, not mandatory. Blocks 3/6 and Phase 4. |
| Mandatory approvals, external enforcement, exact change and evidence reconciliation (DX-11, TASK, SCM, SEC; LA §§3/5/7.3; OI-012/014/015/020/024) | Native prompts, tool permission asks and graph interrupts are not PO approval of exact task/change scope. File contracts/logs alone do not enforce policy. U for actual protected operations, bypass prevention and stop/resume; test controlled authority and evidence paths in Phase 4 after Blocks 3–6. |

### 2.4 Two comparative reference tasks (Q281)

Apply the same logical lifecycle with depth determined by task risk. The following is an illustrative prospective scenario, not an actual change request. All actions require applicable verified task context, authorization and independent reviews. Human approval of requirements/plan to proceed precedes implementation; exact publication/integration requires distinct approval. Testing and automated checks complement rather than replace independent reviewer judgment or required approvals.

- **A — Routine Rails enhancement:** scoped requirements clarification, proportionate independent requirements review, PO approval to proceed, authorized implementation, deterministic tests through an authorized tool or Test Engineer assignment, distinct implementation/code review against exact changed revision and evidence, applicable quality gates, documentation update, separate exact integration authorization and checkpoint. avoid unnecessary specialist activity.
- **B — Security-sensitive authorization change:** same workflow with greater depth for security boundaries, threat and impact assessment, appropriately scoped architecture/security and review assignments; isolate execution and reviewers, use synthetic positive/negative authorization tests, ensure separate independent reviewer context and model diversity, review exact artifact/test evidence and reconcile actual effects. Material scope/evidence changes trigger applicable renewed review/approval. No production data, agents or live security test.

| Candidate | Implementation after applicable approval | Testing after applicable approval | Independent code review after applicable approval | Security-sensitive difference / limitations |
| --- | --- | --- | --- | --- |
| Codex | Native coding agent or bounded programmatic run | Invoke deterministic project tests | Separate Reviewer role or session, pinned inputs | Separate scoped invocation where native inherited provider/permissions insufficient; prove actual denied writes, exact evidence, controls. |
| Claude Code | Native coding agent or SDK invocation | Invoke deterministic project tests | Custom reviewer with separate context or session | Distinct model/context/tool restrictions and actual process boundary; verify applicable permission and provider behavior. |
| VS Code / Copilot | Native custom-agent workflow | Supported tool/task invocation | Explicit reviewer assignment/interaction; separate context as needed | Handoff in shared chat not sufficient independent review proof; verify stable harness, model access and enforced boundaries. |
| OpenCode | Native agent or noninteractive CLI | Invoke deterministic project tests | Distinct role/agent/session and pinned reference | Explicitly validate ordered permission rules, no automatic parent-subset assumption; separate invocation if needed. |
| LangGraph | Model-driven node integrated with a coding agent | Deterministic node invokes tests | Separate reviewer node/agent, evidence and approval interrupt | Custom adapters, durable storage, external authorization, side-effect-safe recovery and isolation must actually exist. |
| File-driven | Authorized separate agent invoked manually or via thin coordination | Deterministic script | Separate reviewer invocation with exact files/diff and recorded findings | File-based evidence plus enforceable process/access controls; avoiding a custom workflow engine must not reduce assurance. |

The table shows conditional realization paths, not demonstrated automation (SCM-06). For both tasks verify model/version and role provenance, exact inputs/outputs, separately traceable implementation/testing/review results, approval validity and actual integration. Security-sensitive work especially needs bounded read-only reviewer permissions, negative test evidence and proof that a helper cannot increase authority. The assessment makes no numeric model-quality or cost claim.

### 2.5 Prioritized comparison hypothesis (Q283)

Prioritize native and thin hybrid designs: AIDevEnv owns task semantics, approval/governance, role contracts and provider-neutral persistent handover; reuse dependable agent runtimes and deterministic tooling for execution. The diagram and comparison are conceptual, not a chosen physical architecture. Keep Codex, Claude Code, VS Code / Copilot, OpenCode, file-driven coordination and LangGraph in scope. LangGraph is an explicit comparator/alternative if native mechanisms plus thin coordination fail to supply needed capabilities at reasonable effort. Do not assume the orchestration layer must be separately deployed, a new full agent framework or a single UI; evaluate simpler mechanisms before custom development. Do not narrow the final A/B/C setups until cross-block eligibility and economic evidence are established.

### 2.6 Interactive decisions (Q282; Block 3 handoff)

Prefer interactive single-choice alternatives with recommendations, numbered text fallback and free-text alternatives in the ChatGPT workshop instructions. For AIDevEnv evaluate structured interactive decisions against existing DX-11 and LA §7.3, particularly presentation of context, meaningful options, evaluation, recommendation/impact and explicit submission in the verified task context. Selection alone is not approval; capture the actual decision, scope, applicable revision/context and approval validity, and keep the affected activity blocked pending required approval. Assess equivalent iPad/desktop use, direct PO interaction and fallback in Block 3; no prescribed radio-button UI, new requirement, reclassification or architecture baseline change. The local project settings payload revision is separately versioned; repository integration is not evidence that the actual settings have been applied. See DEC-249 and Project Instructions.

### 2.7 Resume and boundaries

Block 2 Q280–284 accepted, including private checkpoint preparation only; exact review/public-disclosure and publication/integration approval and actual verification pending. Next unused question Q285 at preparation. After verified actual integration, resume Block 3 Developer Experience (OI-003/006/023; §1.2), including Q282 interaction preference, rechecking current technology/version and workspace evidence. No final setup, required capability waiver, paid expense, pilot, live test, installation, environment change, implementation or later-phase authorization. All 26 issue IDs and statuses remain unchanged; Block 2 evidence routes remain open as above.
