#!/usr/bin/env bash
# Minimal cron-style scheduler (this box has no cron/systemd-user).
# Equivalent crontab line:   M H * * *  /path/to/naughty-nice.sh >> run.log 2>&1
# Usage: scheduler.sh HH:MM   -> sleeps until the next HH:MM, then triggers naughty-nice.sh once.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
WHEN="${1:?HH:MM}"
now=$(date +%s); tgt=$(date -d "today $WHEN" +%s); [ "$tgt" -le "$now" ] && tgt=$(date -d "tomorrow $WHEN" +%s)
echo "[$(date -Is)] scheduled naughty-nice for $(date -d @$tgt -Is)" >> "$HERE/run.log"
sleep $((tgt-now))
echo "[$(date -Is)] schedule fired -> running naughty-nice.sh" >> "$HERE/run.log"
"$HERE/naughty-nice.sh" >> "$HERE/run.log" 2>&1
