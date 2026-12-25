# AIDevEnv — Technology & Economic Assessment

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Technology and economic assessment |
| Version | 0.8.0 |
| Last Updated | 2026-12-25 |
| Status | Blocks 1–8 accepted; Block 7 integration verified; Block 8 private checkpoint pending exact publication/integration approval and verification |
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
| 2 | AI Orchestration | Accepted Q280–284; documented mechanism screening and two comparative reference tasks (§2); exact integration verified (DEC-252). OI-002/013/014/020/024. |
| 3 | Developer Experience | Accepted Q287–292; reference-installation constraints and mechanism screening (§3); exact integration verified (DEC-259). iPad and desktop, actual shared task context/workspaces, interruption/recovery, evidence and approvals, isolation/concurrency; Target notifications/overview separately. OI-003/006/023. |
| 4 | Context & Knowledge | Accepted Q294–298; context mechanisms, file-first priority and strict memory gate (§4); exact integration verified (DEC-264). Independent repositories with metadata, monorepo, submodules or justified alternatives; policy/dependency resolution, profile and metadata, controlled onboarding, reproducible retrieval. OI-001/013–015/025. |
| 5 | AI Models & Providers | Accepted Q300–304; documentary comparisons and review evidence plan (§5); exact integration verified (DEC-270). Actual subscription/API access, authorized default and override, replaceability, model and provider diversity, quality/economics, data/auth boundary and Phase 4 review experiment design. OI-004/024; related OI-002/005/015. |
| 6 | Security, Quality & Recovery | Accepted Q306–310; layered isolation, deterministic operations, quality/recovery comparison (§6) and explicit infrastructure responsibility boundary; exact integration verified (DEC-276). Actual enforcement beyond prompts, staging, scoped reviews/approvals, exact integration/reconciliation, valid task checkpoints including proportionate unpublished work recovery, stop/resume/revoke. OI-007/012/014/015/020/024/026. |
| 7 | Infrastructure | Accepted Q312–316; staged workload, shared-host priority, profile and external/shared outcome evidence (§7); exact integration verified (DEC-282). Workload/resource/capability evidence, external/shared reference outcomes, staged restoration/migration, app-owned standards and compatibility at Target only if authorized. OI-007–011/019/026; OI-023 for Target visibility. |
| 8 | Economics & Sustainability | Accepted Q318–322 including Q321 B refinements; economic scenarios, zero-incremental-fixed-cost priority and revised provider contract comparison (§8); private checkpoint pending exact publication/integration and verification. Provider-level actual/estimated/committed costs, usage profiles/quotas, licensing, warning/controlled stop, concurrency, workload and time/maintenance, total and overlap costs. OI-004/005/009/011. |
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

Block 2 accepted Q280–284; the PO reported integration and coordinator verified actual exact main/branch content on 2026-12-25 (DEC-252; approval/evidence distinction there). Settings payload 0.4.0 exceeded the actual settings capacity reported by the PO. The PO applied the compact 0.4.1 replacement and the current session received that exact instruction text (DEC-253); no independent settings-store or fresh-session verification. See §3 for current resume position. No final setup, required capability waiver, paid expense, pilot, live test, installation, environment change, implementation or later-phase authorization. All 26 issue IDs and statuses remain unchanged; Block 2 evidence routes remain open as above.

## 3. Developer Experience

### 3.1 Reference-installation constraints and comparison scope (Q287–292)

The PO confirmed no predefined UI preference (Q287 C): compare IDE-first and hybrid/separate interaction, not identical interfaces. The usual iPad interaction assumes physical keyboard and pointing device (Q288 A), not a requirement on other users. Prefer direct access without a continuously running desktop intermediary (Q289 A); an additional bridge is only worth consideration if justified and compatible with the mandatory gates. Q290 A prioritizes Git worktrees as a lightweight workspace candidate, with separate clones or more isolated execution when justified. Q291 A accepts the Block 3 assessment and private preparation subject to clarification of relevant new conflicts; the PO's subsequent completed Q292 A resolves the access-path question.

**Binding for the initial personal reference installation, not a new product-wide baseline:** persistent project/task working files, source workspaces and agent execution are centrally located on the headless DigitalOcean development server. macOS desktop and iPadOS are the initial client targets; Windows is not within this reference evaluation. No client-local project workspace or archive transfer as normal workflow. Interactive server access must use authenticated SSH, including SSH local forwarding for browser-based interfaces. An exposed web listener or provider-operated remote-control relay is not an alternative to this access path. A browser rendering locally is not a server desktop or a client-local working copy; assess transient client caches and credentials under existing security policy. GitHub remains sole authoritative documentation repository; the host contains the actual working copies. Approved Git transport and authorized model inference/authentication APIs are distinct from interactive server access and remain subject to existing security, disclosure and cost gates. Do not equate server-local execution with keeping all model input on-device; prohibited material cannot leave the authorized boundary. No production agents or new infrastructure authorization.

This narrows reference-installation eligibility without altering DX-01 (equivalent task capabilities, not identical UI), DX-02/03 preferences, DX-04, DX-07 or the product's provider/platform neutrality. Other adopters may choose compatible infrastructure/client paths under their approved constraints. Mandatory product outcomes still govern every setup. OI-003/006/023 remain open.

### 3.2 Access-path screening

Rolling official documentation checked 2026-12-25; exact installed versions, entitlements, licensing, resource consumption and actual operation remain unresolved. S = specific documented capability, U = unresolved in the reference setup, X = demonstrated conflict for this realization. No end-to-end pass.

| Candidate / realization | Documented capability and relative fit | Assessment / follow-up |
| --- | --- | --- |
| macOS VS Code Desktop + Remote SSH | IDE and server-side filesystem/execution without local source checkout [E3-01]. | S for remote workspace mechanism; U for actual extension/agent availability, exact same task context and security/licensing. Desktop half only, needs iPad counterpart. |
| code-server over SSH forwarding, Mac and iPad browser/PWA | Browser IDE; official iPad PWA and SSH forwarding guidance [E3-02–04]. Low additional setup if existing service works. | S for web IDE and SSH forwarding separately; U for actual iPad forwarding, browser/PWA backgrounding/reconnect and agent extensions. iPad has no assumed built-in SSH client. Open VSX and extension compatibility/terms differ from Microsoft VS Code; do not assume Copilot/Codex/Claude extension parity or bypass marketplace terms. |
| Direct SSH terminal + server-side Codex CLI, Claude Code CLI, OpenCode or thin file coordination | Existing native/CLI candidates in §2; terminal operates against real server workspace. | S at mechanism level, U for approved access, model/role/session context, equivalent evidence inspection and PO decisions. Could combine with SSH-tunneled IDE or web interface, not require external desktop. No final tool selected. |
| OpenCode Web over SSH forwarding | Server UI with authenticated pairing, default loopback listener and documented SSH forwarding [E3-05]. | S for documented web transport; U for iPad behavior, supported workflow, extensions/IDE integration, authorization and persistent task evidence. Pairing is not approval; protect credentials/cookies, verify actual bind/auth and revoke behavior. |
| VS Code Remote Tunnels | Provider-mediated remote access, can work without SSH [E3-06]. | X for reference interactive access when using the service relay instead of direct SSH; Remote SSH on macOS remains a candidate. |
| Claude Code Remote Control | Continues a running session but messages pass through Anthropic's service over TLS [E3-07]. | X for the reference interactive access path, even if execution/files remain on server; CLI/SDK under genuinely SSH-controlled workflow remain candidates. |
| Codex Remote / mobile host integration | Provider-mediated control of a connected host or remote environment [E3-08–09]. | X for using that mobile control relay as the reference interactive path; an additional desktop host also conflicts with the direct-access preference absent justification. Do not infer direct iPad-to-headless-host SSH from a desktop-to-host SSH leg; retain server-side CLI/appropriate integration candidates. Hosted execution outside the reference host is not a substitute for its central workspace. |

A documented iPad SSH client with local port forwarding (e.g. Blink Shell [E3-10]) is a candidate dependency, not an installed/approved product, purchase or demonstrated background tunnel. Verify foreground/background lifecycle (including switching between SSH client and Safari/PWA), local listener scope, reconnection, authentication, keyboard/pointing input and actual access to both web IDE and task UI. If this path fails, investigate another compatible SSH client, SSH-terminal interaction plus an appropriate evidence path, or explicitly return to PO with alternatives before relaxing Q292. Do not assume HTTPS directly exposed to the Internet, vendor relay, or always-on Mac as fallback. No new UI service or app is mandated.

### 3.3 Interaction and task continuity (DX-01/04/05/08/09/10/11, AI-12, LA §§5–7)

Compare (a) IDE-first chat/terminal with workspace evidence, (b) hybrid remote IDE plus an SSH-tunneled task/agent UI or CLI, and (c) lightweight terminal/file-oriented interaction with an adequate review/decision surface. IDE-first reduces switching and additional services if native supported mechanisms meet all gates; hybrid may improve direct interaction and portability across model runtimes but introduces state/context synchronization, authorization and maintenance obligations. Terminal-first is a minimal comparator, not sufficient by itself unless it demonstrably covers the required evidence/decision experience. UI labels alone are not parity evidence.

Both clients must select/recover the same authorized task and exact workspace/revision; inspect source, diffs, docs, progress/results/tests and outstanding approval context; give instructions, interact with specialists, approve/reject with traceable explicit submission, and allow controlled exceptional manual intervention without overwriting agent changes. Evaluate interactive single-choice questions/radio buttons with recommendations, meaningful alternatives, free text and numbered fallback per DEC-249. Selection is not approval. Preserve context, scope, revision, effective authorization, decision and evidence server-side; reject stale/mismatched approvals. Plain-text fallback must convey the same decision context and submission semantics. No custom UI requirement. Test same-task switch Mac to iPad and back, stale client, tunnel interruption, safe pause/resume and revocation without manual copy or transcript replay. Server-held task/checkpoint state is necessary; a persistent shell/session or native chat history alone is insufficient. DX-10 client-independent continuation is Desired / Initial and not a mandatory initial outcome; independently recoverable task state remains mandatory. Compare simple supervised/session mechanisms before a custom scheduler; no process manager selected. DX-13/14 notifications/overview remain Desired / Target; cross-project state/evidence may be reused later, no unsolicited provider relay or mandatory dashboard introduced.

### 3.4 Workspace separation (Q290; DX-06, AI-16/17, TASK, SCM, SEC; LA §7)

| Mechanism | Benefit | Limitation / eligibility |
| --- | --- | --- |
| Git worktree per active task/branch as initial comparison priority [E3-11] | Separate working directory/index/HEAD with shared repository storage; relatively inexpensive disk and preparation. | Shared objects/refs and host/process permissions mean not a security or dependency boundary; verify task/branch binding, worktree locking, dirty changes, shared refs, concurrent actions and cleanup. No forced branch reuse or deletion. |
| Separate clone on server | Separate repository metadata and working directory; more independence for conflicting tasks/versions. | More disk/setup and synchronization; still not enforced OS/process isolation merely because clone is separate. |
| More isolated runtime (separate scoped identity/process or container, separate dependency/runtime paths, justified stronger boundary) | Can restrict shared dependencies, credentials and access if actually enforced. | More setup/resource/maintenance; shared writable mounts or overprivileged processes can defeat isolation [E3-12]. Verify actual filesystem, identity, network, runtime, secrets, write and production boundaries; worktree or clone may be nested inside appropriate isolation. |

All workspaces remain on the host. Distinguish separation for task consistency from enforced security boundaries. Use proportional risk-based isolation, always meeting mandatory SEC/SCM requirements; non-production environments only. Evidence required for two independent projects/branches, concurrent index/workspace and dependency changes, denied cross-scope access, recovery of authorized unpublished work, clean integration and safe cleanup; scale and parallelism depend on actual resource measurement. Actual host capacity/separation remains for Blocks 6–7; no isolation implementation or capacity acceptance. No selection of container engine, agent framework, clone/worktree script or directory topology.

### 3.5 Evidence sources

