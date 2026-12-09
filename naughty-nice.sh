#!/usr/bin/env bash
# Guildmas "'Twas the Night" — scheduled Factory Droid run.
# Triggered by cron; runs `droid exec` headless to scan a repo and write NAUGHTY_NICE.md
set -euo pipefail
export FACTORY_DISABLE_KEYRING=1
HERE="$(cd "$(dirname "$0")" && pwd)"
TARGET="${1:-$HERE/target}"
MODEL="${DROID_MODEL:-custom:gemini-3.5-flash-lite}"
STAMP="$(date -Is)"
echo "[$STAMP] naughty-nice run starting (model=$MODEL target=$TARGET)"
cd "$HERE"
timeout 900 "$HOME/.local/bin/droid" exec --auto low -m "$MODEL" --cwd "$HERE" \
"Today is the Guildmas Naughty-or-Nice check. Scan the code in '$TARGET' (read-only) for TODO, FIXME, HACK, XXX comments, missing docs, empty files, and unsafe patterns. Then WRITE the file $HERE/NAUGHTY_NICE.md containing: a festive title, a 'Run timestamp: $STAMP' line, a Naughty List table (file, line, issue), a Nice List of things done well, an overall verdict (NAUGHTY or NICE) and 3 recommended fixes. Keep it under 80 lines. Only create that one file."
echo "[$(date -Is)] naughty-nice run finished"
