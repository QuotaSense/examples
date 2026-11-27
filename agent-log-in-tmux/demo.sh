#!/usr/bin/env bash
# Writes a short run of agent log lines with `quotasense log`, as Claude Code would with the agent-log skill.
# Watch them in the tmux log pane (log-pane.sh). The demo writes 6 lines; QuotaSense keeps at most 20 per machine per hour.
set -euo pipefail

if ! command -v quotasense >/dev/null 2>&1; then
  echo "quotasense is not on your PATH. Install QuotaSense from https://quotasense.com, then run this demo again." >&2
  exit 1
fi

step() {  # step KIND TEXT: one log line, then a new snapshot so the log pane shows it at its next refresh
  local out
  out=$(quotasense log --kind "$1" "$2" 2>&1) || true
  if [[ $out == *"log: off"* ]]; then
    echo "The agent log is off. Set \"agent_log\": true in QuotaSense's config.json, then run this demo again." >&2
    exit 1
  fi
  quotasense build >/dev/null 2>&1 || true
  printf '%-9s  %s\n' "$1" "$2"
  sleep "${DEMO_PAUSE:-4}"
}

step milestone "started: add search to the webapp"
step switch    "opus to sonnet for the test fixes"
step note      "waiting on the 5h limit, resets in approx. 40 min"
step milestone "resumed: search page and tests"
step switch    "sonnet to opus for the final review"
step milestone "finished: search in the webapp, 14 tests pass"
echo "Done. The demo wrote 6 lines to the QuotaSense Log."
