#!/usr/bin/env bash
# Exercise dependency-download recovery without network access or real delays.
set -euo pipefail
PROJECT_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
case "${1:-}" in
    "") debug=false ;;
    --debug) debug=true ;;
    *)
        printf 'ERROR Usage: bash tests/chart-dependencies.sh [--debug]\n' >&2
        exit 2
        ;;
esac
fixture_root="$(mktemp -d)"
trap 'rm -rf "$fixture_root"' EXIT

# Model Helm transport failures independently from the retry implementation.
# args::string... -> ret::exit_code
helm() {
    local operation="$1" attempt=0
    printf '%s\n' "$operation" >>"$CHART_TEST_ROOT/calls"
    if [[ "$operation" != "$CHART_TEST_OPERATION" ]]; then return 0; fi
    if [[ -f "$CHART_TEST_ROOT/attempts" ]]; then read -r attempt <"$CHART_TEST_ROOT/attempts"; fi
    attempt=$((attempt + 1))
    printf '%s\n' "$attempt" >"$CHART_TEST_ROOT/attempts"
    if [[ "$attempt" -gt "$CHART_TEST_FAILURES" ]]; then return 0; fi
    case "$CHART_TEST_ERROR" in
        lock) printf 'Error: the lock file is out of sync with the dependencies file\n' >&2 ;;
        timeout) printf 'Error: net/http: TLS handshake timeout\n' >&2 ;;
        reset) printf 'Error: read tcp: connection reset by peer\n' >&2 ;;
        eof) printf 'Error: unexpected EOF\n' >&2 ;;
        dns) printf 'Error: dial tcp: lookup example.invalid: no such host\n' >&2 ;;
        semantic-status) printf 'Error: invalid value: 503\n' >&2 ;;
        timeout-name) printf 'Error: dependency timeout is not defined in the lock\n' >&2 ;;
        *) printf 'Error: failed to fetch https://example.invalid/chart.tgz : %s\n' "$CHART_TEST_ERROR" >&2 ;;
    esac
    return 17
}

# Record backoff without slowing the regression or depending on wall-clock timing.
# duration::string -> ret::exit_code
sleep() {
    printf '%s ' "$1" >>"$CHART_TEST_ROOT/sleeps"
}
export -f helm sleep

# Report the failed observable before the fixture is removed.
# field::string expected::string actual::string -> ret::exit_code
assert_equal() {
    if [[ "$2" != "$3" ]]; then
        printf 'ERROR Case %s %s: expected=%s actual=%s\n' "$name" "$1" "$2" "$3" >&2
        cat "$CHART_TEST_ROOT/stderr" >&2
        exit 1
    fi
}

# Execute one isolated fixture and assert its status, attempt count and exact backoff.
# name::string error::string failures::int operation::string status::int attempts::int sleeps::string -> ret::exit_code
run_case() {
    local name="$1" error="$2" failures="$3" operation="$4" expected_status="$5" expected_attempts="$6" expected_sleeps="$7"
    local status=0 actual_attempts=0 actual_sleeps=""
    export CHART_TEST_ROOT="$fixture_root/$name"
    export CHART_TEST_ERROR="$error" CHART_TEST_FAILURES="$failures" CHART_TEST_OPERATION="$operation"
    mkdir -p "$CHART_TEST_ROOT/scripts"
    cp "$PROJECT_ROOT/scripts/chart-dependencies.sh" "$CHART_TEST_ROOT/scripts/"
    bash "$CHART_TEST_ROOT/scripts/chart-dependencies.sh" >"$CHART_TEST_ROOT/stdout" 2>"$CHART_TEST_ROOT/stderr" || status=$?
    if [[ -f "$CHART_TEST_ROOT/attempts" ]]; then read -r actual_attempts <"$CHART_TEST_ROOT/attempts"; fi
    if [[ -f "$CHART_TEST_ROOT/sleeps" ]]; then actual_sleeps="$(cat "$CHART_TEST_ROOT/sleeps")"; fi
    assert_equal status "$expected_status" "$status"
    assert_equal attempts "$expected_attempts" "$actual_attempts"
    assert_equal backoff "$expected_sleeps" "$actual_sleeps"
    if [[ "$operation" == repo && "$expected_status" -ne 0 ]] && grep -qx dependency "$CHART_TEST_ROOT/calls"; then
        printf 'ERROR Dependency build ran after failed repository setup\n' >&2
        exit 1
    fi
    if [[ "$expected_status" -eq 0 ]]; then
        grep -q 'INFO Locked chart dependencies are ready' "$CHART_TEST_ROOT/stderr"
        [[ ! -s "$CHART_TEST_ROOT/stdout" ]]
    fi
    if grep -q '^DEBUG ' "$CHART_TEST_ROOT/stderr"; then
        printf 'ERROR Debug logging was enabled by default\n' >&2
        exit 1
    fi
    if [[ "$debug" == true ]]; then cat "$CHART_TEST_ROOT/stderr" >&2; fi
    printf 'INFO Passed chart dependency case %s\n' "$name" >&2
}

printf 'INFO Testing locked chart dependency recovery\n' >&2
run_case success 618 0 dependency 0 1 ''
for code in 408 429 500 502 503 504 618 timeout reset eof dns; do
    run_case "transient-$code" "$code" 2 dependency 0 3 '2 4 '
done
run_case exhausted 618 10 dependency 17 3 '2 4 '
run_case missing-chart 404 10 dependency 17 1 ''
run_case access-denied 403 10 dependency 17 1 ''
run_case invalid-lock lock 10 dependency 17 1 ''
run_case semantic-status semantic-status 10 dependency 17 1 ''
run_case timeout-name timeout-name 10 dependency 17 1 ''
run_case unsupported-http 501 10 dependency 17 1 ''
run_case repo-recovery 503 1 repo 0 2 '2 '
run_case repo-failure 503 10 repo 17 3 '2 4 '

# Debug output must be explicitly requested and remain on stderr.
bash "$CHART_TEST_ROOT/scripts/chart-dependencies.sh" --debug >"$CHART_TEST_ROOT/stdout" 2>"$CHART_TEST_ROOT/stderr" && exit 1
grep -q '^DEBUG Helm repository attempt 1/3' "$CHART_TEST_ROOT/stderr"
[[ ! -s "$CHART_TEST_ROOT/stdout" ]]
printf 'INFO Chart dependency recovery regressions passed\n' >&2
