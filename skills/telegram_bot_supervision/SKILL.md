# Telegram bot supervision

## Relay a health-check restart report

- Append this sentence, as written, to any relayed tg-bot-health-check-15m report whose worker report does not count getUpdates errors in both bot logs or show a handled update, because the worker follows the cron body alone and that body has no polling check: Polling belum terkonfirmasi: run ini hanya memeriksa proses dan getMe, belum menghitung error getUpdates di log kedua bot.

- Do not wait for a cron-body edit or an answer on reporting before adding that sentence.

- Report the polling count and the handled update instead of that sentence when the worker report includes both, because then polling is confirmed and the caveat would be wrong.

## Diagnose why a bot died

- Check whether each bot process is running and read its systemd status to find the exit code and the last log lines.

- Treat a clean exit with code 0 as a different failure from a crash because Restart=on-failure restarts crashes only and leaves a clean exit dead.

- Check the machine boot time and uptime when both bots are dead together because a VM replacement or reboot can kill them at once.

- Check whether the service files in /etc/systemd/system and the baw and gang CLIs are still present because a VM replacement wipes them while the workspace draft survives.

- Read the tail of each bot log to separate a network error such as RemoteDisconnected from a missing helper or a proxy SSL error.

## Install or repair auto-restart

- Treat auto-restart as already approved for these bots and ask the user only before changing supervision or reporting beyond the approved setup below.

- Use Restart=always with RestartSec=10 and StartLimitBurst=5 per 300 seconds so a clean exit restarts while a bad token cannot loop without limit.

- Treat Restart=always as the fix for the clean-exit gap and confirm it on the next clean exit because it has not yet been observed restarting one in production.

- Set Environment=HOME=/home/hatch in each service because the vibe bot finds its tg.py helper through the home directory and fails without it when run as root.

- Remember that without the proxy env file the QMS bot RPC fails with SSL WRONG_VERSION_NUMBER and the vibe bot cannot reach Telegram, and never print that file's contents in chat or logs.

- Install from the workspace draft with copy to /etc/systemd/system followed by daemon-reload and enable now, then check status for both services.

- Stop a service before you run its bot manually so a manual run never creates a second process beside the supervised one.

## Recover after a VM replacement

- Check baw and gang first with a version command and reinstall any missing CLI before you build a preview or check fees.

- Check that both service files exist in /etc/systemd/system and reinstall them from ~/workspace/bot-autorestart/ when they are gone.

- Recreate the proxy env file as a root-only 600 file from the shell environment after every VM replacement because it lives in /etc/systemd/system and does not survive, and count its lines to check it holds nine lines with the eight proxy variables in upper case and lower case plus NODE_USE_ENV_PROXY set to 1.

- Treat a proxy env file of about 21 bytes or one line as a missed recreation and rewrite it in full from the shell environment before you restart either bot.

- Run systemctl reset-failed for both bot services before you restart them after a crash loop because the restart limit can block a restart until it is cleared.

- Keep the 5 minute health-check cron reinstalling the service files and proxy env file from the workspace draft and restarting both bots after a VM replacement because that recovery is the approved setup and a check-only cron would leave both bots dead.

- Keep the reporting rule the user set on 2026-11-13, report every restart including successful ones, and change it only on the user's explicit choice because an unanswered proposal and silence are not consent.

- Restore the original reporting rule and tell the user if a background process changes it without that choice.

- Offer a quieter reporting rule at most once while an earlier offer is unanswered, and do not repeat it on a later day just because the restart count grew, because offers on 12, 13, 16 and 18 Dec 2026 all went unanswered while the reports kept coming.

- Keep the health-check cron body in step with this skill and propose the exact body addition to the user when it lacks a step this skill requires, because scheduled runs follow the cron body and a verification step that lives only here never runs there. As of 21 Dec 2026 the body still lacks the polling-error count, so the exact addition is a step after getMe that counts getUpdates errors and remote-closed lines in a recent window of both bot logs, a reporting line that says polling is unconfirmed when that count was not done or no handled update was seen, and a closing line that ends the run right after the state write and report with no daily-memory or goal-timeline appends.

- Keep that accuracy addition separate from any quieter-reporting choice, because a no to silent reporting is not a no to accurate verification. If the user declines silent reporting, still propose the polling count and end-of-run lines on their own since they do not change when reports are sent.

## Verify the bots are alive

- Check getMe for each bot and confirm one process per bot with a live status and no restart loop, and treat that as proof only that the bot can reach the Telegram API, not that it receives commands, because a bot can answer getMe while its polling is broken.

- Count getUpdates errors and remote-closed lines in a recent window of each bot log before you call a log normal or a bot healthy, and check both bots even when one looks fine.

- Report a bot as deaf when those polling errors keep recurring even if getMe succeeds, and do not expect a restart alone to fix polling errors that return right after it.

- Keep the short-poll fix in both bots, a getUpdates timeout of 0 with a 2 second pause in the loop, because the proxy cuts idle long-poll connections and long polling brought the errors back.

- Confirm polling with a handled update in the log or a reply to a test command before you call polling recovered.

- Run the workspace health check and expect alive for both bots before you report the recovery as done.

- Report the cause you found and the fix you applied in plain words.

- Treat a single getMe HTTP 429 with a retry-after value as a rate limit rather than a dead bot when the process is alive, do not restart for it, do not retry inside the same run, and leave it to the next scheduled run instead of sending an alert while the recorded state is unchanged.

- Bound each helper and systemctl call in a health-check run with a short timeout, write the state file right after verification, and end the run after the report, skipping daily-memory or goal-timeline appends the cron body does not ask for, because the state file and run report are the record and runs have repeatedly timed out after verification while workers appended daily-memory notes the body never asked for.

- Report the verified facts and the unfinished bookkeeping separately when a run is marked timed out after verification already succeeded, and do not restart again on that mark alone.

## Available connectors

- [Telegram](~/workspace/custom-connectors/custom.telegram/CONNECTOR.md) for checking a bot through the Telegram API.

- [Qms Telegram](~/workspace/custom-connectors/custom.qms-telegram/CONNECTOR.md) for checking the QMS bot through its Telegram API.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Restart a bot manually for one-off debugging and use the supervised service for normal running so a manual test never becomes the only thing keeping it alive.

- Check the health-check cron output first when a bot looks dead because it shows when the bot last answered and whether the change was recent.
