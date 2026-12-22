# Supervise Long Running Background Jobs

## Launch the job so it survives the session

- Check that no supervisor unit or job process for the same work is already active before you launch anything.

- Never start a second supervisor or a second copy of the job while the first one is active.

- Launch the supervisor as a child of PID 1 so it survives the end of the agent run or cron run that started it.

- Use a systemd transient unit with `systemd-run` when systemd is available and record the unit name beside the log.

- Set up a watchdog schedule in the same step as a transient unit that must stay up indefinitely because a transient unit does not survive a VM replacement or reboot.

- Do not rely on `setsid` or `nohup` from a short-lived agent run or cron run because the child can die when that run ends.

- Write the process id to a pid file and all output to a log file at paths you can check later.

- Record the exact start command and settings beside the log so a restart uses the same settings.

- Record the exact check command in the watchdog schedule body itself at setup time with the absolute interpreter path and the absolute check script path and the environment variable names it needs. A folder name or a bare script name is not a recorded command and each later run will guess a different path or interpreter.

- Verify the recorded check command once at setup time so a missing script or a wrong interpreter is found then and not during a later recovery check.

- Write the completion rules into the watchdog schedule body itself at setup time and at every later edit because each scheduled run starts from that body alone and may never load this skill. The body must carry the terminal or capital threshold and the rule that running but blocked and stopped pending verification and stopped below the last verified threshold are each a completed check.

- Rewrite the whole watchdog schedule body cleanly when any parameter changes and delete the superseded steps instead of appending a correction layer above them. Before you save the edit read the body back and confirm it holds no bare script name and no old launcher and no requirement that a unit of work complete inside a short verification window.

- Set a total time bound for the supervisor loop and state it before you start the job.

## Supervise it while it runs

- Run the job under a supervisor loop inside the unit that restarts it on a nonzero exit until the time bound ends.

- Keep the supervisor and the job in separate log lines so you can tell a restart from steady progress.

- Let the supervisor restart the job and let a scheduled watchdog restart the supervisor only.

- Check the job at a fixed interval the user chose and restart it without asking again only when the user granted that permission.

- Stop the supervisor and report the final state when the time bound ends or the work is complete.

## Check the terminal condition before you restart

- Before you restart a dead job check the goal state that ends the work such as a reached tier target or an exhausted balance from its authoritative source.

- If that goal state is reached stop the supervisor and report completion instead of restarting the job.

- Treat a process exit after the goal state is reached as completion and not as a failure to recover.

## Distinguish running, blocked and stopped

- Check that the process id or unit is alive before you classify the job.

- Check whether the log timestamp moved or new log lines appeared since the last check.

- Treat an alive job with fresh waiting or probing log lines as running but blocked even when no unit of work completed in the check window.

- Name the blocker from the log or its authoritative source such as reserved funds or available balance below the minimum or an external route that accepts cancels only or a rate limit.

- Run each check through the recorded command and environment instead of probing with a different interpreter. Do not list the job folder or read its other contents as a preliminary step because that inspection alone can trigger an execution hold before the recorded command ever runs. Reading the recorded log path to verify liveness is still part of the check.

- Treat a security execution hold on a check script as a blocker for the check and not by itself as proof the job is dead. Verify liveness from the unit and log without executing the held script and do not restart blindly until a check can run the recorded command through its normal approval path.

- When the unit is inactive and the log is stale but a hold or a missing check script prevents the terminal or capital check and no last verified value below the restart threshold already decides the outcome, classify the job as stopped with restart pending verification and treat that check as complete. Do not guess another script path or hunt through the folder and do not ask the user for approval again on every interval when supervision was already delegated. Report the pending verification once and let the next scheduled check or the next capital event retry the recorded command.

- When the current check fails on a transient external error or a hold but the last verified terminal or capital value already sits below the restart threshold and no capital event such as a claim or deposit or venue reset has happened since that verification, classify the job as stopped below threshold and treat that check as complete. Do not restart and do not report the run as unfinished for failing to re-verify a value that already decides the outcome.

- Make one attempt with the recorded check command per scheduled check. When it fails on an external error or a hold, repeated retries inside the same run add no new information and the next scheduled check is the retry.

- Treat a blocked check as a completed check and report the job as running but blocked with the fresh values you saw.

- Do not restart the same settings to clear an external blocker and do not report the job as stopped while its unit is active and logging.

- Switch to another route or pair only when the user or the goal rules authorise that switch.

- Leave a blocked job probing on its own schedule and report the blocker once instead of repeating the same alert on every check.

- Report the job as progressing only when a progress value such as completed work advanced since the last check.

- Treat the job as stopped only when its unit is inactive and its log is not moving.

- Include the last log lines and any restart you took when you report a job as stopped.

- Treat a stale dashboard or a quiet log as unknown not as proof the job stopped or kept running.

## Verify readiness before you report running

- Probe the actual path the user will use such as sending a test request through the service before you report the service as running.

- Treat an active unit that is still loading or downloading heavy dependencies on its first request as not ready even when the process is alive.

- Preload heavy optional dependencies in a background warm-up at startup so the first user request does not wait on them.

- Let core replies proceed without optional subsystems such as memory or enrichment stores when those subsystems are not ready yet.

- Log each incoming request and each reply so a silent service can be told apart from a slow one.

- Report the service as ready only after the probe through the user path returns the expected response.

## Recover when it dies

- Restart a dead supervisor only after the terminal condition check and after you confirm its unit is inactive.

- Let an active supervisor restart its own job and wait for its log instead of launching a duplicate.

- Verify liveness and readiness again after a restart and classify the job as progressing or blocked before you notify the user.

- Notify the user after a restart with the time it was down and the fresh progress or blocker you verified.

- Keep the pid file, log file and supervisor log until the user confirms the work is done.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Install the supervisor as a persistent unit file instead of a transient unit when the job must survive reboots without a watchdog.

- Use a platform job scheduler when the work is periodic rather than one long session so each run has a clear start and end.

- Keep the interval short when the work loses progress while stopped and lengthen it only when the user accepts slower recovery.
