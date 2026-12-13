#!/bin/bash
# Waits for a login, then runs Remote Control. Remote Control rejects API keys and
# long-lived tokens, so the login is made once by hand: kubectl exec -it ... -- claude auth login
set -u

mkdir -p "$HOME/work"
cd "$HOME/work"

# A token in the environment would make Remote Control refuse to start.
unset ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN CLAUDE_CODE_OAUTH_TOKEN

until claude auth status >/dev/null 2>&1; do
  echo "not logged in; run: kubectl exec -it -n claude-dev deploy/claude-dev -- claude auth login" >&2
  sleep 30
done

# Do not exit when Remote Control stops. A container that exits cannot be reached
# with kubectl exec, which is needed to accept the workspace trust dialog (run
# `claude` in ~/work once). Retry until it starts.
while true; do
  claude remote-control --name "${CLUSTER_NAME:-k8s}" --spawn same-dir
  echo "remote-control exited ($?); retrying in 30s" >&2
  sleep 30
done
