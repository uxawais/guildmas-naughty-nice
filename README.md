# Guildmas "'Twas the Night" — scheduled Factory Droid run

`naughty-nice.sh` runs `droid exec` headless (Factory Droid CLI, BYOK Gemini model) to scan a repo for TODOs / unsafe patterns / missing docs and writes a festive `NAUGHTY_NICE.md`.
It is fired on a schedule by `scheduler.sh` (cron-style; equivalent crontab line: `10 9 * * * /path/naughty-nice.sh >> run.log 2>&1`).

- Trigger: schedule (09:10 PKT, 2026-12-09), one real end-to-end run
- Output: `NAUGHTY_NICE.md`, log: `run.log`
- Target scanned: a copy of `uxawais/getting-started-with-github-copilot` in `target/`
