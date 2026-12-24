# AIDevEnv — Publish Approved Checkpoint

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Repository maintenance tool documentation |
| Version | 0.1.3 |
| Last Updated | 2026-12-24 |
| Status | Fixture-tested helper; real checkpoint delivery verified; local tool, not product implementation |
| Owner | Majo (Product Owner) |
| Purpose | Explain the manifest contract and safe execution/recovery of an approved documentation checkpoint. |

## 1. Applicability and prerequisites

Use only in an existing authorized non-production development environment, with Bash, Git, jq and standard Linux coreutils available. Use existing GitHub SSH or HTTPS authentication and host/TLS trust configuration. No credential is entered into the manifest or passed on the command line. No software installation, authentication setup or permission expansion is authorized by this tool. Use a trusted existing Git/SSH/HTTPS configuration on the execution machine; the helper does not sandbox arbitrary local credential helpers, Git hooks or SSH configuration. The Block 1 actual transport succeeded and was independently verified on GitHub (DEC-140/141); that is not general validation of every client configuration.

The tool accepts an exact, independently approved patch/manifest, reproduces the candidate tree locally, and publishes one single-parent commit to an explicitly named branch followed by a separately approved non-force fast-forward to main. The tool does not prepare a change set, conduct a substantive review, grant permission, choose a Git provider or orchestrate product delivery. CLI parameters and exit codes are documented in the script's `--help`.

## 2. Manifest contract (schema version 1)

The JSON manifest is treated strictly as data; it is copied and checked against an expected SHA-256 provided from the approval record, not executed. The patch is snapshotted beside it and checked against its approved digest.

| Field(s) | Meaning |
| --- | --- |
| schema_version | Integer 1; exact supported contract |
| approval_reference | Traceable approval reference; does not itself constitute authorization |
| repository | Canonical GitHub owner/repository; permitted SSH and HTTPS URLs are derived, not supplied by arbitrary arguments |
| base_commit, base_tree | Verified exact governing commit and tree prior to publication |
| candidate_tree | Exact approved final Git tree |
| baseline_tag, baseline_tag_commit | Approved unchanged lightweight baseline tag and target |
| main_branch, branch | Distinct explicit integration and publication branches |
| patch_file, patch_sha256 | Basename of the UTF-8 Git patch beside the manifest, and SHA-256 covering its exact bytes |
| commit_message | Approved single-line Git commit message |
| author_name, author_email | Approved public Git author/committer identity; GitHub noreply email, not an authentication credential |

Use the case-specific digest supplied with the approved transport package. An accepted manifest does not authorize additional changes, publication, spending or access.

## 3. Execution and verification

1. Check dependencies, parameter values, manifest and patch digests and safely parse JSON.
2. Create an isolated temporary repository without changing the user's repository or local Git settings. Resolve the dedicated fetch and push URLs and reject unexpected endpoints/multiple URLs and disabled HTTPS certificate verification. Use the existing authorized authentication mechanism. Fetch only the required refs and compare actual identities.
3. Reproduce the approved patch in the isolated index, check the Git tree and the expected base. Prepare an exact single-parent commit with the approved public identity and message (actual commit timestamp, so the first commit SHA is not predetermined). Reuse an existing branch only if its commit has the exact approved tree, parent and metadata. Verify actual branch/main/tag refs before publication.
4. Default dry-run exits here without any push. With separately authorized publication **and** integration and explicit apply mode, publish only the named branch if absent; verify the branch, unchanged main and tag. Push the same commit to the approved main branch by non-force fast-forward only. Check branch/main/tag again. Branch retained; no tag change, force, rollback, PR, commit or push beyond approved scope.
5. An already-integrated exact checkpoint is reported without another push. On a write failure or ambiguous result, inspect actual refs if possible, report the observed state and exit nonzero. No automatic retry, overwrite or recovery write. Retain the existing authority until actual success is verified.

This process uses ordinary non-force Git pushes, with immediate pre-/post-checks. It is not a distributed transaction or a lock across GitHub; simultaneous external changes are not supported. If conditions change during the operation, stop on detected conflict or discrepancy. The single-user workflow and explicit branch/commit constraints reduce risk but do not imply absolute atomicity across both pushes.

## 4. Result and recovery

Text output has named fields; JSON output provides their equivalent structured representation. Expected success statuses: `DRY_RUN_OK`, `INTEGRATED`, `ALREADY_INTEGRATED`. In dry-run the candidate commit ID is provisional. Upon nonzero exit, do not repeat the apply operation automatically: assess the reported `REMOTE_MAIN`, `REMOTE_BRANCH`, `REMOTE_BASELINE_TAG` and the actual repository before deciding whether the existing authorization permits resumption. An exact previously published branch can be reused; a conflicting branch is not overwritten. Do not send credential values or raw authentication traces to AI.

The local test runner uses disposable bare Git repositories and a shim that blocks non-fixture network operations. Run it through Bash; see [test script](../test/git/publish_checkpoint_test.sh). 18 disposable fixture cases passed. Actual live GitHub writes are separately verified from GitHub after the user performs the approved transport; the first three Block checkpoint integrations were independently verified (DEC-140/141, DEC-151, DEC-164). Refer to the [Phase 2 Decision Log](../../decisions/AIDevEnv_Phase2_Decision_Log.md) for subsequent specific approvals, actual commits and verification evidence rather than duplicating delivery history in tool documentation.
