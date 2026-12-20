#!/usr/bin/env bash
# Copyright (c) 2026 HVboom. MIT when separately approved for repository inclusion.
# Repository-maintenance helper; a manifest digest is not a substitute for PO authorization.
set -Eeuo pipefail

version=1.0.0
manifest="" digest="" mode=dry-run mode_set=0 transport=ssh format=text verbose=0
work="" repo_dir="" repository="" base="" base_tree="" candidate_tree="" baseline="" tag="" branch="" main="" approval=""
main_sha=unknown branch_sha=unknown tag_sha=unknown commit_sha="" effective_remote=""

usage() {
  cat <<'HELP'
Usage: bash publish_checkpoint.sh --manifest PATH --manifest-sha256 SHA256 [OPTIONS]

Validate and optionally publish one approved GitHub checkpoint. Default: dry-run.
  --manifest PATH            Approved JSON manifest; patch is beside it.
  --manifest-sha256 SHA256   Expected SHA-256 obtained from the approval record.
  --dry-run                 Validate remote state and reproduce local tree; no push (default).
  --apply                   Create/reuse exact approved branch commit, verify, fast-forward main.
  --transport ssh|https     Use existing GitHub authentication (default: ssh).
  --format text|json        Final structured result (default: text).
  --verbose                 Show validation milestones on stderr, not credentials.
  --version                 Show tool version.
  --help                    Show this help.
Requires Git, Bash, jq and standard Linux coreutils. No credential setup.
Exit codes: 0 verified result; 2 usage/prerequisite; 3 validation/conflict;
            4 read/local Git failure; 5 failed/uncertain remote write or verification.
HELP
}
cleanup() { if [[ -n "$work" && -d "$work" ]]; then rm -rf -- "$work"; fi; }
trap cleanup EXIT
progress() { if (( verbose )); then printf '%s\n' "$*" >&2; fi; }

result() {
  local status="$1" msg="$2"
  if [[ "$format" == json ]]; then
    jq -n --arg status "$status" --arg message "$msg" --arg mode "$mode" \
      --arg repository "$repository" --arg base "$base" --arg tree "$candidate_tree" \
      --arg commit "$commit_sha" --arg main "$main_sha" --arg branch "$branch_sha" --arg tag "$tag_sha" \
      '{status:$status,message:$message,mode:$mode,repository:$repository,base_commit:$base,candidate_tree:$tree,commit:$commit,remote:{main:$main,branch:$branch,baseline_tag:$tag}}'
  else
    printf 'STATUS=%s\nMESSAGE=%s\nMODE=%s\nREPOSITORY=%s\nBASE_COMMIT=%s\nCANDIDATE_TREE=%s\nCOMMIT=%s\nREMOTE_MAIN=%s\nREMOTE_BRANCH=%s\nREMOTE_BASELINE_TAG=%s\n' \
      "$status" "$msg" "$mode" "$repository" "$base" "$candidate_tree" "$commit_sha" "$main_sha" "$branch_sha" "$tag_sha"
  fi
}
fail() { local code="$1"; shift; result ERROR "$*"; exit "$code"; }
arg_error() { printf 'ERROR: %s\n' "$*" >&2; usage >&2; exit 2; }
need_arg() { [[ $# -ge 2 && -n "$2" && "$2" != --* ]] || arg_error "Missing value for $1"; }

while (($#)); do
  case "$1" in
    --manifest) need_arg "$@"; [[ -z "$manifest" ]] || arg_error "Duplicate --manifest"; manifest="$2"; shift 2;;
    --manifest-sha256) need_arg "$@"; [[ -z "$digest" ]] || arg_error "Duplicate --manifest-sha256"; digest="$2"; shift 2;;
    --dry-run|--apply) (( mode_set == 0 )) || arg_error "Choose exactly one execution mode"; mode="${1#--}"; mode_set=1; shift;;
    --transport) need_arg "$@"; transport="$2"; shift 2;;
    --format) need_arg "$@"; format="$2"; shift 2;;
    --verbose) verbose=1; shift;;
    --help) usage; exit 0;;
    --version) printf '%s\n' "$version"; exit 0;;
    *) arg_error "Unknown parameter: $1";;
  esac
