#!/usr/bin/env bash
# fm-usage-report.sh - import local accounting; render offline HTML or read-only text.
# Usage and accounting contract: fm-usage-report.sh --help
# Requires python3 (standard library only). Never reads credentials itself.
set -eu
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export FM_HOME="${FM_HOME:-$(cd "$SCRIPT_DIR/.." && pwd)}"
# The hourly launchd refresh waits while pstack-pi's runner/slowdown.ts keeps its
# backpressure file, which it does while the Mac swaps hard: a refresh reads every
# session log and would add to the swapping. The next hour catches up (ALE-1371).
backpressure="${JOB_RUNNER_BACKPRESSURE:-/tmp/runner-backpressure}"
if [ "${1:-}" = refresh ] && [ -e "$backpressure" ]; then
  echo "$(date '+%F %T') refresh skipped: the Mac is slowed down: $(head -n 1 "$backpressure")"
  exit 0
fi
exec python3 "$SCRIPT_DIR/fm_usage_report.py" "$@"