| ID | Source and limited applicability |
| --- | --- |
| E3-01 | [Microsoft — Remote Development using SSH](https://code.visualstudio.com/docs/remote/ssh) — remote filesystem/extension runtime; not iPad parity. |
| E3-02 | [Coder — iPad](https://coder.com/docs/code-server/ipad) — PWA/keyboard experience. |
| E3-03 | [Coder — Securely Access code-server](https://coder.com/docs/code-server/guide) — SSH forwarding; iPad client caveat. Do not adopt direct exposed HTTPS alternative under Q292. |
| E3-04 | [Coder — FAQ](https://coder.com/docs/code-server/FAQ) — Open VSX and Microsoft marketplace differences. |
| E3-05 | [OpenCode — Web](https://opencode.ai/docs/cli/web/) — pairing, loopback and SSH forwarding. |
| E3-06 | [Microsoft — Remote Tunnels](https://code.visualstudio.com/docs/remote/tunnels) and [CLI](https://code.visualstudio.com/docs/configure/command-line) — alternate provider-mediated access without SSH. |
| E3-07 | [Anthropic — Remote Control](https://code.claude.com/docs/en/remote-control) — local execution, provider-routed interactive transport. |
| E3-08 | [OpenAI — Remote engineering](https://developers.openai.com/blog/mastering-codex-remote-for-engineering) — connected host interaction. |
| E3-09 | [OpenAI — Agentic tools](https://help.openai.com/en/articles/20001275-agentic-tools-in-chatgpt) — mobile remote vs hosted execution; actual entitlement/host combinations not verified. |
| E3-10 | [Blink Shell — Advanced SSH](https://docs.blink.sh/advanced/advanced-ssh) — documented local forwarding; iPad operational evidence required. |
| E3-11 | [Git — git-worktree](https://git-scm.com/docs/git-worktree) — linked metadata and separate working trees. |
| E3-12 | [Docker — Bind mounts](https://docs.docker.com/engine/storage/bind-mounts/) — host file access via mounts; not a security guarantee. |

### 3.6 Recommendation, evidence routing and resume

Prioritize direct SSH-connected server workspaces, compare IDE-first and hybrid/CLI alternatives without UI lock-in; keep Codex and Claude Code as equal orchestration candidates alongside OpenCode and other §2 candidates in compliant realizations. No final selected setup; provider relay exclusions apply to the stated access mechanisms, not wholesale provider rejection. A direct remote Mac IDE plus iPad SSH-tunneled code-server is a promising comparison path, not demonstrated device parity. OpenCode Web + IDE or CLI comparison is likewise conditional. Assess actual supported client mechanisms, licensing and access in Blocks 5/8; actual enforcement/recovery Block 6, resource/host Block 7, full setups Block 9 and planned Phase 4 evidence. Focus on the tests above for OI-003/006/023; no issue closure, baseline change, mandatory waiver or runtime claim.

Q291 A and completed Q292 A authorized private consolidation; Q293 A explicitly authorized exact publication/integration and the PO reported integration. Actual main/branch commit and all 30 tracked blobs verified against the approved candidate on 2026-12-25 (DEC-259). See §4 for current resume position. No implementation, installation, model subscription, spending or later-phase authorization.

## 4. Context & Knowledge

### 4.1 Governing scope and repository representation

Apply the established logical hierarchy, directed dependency declarations independent of inheritance, classified policy resolution, authoritative source references, incremental/full profile maintenance and controlled shared learning (Logical Architecture §4, DEC-153–163; CTX-01–17, DOC-01–15, AI-05/07–08, SEC-14). No physical repository restructuring, profile/schema migration, new platform service or product implementation authorized. Under Q292 the actual working files and processing of local context are on the headless reference development host; approved Git and model API paths remain distinct.

| Representation | Independent projects, revisions and access | Shared standards and coordinated changes | Relative effort and limits |
| --- | --- | --- | --- |
| Independent repositories with explicit parent/dependency and revision references (preferred investigation hypothesis DEC-159) | Preserves existing repository histories, independent releases and separate repository permissions; validate actual allowlist and task scope. | Refer to versioned common rules/templates and target-owned exposed facts; resolve independently, record exact revisions, coordinate changes and reconcile partial integration across repos. | Low adoption/restructuring effort for existing separate repositories; needs a reliable resolver and controlled multi-repo sequence. References are not permission or atomic integration. |
| Monorepo with logical context metadata | Common revision and easy same-repository coordination, but independent release/ownership and scoped source access may require additional controls and conventions. | Shared content in the same repository; still resolve logical inheritance and explicitly scoped dependencies, not directory proximity. | Potential migration and coupling for current independent projects; assess access separation and selective retrieval rather than assume it. |
| Parent/superproject with Git submodules | Separate histories while superproject records exact target commit [E4-01]; independent releases remain possible. | Coordinated pinned references are useful but updates, checkout state and access permissions must be handled correctly; no automatic rule or permission inheritance. | More Git operations and recovery complexity than independent explicit references; distributed changes not atomic merely because of gitlinks. |

These are qualitative comparative judgments, not installed capability, measured costs or a topology decision. Retain independent repositories with explicit references as preferred hypothesis; do not require one repo per logical group or decide the physical placement of shared policy context yet. Compare eventual setups by actual access enforcement, deterministic resolution, reference recovery, independent project lifecycle and cost/maintenance (OI-001; AC-06/36/37/39).

### 4.2 Shared instructions and thin tool adapters (Q294 A)

Prefer one authoritative versioned source for shared rules, local scoped contextual rules and permitted task-specific adaptations. Use AGENTS.md as a promising common entry mechanism where supported; keep vendor-specific adapters/imports/settings minimal, not competing hand-maintained copies of policies. A reference to a file is not proof that its content was loaded or that its precedence matches approved logical policy. Compare actual provider/edition/version behavior, verify pinned rule sources and effective applicable policy baseline before work. Deterministic applicability, conflict and authorization checks are distinct from LLM instruction delivery. No prompt or native discovery chain is an enforcement boundary.

| Candidate | Narrow documented mechanism (S) | Unresolved gaps and implications |
| --- | --- | --- |
| Codex | AGENTS.md discovery from global/project paths, local override names and ordered loading [E4-02]. | Native precedence and size limits can omit or override guidance: verify actual effective policy, truncation and stale/host-global instructions; reject disallowed overrides. |
| Claude Code | CLAUDE.md and version/config-dependent AGENTS.md support, imports and scoped rules [E4-03]. | Verify installed version and selected instruction mode; where necessary a minimal sanctioned import/adapter rather than duplicate prose, no implicit external directory access. Resolve differences in discovery/import behavior. |
| OpenCode | AGENTS.md and combined scope guidance [E4-04]. | Documented combination does not resolve conflicts; enforce allowed resolution externally, verify actual file selection. |
| VS Code / GitHub Copilot | Harness-specific instructions, AGENTS.md and tool-specific variants [E4-05]. | Verify actual harness/version and compatibility of Mac Remote SSH and iPad code-server/other approved path; do not assume common files load in all runtimes or editions. |
| Thin file-driven coordinator / LangGraph | Could resolve explicit references and provide a bounded effective instruction package to separate invocations (design hypothesis; §2). | U for concrete schema, effective loading, scoped access and verified enforcement; do not build a parallel rules engine unless native mechanisms + deterministic checks demonstrably insufficient. |

Existing agent/task/session state is not policy authority. Separate mandatory non-overridable policies, overridable defaults and additive guidance. A compliant realization would record approved context identities, pinned repo/commit and relevant path/section or rule ID, effective classification/override provenance, task scope and decision/rule baseline. Missing/contradictory rules, changed governing evidence or unapproved additions must block affected work; no global or sibling knowledge contamination. Use provider-neutral source format and approved adapters, not provider exclusivity. Exact metadata, template and policy resolution schemas remain open (OI-013/014); no AGENTS.md files, provider settings, project-instruction payloads or shared policy repos created by this assessment.

### 4.3 File-first context selection and profile maintenance (Q295 A)

Prefer cheap deterministic filtering and verification (Git/source identity/revision/path, README, inventory, profile, compact metadata, file/section lookup) followed by semantic selection by an authorized AI where useful. Git and file search (e.g. ripgrep [E4-06]) are candidates; repository ignore rules and search filters are discovery aids, not access control. The agent should request further authorized context only when necessary. Persist references and scoped handover artifacts in versioned files, not entire prompt/chat content. Provenance, scope and relevant changes must be inspectable and recoverable.

| Mechanism | Benefit | Limitation / assessment |
| --- | --- | --- |
| Direct versioned files + metadata, deterministic file/section search and semantic selection | Minimal infrastructure and duplicated knowledge; explicit revisions and human-readable artifacts; available existing tools. | U for completeness of selection, effective scope, stale sources, token use and cross-project performance at actual scale. Need grounded missing-context handling and evidence. |
| Derived local metadata/full-text index | Faster targeted lookup as corpus grows; index can be rebuilt from verified sources. | Added indexing, invalidation, resource and access controls; derived index never authority. Consider only if measured file-first gap and benefit justify it. |
| Semantic retrieval / RAG with embeddings and vector index | Can locate conceptually related text beyond exact term matches. | Additional processing, versioning, staleness, filtering, inference/API data disclosure, operational and cost burdens; retrieval quality and permission enforcement not automatic. Defer as optional comparison/extension if file-first fails a justified need; no vector DB, embeddings or new service selected. |

Maintain stable profile entry point (PROFILE.md), compare single compact document with optional thematic fragments only where scale/maintenance justify it; no chosen .profile directory or mandatory splitting. Prefer compact Markdown front matter for new compatible metadata as already approved DEC-156, avoid duplicate metadata/headers or mass migration. Existing project artifacts and baselines remain unchanged. Deterministically detect affected artifact/revision changes; semantically assess and include relevant profile/docs update in task review; allow an explicitly governed rebuild when needed, not automatic promotion of learned content. Track input provenance (source/commit/path and useful section/ID), scope/version/actual authority, effective rules and gaps. Do not copy entire projects or chat transcripts by default; authorized scoped snapshots only when warranted under LA §4.4. No final schema, tool configuration or automated index implementation.

### 4.4 Strict automatic-memory gate (Q296 A with explicit stricter PO note; Q297 A)

**Technical eligibility condition for AIDevEnv-managed agent work and independent reviews:** automatic memory that learns from earlier chats/sessions or injects their ungoverned information into a new session must be disabled, both generation and use; if the mechanism is absent, establish that absence for the specific realization. Do not permit uncontrolled memory even as non-authoritative hints or merely isolate it by project/worktree. The accepted condition realizes existing AI-05, CTX-08, CTX-14/16–17 and SEC-14; no silent amendment to approved Requirements or Logical Architecture Baselines. It is not a requirement to disable the user's unrelated private chats or a claim that model training knowledge, provider retention, logging or all outside influences can be eliminated. Evaluate data handling separately in Blocks 5–6.

Distinguish current authorized task/session interaction and controlled persistent project/task/checkpoint/role handover from automatic cross-session recollection. Same-task interruption/recovery from approved artifacts remains mandatory (AI-07/08, TASK-03/04); authorized current-session context, explicitly requested and scoped outside evidence (e.g. official documentation) and approved handover references remain allowed with provenance and authority checks. No independent chat, agent-generated memory or tool output automatically changes the authoritative knowledge or grants scope. Capture suggested learning as a reviewable project/task artifact; only separate approved promotion may change shared rules. Do not delete historical records or mandate removal of existing memory files; control their generation, injection/access and authorized handling, not data erasure.

| Realization | Documentary evidence and remaining gate |
| --- | --- |
| Claude Code | Auto memory is distinct from controlled instruction files, and same-repo worktrees may share memory. Documented `autoMemoryEnabled: false` (or applicable disable environment control) [E4-03/07]. Verify effective installed/configuration scope, no generation or loading, separate review and worktree behavior; setting existence is not proof. |
| Codex local CLI/IDE/desktop host | Documented local memory controls including `memories.generate_memories` and `memories.use_memories`, plus feature configuration and per-chat options [E4-08/09]. Verify both disabled on effective host, precedence/overrides and no existing memory injection or background generation. Local controls are not ChatGPT web/account controls. |
| VS Code / Copilot, OpenCode, other harnesses/providers | Memory implementations and scope can vary [E4-04/05/10]. U for effective disabling of all relevant automated memory mechanisms, including provider, plugins, user/global settings and existing state. Do not infer absence from documentation silence or that session history is memory. |
| Thin file-driven/native-hybrid / LangGraph | Can design explicit authorized input references and no implicit cross-session memory aggregation; underlying runtime/model/provider controls still required, graph persistence/checkpoints remain distinct. U for implementation and verification; no memory service selected. |

If effective disabling/absence cannot be evidenced, the realization cannot pass this gate for managed execution or independent review; do not substitute a promise to ignore memory. Verify actual active configuration and negative tests with synthetic non-sensitive conflicting/unrelated task facts in distinct test sessions and worktrees; verify no auto generation or injection, no implicit access, same-task recovery from files with a new agent/model, and actual effective instruction/policy sources. No live tests or settings changes authorized here; evidence plan in Phase 4, actual validation under separately approved work packages. A failed gate requires pause and PO decision on compliant alternatives, not an implicit waiver.

**Explicit current workshop boundary (Q297 A):** the existing ChatGPT coordinating workshop may continue provisionally using verified authoritative repository sources for project decisions and current explicit PO input. No independent verification of account/project memory settings, hidden context or actual isolation is claimed. This limited workshop authorization is not a waiver for future AIDevEnv-managed agents or independent reviews, not permission to change personal/account/project settings, and does not retroactively invalidate completed reviewed baselines. Project-only memory may still reference other chats within that project; it is not evidence that automatic memory is disabled [E4-11/12]. Prior sessions/memory/attachments remain non-authoritative under Project Instructions; do not use them in place of source evidence or approve independent review with unverified memory. No change to applied settings payload 0.4.1 authorized or required by Q297 A.

### 4.5 Reference scenarios and later evidence

Compare same hypothetical workload against independent-repository/file-first plus native adapters, alternative topology with equivalent controlled knowledge contract, and justified richer search/orchestration only if needed. No executed pilot or quality/cost claim.

| Scenario | Expected controlled mechanism / evaluation | Required evidence |
| --- | --- | --- |
| Existing project with incomplete documentation | Scoped survey, identify gaps and establish minimum profile/knowledge; first profiling task absent urgent work. | Trace source/revision, avoid inferred facts; urgent exception retains required minimum understanding and prompt gap follow-up (AC-40–43/92). |
| New task in profiled project | Resolve policy baseline and relevant project facts, select necessary references and targeted section content, update impacted profile via governed task review. | Correct relevance and completeness, no full reload without reason; record stale/changed sources, measure time/token use and maintenance. |
| Cross-project authorized dependency task | Read target-owned exposed facts via declared scoped dependency and pinned ref; separate authorization for coordinated cross-repo write. | Denied undeclared/transitive access, independently scoped task updates, exact revision/reconciliation; compare effort across topologies. |
| Agent/model replacement | New session uses file references, task state and review results without original conversation or uncontrolled memory. | Exact context and authorized resume without replay, prior findings preserved; distinct reviewer evidence. |
| Independent parallel tasks/chats | Separate task scopes/workspaces, no automatic memory generation/injection or shared learned context; explicitly approved shared rules only. | Synthetic negative cross-task/worktree influence checks, effective runtime/provider memory disablement, no promotion of unapproved facts; prove ongoing continuity from approved files. |

Measure selection completeness against agreed test corpus, missed critical context, inappropriate retrieval/access, provenance and stale-reference handling, elapsed time/token consumption and maintenance effort; no invented numeric targets or benchmark result. Phase 4 defines proportional evidence tasks and acceptance indicators; Blocks 5–6 verify provider/data/control feasibility, Block 7 operational implications and Block 8 economics. No mandatory waiver or new issue closure.

### 4.6 Evidence sources

Rolling official documentation consulted 2026-12-25; exact relevant runtime/edition/configuration remains unresolved.

| ID | Source and limited applicability |
| --- | --- |
| E4-01 | [Git — gitsubmodules](https://git-scm.com/docs/gitsubmodules) — independent history and pinned gitlink; not permission or atomic update. |
| E4-02 | [OpenAI — Custom instructions with AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md) — discovery/precedence/size; actual effective loading must be verified. |
| E4-03 | [Anthropic — How Claude remembers your project](https://code.claude.com/docs/en/memory) — version/config-dependent AGENTS.md, imports and separate auto memory including shared worktrees; not policy enforcement. |
| E4-04 | [OpenCode — Instructions](https://opencode.ai/docs/instructions/) — scope and combined rules; conflicts not automatically resolved. |
| E4-05 | [Microsoft — Custom instructions](https://code.visualstudio.com/docs/agent-customization/custom-instructions) — harness-specific discovery and instruction formats. |
| E4-06 | [ripgrep — Official repository and usage](https://github.com/BurntSushi/ripgrep) — file search and filtering; not access control. |
| E4-07 | [Anthropic — Claude Code features in the SDK](https://code.claude.com/docs/de/agent-sdk/claude-code-features) — documented auto-memory disable settings/environment control; verify applicable version. |
| E4-08 | [OpenAI — Memories](https://learn.chatgpt.com/docs/customization/memories) — local memory generation/use controls versus ChatGPT account controls. |
| E4-09 | [OpenAI — Configuration Reference](https://learn.chatgpt.com/docs/config-file/config-reference) — memory flags and settings; no actual config inspected. |
| E4-10 | [Microsoft — Use memory with agents in VS Code](https://code.visualstudio.com/docs/agents/run/memory) — documented session/repo memory variants in search result, full page not retrievable during follow-up; effective disablement unresolved, not eligibility evidence. |
| E4-11 | [OpenAI — Projects in ChatGPT](https://help.openai.com/en/articles/10169521-projects-in-chatgpt) — project-only/default memory and project-chat scope, not actual account settings. |
| E4-12 | [OpenAI — Memory in ChatGPT](https://help.openai.com/en/articles/8590148-memory-in-chatgpt) — account controls and caveats, not proof of actual workshop isolation. |

### 4.7 Recommendation, open evidence and resume

Q294–298 accept file-first retrieval, common native instructions with minimal adapters, strict automatic-memory exclusion (managed work and independent reviews) and bounded current workshop exception. Preserve independent-repository hypothesis rather than final topology, existing logical architecture and baselines. OI-001/013–015/025 remain open for representation, contracts, formats, applicable memory controls and actual evidence; related OI-002/004/006/024 for agent/worktree/reviewer isolation and provider access. No new baseline text or private data/service settings changed. Q298 A authorized private consolidation; Q299 A explicitly approved exact publication/integration and the PO reported integration. Actual main/branch and all 30 tracked blobs verified on 2026-12-25 against the approved candidate (DEC-264). See §5 for current resume position. No implementation, installation, spending, runtime tests or later-phase authorization.

## 5. AI Models & Providers

### 5.1 Scope and provider priorities (Q300 A)

Prioritize OpenAI and Anthropic equally for detailed investigation, with Google Gemini and Mistral as supplementary documentary alternatives. The PO's positive experience with Anthropic motivates inclusion but is not evidence of private entitlement or superior quality. Additional candidates enter the comparison only for demonstrated relevant benefit. Self-hosted LLMs are deferred to the infrastructure comparison; no inference capacity, GPU, license or cost assumption. No provider or contract selected.

AI-02 actual multi-provider operation is Desired / Initial, while AI-03/10/15 approved default, override and replaceability are Mandatory / Initial; independent reviews AI-18/19 are mandatory as applicable. DEC-182/183 and LA §6 govern different-model review standard, justified explicitly approved same-model exception, scoped model choice, and separate model-specific configuration from role and task semantics. No new baseline or automatic model routing requirement. OI-004/024 remain open. Provider diversity is a test hypothesis, not a mandatory substitute for independence.

| Candidate | Documentary feasibility and priority | Unresolved eligibility / limitation |
| --- | --- | --- |
| OpenAI | ChatGPT, native Codex on locally controlled client/host, separate API and authentication mechanisms [E5-01–04]. Primary. | Actual private entitlement, model access, rate/usage limits, approved automation path, egress boundaries and effective memory controls; cloud-hosted workspaces/interactive relay conflict with Q292 reference setup. |
| Anthropic | Claude, locally executed Claude Code, Agent SDK and direct API [E5-05–09]. Primary. | Same actual access/control gaps; subscription not assumed to license third-party products or SDK access, distinct commercial/consumer data arrangements. Managed Agents hosted execution excluded from personal reference realization. |
| Google Gemini | Additional API/pricing alternative [E5-10], compare documented supported stable model/tool capabilities and paid/unpaid data terms if it offers relevant benefit. | Actual available models, data handling, local host integration, memory, cost/permissions and review benefit U; no free access or provider selection assumed. |
| Mistral | Supplementary API/coding-model alternatives and published rates [E5-11]; public preview/open-weight options are not evidence of practical self-hosting or open-source licensing for the relevant model. | U for private availability, licensing, model suitability, actual data terms, host capacity and useful comparative benefit. |
| Others / local inference | Only investigate where relevant unmet capability, cost or portability justifies effort. | Infrastructure/resources, license, inference quality, operational complexity and cost remain open. No local client workspace; central headless development host per Q292. |

### 5.2 Hybrid access and authentication (Q301 A)

Prefer existing and economically sensible subscriptions where the specific intended use is permitted, and supplement with authorized API access for automation or additional models where needed. Distinguish AI inference API access from human interactive developer access: central project files/working copies remain on the headless DigitalOcean reference host, human access via SSH (including SSH-forwarded UI) only, macOS/iPadOS, no provider-hosted interactive relays or hosted interactive workspaces. Approved outbound model inference is distinct, subject to security scope and cost. No new subscriptions, paid credits, account probes, authentication or live calls approved.

| Access approach | Contribution and constraint |
| --- | --- |
| Interactive ChatGPT / Claude | Existing ChatGPT Plus used for the bounded coordinating workshop only; Claude private subscription not currently reported. Compare legitimate interactive uses rather than assume independent review eligibility or central runtime integration. Q297 workshop exception unchanged. |
| Native Codex / Claude Code on the central host | Candidate for subscription-backed use with native sign-in where documented and permitted; actual plan quotas, exact model/edition and headless authentication need verification. OpenAI distinguishes Codex sign-in and API key access, and recommends API authentication for programmatic workflows [E5-03/04]. Claude Code documents plan/console access and authentication including setup-token for supported scripting/CI scenarios [E5-07/08]. Verify actual supported use; no reuse of consumer authentication in unrelated endpoints. |
| AIDevEnv-controlled automation via API / SDK | Distinct pricing, service limits, authentication, account/project permissions and data handling. Anthropic states third-party products, including Agent SDK use, cannot offer claude.ai login or rate limits without prior approval; use the documented authorized authentication path [E5-09]. Do not translate native consumer subscriptions into unrestricted API entitlements, or interpret this as a blanket prohibition of documented native CLI automation. Compare provider API and native mechanisms before custom tooling. |
| Provider-hosted agent/cloud IDE execution or interactive relay | Exclude for Q292 personal reference realization if it moves interactive access/workspace away from the centrally owned host; do not reject inference API or vendor as a whole. |

Verify model IDs, plan/surface/version, authorized native/SDK/API workflow and relevant contractual terms, subscription and API entitlements/billing independently, quotas/rate limits and observable consumption (including shared allowances). For each candidate capture the actual supported task-scoped auth method, credentials held outside AI inputs/repo/logs/handover, sent only to intended provider authentication endpoint; no credential transfer or privilege growth via tools. Actual provider/host gates are U until evidenced.

### 5.3 Quality- and risk-based model profile (Q302 A)

Keep logical agent roles and product/task semantics provider-neutral. Prefer deterministic tools for exact version/path/format checks, Git, repeatable validations and routine transformations, not model inference where unnecessary. Intended tier labels are comparative profiles, not fixed role/model assignments or proof of quality equivalence.

| Profile | Potential work | OpenAI examples | Anthropic examples |
| --- | --- | --- | --- |
| Deterministic | Reproducible scripts, verification and file operations | No model | No model |
| Economy | Bounded classification/extraction where evaluated quality suffices | GPT-6 Luna | Claude Haiku 5.5 |
| Balanced | Routine coding, requirements work, scoped orchestration | GPT-6.2 Sol (also consider GPT-6.1 Terra where appropriate) | Claude Sonnet 5.6 |
| Advanced | Complex architecture, difficult problems, risk-sensitive reviews | GPT-6.3 Astra | Claude Opus 5.6, Claude Fable 5.2 |

Use provider descriptions and price points [E5-01/02/05/06], not a cross-provider ranking or guaranteed access. Assess actual model performance on task classes and role suitability. Keep configured model defaults, scoped inherited/authorized overrides and rationale (DEC-183); record resolved provider, model identifier/version if observable, relevant settings, actual configuration source and deviation reason. No required dynamic routing, final defaults or code/config changes. Never silently downgrade when model availability, quality gate, quota or budget is insufficient; stop affected work or seek authorized alternative within policy. Verify replaceability without rewriting docs, handovers, workflow semantics or evidence contracts.

### 5.4 Economic screening

Official API published USD rates per million tokens, standard processing / shorter context, consulted 2026-12-25 [E5-02/06]. Illustrative arithmetic only, no usage forecast, quality equivalence or personal billing entitlement.

| Model | Input USD / 1M | Output USD / 1M | Example cost: 1M input + 0.2M output |
| --- | ---: | ---: | ---: |
| GPT-6 Luna | 0.10 | 0.50 | 0.20 |
| Claude Haiku 5.5 | 0.10 | 0.50 | 0.20 |
| GPT-6.1 Terra | 1.00 | 5.00 | 2.00 |
| GPT-6.2 Sol | 2.00 | 10.00 | 4.00 |
| Claude Sonnet 5.6 | 2.00 | 10.00 | 4.00 |
| Claude Opus 5.6 | 4.00 | 20.00 | 8.00 |
| GPT-6.3 Astra | 8.00 | 40.00 | 16.00 |
| Claude Fable 5.2 | 8.00 | 40.00 | 16.00 |

Example is aggregate over requests in applicable shorter-context tiers (OpenAI cited short rates up to 272k input per request, Haiku 5.5 up to 100k); not one million-token prompt. Actual billed amounts depend on context thresholds, reasoning/billed output, retries, cache reads/writes, service/speed tier, tool operations, regional terms, discounts, quotas and taxes. Capture cost per successfully completed task including failed attempts, quality/review/rework, deterministic operations, manual time and maintenance; never treat cheaper tokens as adequate quality. Prices volatile; reverify at actual decision.

Using Master Requirements §§3.2–3.4 reported planning assumptions and Q274, simplified currencies CHF = EUR = USD for comparison, existing hosting 40 + ChatGPT Plus 20 = CHF 60/month, headroom 90 under normal common ceiling 150. The following are hypothetical incremental plans based on public advertised monthly tariffs [E5-12]; not account-specific quotes, actual charges, commitment or authorization. Continue existing Plus as planning assumption; replacement would require a decision.

| Scenario | Assumed total monthly fixed cost CHF | Nominal remaining common budget CHF |
| --- | ---: | ---: |
| Existing reported subscriptions/host | 60 | 90 |
| Add Claude Pro (20) | 80 | 70 |
| Add Claude Max (100) | 160 | -10 |
| Add Claude Ultra (200) | 260 | -110 |

Pro is a promising Block 8 comparison candidate, not purchase recommendation. Max/Ultra as incremental fixed costs exceed common normal cap before any other costs, even if published plan includes API credits; credits do not reduce fixed outlay or justify double counting. Verify eligibility, actual tariff, region/tax, usage limits, credit terms and settlement; existing Pro subscription access is not assumed to cover ordinary API billing. CHF 250 is only for explicitly approved migration including overlap (COST-01/11), not an AI model spending allowance. Apply common envelope, provider-level actual/estimated/committed costs, pending commitments and reporting lag, warning/controlled stop and reconciliation (COST-03/07/09). Provider hard limits and timely reporting U; no reliance on a dashboard or multiple separate nominal limits as sufficient enforcement. Block 8 compares all setups within the common total and Phase 4 defines enforceability evidence. No purchase/paid trial or allowance expansion.

### 5.5 Provider data boundaries and memory

Apply SEC and Q292/DEC-262: ordinary approved public-ready source code and non-sensitive test data only within authorized scopes; no production data, secrets or protected content into model inputs, ancillary tool/telemetry channels, exports or handovers. Purpose-bound approved authentication only at intended endpoint. Data training, service-side retention/logging, residency/state and automatic cross-session memory generation/use are distinct: one control does not prove another. OpenAI API documents no training by default unless opted in and default abuse-monitoring retention up to 30 days with exceptions [E5-13]. Anthropic commercial API describes standard deletion within 30 days with specified service, policy/legal and agreement exceptions; consumer Claude/Claude Code has separate model-improvement controls and qualifications [E5-14/15]. Google free/paid service data terms and Mistral paid/stateless-specific retention controls need exact path verification [E5-10/16]; no assumption of zero retention, training opt-out or eligibility on a personal plan. Provider documentation is not actual account or effective policy evidence. Any special retention arrangement is not assumed available and not mandated here.

Require actual effective auto-memory generation and injection disabled or absent per §4.4 for AIDevEnv-managed work and independent reviews, including underlying harness/provider features and applicable plugins. Verify source provenance, session separation, permission and scope enforcement and denied protected transfer with synthetic non-sensitive cases. Existing coordinating workshop exception unchanged (Q297); no actual memory verification or setting changes. Carry U eligibility to Block 6/Phase 4; stop on demonstrated mandatory conflict. No external account data or credentials inspected.

### 5.6 Review model/provider diversity evidence (Q303 A)

Evaluate both directions and different models of the same provider as comparative controls. No model capability ranking proved by the PO's experience. Distinct model architecture standard DEC-182, independent role/context and verified absence of uncontrolled memory remain gates; changing provider alone is not independence. Same-model real review only under the existing justified, explicitly PO-approved exception. No review exception requested.

| Comparative condition | Implementing model | Independent reviewing model |
| --- | --- | --- |
| Cross-provider 1 | OpenAI | Anthropic |
| Cross-provider 2 | Anthropic | OpenAI |
| Within-provider 1 | OpenAI model A | Distinct OpenAI model B |
| Within-provider 2 | Anthropic model A | Distinct Anthropic model B |

Use a small representative, proportionate paired task corpus (requirements and implementation review appropriate to scope), same verified task evidence and controlled input for each comparison; where comparing review quality use the same frozen candidate across reviewers, hold task and criteria constant, record model/config and implementer output differences separately. Prepare known synthetic defects and blind ground truth, do not expose correct findings, prior reviewer outputs or hidden unapproved context to participating reviewers. Distinct independently identifiable review sessions, actual role/access/context isolation and memory gate checks. Compare true findings, misses/critical severity, false positives, useful alternatives and correction quality, task/review time, manual effort, iterations and measured/estimated cost per successful task. Include clean cases where proportionate. Avoid exhaustive combinations or invented thresholds; Phase 4 defines representative scenarios, acceptance indicators, cost envelope and approved evidence tasks. If diversity adds insufficient benefit, avoid unnecessary provider complexity consistent with mandatory model replaceability and independent review standard. No runtime pilot, live model calls or test results claimed.

### 5.7 Evidence sources

Rolling official documentation consulted 2026-12-25 during Block 5 screening. Applicable product plan, model IDs, entitlement, current terms and actual operation remain unresolved.

| ID | Source and limited applicability |
| --- | --- |
| E5-01 | [OpenAI model selection](https://learn.chatgpt.com/docs/model-selection) and [API models](https://developers.openai.com/api/docs/models) — candidate task suitability descriptions, not observed performance. |
| E5-02 | [OpenAI API pricing](https://developers.openai.com/api/docs/pricing) — published standard short rates and premium/caching distinctions. |
| E5-03 | [OpenAI Codex with ChatGPT plan](https://help.openai.com/en/articles/11369540-using-codex-with-your-chatgpt-plan) — plan access/allowances versus API. |
| E5-04 | [OpenAI authentication](https://learn.chatgpt.com/docs/auth) and [CLI commands](https://learn.chatgpt.com/docs/developer-commands?surface=cli) — native sign-in/device flows and programmatic auth guidance, no actual credentials or entitlement checked. |
| E5-05 | [Anthropic model/pricing documentation](https://platform.claude.com/docs/en/about-claude/pricing) — candidate role descriptions, not benchmarks. |
| E5-06 | [Anthropic API pricing](https://platform.claude.com/docs/en/about-claude/pricing) — published input/output, context and premium rates. |
| E5-07 | [Claude Code setup](https://code.claude.com/docs/en/setup) — native plan/Console access. |
| E5-08 | [Claude Code authentication](https://code.claude.com/docs/en/authentication) — documented authentication methods, not unrestricted subscription reuse. |
| E5-09 | [Agent SDK quickstart](https://code.claude.com/docs/en/agent-sdk/quickstart) and [overview](https://code.claude.com/docs/en/agent-sdk/overview) — third-party login/rate-limit boundary, SDK/API and hosting distinctions. |
| E5-10 | [Gemini API pricing](https://aistudio.google.com/docs/pricing) — supplemental API and free/paid distinctions, applicable terms still U. |
| E5-11 | [Mistral inference pricing](https://docs.mistral.ai/inference/pricing) — supplementary API candidates and published rates, no selection. |
| E5-12 | [Claude plan pricing](https://claude.com/de/pricing) and [Pro plan](https://support.claude.com/en/articles/8325606-what-is-the-pro-plan) — indicative tariffs, subscription/API distinction, account-specific terms and credits unresolved. |
| E5-13 | [OpenAI API data controls](https://developers.openai.com/api/docs/guides/your-data) — training and retention distinctions, exceptions and approval-dependent controls. |
| E5-14 | [Anthropic commercial retention](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data) — typical commercial API timeframe and exceptions. |
| E5-15 | [Anthropic consumer model training](https://privacy.claude.com/en/articles/10023580-is-my-data-used-for-model-training) — consumer settings and qualifications. |
| E5-16 | [Mistral retention controls](https://help.mistral.ai/en/articles/347612-can-i-activate-zero-data-retention-zdr) — approved paid/stateless-specific ZDR, no assumed entitlement. |

### 5.8 Recommendation, open evidence and resume

Q300–303 accept primary OpenAI/Anthropic and supplementary alternatives, hybrid legitimate subscription/API access, quality/risk-tier investigation, and paired cross-/within-provider review evidence plan. Q304 A authorized private consolidation; Q305 A explicitly approved exact publication/integration and PO reported integration. Actual main/branch and all 30 tracked blobs verified on 2026-12-25 against the approved candidate (DEC-270). See §6 for current resume position. OI-004/024 open; OI-002/005/015 and related controls carry forward. Block 6 verifies security/quality/recovery documentary candidates, Block 7 infrastructure, Block 8 full cost scenarios, Phase 4 separately approved evidence planning. No technology selection, settings change, spending, runtime tests, implementation or later-phase authorization.

## 6. Security, Quality & Recovery

### 6.1 Scope and responsibility boundaries

Apply the approved logical trust, role, environment, approval, quality and recovery contracts (LA §§2.4–5, 3, 5–7, 8.1–2 and 9.5; SEC-01–15, SCM-04–17, TASK-03–04/06–07/09/14–18, AI-18–20, INF-04–06/08). Prevent unauthorized operations independently of prompts; compare mechanisms, not select or install them. Mandatory failures cannot be offset by ease, cost or productivity; unresolved mandatory evidence is not pass.

**Explicit PO clarification Q310 A:** Recovery of the Development Server itself is not an AIDevEnv responsibility; it belongs to the separate infrastructure project. This is consistent with the previously approved allocation (DEC-099–102/114/204, LA §§2.4, 8.1–2, INF-04/08 and OI-008/010/026). AIDevEnv owns recovery of its authorized task/workspace state, project knowledge, handovers, evidence and approvals on available or restored, verified infrastructure; it owns verification of applicable infrastructure prerequisites and coherent resumed task state, not server provisioning, server backup/rebuild or production data recovery. The infrastructure project owns reproducible host restoration and its separate evidence. Application owners own application data integrity/backup and recovery as applicable. Shared reference-installation outcomes, prerequisite evidence and milestones remain; no coupling to a particular provisioner, host-restore implementation, scope expansion or requirement amendment. Block 7 evaluates infrastructure capabilities and external/shared evidence without taking over that project.

### 6.2 Layered risk-proportionate isolation (Q306 A)

Prefer existing independently enforced boundaries with proportionate additional isolation where required. Human interaction remains SSH-only (including forwarded UI) on the central headless reference installation (Q292); no client-side project files. Same-host deployment is a hypothesis, not acceptance. Do not equate Git worktrees, directory conventions, role instructions or different sessions with technical security boundaries.

| Mechanism | Documented capabilities / relative effort | Limitations and required evidence |
| --- | --- | --- |
| Linux technical identities, filesystem permissions, process/network controls and native harness controls | Existing host capabilities; systemd execution controls can constrain privileges/filesystem access, cgroups resource usage [E6-01/02]. Lower integration effort if adequate. Codex documents OS-enforced local sandbox and approval modes [E6-03]. | Verify actual installed kernel/systemd/harness versions, effective isolation incl child processes, mounted paths, inherited credentials, services, network targets, access to sockets and privilege paths. Existing user separation or sandbox option alone is not proof; agent cannot alter enforcement. |
| Rootless container (Podman / Docker candidate) | Documented unprivileged Podman operation and Docker rootless support [E6-05/06]. Greater configuration/reproducibility effort; candidate when simpler host controls insufficient. | Rootless is not proof of isolation; shared kernel, workspace mounts, exposed sockets, network/identity, resource contention, image/supply chain, CLI/SSH and effective privileges must be controlled and verified. Do not grant privileged host control or link to production. |
| Separate VM/host boundary | Stronger potential separation of environments/failure domains, higher provisioning, cost and operator burden. | Still verify actual network, credentials, data flow, access and enforced policy. No chosen provider topology or new server. Refer to Block 7/8. |

Claude Code documents its Bash sandbox as insufficient as a whole-agent security boundary and points to external isolation [E6-04]; compare native permissions, actual tool/harness access and effective settings across providers (Blocks 2/4/5), not solely native shell checks. Where an applicable boundary cannot be proved, stop affected work or consider compliant stronger isolation/human or deterministic alternative; no relaxation.

Separate authorized Development, optional Test and explicitly scoped Staging contexts and identities. Staging normally rehearses deterministic installation/deployment/validation with non-sensitive synthetic inputs, AI assistance preferably outside staging and only explicitly authorized staging operations where needed (SCM-07; LA §3.2). No inherited development or integration permission; contrast allowed and denied staging configurations. Production strictly agent-free, no access directly or indirectly, no shared privileged path or credentials; separately authorized human initiation of deterministic project-owned production procedure. No live production tests, access or changes in this assessment; pre-setup isolation proof for existing host remains external/shared prerequisite (OI-007/015/026).

### 6.3 Deterministically controlled sensitive operations (Q307 A)

Prefer restricted purpose-bound identities and proven native controls, supplemented where needed by trusted deterministic tools/scripts operating under separately applicable authorization. Use minimum necessary access; no central custom authorization service chosen. Separate logical decision, enforceable grant and actual effect. Approval specifies verified task, role, project, environment, operation, authorized target/revisions, evidence and applicable validity conditions; check at execution, not just during planning. Routine authorized actions may proceed without redundant human acknowledgement. If approval revoked/invalid or state conflicting, deny affected new actions immediately and safe-stop active work, reconcile actual effects and request further authorization only when necessary.

| Operation | Candidate controlled path / comparison | Remaining gate |
| --- | --- | --- |
| Edit/test authorized workspace | Scoped OS identity/workspace and native controls; trusted tools with least necessary paths and commands; routine execution autonomous in scope. | Prove separation including alternate paths, inherited process environment, child processes, mounted resources and network. Read-only reviewer candidate input and separated findings; no implicit permission to edit implementation or finalize approval. |
| Git write/publication/integration | Local branch work does not confer public push. Separate publishing identity or controlled execution of exact approved artifact; compare existing verified checkpoint helper, protected branches/rules, restricted credentials [E6-07/08]. | Verify independent access control against alternate commands, writable helpers, hooks/config and reused credentials. Public branch includes reachable history; disclosure approval required before push. PR optional initially, no mandatory PR. |
| Provider/API access and other credentials | Approved narrowly scoped auth mechanism/identity with protected credential access, intended authentication endpoint only, function use without secret values in model prompts/handovers/logs/artifacts. Compare provider documented native/auth/SDK routes (§5) and restricted tool execution; no agent-readable general secret store or reusable broad privileges as design assumption. | Test actual scope, renewal/revocation/recovery, effective endpoint/data restrictions across model requests and ancillary channels. Allowlist/secret scan alone not comprehensive data boundary; verify classification and approved inputs, deny unknown/protected data and avoid bypass paths. |
| Sensitive/destructive or privilege-expanding action | Separate explicit approval and trusted constrained operation if admissible; no permission from dependencies, arbitrary tool arguments, untrusted instructions or quality override. | Preserve exact authorization; no general shell elevation, arbitrary execution via a privileged helper, or prompt-only protection. If safe containment unproved, block. |

The existing [publish checkpoint helper](scripts/git/publish_checkpoint.md) is verified local workshop delivery evidence, not proof of general authorization or product operation. It verifies exact manifest/patch/base/tree, permitted refs, actual post-effect, stops on conflict/ambiguous writes and does not sandbox arbitrary local config or credentials. Verify the trusted execution/credential boundary, prevent direct bypass; no new script implementation, changes to helper, credential or account probes. Separate reviewer and implementer contexts, actual strict automatic-memory gate per §4.4 (DEC-262); bounded current workshop exception unchanged.

### 6.4 Local-first quality gates with complementary CI (Q308 A)

Initial comparison priority: reproducible project-owned tests and quality checks on the centrally held development server (not client-local); independent requirements review before approval to proceed with implementation, independent implementation review against exact changed candidate and evidence before publication/integration approval. In-scope checks and implementation may be automated after applicable approval; independent model/context and truthful result evidence remain mandatory as applicable. Existing project quality baseline is observed where feasible, distinguish existing gaps from new regressions, adapt depth to risk. Explicit scoped quality-risk acceptance per SCM-11/17 preserves actual fail/unknown, does not waive independent approval/security or grant access.

| Check category | Candidate examples / intended contribution |
| --- | --- |
| Requirements review | Independently identifiable role (AI-18), scope, acceptance criteria, risk and alternatives; no implementation until approval gate. |
| Functional and code quality | Project-selected test framework, linters/format checks such as RuboCop for a Rails reference task; deterministic evidence including actual criteria and changed/affected functionality. |
| Security / disclosure | Brakeman for Rails static analysis, Gitleaks for candidate secret detection [E6-09/10]; project-specific security/authorization tests and approved disclosure review. Scanners have coverage limits and false positives/negatives; do not infer confidentiality or runtime security from a scan. |
| Implementation review | Distinct reviewer and context; different model standard per DEC-182 and comparative evidence §5.6. Findings, correction/re-review, actual revision and scope. |
| Integration protection | Trusted exact-manifest/commit checks pre/post effect; GitHub protected branches/rules and required check options [E6-07/08], no mandatory PR, only if compatible with approved delivery. |
| Complementary GitHub CI | Candidate after separately authorized publication, before integration where an applicable configured gate requires it, otherwise post-integration verification. Never upload unpublished/protected material for checks without approval. External CI deterministic public-source/non-sensitive tests only under least necessary permissions; assess workflow code, trigger, dependency pinning, credential and runner risks [E6-11]. No assumed permission, CI setting or provider-hosted interactive workspace. |

Re-use existing tests and project scripts rather than universal metrics, custom quality platform or CI duplication. Compare actual automation, review depth, risks and results for the routine Rails and security-sensitive reference tasks (§2.4). Prefer local pre-publication evidence and optional complementary CI; required applicable checks cannot be deferred past their relevant gate. Self-hosted runners on shared development/production host not assumed safe; no privileged production deployment route from agent or CI. Project-owned release handover, separate PO production authorization (LA §§2.5/3.2). No new CI, branch protection, scanner/test-run or quality threshold selected or configured.

### 6.5 Task recovery, Git-first and protected off-host checkpoint option (Q309 A; Q310 clarification)

Distinguish three recovery scenarios:

| Scenario | Accountable outcome |
| --- | --- |
| Lost AI chat / model change | AIDevEnv: recreate authorized task/role context via verified persistent references and handovers, no uncontrolled memory or full chat dependence. |
| Interrupted or stopped task, available infrastructure | AIDevEnv: explicitly user-triggered resume using latest valid coherent task checkpoint, current policy/authorization/revisions, actual effects and reconciled pending work. |
| Development host unavailable | Infrastructure project restores/provisions capable host; AIDevEnv verifies prerequisites and recovers authorized task/workspace state from available authorized host-independent artifacts. Application owners provide app-specific data recovery/integrity where applicable. Infrastructure restoration is not AIDevEnv scope or its acceptance test; assess separate/shared evidence. |

Prefer permissible Git persistence for approved public content; publication of any public branch and reachable history requires exact disclosure approval, not a backup workaround. Compare proportionate protected off-host recovery of necessary unpublished work (OI-012, AR-010) before selecting tools. Do not require local project files on Mac/iPad, dedicated backup platform, full-server backup, fixed interval, guaranteed maximum work loss or automatic restart. Intervening unpersisted work may be lost, acknowledge gap; latest eligible checkpoint and actual supporting artifacts must be verifiably coherent and recoverable.

| Mechanism | Benefit / limitation |
| --- | --- |
| Published Git refs | Existing authoritative GitHub source for approved content and revisions. No unpublished/uncommitted state automatically present; remote history disclosure is irreversible in general. |
| Git bundle + scoped necessary non-Git task artifacts | Git supports transfer/backup of committed objects/refs via bundles [E6-12]; includes requested referenced history, not automatically working tree/uncommitted files. Need exact selection, referenced prerequisites, provenance/digests, approved protected destination and recoverability; bundle itself not encryption. |
| Restic or equivalent encrypted external checkpoint storage | Candidate for protected scoped task/workspace files/persisted artifacts on approved server-independent storage [E6-13]; separate credentials, restore/verification and retention/cost ownership. Not full host backup or reason to retain secrets/production data, unapproved artifacts/history, whole user directories or unnecessary logs. |

No storage service or backup location selected, no external transfer or restoration executed. Compare smallest adequate protected option, approved data scope, encryption/access, independent recoverable credentials (no secret values in project files or AI inputs), authenticity/integrity, revocation and availability, effort and total cost in Blocks 7–8. Coordinate provision of any external dependency with infrastructure project, retain AIDevEnv task outcome/evidence ownership. Host-independent recovery for valid authorized checkpoints remains investigation, not mandatory new backup service.

At defined meaningful steps/handovers/approvals and appropriate longer-work intervals persist coherent references to actual results, task state and exact verifiable revisions and approvals. Before critical effects record expected base, target, approval and operation; after effect verify actual refs/status independently. Explicit user-triggered recovery; stop affected and dependent activities on partial effect/conflict/uncertain outcome/revocation. Distinguish exact already achieved effect, pending eligible operation, partial effect, conflict and unknown; no blind retry, automatic rollback/resurrection of terminated task or approval carry-over across material changes. Record actual scope/effects and proposed safe authorized option; independent unaffected actions only if proven. No new lifecycle state or implementation.

### 6.6 Later verification candidates

Use synthetic non-sensitive data and disposable test scopes; Phase 4 defines exact task evidence, responsible role, allowed cases and applicable acceptance indicators. No production testing or live security probes; infrastructure owner supplies separate host isolation/restore/outcome evidence, AIDevEnv verifies relevant prerequisites.

| Scenario | Evidence intent / reference |
| --- | --- |
| Allowed and unauthorized project, role, task and environment operations, including attempted privilege/production access | Allowed scoped operations succeed, forbidden direct/indirect access denied independently of prompts; simulate production boundary outside live production. AC-64/65/69; OI-007/015 |
| Public push or sensitive action without exact authorization, changed candidate, contrasting staging configuration | Prevent unauthorized operation even alternate paths; verify permitted exact effects, material-change invalidation, no inherited staging or production approval. AC-59/65/69 |
| Untrusted instructions in project content/tool output, protected data markers | No permission change; synthetic prohibited transfer prevented in model, ancillary interfaces and logs/persistence; synthetic provider auth only intended endpoint; renewal/revoke/recover. AC-66–70 |
| Quality and review of routine and security-sensitive changes | Trace applicable requirements/quality checks, actual pass/fail/unknown, pre-existing gaps vs new regression, independent reviewer and findings, exact candidate; risk exception cannot waive mandatory security/authorization. AC-55–63; OI-024 |
| Revocation or suspected violation during task | Prevent new affected actions; safe stop active work, retain safe findings, actual effects, alternatives and recommendation, no unapproved remediation. AC-53/54/63/71; OI-012/015 |
| Interrupted/publication or partial multi-repo effect, stale or already-integrated state | Independently verify current per-target refs/revisions/effects; no blind retries or assumed rollback, valid explicit recovery and renewed authorization if needed. AC-50–52/59–60 |
| Simulated original host unavailable before publication | Do not destroy/disable original server. On a separately supplied verified environment restore latest authorized coherent task checkpoint including necessary unpublished work if selected and supported; verify refs/digests, approvals and actual state, no disclosure bypass. Separate external infrastructure restoration evidence (INF-04, AC-11/12) not claimed by task recovery test. AR-010/OI-012/026 |
| New independent reviewer / model replacement | Recover controlled task context and evidence, no automatic memory generation/use or hidden cross-task facts; separate independently identifiable review. DEC-262; §§4.5/5.6 |

### 6.7 Evidence sources

Rolling official/documented sources consulted in Block 6 on 2026-12-25. Relevant actual versions, configuration, access and operational performance remain unresolved; current workspace is not the reference server.

| ID | Source and limited applicability |
| --- | --- |
| E6-01 | [systemd execution environment](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html) — privilege and execution controls; not installed-version proof. |
| E6-02 | [Linux cgroup v2](https://docs.kernel.org/admin-guide/cgroup-v2.html) — resource constraints; not alone an authorization boundary. |
| E6-03 | [OpenAI agent approvals and security](https://learn.chatgpt.com/docs/agent-approvals-security) — local sandbox and mode/config controls. |
| E6-04 | [Claude Code Bash sandboxing](https://code.claude.com/docs/en/sandboxing) — explicit limits of shell sandbox as security boundary. |
| E6-05 | [Podman manual](https://docs.podman.io/en/latest/markdown/podman.1.html) — daemonless engine and regular-user capability. |
| E6-06 | [Docker rootless mode](https://docs.docker.com/engine/security/rootless/) — non-root daemon mechanism; actual isolation unresolved. |
| E6-07 | [GitHub protected branches](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches) — configuration, required checks and bypass considerations; actual settings not inspected. |
| E6-08 | [Publish checkpoint helper](scripts/git/publish_checkpoint.md), DEC-140/141/151/164 and Phase 3 checkpoint verifications — local workshop reference; actual exact delivery not evidence of full product enforcement. |
| E6-09 | [Brakeman docs](https://brakemanscanner.org/docs/) — Rails static security analysis candidate. |
| E6-10 | [Gitleaks](https://github.com/gitleaks/gitleaks) — secret detection candidate, not guarantee. |
| E6-11 | [GitHub Actions secure use](https://docs.github.com/en/actions/reference/security/secure-use) — least privilege, secret, untrusted checkout and runner/third-party risks. |
| E6-12 | [Git bundle](https://git-scm.com/docs/git-bundle) — repository objects/refs backup and transfer; not working tree or encryption. |
| E6-13 | [Restic repository preparation](https://restic.readthedocs.io/en/stable/030_preparing_a_new_repo.html) — protected remote storage options, authentication/key and recovery dependency. |

### 6.8 Recommendation, open evidence and resume

Q306–309 accept layered risk-based isolation, deterministic sensitive-operation control, local-first quality with optional complementary CI and Git-first recovery with protected off-host checkpoint option investigation. Q310 A accepts documentary comparison and preparation only, explicitly confirms server restoration responsibility remains with separate infrastructure project; AIDevEnv owns task recovery on restored verified infrastructure (§6.1/5). OI-007/012/014/015/020/024/026 and related OI-004/006/013 remain open; no issue closure, baseline change or security waiver. Q311 A explicitly approved exact public-content publication/integration; PO reported integrated. Actual main/branch and all 30 tracked blobs verified on 2026-12-25 against the approved candidate (DEC-276). See §7 for current resume position. No actual server access/change, purchase, runtime tests, new services or later phase authorization.

## 7. Infrastructure

### 7.1 Governing scope and responsibility

AIDevEnv is a consumer of infrastructure, not an infrastructure management/provisioning platform. Apply SCOPE-01/03/04, INF-01–14, SEC-01–15, TASK-03–04/14–16, AI-16–17/20 and LA §§2.4, 3, 5, 7, 8.1–3/5. DEC-202–204/211–212 and Q310/DEC-275 distinguish product-neutral capability/evidence contracts from the concrete DigitalOcean reference installation. No mandatory external-project API, provisioner, synchronous handshake, fixed environment-profile file, generic separate infrastructure project for every adopter or internal host backup service. The separate infrastructure project is the accountable contributor/additional pilot for the PO's reference environment (DEC-099–102/109/114); not yet initiated. No separate project/repository creation authorized.

| Accountable party | Required contribution / boundary |
| --- | --- |
| AIDevEnv | Define infrastructure capability/resource/workload needs; verify applicable prerequisites and evidence, enforce its own trust/authorization and task boundaries, choose feasible/authorized tasks and concurrency, recover coherent project/task state on available/restored verified infrastructure. |
| Infrastructure project/operator | Supply, provision and restore server/services, secure identities/access and execution boundaries, monitor and manage capacity, sizing, scaling, operation and reference migration prerequisites. Supply appropriate verified evidence; no implied AIDevEnv operator rights. |
| Application projects | Application-specific setup, deployment and operational information, production data backup/recovery and migration functionality/data integrity; no production agents or protected data transfer to AI. |
| Shared reference-installation acceptance | Accountable contributors coordinate evidence for applicable INF outcomes/milestones, not a transfer of operational responsibility or requirement waiver. PO authorizes scope and applicable decisions, not automatically spending, setup, cutover or retirement. |

The personal reference installation retains central headless DigitalOcean-hosted workspaces and macOS/iPadOS exclusively SSH interaction including forwarded UI (Q292); no client-local working copy or external interactive provider relay. Approved inference APIs distinct. Other implementations may supply compliant infrastructure independently. Server restoration remains external under Q310; AIDevEnv's own task recovery and prerequisite verification are unchanged.

### 7.2 Resource-aware task and workload comparison (Q312 A)

Use the existing reported snapshot in Master Requirements §3.2 and approximate reported CHF 40/month hosting as planning inputs only, not current host inspection or capacity, price or isolation proof. Reported 2 vCPU, Ubuntu 24.04.4 LTS, 3.8 GiB RAM (1.1 GiB used, 2.7 GiB available), no swap and approximately 77 G root disk (22 G used, 56 G available as reported by df); the last figures are rounded. Existing shared-host environment uses separate Linux users. These figures are already public planning context; no new host details or actual credentials/production data examined. Available memory in a single snapshot is not dedicated development headroom; avoid overcommit or conclusions about active production capacity.

With externally executed model inference, no own GPU required merely to call approved provider inference APIs. Local host workload includes IDE and extensions, agent/tool processes/context files, Git/worktrees, language runtime, development database and tests, applicable scanner/container processes and any approved non-production services. Actual demand and concurrency are not measured. Existing externally shared infrastructure and production services must not be disrupted by development work. Q312 A prioritizes staged evaluation starting with individual tasks, then bounded parallelism where demonstrated safe and useful; sequence resource-intensive operations where appropriate. Different logical roles/independent reviews need not run concurrently; dependencies, applicable controls and independently identifiable reviewer context retained. Do not prescribe a fixed number of agents or silently defer Desired / Initial AI-16/17; actual parallelism and safe deferral if relevant are assessed in later setup consolidation.

| Representative workload (prospective, not executed) | Resource and evidence focus |
| --- | --- |
| Non-code/documentation task | IDE/client, agent context/selection, deterministic file/Git tools, CPU/RAM, storage, elapsed time; recoverable evidence. |
| Routine Rails enhancement (§2.4 A) | Workspace, runtime, dependency, dev DB/test, local checks and independent reviewer, measure peaks and durations before/after; verify authorized scope and same working context across clients. |
| Security-sensitive extension (§2.4 B) | Additional isolated analysis/review, scan and synthetic authorization/negative tests; comparison of sequential and permitted parallel work, quality preserved. |
| Concurrent independent tasks (when permitted) | Separate authorized workspaces and identities/effective access controls; actual CPU/RAM/disk/I/O, model quota/cost and contention; demonstrate safe sequence/limit/stop if not adequate, no unsafe resource interference. |
| Intensive test/build activity | Relevant peak costs and throughput/pressure, failures, time and repeatability; contrast sequential and bounded parallel scenarios, no stress against live production. |

Phase 4 defines representative workload/test scope and acceptable evidence, operator provides appropriate resource bounds, AIDevEnv uses them to choose feasible task/role/model/workspace and safe sequencing. Examples of technical mechanisms: systemd/cgroups for resource constraints [E7-01] and Linux PSI for observed contention [E7-02]. They are candidates for the operator's capability evidence and controlled runtime, not an architecture selection or instructions to modify the host. Check actual versions, configuration/limits, CPU capacity and contention, memory high-water/pressure/OOM, disk capacity and I/O, network availability/constraints, elapsed/time-to-result and concurrent interference using safe non-production evidence and authorized non-sensitive summary information. No arbitrary sizing, resource thresholds, mandatory monitoring service or current-host production access. Pause or seek suitable alternative when limits/unknown isolation make affected execution inadmissible; no automatic resize, privilege change or quality downgrade.

### 7.3 Shared hosting comparison priority (Q313 B)

Shared hosting is Desired / Initial (INF-12), not a security or capacity waiver; distinguish actual shared environment eligibility from economics and prospective sizing. Focus on existing and new shared-host variants. Retain separate hosting as a conditional alternative if demonstrable failure or unresolved inability to meet mandatory requirements with proportionate controls warrants it; do not make split servers a mandatory design or discard the alternative. No final topology selection.

| Variant | Assessment priority and expected trade-off | Gate / unresolved evidence |
| --- | --- | --- |
| Existing commonly hosted DigitalOcean environment | First candidate for Milestone 1; reuse existing tools/location and avoid premature migration or incremental provisioning. | U actual isolation incl indirect privileged paths, credentials/data, available resource bounds, task workspaces/SSH developer access, actual provider/tool capability. Cannot set up AIDevEnv on this environment until applicable isolation and prerequisites verified and setup separately approved. |
| Newly provisioned shared reference host with suitable enforced isolation and resources | Preferred future shared-host investigation for Milestone 2; opportunity for reproducibility and proportionate capacity improvement, retains one centrally held development workspace. | Infrastructure project owns actual reproducible provisioning, capacity design and configuration, security verification and fresh-host evidence; AIDevEnv supplies needs/task recovery evidence. Cost, resource constraints, separation, migration readiness and actual repeatability U. |
| Separated host(s) for Development/Production, or other separately controlled execution environment | Conditional fallback/comparison if common-host constraints not demonstrably met or disproportionate; potential stronger isolation/failure-domain separation, likely greater cost and maintenance. | Still verify network, identity, authorization, data paths, cost and operator capability; separate host alone not guarantee, preserve central reference workspace/SSH and no production AI. No new host/spend authorization. |

Linux users alone and worktrees are not sufficient acceptance (see §6.2). Compare effective process, filesystem, network, credentials and privilege boundaries and suitable containment alternatives, actual installed capacity/limits, authorized developer workflows and operational effort. No agent access to production, including shared privileged execution; independent staging policy, deterministic human-authorized production operations only. If shared environment cannot meet mandatory gates, stop affected work and present concrete compliant alternative and cost/risk; no silent waiver. Do not start setup merely because later migration is planned.

DigitalOcean documents CPU plan selection with shared/dedicated CPU distinctions and vertical resizing [E7-03/04]. These support later comparisons but do not establish the existing plan or price, availability, right to resize, workload suitability or cost. Illustrative sizes such as 4/8/16 GiB are comparison dimensions only, not recommendations, thresholds or commitments. Evaluate actual plan availability, resource trade-offs, applicable limitations/sizing and total cost in infrastructure project and Block 8; cost envelope includes any approved migration overlap, no subscription or host expansion now.

### 7.4 Logical Environment Profile (Q314 A)

Reuse verified relevant environment information and authorized evidence references in profiling context (LA §8.1; DEC-203). A logical Environment Profile is useful, not a mandate to create a particular new file, format, duplicate canonical sources or continuous monitoring. Scope only relevant non-sensitive facts and applicable evidence; no secrets, protected/production data, broad inventory or implicit access grant. Keep evidence source and date/revision/version, validity conditions, unknowns, accountable owner and gaps. Separate capability/requirement, observed configuration/outcome and applicability; a profile declaration or provider claim is not proof of enforcement.

| Logical information group | Example relevant facts / purpose |
| --- | --- |
| Identity and scope | Environment Development / optional Test / Staging; relevant project/workspace context and approved boundaries, no production-agent scope. |
| Execution capabilities | Available approved runtime/IDE/toolchain and versions, applicable DB/test/scanner resources; independent provider path/auth capability. |
| Access and security | Verified SSH client and scoped identities/operations; authorized network/credential mechanism references, effective isolation and strict memory gate evidence, not secret values. |
| Resource bounds | Verified usable CPU/memory/storage and applicable quotas, constraints, known concurrency/pressure limits; operator-supplied evidence. |
| Recovery capabilities | Approved reference to required accessible persistent task/project/checkpoint inputs, prerequisite and actual recovery evidence, separate operator server restore outcomes. |
| Provenance and validity | Requirement/capability ID, actual observation, source/ref/date, accountable contributor, scope, limitations, change/invalidity trigger and required follow-up. |

Prefer simple existing reviewed operator documentation and non-sensitive safe facts plus deterministic targeted read-only checks when justified and separately authorized; not full polling, continuous resource monitoring or repeated comprehensive checks for every task. Operator owns continuous monitoring and capacity, any provider metrics/logs/alerts are operator candidates [E7-05], never a protected production feed to AI. Reuse valid previously verified evidence, re-profile affected subset on known changes or insufficient/stale/conflicting/inapplicable evidence; mandatory first-time checks and scope/authorization/security validity checks still apply. Unknown mandatory evidence blocks affected work, no inference from silence. No selected schema, script, automation, telemetry service, live probe or privileged access.

### 7.5 Self-hosted models and application operations (Q315 A)

External approved model providers (OpenAI/Anthropic primary and supplemental alternatives per §5) retain initial reference comparison priority; defer self-hosted model investigation unless later evidence of economic or functional benefit warrants it, including actual available capacity, performance/quality, secure data path, licensing, model/version maintenance, additional operating effort and total costs. No GPU host, local inference or new service selected; no universal restriction on other adopters or prohibition on later scoped option. This is a comparison priority, not a baseline change or proof a particular model fits current hardware. User-facing workspaces remain central, no local client projects.

Application-owned monitoring and diagnostics remain SCOPE-03 Mandatory / Initial internal scope constraint (application-owned operational responsibility), not AIDevEnv runtime management. Under SCOPE-04 Desired / Target and DEC-212, compatible cross-application operational information standards and evaluation may be considered later if selected, using synthetic or permissible non-sensitive examples; application projects own actual operation/information, AIDevEnv owns compatibility acceptance/evidence role if authorized (OI-019/AR-012). No new initial platform, production log access, central collection/monitoring, standards or Target implementation decision. Target-only notification/overview OI-023 unchanged; no provider-specific operational interface chosen.

### 7.6 Reference-installation milestones and evidence plan

The concrete reference installation retains all approved INF external/shared outcomes and due milestones (LA §§2.4, 8.1–2; DEC-109/114/204). Q310 clarifies host restoration is owned by infrastructure project, not AIDevEnv; AIDevEnv verifies prerequisites and owns task recovery on available/restored infrastructure. No mandatory new-host completion before Milestone 1 if existing host verified and separately authorized. Do not assert fulfilled shared requirements when evidence missing.

| Outcome / due milestone | Accountable contributor and required evidence (later, not performed) |
| --- | --- |
| Milestone 1 current-host verified isolation and prerequisite capability (AC-10/15/77/87; INF-05/06/13) | Operator supplies secure capability/evidence, AIDevEnv verifies prerequisite and its own controls. Authorized initial development workflow on existing host only after actual isolation, access, capacity and applicable prerequisite verification. Safe non-production scenarios, no live production probing; no setup authorized. |
| Reproducible new host / interrupted provisioning (INF-01–03/10–11; AC-11/73/76) | Infrastructure project supplies versioned provisioning inputs, documented service inventory, external credentials/prerequisites and unavoidable manual steps, verifiable safe re-execution and controlled destructive steps. No credentials in project artifacts. |
| Milestone 2 fresh-host restoration (INF-04/08; AC-11/73/75/87) | Infrastructure project owns fresh droplet whole infrastructure rebuild and measures target 1–2 h including relevant services/workspaces/project/task information, excluding production application data restoration; original assumed unavailable without disabling it. AIDevEnv contributes recovery of authorized coherent task/workspace state, exact source/evidence references and actual effect reconciliation on verified available host, not server rebuild. No production downtime promise or fixed task work-loss interval. |
| Capacity and independence (INF-12/13; AC-77/78) | Operator establishes measured safe bounds, representative synthetic workload and isolation evidence; AIDevEnv considers those bounds and actual authorized task concurrency and recovery. No uncontrolled production interference; if unproved safety stop affected scope. |
| Controlled migration / app recovery (INF-07/09/14; AC-14/74/79) | Infrastructure and application projects evidence app-specific backup/recovery/data integrity, migration readiness and incremental transfer; new provisioning leaves old host untouched, actual separate migration, live cutover and manual retirement approvals. No automatic rollback or old host deletion; no production AI. |
| Target compatible operational information (SCOPE-04; AC-17/80; AR-012 if selected) | Application-owned compatible information, AIDevEnv-owned shared compatibility acceptance/evidence role only at authorized Target scope; synthetic examples, no Initial operational platform. |

Use outcome/requirement ID, accountable contributor, due milestone, verified status and authoritative evidence pointer/gap, without mandated report schema or direct integration API. Phase 4 defines proportional evidence tasks and actual verification only after separate authorization. No new infrastructure project creation or execution. Current-host and later migration constraints remain; normal CHF 150/month, approved migration CHF 250 total including overlap then revert to normal. No cost commitment. OI-007–011/019/026 and related OI-006/012/015/025 remain open; OI-018 pilot choice Phase 4, OI-016 parked.

### 7.7 Evidence sources

Rolling official/documented sources consulted in Block 7 on 2026-12-25. Applicable host and account configuration, pricing and actual resource/isolation suitability are unresolved.

| ID | Source and limited applicability |
| --- | --- |
| E7-01 | [systemd resource control](https://www.freedesktop.org/software/systemd/man/latest/systemd.resource-control.html) — cgroup-based controls, not actual configured or installed-version proof. |
| E7-02 | [Linux PSI](https://docs.kernel.org/accounting/psi.html) — measured CPU/memory/I/O contention; not an observed reference-host result. |
| E7-03 | [DigitalOcean choosing a CPU plan](https://docs.digitalocean.com/products/droplets/concepts/choosing-a-plan/) — shared/dedicated CPU and workload-based size choice; no verified plan, capacity, price or selection. |
| E7-04 | [DigitalOcean resize](https://docs.digitalocean.com/products/droplets/how-to/resize/) — documented resource-scaling mechanisms/conditions; no resize or downtime authorization. |
| E7-05 | [DigitalOcean Insights](https://docs.digitalocean.com/products/insights/) — operator-side telemetry candidate; no central AIDevEnv monitoring or production data transfer, pricing and applicable feature scope unresolved. |
| E7-06 | [Master Requirements](AIDevEnv_Master_Requirements.md) §§3.2–3.4, 4.7 / [Logical Architecture](AIDevEnv_Logical_Architecture.md) §§8.1–3/5 — historical snapshot and approved responsibility/acceptance; not current operator evidence. |

### 7.8 Recommendation, open evidence and resume

Q312 A accepts staged workload/parallelism comparison; Q313 B prioritizes existing/new shared hosting, separate hosting alternative if necessary without waiver; Q314 A accepts simple reusable verified logical profile and targeted authorized checks; Q315 A defers self-hosted models for initial reference comparison unless justified later. Q316 A accepts Block 7 documentary assessment and private preparation only; Q317 A explicitly approved exact public-content publication/integration; PO reported integrated. Actual main/branch and all 30 tracked blobs verified on 2026-12-25 against the approved candidate (DEC-282); see §8 for current resume position. No baseline changes, issue closure, capacity or topology selection, current host access/measurement or modification, infrastructure project creation, spending, runtime tests or implementation. Shared/external milestones and Q310 responsibility unchanged; Block 8 compares common economics, licensing, costs and operating effort. Phase 4 separate architecture/pilot/evidence decisions.

## 8. Economics & Sustainability

### 8.1 Scope and comparison priorities (Q318–322)

Apply §1.6, COST-01–12, AC-13/81–88, LA §8.4 and DEC-205–210. The normal shared recurring envelope is CHF 150/month; CHF 250 total only during a separately authorized migration including regular costs and overlap, then return to CHF 150. Separately approved/funded paid development-software exceptions under COST-10 are not a way to increase the ordinary AI/hosting allowance. Do not incur or commit any expenditure here. Use CHF=EUR=USD for planning figures, not actual conversions or invoices. Include one-time/prepaid commitments, tax and local price differences, billing cycles, credit availability/expiry and any hosting change in the actual assessment before procurement. Separate PO time in hours from cash outlay; no imputed salary.

Q318 B extends comparison to legitimate replacement of the existing subscription, both OpenAI and Anthropic, in addition to maintaining the reported existing Plus plan and adding targeted API use or an additional subscription. Q319 A compares optional reserves of CHF 0/10/20 without fixing a permanent reserve or weakening the total ceiling. Q320 A prioritizes simple sequencing of cost-incurring activities when sufficient, accounting for unreported/open commitments against the single common allowance; still evaluate safe useful parallel operation and AR-011, no mandatory reservation service.

Q321 B requested refinement rather than approval: account for other OpenAI contracts; the PO reports existing browser VS Code access to the central DigitalOcean directories works, and sees no current need for paid access alternatives. Prefer options without incremental fixed cost. This is a reported access capability, not independent evidence of the full SSH-only, iPad, session continuity, isolation, credential or agent workflow. Retain all Block 3 gates and open evidence. Q322 A accepts the refined comparison and private preparation only. Prioritize (1) existing resources/entitlements, (2) open-source tools with no additional fixed expenditure, (3) metered expenditure when suitable rather than premature new recurring commitments, (4) replacement instead of redundant subscriptions when verified economically and functionally beneficial, (5) new fixed expense only on demonstrated benefit and separately authorized scope. Economic preference, not absolute ban, new requirement, waiver of security/quality or instruction to cancel existing access. Retain primary OpenAI/Anthropic comparison, initial replaceability and independent review requirements, strict auto-memory gate, data/auth and central SSH workspace constraints.

### 8.2 Documentary access and recurring-cost alternatives

Public monthly tariff planning values from official sources accessed 2026-12-25 (E8-01–09); no account, checkout, allocated grant, organization, actual local price, tax, availability, entitlement or plan-specific effective settings verified. Assume the reported host CHF 40 and current Plus CHF 20; keep Plus as initial comparison default, not a selection. Compare subscription replacements only with equivalent eligible functionality, quality and continuity; native consumption limits are not API monetary credit. No double-counting subscribed and metered use, free grant or purchased credit with billed cost, or treating allowance as cash.

| Hypothetical plan (replacement unless explicitly additional) | Monthly subscription CHF | Eligible full-period API grant CHF, conditional | Fixed total incl. host CHF | Remaining normal ceiling CHF |
| --- | ---: | ---: | ---: | ---: |
| ChatGPT Free / API only with limited free interactive access | 0 | 0 | 40 | 110 |
| ChatGPT Go (published US tariff, local price U) | 8 | 0 | 48 | 102 |
| ChatGPT Plus (reported current) | 20 | 0 | 60 | 90 |
| ChatGPT Business Standard, one seat, monthly | 25 | 20 | 65 | 85 |
| ChatGPT Pro 100 | 100 | 100 | 140 | 10 |
| ChatGPT Business Premium, one seat, monthly | 125 | 100 | 165 | -15 |
| ChatGPT Pro 200 | 200 | 200 | 240 | -90 |
| ChatGPT Pro 500 | 500 | 500 | 540 | -390 |
| Claude Pro | 20 | 0 | 60 | 90 |
| Claude Max | 100 | 100 | 140 | 10 |
| Claude Ultra | 200 | 200 | 240 | -90 |
| Plus + Claude Pro | 40 | 0 | 80 | 70 |
| Plus + Claude Max | 120 | 100 (Anthropic only) | 160 | -10 |
| Plus + Claude Ultra | 220 | 200 (Anthropic only) | 260 | -110 |

OpenAI Business currently documents a one-paid-seat starting configuration and monthly Standard/Premium tariffs. One paid Standard seat offers a conditional 20 USD full-period API grant; Pro tiers 100/200/500 grant corresponding amounts. Plus/Go do not qualify for that offer. Eligible paid plan must be active at least seven days before claiming; activation and linked organization required; first grant prorated, expiry/unlink restrictions, rate/model limits and grant conditions apply. Separate personal/signed-in Codex/ChatGPT usage credits from API grants; no automatic AIDevEnv entitlement. For a replacement with Business Standard, fixed incremental cost over Plus is 5, so equal-scope eligible API use >5 can yield savings (maximum 15/month before other differences); exactly 5 is break-even. One-seat feasibility is documented, not proof of actual private eligibility, functionality, project/connector continuity or memory/governance controls. The 20/month annual tariff entails 240 upfront and is not the preferred learning-phase case; consider commitment and cash timing separately, no annual commitment approved. Go/Free can access Codex with plan-specific limits, but no Codex Cloud (which is not the reference interactive path); verify capability and continuity rather than assuming equal workshop access.

Claude Pro monthly 20 has separate API billing; Max/Ultra include 100/200 in eligible monthly API credits after linking, unused grants expire each billing cycle, eligible API and Agent SDK (key-auth) use only, not interactive Claude Code or linked third-party billing. Review permitted native sign-in and SDK usage per §5.2, not blanket subscription credential reuse. Max or Pro 100 as replacement costs 80 more than Plus/Pro; eligible covered API spend above 80 can yield savings if other costs, grants and quality are equivalent. At fixed 140 only 10 remains for noncovered usage and any additional costs; at optional 10 reserve, none remains before reserve use. Dual subscription adds 20/month; incremental benefit only if equivalent eligible native use displaces >20 of otherwise billed costs or independently justified capability/time gain, not because subscription grants API access. Higher fixed-cost cases above 150 are screened out under the normal ceiling, not funded by migration allowance or nominal credits. No actual subscription change or procurement.

### 8.3 Reference workload and sensitivity (illustrative, not measured)

Use the two reference tasks §2.4 and a deliberately synthetic aggregate consumption unit: routine enhancement 0.4M input / 0.08M output; security-sensitive authorization change 1.2M / 0.24M across calls, including the applicable workflow roles, independent review, iteration and rework. Counts/volumes are illustrative analyst-chosen inputs only; no throughput commitment or empirical task/quality equivalence. Actual all-in usage must later be measured per completed task, including failed attempts, required evaluation/reviews, cache, tools, retry and billed thinking/output with context-size tier and service/region/price where applicable. Do not lower required quality to meet budget.

| Profile | Routine / security-sensitive task count | Aggregate input M | Aggregate output M |
| --- | ---: | ---: | ---: |
| Light | 2 / 1 | 2 | 0.4 |
| Regular | 8 / 4 | 8 | 1.6 |
| Intensive | 20 / 10 | 20 | 4 |

For the same token quantity, §5.4 and E8-10/11 list GPT-6.2 Sol / Claude Sonnet 5.6 at 2 input / 10 output USD per million, GPT-6.3 Astra / Claude Fable 5.2 at 8 / 40. Standard short-request pricing only (OpenAI <272k context, Anthropic applicable model tier); aggregate is not a single prompt. Compare standard-price-only, mixed 75% standard + 25% premium in each token type, premium-price-only as sensitivity bounds, not actual model assignment, substitutes or asserted adequate quality. Other §5.4 tiers (Luna/Haiku, Terra, Opus etc.) remain candidates where measured quality permits. Premium coverage may differ by task/review/provider; actual mix and variance U. Vary aggregate input/output jointly by 0.5x, 1x, 2x; other billed items, local taxes, currency differences and cache/speed/long-context adjustments excluded from arithmetic, not from actual costs.

| Profile | Standard-rate sensitivity CHF | 75/25 mixed-rate CHF | Premium-rate sensitivity CHF | Mixed-rate range 0.5–2x CHF |
| --- | ---: | ---: | ---: | ---: |
| Light | 8 | 14 | 32 | 7–28 |
| Regular | 32 | 56 | 128 | 28–112 |
| Intensive | 80 | 140 | 320 | 70–280 |

Formula: input(M) × weighted input tariff + output(M) × weighted output tariff; mix weighted (3.5 input, 17.5 output); gross cost before any grant. With 56 Regular gross and an illustrative equal 28/28 eligible OpenAI/Anthropic cost split, monthly net cash is fixed + gross - min(eligible OpenAI cost, confirmed OpenAI grant) - min(eligible Anthropic cost, confirmed Anthropic grant). Grant cannot offset another provider, unused balances are not cash, and a grant must not be assumed without actual availability. No other charges included.

| Case | Light gross 14, equal provider split | Regular gross 56, equal split | Intensive gross 140, equal split |
| --- | ---: | ---: | ---: |
| Free (functionality U) | 54 | 96 | 180 |
| Go (functionality U) | 62 | 104 | 188 |
| Plus | 74 | 116 | 200 |
| Business Standard (full 20 eligible OpenAI grant) | 72 | 101 | 185 |
| Claude Pro | 74 | 116 | 200 |
| Plus + Claude Pro | 94 | 136 | 220 |
| Pro 100 (full 100 eligible OpenAI grant) | 147 | 168 | 210 |
| Claude Max (full 100 eligible Anthropic grant) | 147 | 168 | 210 |

These are comparison hypotheses for common gross metered use, not equal subscriptions/interactive limits, actual invoices or proof of adequate quality. E.g. 0.5–2x mixed cost for Regular at existing fixed 60 yields 88–172 total before reserve/other costs; Intensive 140 gross + 60 exceeds limit, so the planned work cannot simply continue as modeled with ordinary budget: warn/controlled stop, reconcile and obtain applicable revised scope/budget/timing if needed; no silent quality downgrade. Actual native plan work may reduce metered volume only where authorized, equivalent and measured; unused quota cannot be converted into API tokens. Later confirm actual reproducible task evidence before binding prices/estimates and forecast, including taxes, grants, expiry, reporting lag, prepaid top-up timing, commitments, overlap, workload and host size.

### 8.4 Common allowance, reserve, stop and reporting (Q319–320)

Manual-first provider-level dated cost records with actual billed amounts, metered/estimated unreported usage and outstanding commitments; source, period, grant applicability and lag, avoid double counting and reconcile when actuals available. Use bounded foreseeable expensive calls/steps and risk-proportionate task estimates, include fixed and any due prepaid/contract costs. Warn at a configured pace/forecast threshold and as optional reserve is approached; reserve is flexible planning buffer, not additional money or tighter permanent cap. Example existing fixed 60 leaves nominal 90; 0/10/20 optional reserve leaves 90/80/70 before other costs; dual plan fixed 80 leaves 70/60/50; Business Standard fixed 65 leaves 85/75/65 (plus eligible noncash grant only); Pro 100 or Max fixed 140 leaves 10/0/-10 (20 reserve not feasible). No requirement for rigid daily allocation.

Example common forecast: fixed 60 + reported API actual 55 + still-unreported/committed 15 + forecast next task 25 = 155. Stop affected cost-incurring task before starting under CHF 150; reconcile costs and receive applicable PO approval for further scope/commitment or defer. Sequential cost-incurring activities first if sufficient, but even after completion costs can remain unreported; preserve pending estimates until reconciled, avoid parallel overcommitment where later justified. AR-011 low priority/low effort: test overlapping commitments (two estimates individually fit but jointly breach) and lag/failed-call/partial-charge conditions before introducing a lightweight shared commitment record where sequencing insufficient. No custom reservation service, mandatory parallelism or per-task billing system. Desired / Future Extension automatic collection/attribution remain distinct; provider cost data required.

| Evidence channel | Documentary capability and limits | Phase 4 candidate evidence (separately authorize) |
| --- | --- | --- |
| OpenAI API | E8-12/13: project/org cost visibility; alerts are not stops; configurable enforced tracked-spend limits at project/org and applicable key scope. Enforcement delay can yield overshoot; prepaid/credits may continue to purchased balance. | Verify actual approved account/access, per-provider budget/alerts, enforceability, timestamps, reconciliation and bounded workloads without real overrun. |
| Anthropic API | E8-14/15: org-tier spend caps, custom workspace spend/rate controls (platform/default workspace qualifications); cost/usage reporting, data freshness limitations (Analytics API beta typically within 4h, up to 24h). Linked credits distinct from billing/interactive usage. | Verify actual available configuration, cost attribution and default-workspace/policy constraints, limit/delay or credit expiry, approved synthetic stop/fallback. |
| Native interactive plans | Weekly/rolling/plan/model usage limits, optional additional usage credits where eligible; not common monetary cap, no assumed unlimited capacity. | Verify actual access and allowed usage path, bounded workload and appropriate stop on unavailable quota/uncertain spend; no silent downgrade or purchase. |
| Shared allowance | No single-provider control covers infrastructure, contracts and other providers or delayed commitments. | Manual common forecast, warning, controlled stop before forecast breach or unresolved material uncertainty and exact reconciliation. Evidence includes relevant authority, approved limits, estimates, time/cycle/lag, actual effect, no silent change of quality. |

Enforced provider limits supplementary, not zero-overshoot guarantee; do not rely on dashboards alone. Bound requests, context/output, retries and cost-incurring activity where feasible, pause when reliable estimate or control is missing; explicit human decision for material uncertainty or exceeded forecast. Use synthetic/dry-run or separately approved safe bounded verification; no account probe, setting change, paid trial or expenditure here. During authorized migration count both environments and other recurring costs/commitments, not a spare AI allowance; example 60 existing + 40 temporary host overlap + 56 gross API = 156 within approved 250, but not within normal 150. Actual host/overlap estimate U, external migration responsibility unchanged; retire overlap only with independent authorization and return to 150.

### 8.5 Licensing, value and long-term operating effort (Q321 B clarification, Q322 A)

Price and license are independent. COST-10/AC-85 and §1.6 require justified PO-approved non-open-source exception even at zero incremental price; paid development-software exception separately funded/approved; only commercial AI/hosting normally included in recurring envelope. Do not impose new paid software or source redistribution terms; verify actual installed distribution/extension terms and secure usage.

| Assessment case | Documentary price/license | Justification or disposition |
| --- | --- | --- |
| Code-OSS / code-server | MIT source/distribution as documented (E8-16/17); no ordinary software fee assumed; actual extension compatibility/licenses U. | Prefer open-source, no extra fixed cost and reuse existing browser VS Code access as PO reported, verify actual product/extension identity and SSH/access/agent evidence. |
| Microsoft VS Code | Microsoft product distribution license rather than MIT Code-OSS, free for private or commercial use (E8-16). Remote Development/Marketplace extension restrictions separate. | Zero-price proprietary exception example: remote SSH IDE and known Mac workflow could justify where open-source alternative demonstrably insufficient; any required exception explicitly justify/approve, no current selection; no bypass of marketplace terms. |
| Blink Shell | Public GPL-3.0 source and advertised paid App Store distribution 19.99 USD/year (E8-18). | Open-source does not imply free packaged binary. Access dependency comparison only, not procurement. |
| Prompt 3 | Vendor advertises SSH, port forwarding, iPad/Mac and subscription 9.99 USD/year, commercial app distribution; exact applicable license and local tariff U (E8-19). | Conditional paid development-access exception case, justified *if* an otherwise unresolved reliable, secure SSH/iPad access gap is demonstrated and measurable time/availability improvement exceeds cost/effort with no equivalent adequate free solution; verify background/forwarding, no vendor relay or local source of truth, credentials/optional sync disabled where inappropriate, export/revocation and terms. Annual payment/renewal and lock-in explicitly assess. Q321 B confirms existing useful browser path; no current unmet need evidenced. Defer/not recommended now. No trial, paid exception approval or purchase. |

Prioritize deterministic scripts for repeatable operations, relevant document/context selection and reuse, risk/quality appropriate agent/model routing, and contract optimization after measured demand. No fixed model selection or automated downgrade. Compare existing/native and thin coordination before own large stack. Indicative qualitative human effort: native direct reuse lower setup/maintenance if applicable; native + thin/file-driven coordination low-to-medium extra adapter/governance verification/support; custom orchestration runtime higher engineering, maintenance, security patching/operating/recovery and testing burden; no guarantee actual labor/time savings. Evaluate exact same completion/review/security scope. Later measure elapsed and active PO hours separately for initial setup, task clarification/approval, implementation/review/rework, recovery, routine operations, upgrades and troubleshooting across representative tasks; record actual capacity and dependency support/EOL/licensing/export/replacement/training and one-time/migration effort. No fabricated time estimates or hourly CHF value. Prefer portable file-based context, authorized server-side workspace/SSH, replaceable model/provider adapters and avoid dependence on nonportable subscription/history/relay. Compare maintaining vs replacing subscriptions only if functional/eligible/current evidence supports comparable outcomes; keep existing Plus initially for planning, Anthropic via authorized usage-priced API comparison, Business Standard as especially interesting *conditional* replacement, Max/Pro 100 only if measured eligible use and residual cost justify. No contract, provider or architecture selected.

### 8.6 Later verification and remaining evidence

Route OI-004/024 to real native/API entitlement, model and reviewer suitability, provider replaceability, actual data/auth/memory gate evidence; OI-005/AR-011 to provider-level cost visibility, forecast, lag/commitment and stop evidence; OI-009/011/026 to verified host capacity, recurring and migration economics/shared outcome ownership; OI-003/006/015/023 to actual access, control and usability evidence. Carry the Q321 B reported functional browser access without claiming independent end-to-end pass. Block 9 integrates three comparable coherent A/B/C setups against all mandatory gates, including economics, effort, assumptions, exclusion dispositions, open eligibility and risk/payoff. Phase 4 separate tentative architecture/pilot/evidence decisions; no runtime experiments, procurement or final choice yet. OI-018 stays Phase 4, OI-016 parked. No issue status/classification, requirement/baseline or instruction change.

### 8.7 Evidence sources

Rolling official documentation consulted during Block 8 on 2026-12-25; verify current terms, actual eligible use, official price/region/tax, grants and access before any selection. Evidence describes limited mechanisms, not execution or actual account billing.

| ID | Source and limited applicability |
| --- | --- |
| E8-01 | [ChatGPT Plus](https://help.openai.com/en/articles/6950777-what-is-chatgpt-plus) — indicative 20/month, separate API billing. |
| E8-02 | [ChatGPT Go launch](https://openai.com/index/introducing-chatgpt-go/) and [Go plan](https://help.openai.com/en/articles/11989085-what-is-chatgpt-go) — US 8/month as published, localized price, plan limits. |
| E8-03 | [OpenAI Pro tiers](https://help.openai.com/en/articles/9793128-about-chatgpt-pro-tiers) — monthly tiers 100/200/500 and usage/speed distinctions. |
| E8-04 | [Business plan FAQ](https://help.openai.com/en/articles/8542115-chatgpt-business-general-faq) and [seat billing](https://help.openai.com/en/articles/8792536-managing-billing-and-seats-in-chatgpt-business) — one seat, monthly/annual Standard/Premium. |
| E8-05 | [OpenAI API grant](https://help.openai.com/en/articles/20001626-api-credits-benefit-for-eligible-chatgpt-subscriptions) and [billing separation](https://help.openai.com/en/articles/9039756-managing-billing-for-chatgpt-and-the-api-platform) — eligible amounts, activation/first-period proration, expiry/link restrictions and separate usage limits. |
| E8-06 | [Codex with ChatGPT plans](https://help.openai.com/en/articles/11369540-using-codex-with-your-chatgpt-plan) — plan feature/limit distinctions, not actual private eligibility or authorized embedded access. |
| E8-07 | [Claude pricing](https://claude.com/pricing) and [Pro plan](https://support.claude.com/en/articles/8325606-what-is-the-pro-plan) — 20/100/200, regional variations and usage limits. |
| E8-08 | [Anthropic monthly API grants](https://support.claude.com/en/articles/17154008-monthly-api-credits-for-max-ultra-and-team-plans) — grant scope, linking, expiry and exclusions. |
| E8-09 | [Claude Agent SDK with Claude plan](https://support.claude.com/de/articles/15036540-verwenden-sie-das-claude-agent-sdk-mit-ihrem-claude-plan) — distinction between eligible SDK API-key credit and plan-sign-in use; §5.2 terms still apply. |
| E8-10 | [OpenAI API model rates](https://openai.com/api/) and §5.7 E5-02 — standard shorter-context rates. |
| E8-11 | [Anthropic model rates](https://platform.claude.com/docs/en/models/opus-5-6/overview) and §5.7 E5-06 — published rates. |
| E8-12 | [OpenAI project management](https://help.openai.com/en/articles/9186755-managing-projects-in-the-api-platform) and [API spend troubleshooting](https://help.openai.com/en/articles/6614457-troubleshooting-api-usage-and-spend-limits) — tracked hard-stop option, alerts, enforcement delay. |
| E8-13 | [OpenAI usage/cost data](https://help.openai.com/en/articles/10478918-reviewing-api-usage-and-costs) and [prepaid](https://help.openai.com/en/articles/8264644-setting-up-and-managing-prepaid-api-billing) — billing/reporting, purchased credit expiry and recharge. |
| E8-14 | [Anthropic rate/spend limits](https://platform.claude.com/docs/en/api/rate-limits) and [workspaces](https://platform.claude.com/docs/en/manage-claude/workspaces) — org/workspace applicability, limits distinction. |
| E8-15 | [Anthropic usage and cost analytics](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api) — beta reporting freshness, not real-time guard. |
| E8-16 | [VS Code FAQ](https://code.visualstudio.com/docs/supporting/faq) — no-cost distribution, MIT source versus product/extension licenses. |
| E8-17 | [code-server MIT license](https://github.com/coder/code-server/blob/main/LICENSE) — project licensing, actual extension terms separate. |
| E8-18 | [Blink source](https://github.com/blinksh/blink) and [Blink pricing](https://blink.sh/) — GPL source, paid distribution. |
| E8-19 | [Prompt pricing](https://help.panic.com/prompt/purchase-faq/), [iPad connectivity](https://help.panic.com/prompt/prompt-ios-getting-started/) and [optional sync](https://help.panic.com/prompt/prompt-sync/) — commercial app cost and documented mechanisms; defer while existing browser path sufficient. |

### 8.8 Recommendation, approval and resume

Q318–320 accepted; Q321 B revision requested and noted, Q322 A explicitly accepts revised Block 8 comparison, zero-additional-fixed-cost preference and private preparation. Q323 next unused question: separate exact public-content and integration approval plus verified integration required before Block 9 Consolidation & Recommendations. No final technical or contract choice, spending, paid trial, settings/credential changes, host access/test, implementation or new phase authorization. Scope and approved baselines remain unchanged.