done
[[ "$format" == text || "$format" == json ]] || arg_error "Invalid --format"
[[ "$transport" == ssh || "$transport" == https ]] || arg_error "Invalid --transport"
[[ -n "$manifest" && "$digest" =~ ^[0-9a-f]{64}$ ]] || arg_error "Manifest and lowercase expected SHA-256 required"
for cmd in git jq sha256sum mktemp cp realpath rm; do
  command -v "$cmd" >/dev/null 2>&1 || arg_error "Missing prerequisite: $cmd (nothing was changed)"
done
# Isolation: never write an inherited repository/index or trace credentials.
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR GIT_OBJECT_DIRECTORY GIT_ALTERNATE_OBJECT_DIRECTORIES GIT_NAMESPACE GIT_AUTHOR_DATE GIT_COMMITTER_DATE
export GIT_TERMINAL_PROMPT=0 GIT_TRACE=0 GIT_TRACE_PACKET=0 GIT_TRACE_CURL=0 GIT_CURL_VERBOSE=0 GIT_TRACE2=0 GIT_TRACE2_EVENT=0 GIT_TRACE2_PERF=0
[[ -f "$manifest" ]] || fail 3 "Manifest not found"
manifest="$(realpath -- "$manifest")" || fail 3 "Cannot resolve manifest"
work="$(mktemp -d -t aidevenv-checkpoint.XXXXXXXX)" || fail 4 "Cannot create isolated temporary workspace"
cp -- "$manifest" "$work/manifest.json" || fail 4 "Cannot snapshot manifest"
checksum="$(sha256sum -- "$work/manifest.json")"; checksum="${checksum%% *}"
[[ "$checksum" == "$digest" ]] || fail 3 "Manifest digest mismatch"
m="$work/manifest.json"
# JSON is data, not sourced or evaluated as a shell script.
jq -e '
  type=="object" and
  (keys | sort)==(["schema_version","approval_reference","repository","base_commit","base_tree","candidate_tree","baseline_tag","baseline_tag_commit","main_branch","branch","patch_file","patch_sha256","commit_message","author_name","author_email"]|sort) and
  .schema_version==1 and
  ([to_entries[]|select(.key!="schema_version")|.value]|all(type=="string" and length>0 and (test("[[:cntrl:]]")|not)))
