# AIDevEnv — Repository Maintenance Scripts

| Field | Value |
| --- | --- |
| Project | AIDevEnv |
| Document Type | Repository tool conventions and index |
| Version | 0.1.2 |
| Last Updated | 2026-12-24 |
| Status | Local repository-maintenance conventions accepted Q170–173 and DEC-152; tool inclusion verified Q183 |
| Owner | Majo (Product Owner) |
| Purpose | Find existing deterministic tools and define local conventions without imposing platform-wide architecture. |

## 1. Conventions

- Use Ruby preferentially for complex scripts; Bash is appropriate when justified for administrative tasks or bootstrap prerequisites. This publication helper uses Bash because Ruby was not installed in the test environment; Bash, Git and jq were available and the safety behavior could be tested. No additional dependency installation is authorized.
- Group scripts by purpose (initially `git/`); introduce further folders or reusable libraries only when necessary. Keep disposable tests under `test/<purpose>/`.
- Document common conventions and index here. A script's `--help` is the primary CLI parameter reference. Describe non-obvious safety invariants in source comments and provide a companion Markdown document for complex contracts, prerequisites and recovery. Do not duplicate the full help in multiple documents.
- State-changing tools default to a dry run; require explicit `--apply`. Expose `--help`; provide `--verbose`, `--format text|json` and `--version` where useful.
- Use explicit task inputs, stable return statuses and scoped authorization. Pin relevant manifests/digests and expected refs; do not mistake the execution flag or a self-declared manifest for human authorization.
- Do not hardcode users' local directories, read or print secret values, bypass credential handling, disable trust validation, use generic force/skip-validation switches or automatically retry ambiguous writes. Report actual effects and stop on conflict. Where practical, support idempotent resumption and test it locally.
- Private checkpoint transport ZIPs contain one top-level directory named exactly as the ZIP basename (without extension), with every payload file below it; no loose root files (DEC-152). Validate archive structure and payload digests before handover. Private transport artifacts remain outside the repository.
- These conventions govern only the AIDevEnv repository-maintenance pilot. They are not a new product requirement, a selected platform architecture or approval for infrastructure/production work.

## 2. Tool index

| Tool | Purpose | Details | Tests |
| --- | --- | --- | --- |
| [git/publish_checkpoint.sh](git/publish_checkpoint.sh) | Reproduce an approved Git patch and publish/integrate its exact tree through the existing authorized Git environment | [Manifest contract and recovery](git/publish_checkpoint.md) | [Disposable fixture tests](test/git/publish_checkpoint_test.sh) |
