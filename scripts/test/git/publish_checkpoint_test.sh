#!/usr/bin/env bash
# Disposable Git fixture tests; never contact GitHub or any other live repository.
set -Eeuo pipefail
script="$(realpath "$(dirname "${BASH_SOURCE[0]}")/../../git/publish_checkpoint.sh")"
real_git="$(command -v git)"
for x in jq sha256sum mktemp realpath; do command -v "$x" >/dev/null; done
tmp="$(mktemp -d -t aidevenv-checkpoint-tests.XXXXXXXX)"
trap 'rm -rf -- "$tmp"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR GIT_OBJECT_DIRECTORY GIT_ALTERNATE_OBJECT_DIRECTORIES GIT_NAMESPACE
remote="$tmp/remote.git"; repo="$tmp/source"; package="$tmp/package"
mkdir -p "$package" "$tmp/bin"
"$real_git" init --bare --quiet "$remote"
"$real_git" init --quiet "$repo"
"$real_git" -C "$repo" config user.name FixtureOwner
"$real_git" -C "$repo" config user.email 123+FixtureOwner@users.noreply.github.com
printf 'base\n' > "$repo/content.md"
"$real_git" -C "$repo" add content.md
"$real_git" -C "$repo" commit -qm "Fixture base"
base="$("$real_git" -C "$repo" rev-parse HEAD)"; base_tree="$("$real_git" -C "$repo" rev-parse HEAD^{tree})"
printf 'new\n' > "$repo/content.md"
mkdir -p "$repo/decisions"; printf 'record\n' > "$repo/decisions/log.md"
"$real_git" -C "$repo" add -A
candidate="$("$real_git" -C "$repo" write-tree)"
"$real_git" -C "$repo" diff --cached --binary --full-index "$base" > "$package/checkpoint.patch"
patch_digest="$(sha256sum "$package/checkpoint.patch" | cut -d' ' -f1)"
"$real_git" -C "$repo" push -q "$remote" "$base:refs/heads/main" "$base:refs/tags/baseline"
jq -n --arg base "$base" --arg bt "$base_tree" --arg candidate "$candidate" --arg patch "$patch_digest" '{
schema_version:1,approval_reference:"disposable test only",repository:"FixtureOwner/fixture",
base_commit:$base,base_tree:$bt,candidate_tree:$candidate,baseline_tag:"baseline",baseline_tag_commit:$base,
main_branch:"main",branch:"phase2/test",patch_file:"checkpoint.patch",patch_sha256:$patch,
commit_message:"Approved fixture change",author_name:"FixtureOwner",author_email:"123+FixtureOwner@users.noreply.github.com"}' > "$package/checkpoint.json"
cp "$package/checkpoint.json" "$package/original.json"; cp "$package/checkpoint.patch" "$package/original.patch"
# Inject a local Git shim only for the isolated test process. Exact fixture URL is
# redirected; any other GitHub URL is rejected. No network calls are permitted.
cat > "$tmp/bin/git" <<'SHIM'
#!/usr/bin/env bash
set -euo pipefail
args=(); cmd=""; last=""; seen=0
for a in "$@"; do
  case "$a" in push|fetch|ls-remote) cmd="$a";; esac
done
# Allow local configuration of the canonical fixture URLs. For actual
# remote operations, rewrite the dedicated remote name to the local bare repo.
for a in "$@"; do
  case "$a" in
    git@github.com:FixtureOwner/fixture.git|https://github.com/FixtureOwner/fixture.git)
      [[ -z "$cmd" ]] || { echo "Unexpected direct remote operation" >&2; exit 99; }
      args+=("$a");;
    aidevenv-approved)
      if [[ -n "$cmd" ]]; then
        seen=1; args+=("$TEST_REMOTE")
      else args+=("$a"); fi;;
    *github.com*|http:*|https:*|ssh:*) echo "Unexpected nonfixture network target" >&2; exit 99;;
    *) args+=("$a");;
  esac
  last="$a"