' "$m" >/dev/null 2>&1 || fail 3 "Unsupported or invalid manifest schema"
val() { jq -er ".$1" "$m"; }
repository="$(val repository)"; base="$(val base_commit)"; base_tree="$(val base_tree)"; candidate_tree="$(val candidate_tree)"
tag="$(val baseline_tag)"; baseline="$(val baseline_tag_commit)"; main="$(val main_branch)"; branch="$(val branch)"
approval="$(val approval_reference)"; message="$(val commit_message)"; author_name="$(val author_name)"; author_email="$(val author_email)"
patch_file="$(val patch_file)"; patch_digest="$(val patch_sha256)"
[[ "$repository" =~ ^[A-Za-z0-9][A-Za-z0-9._-]*/[A-Za-z0-9][A-Za-z0-9._-]*$ ]] || fail 3 "Invalid GitHub repository identity"
for s in "$base" "$base_tree" "$candidate_tree" "$baseline"; do [[ "$s" =~ ^[0-9a-f]{40}$ ]] || fail 3 "Invalid Git object identity"; done
[[ "$base_tree" != "$candidate_tree" ]] || fail 3 "Empty change set"
[[ "$patch_digest" =~ ^[0-9a-f]{64}$ && "$patch_file" =~ ^[A-Za-z0-9][A-Za-z0-9._-]*\.patch$ ]] || fail 3 "Invalid patch filename or digest"
[[ "$main" != "$branch" ]] || fail 3 "Publication and integration branches must be distinct"
main_ref="refs/heads/$main"; branch_ref="refs/heads/$branch"; tag_ref="refs/tags/$tag"
for ref in "$main_ref" "$branch_ref" "$tag_ref"; do git check-ref-format "$ref" >/dev/null 2>&1 || fail 3 "Invalid Git ref"; done
[[ "$author_email" =~ ^[A-Za-z0-9._+-]+@users\.noreply\.github\.com$ ]] || fail 3 "Author must use explicitly approved public GitHub noreply identity"
(( ${#author_name} <= 128 && ${#message} <= 512 && ${#approval} <= 512 )) || fail 3 "Manifest metadata too long"
[[ -f "$(dirname -- "$manifest")/$patch_file" ]] || fail 3 "Patch not found beside manifest"
cp -- "$(dirname -- "$manifest")/$patch_file" "$work/checkpoint.patch" || fail 4 "Cannot snapshot patch"
checksum="$(sha256sum -- "$work/checkpoint.patch")"; checksum="${checksum%% *}"
[[ "$checksum" == "$patch_digest" ]] || fail 3 "Patch digest mismatch"
ssh_url="git@github.com:$repository.git"; https_url="https://github.com/$repository.git"
if [[ "$transport" == ssh ]]; then remote="$ssh_url"; else remote="$https_url"; fi

repo_dir="$work/repo"
git init --quiet --template='' "$repo_dir" >/dev/null 2>&1 || fail 4 "Cannot initialize isolated Git repository"
g() { git -C "$repo_dir" "$@"; }
# Use a dedicated local remote with an explicit push URL. Validate both resolved
# URLs, including Git's insteadOf/pushInsteadOf rules and multiple URL entries.
remote_name=aidevenv-approved
g remote add --no-tags "$remote_name" "$remote" >/dev/null 2>&1 || fail 4 "Cannot set isolated remote"
g config --local --add "remote.$remote_name.pushurl" "$remote" || fail 4 "Cannot set isolated push URL"
g config --local "remote.$remote_name.mirror" false || fail 4 "Cannot disable mirror behavior"
fetch_url="$(g remote get-url --all "$remote_name" 2>/dev/null)" || fail 4 "Cannot resolve Git fetch URL"
push_url="$(g remote get-url --push --all "$remote_name" 2>/dev/null)" || fail 4 "Cannot resolve Git push URL"
for effective_remote in "$fetch_url" "$push_url"; do
  [[ "$effective_remote" == "$ssh_url" || "$effective_remote" == "$https_url" ]] || fail 3 "Git URL rewrite or multiple URLs resolve outside approved GitHub repository"
  if [[ "$effective_remote" == "$https_url" ]]; then
    [[ -z "${GIT_SSL_NO_VERIFY:-}" ]] || fail 3 "GIT_SSL_NO_VERIFY is set; do not bypass TLS validation"
    tls_verify="$(g config --type=bool --get-urlmatch http.sslVerify "$https_url" 2>/dev/null || true)"
    [[ "$tls_verify" != false ]] || fail 3 "Git HTTPS certificate verification is disabled; stop"
  fi
done
progress "Manifest and patch digests verified; isolated repository and remote URLs validated."

read_refs() {
  local out sha ref extra
  main_sha=unknown; branch_sha=unknown; tag_sha=unknown
  if ! out="$(g ls-remote --refs "$remote_name" "$main_ref" "$branch_ref" "$tag_ref" 2>/dev/null)"; then return 1; fi
  main_sha=missing; branch_sha=missing; tag_sha=missing
  while IFS=$'\t' read -r sha ref extra; do
    [[ -n "$sha" ]] || continue
    [[ "$sha" =~ ^[0-9a-f]{40}$ && -z "${extra:-}" ]] || return 1
    case "$ref" in
      "$main_ref") [[ "$main_sha" == missing ]] || return 1; main_sha="$sha";;
      "$branch_ref") [[ "$branch_sha" == missing ]] || return 1; branch_sha="$sha";;
      "$tag_ref") [[ "$tag_sha" == missing ]] || return 1; tag_sha="$sha";;
      *) return 1;;
    esac
  done <<<"$out"
  [[ "$main_sha" != missing && "$tag_sha" != missing ]]
}
assert_refs() {
  local expected_main="$1" expected_branch="$2" code="$3" stage="$4"
  read_refs || fail "$code" "Cannot verify remote refs ($stage); stop, do not retry automatically"
  [[ "$main_sha" == "$expected_main" && "$branch_sha" == "$expected_branch" && "$tag_sha" == "$baseline" ]] ||
    fail "$code" "Remote refs differ from approved expectation ($stage); stop"
}
push_exact() {
  local ref="$1"
  progress "Publishing approved commit to $ref"
  # Explicit single ref; no force, tag following, recursive submodule push or bypass of hooks.
  if ! g push --porcelain --no-force --no-follow-tags --recurse-submodules=no "$remote_name" "$commit_sha:$ref" >/dev/null 2>&1; then
    read_refs || true
    fail 5 "Push failed or outcome uncertain for $ref; actual observed refs reported; no automatic retry"
  fi
}
verify_commit() {
  local sha="$1" actual
  actual="$(g show -s --format='%T%n%P%n%an%n%ae%n%cn%n%ce%n%B' "$sha" 2>/dev/null)" || return 1
  [[ "$actual" == "$(printf '%s\n%s\n%s\n%s\n%s\n%s\n%s' "$candidate_tree" "$base" "$author_name" "$author_email" "$author_name" "$author_email" "$message")" ]]
}

