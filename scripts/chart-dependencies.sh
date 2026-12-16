#!/usr/bin/env bash
# Use the committed lock, without changing the developer's Helm repositories.
# Pass --debug to include attempt diagnostics on stderr.
set -euo pipefail
PROJECT_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
debug=false
case "${1:-}" in
    "") ;;
    --debug) debug=true ;;
    *)
        printf 'ERROR Usage: bash scripts/chart-dependencies.sh [--debug]\n' >&2
        exit 2
        ;;
esac
if [[ $# -gt 1 ]]; then
    printf 'ERROR Usage: bash scripts/chart-dependencies.sh [--debug]\n' >&2
    exit 2
fi

# Retry transport failures only; invalid locks, missing charts and access denials fail immediately.
# operation::string args::string... -> ret::exit_code
retry_helm() {
    local operation="$1"
    shift
    local attempt output status delay transient_failure
    local transient_http='failed to fetch [^[:space:]]+ : (408|429|500|502|503|504|618)([[:space:]]|$)'
    local transient_network='i/o timeout|net/http: [^[:cntrl:]]*timeout|context deadline exceeded'
    transient_network+='|: connection reset by peer|: unexpected EOF|: no such host|: [Tt]emporary failure in name resolution'
    for attempt in 1 2 3; do
        if [[ "$debug" == true ]]; then
            printf 'DEBUG Helm %s attempt %s/3\n' "$operation" "$attempt" >&2
        fi
        if output="$(helm "$@" 2>&1)"; then
            if [[ -n "$output" ]]; then printf '%s\n' "$output" >&2; fi
            printf 'INFO Helm %s succeeded on attempt %s/3\n' "$operation" "$attempt" >&2
            return 0
        else
            status=$?
        fi
        printf '%s\n' "$output" >&2

        # Preserve the final Helm status and never retry a permanent validation failure.
        transient_failure=false
        if [[ "$output" =~ $transient_http ]] || [[ "$output" =~ $transient_network ]]; then
            transient_failure=true
        fi
        if [[ "$attempt" -eq 3 ]] || [[ "$transient_failure" == false ]]; then
            printf 'ERROR Helm %s failed on attempt %s/3 (exit %s)\n' "$operation" "$attempt" "$status" >&2
            return "$status"
        fi
        delay=$((1 << attempt))
        printf 'INFO Transient Helm %s failure; retrying in %s seconds\n' "$operation" "$delay" >&2
        sleep "$delay"
    done
}

export HELM_REPOSITORY_CONFIG="$PROJECT_ROOT/.cache/helm/repositories.yaml"
export HELM_REPOSITORY_CACHE="$PROJECT_ROOT/.cache/helm/repository-cache"
printf 'INFO Preparing locked chart dependencies\n' >&2
mkdir -p "$HELM_REPOSITORY_CACHE"
retry_helm repository repo add autoscaler https://kubernetes.github.io/autoscaler --force-update
retry_helm dependencies dependency build "$PROJECT_ROOT/charts/minikube-cluster-autoscaler-addon" --skip-refresh
printf 'INFO Locked chart dependencies are ready\n' >&2