done
if [[ "$cmd" == push || "$cmd" == fetch || "$cmd" == ls-remote ]]; then
  (( seen == 1 )) || { echo "Blocked nonfixture remote operation" >&2; exit 99; }
fi
if [[ "$cmd" == push ]]; then
  printf '%s\n' "$last" >> "$TEST_PUSH_LOG"
  if [[ "${TEST_FAIL_REF:-}" == "${last#*:}" && "${TEST_FAIL_MODE:-}" == before ]]; then exit 1; fi
  "$REAL_GIT" "${args[@]}"
  if [[ "${TEST_FAIL_REF:-}" == "${last#*:}" && "${TEST_FAIL_MODE:-}" == after ]]; then exit 1; fi
  exit 0
fi
exec "$REAL_GIT" "${args[@]}"
SHIM
chmod +x "$tmp/bin/git"
export REAL_GIT="$real_git" TEST_REMOTE="$remote" TEST_PUSH_LOG="$tmp/push.log"
export PATH="$tmp/bin:$PATH"
digest() { sha256sum "$package/checkpoint.json" | cut -d' ' -f1; }
read_ref() { "$real_git" --git-dir="$remote" rev-parse --verify "$1" 2>/dev/null || true; }
reset_refs() {
  "$real_git" --git-dir="$remote" update-ref refs/heads/main "$base"
  "$real_git" --git-dir="$remote" update-ref refs/tags/baseline "$base"
  "$real_git" --git-dir="$remote" update-ref -d refs/heads/phase2/test
  cp "$package/original.json" "$package/checkpoint.json"
  cp "$package/original.patch" "$package/checkpoint.patch"
  : > "$TEST_PUSH_LOG"
}
run() {
  local expected="$1" status="$2"; shift 2; local rc
  set +e
  output="$(bash "$script" --manifest "$package/checkpoint.json" --manifest-sha256 "$(digest)" --format json "$@" 2>"$tmp/stderr")"
  rc=$?
  set -e
  if [[ "$rc" != "$expected" || "$(jq -r '.status // ""' <<<"$output" 2>/dev/null)" != "$status" ]]; then
    printf 'FAIL expected rc=%s status=%s got rc=%s\n%s\n' "$expected" "$status" "$rc" "$output" >&2
    cat "$tmp/stderr" >&2; exit 1
  fi
}
no_writes() {
  [[ ! -s "$TEST_PUSH_LOG" && "$(read_ref refs/heads/main)" == "$base" && "$(read_ref refs/heads/phase2/test)" == "" ]]
}
pass() { printf 'PASS: %s\n' "$*"; }
reset_refs; run 0 DRY_RUN_OK
no_writes; pass "default dry-run verifies exact tree without push"
reset_refs; run 0 INTEGRATED --apply
tip="$(read_ref refs/heads/main)"
[[ "$tip" != "$base" && "$(read_ref refs/heads/phase2/test)" == "$tip" && "$(read_ref refs/tags/baseline)" == "$base" ]]
[[ "$("$real_git" --git-dir="$remote" show -s --format='%T %P %ae %ce' "$tip")" == "$candidate $base 123+FixtureOwner@users.noreply.github.com 123+FixtureOwner@users.noreply.github.com" ]]
[[ "$(wc -l < "$TEST_PUSH_LOG")" == 2 ]]
pass "exact branch publish and non-force main integration"
: > "$TEST_PUSH_LOG"; run 0 ALREADY_INTEGRATED --apply
[[ ! -s "$TEST_PUSH_LOG" ]]; pass "idempotent already-integrated run"
# Exact branch left from a prior invocation: reuse, do not recreate or republish.
"$real_git" --git-dir="$remote" update-ref refs/heads/main "$base"; : > "$TEST_PUSH_LOG"
run 0 INTEGRATED --apply; [[ "$(read_ref refs/heads/main)" == "$tip" && "$(wc -l < "$TEST_PUSH_LOG")" == 1 ]]
pass "resume with exact existing publication branch"
reset_refs; "$real_git" --git-dir="$remote" update-ref refs/heads/phase2/test "$base"
run 3 ERROR --apply; [[ ! -s "$TEST_PUSH_LOG" && "$(read_ref refs/heads/main)" == "$base" ]]
pass "unexpected branch refused"
reset_refs; "$real_git" --git-dir="$remote" update-ref refs/heads/main "$tip"
run 3 ERROR --apply; [[ ! -s "$TEST_PUSH_LOG" ]]
pass "stale main refused"
reset_refs; "$real_git" --git-dir="$remote" update-ref refs/tags/baseline "$tip"
run 3 ERROR --apply; [[ ! -s "$TEST_PUSH_LOG" ]]
pass "changed baseline tag refused"
reset_refs; printf 'corruption\n' >> "$package/checkpoint.patch"; run 3 ERROR --apply; no_writes
pass "corrupted patch refused"
reset_refs; jq --arg t "$base_tree" '.candidate_tree=$t' "$package/original.json" > "$package/checkpoint.json"
run 3 ERROR --apply; no_writes; pass "unapproved/empty candidate tree refused"
reset_refs; jq --arg t "$base" '.candidate_tree=$t' "$package/original.json" > "$package/checkpoint.json"
run 3 ERROR --apply; no_writes; pass "tree mismatch refused after patch application"
reset_refs
set +e
out="$(bash "$script" --manifest "$package/checkpoint.json" --manifest-sha256 "$(printf '0%.0s' {1..64})" --apply --format json 2>/dev/null)"
rc=$?
set -e
[[ "$rc" == 3 && "$(jq -r .status <<<"$out")" == ERROR ]]; no_writes; pass "unapproved manifest digest refused"
reset_refs; export TEST_FAIL_REF=refs/heads/phase2/test TEST_FAIL_MODE=before
run 5 ERROR --apply; [[ "$(read_ref refs/heads/main)" == "$base" && "$(read_ref refs/heads/phase2/test)" == "" && "$(wc -l < "$TEST_PUSH_LOG")" == 1 ]]
pass "branch push failure stops without main push or retry"
reset_refs; export TEST_FAIL_REF=refs/heads/phase2/test TEST_FAIL_MODE=after
run 5 ERROR --apply; [[ "$(read_ref refs/heads/main)" == "$base" && -n "$(read_ref refs/heads/phase2/test)" && "$(wc -l < "$TEST_PUSH_LOG")" == 1 ]]
pass "ambiguous successful branch push is reported and main is not updated"
reset_refs; export TEST_FAIL_REF=refs/heads/main TEST_FAIL_MODE=before
run 5 ERROR --apply; [[ "$(read_ref refs/heads/main)" == "$base" && -n "$(read_ref refs/heads/phase2/test)" && "$(wc -l < "$TEST_PUSH_LOG")" == 2 ]]
pass "main push failure preserves actual partial state and does not retry"
reset_refs; export TEST_FAIL_REF=refs/heads/main TEST_FAIL_MODE=after
run 5 ERROR --apply; [[ "$(read_ref refs/heads/main)" == "$(read_ref refs/heads/phase2/test)" && "$(read_ref refs/heads/main)" != "$base" && "$(wc -l < "$TEST_PUSH_LOG")" == 2 ]]
pass "ambiguous successful main push reports actual refs without retry"
unset TEST_FAIL_REF TEST_FAIL_MODE
reset_refs; export GIT_SSL_NO_VERIFY=1
run 3 ERROR --transport https --apply
unset GIT_SSL_NO_VERIFY
no_writes; pass "disabled TLS verification refused"
reset_refs
export GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=url.https://wrong.invalid/.insteadOf GIT_CONFIG_VALUE_0=https://github.com/
run 3 ERROR --transport https --apply
unset GIT_CONFIG_COUNT GIT_CONFIG_KEY_0 GIT_CONFIG_VALUE_0
no_writes; pass "unsafe Git URL rewrite refused"
reset_refs; run 0 INTEGRATED --transport https --apply
[[ "$(read_ref refs/heads/main)" == "$(read_ref refs/heads/phase2/test)" ]] && pass "HTTPS selection uses same approved fixture repository"
printf 'ALL FIXTURE TESTS PASSED\n'