read_refs || fail 4 "Cannot read approved remote refs"
[[ "$tag_sha" == "$baseline" ]] || fail 3 "Baseline tag changed"
[[ "$main_sha" == "$base" || ( "$branch_sha" != missing && "$main_sha" == "$branch_sha" ) ]] ||
  fail 3 "Main does not match approved base or already integrated branch"
initial_main="$main_sha"; initial_branch="$branch_sha"
refspecs=("$main_ref:refs/verified/main" "$tag_ref:refs/verified/tag")
if [[ "$initial_branch" != missing ]]; then refspecs+=("$branch_ref:refs/verified/branch"); fi
g fetch --quiet --no-tags --no-recurse-submodules "$remote_name" "${refspecs[@]}" >/dev/null 2>&1 ||
  fail 4 "Cannot fetch approved Git refs; no remote write attempted"
[[ "$(g rev-parse refs/verified/main)" == "$initial_main" &&
   "$(g rev-parse refs/verified/tag)" == "$baseline" ]] || fail 3 "Fetched refs differ from initial observation"
if [[ "$initial_branch" != missing ]]; then
  [[ "$(g rev-parse refs/verified/branch)" == "$initial_branch" ]] || fail 3 "Publication branch changed during fetch"
fi
[[ "$(g cat-file -t "$base" 2>/dev/null)" == commit && "$(g cat-file -t "$baseline" 2>/dev/null)" == commit ]] || fail 3 "Required Git commits unavailable"
[[ "$(g rev-parse "$base^{tree}")" == "$base_tree" ]] || fail 3 "Base tree mismatch"
g read-tree "$base" || fail 4 "Cannot initialize isolated index"
g apply --cached --check "$work/checkpoint.patch" >/dev/null 2>&1 || fail 3 "Approved patch does not apply to verified base"
g apply --cached "$work/checkpoint.patch" >/dev/null 2>&1 || fail 3 "Cannot apply patch to isolated index"
g diff --cached --check "$base" >/dev/null 2>&1 || fail 3 "Git diff validation failed"
[[ "$(g write-tree)" == "$candidate_tree" ]] || fail 3 "Reproduced tree differs from approved candidate"
progress "Approved tree reproduced; base and baseline tag verified."
if [[ "$initial_branch" != missing ]]; then
  commit_sha="$initial_branch"
  verify_commit "$commit_sha" || fail 3 "Existing branch is not the exact authorized checkpoint; do not overwrite"
else
  # Scope identity only to this commit. No Git config or credentials are changed.
  commit_sha="$(GIT_AUTHOR_NAME="$author_name" GIT_AUTHOR_EMAIL="$author_email" GIT_COMMITTER_NAME="$author_name" GIT_COMMITTER_EMAIL="$author_email" \
    g -c commit.gpgsign=false commit-tree "$candidate_tree" -p "$base" -m "$message" 2>/dev/null)" || fail 4 "Cannot construct exact checkpoint commit"
  verify_commit "$commit_sha" || fail 3 "Constructed commit metadata or tree mismatch"
fi
assert_refs "$initial_main" "$initial_branch" 3 "pre-publication"

if [[ "$initial_main" == "$commit_sha" && "$initial_branch" == "$commit_sha" ]]; then
  result ALREADY_INTEGRATED "Exact approved checkpoint already present; no push performed"
  exit 0
fi
if [[ "$mode" == dry-run ]]; then
  result DRY_RUN_OK "All checks passed; no remote writes. Commit ID is provisional until actual publication"
  exit 0
fi

if [[ "$initial_branch" == missing ]]; then
  assert_refs "$base" missing 3 "before branch publication"
  push_exact "$branch_ref"
fi
assert_refs "$base" "$commit_sha" 5 "after branch publication / before integration"
progress "Branch verified; integrating the same commit into main."
push_exact "$main_ref"
assert_refs "$commit_sha" "$commit_sha" 5 "after integration"
result INTEGRATED "Exact approved checkpoint published and integrated; baseline tag unchanged"
