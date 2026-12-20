---
title: Keep a pause through a database restore
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/keep-a-pause-through-a-database-restore
description: Learn how to keep agents paused when you restore the database of a self-hosted Claude Managed Agents server.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

A restore undoes each pause, forced stop, archive, and delete that came after the backup. Keep sandboxes from starting until you repeat them.

## Before you begin

You need an administrator’s credential and a terminal, set up as for [pausing an agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#before-you-begin).

## Keep the pause

These steps restore your backup and pause the agents again before any sandbox starts:

<Steps>
  <Step title="Stop what starts work, and list the paused agents">
    If a tool such as Argo CD manages your deployment, turn off its automated sync, or it can undo your changes and restart what you stop. Leave it off until everything runs again and the tool’s source matches what you deployed.

    Before the restore, stop your own workers, the applications that call the server, and what starts sandboxes. On Docker Compose, stop the `sandbox` service. On Kubernetes, scale each `cma-dispatcher` Deployment to 0. Pods keep running, so [stop each sandbox](https://platform.claude.com/docs/en/managed-agents/self-hosted/stop-a-sandbox) that you suspect.

    Last, read every page of [`GET /v1/agents?include_archived=true`](https://platform.claude.com/docs/en/api/beta/agents/list) on your server as an administrator, and note each agent whose `status.type` is `pausing` or `paused`. If no server runs, first start the new release’s servers as in step 4. If they can’t start, wait until step 5 to read the list.
  </Step>

  <Step title="Revoke credentials that can’t wait">
    If the agent must not use a vault credential even for a few minutes, revoke it at the service that issued it. [Unfinished turns](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#end-unfinished-turns) can restart as soon as the servers start, with their model and MCP calls.
  </Step>

  <Step title="Restore the backup">
    Follow [Restore a database backup](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup) but stop before its “Start the old server” step. On Kubernetes, read the list of agents again just before you stop the servers.
  </Step>

  <Step title="Start only the servers">
    If you’ve rotated the encryption key since the backup, [give your server both keys](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#encryption-key). Then, start only the servers:

    * **Docker Compose:** If you replaced the server API key, first set `CMA_SERVER__API_KEY` to the new key in the `.env` file of the release that you’re starting. Otherwise, the old key works again. Then, start the `cma-server` service, not the whole stack. Compose passes `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, and `ANTHROPIC_BASE_URL` to that service, so use a terminal where they aren’t set. If you exported `COMPOSE_FILE` for the stack, export it there too. If you use `docker-compose.scale.yml`, start its load balancer, `lb`, too.

    * **Kubernetes:** Don’t upgrade the sandbox chart until step 8, because that starts sandboxes.

      If you use autoscaling, the usual `helm upgrade` doesn’t start stopped servers. To start them, follow the two steps in [Autoscaled servers](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#autoscaling).

      Run `helm upgrade` on the server chart. If [`helm upgrade` fails although the servers are ready](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#if-the-key-check-fails), fix that before you continue.
  </Step>

  <Step title="Pause agents again">
    As an administrator, [pause agents again](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#pause-the-agent).

    * **You read the list in step 1:** Pause each agent that you noted.
    * **You couldn’t read it:** Read it now, and note each agent whose `status.type` is `pausing` or `paused`. The list lacks the pauses that came after the backup, so pause every agent, including archived agents. Later, [unpause an agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#unpause-the-agent) that you didn’t note only if you’re sure that it wasn’t paused before the restore.

    Then, in both cases, [repeat each forced stop](https://platform.claude.com/docs/en/managed-agents/self-hosted/stop-a-sandbox#stop-a-sandbox) and [redo your other later changes](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup#after-a-restore), such as revoking keys. Archive each session that ended after the backup and delete again each one that you deleted.

    A `running` session refuses both, and an `idle` one with a queued message can refuse the archive. Pause its agent, and try again when the agent is `paused`. If you interrupt the session instead, the agent can answer a queued message again. If you read the list in step 1 and didn’t note or archive that agent, [unpause the agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#unpause-the-agent) after the last archive and delete.

    Keep your workers stopped until step 8 and your applications stopped until step 9.
  </Step>

  <Step title="Copy files">
    [Copy the `/workspace` files](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#files-in-workspace) of the sessions that you just archived and of sessions that are newer than the backup. They lose those files after sandboxes start.
  </Step>

  <Step title="Protect the volumes">
    Note your usual value of `CMA_SANDBOX_WORKSPACE_KEEP` in `.env` or of `dispatcher.retentionDays` in each sandbox values file, if you set one. These cases change what you note:

    * If you’re rolling back, the old release’s files can lack it or hold an older value. So, read it in the newer release’s `.env`, or run `helm get values <release> --namespace <namespace>` for each release of the sandbox chart.
    * If you read a temporary `0`, such as one for a pause, a rollback, or a restore, note the value from before that.
    * If you can’t find the value, note `0`, unless you’re sure that nobody set one.

    Then, set the value to `0` in the files of the release that you’re starting, even if they lack the line. Otherwise, idle sessions can lose `/workspace` at the start.

    If you export the variable in a terminal, it overrides `.env`, so note that value instead, and unset it in the terminal of step 4.
  </Step>

  <Step title="Start workers and sandboxes">
    Start your workers again. Then, start sandboxes in a way that applies that value:

    * **Docker Compose:** Run `docker compose up --build -d` from the terminal of step 4. `docker compose start` keeps the old value.
    * **Kubernetes:** Run `helm upgrade` on each release of the sandbox chart, which starts its dispatcher. If the command stops on a conflict over `.spec.replicas` alone, run it again with `--force-conflicts`. Don’t scale the dispatcher up first, and don’t use `helm rollback`, which can raise the value again.
  </Step>

  <Step title="Finish the restore">
    Start a session with an agent that isn’t paused. If it can run a command, start your applications again. Ask the creators of any scheduled deployments that you paused to unpause those that they still want. If you use the Files API, list the files whose contents are gone. Run `cma-server files audit` as the [documentation in the new archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start) shows.

    The database whose name ends in `_upgraded` still holds what clients wrote after the backup. Drop it once you no longer need that.
  </Step>

  <Step title="Set the value back later">
    Set the value back only after [your usual limit](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#files-in-workspace) has passed since the restore. On [some older releases](https://platform.claude.com/docs/en/managed-agents/self-hosted/roll-back#turn-idle-cleanup-back-on), also wait until you upgrade again. Sessions that have been idle for longer then lose `/workspace`, so first [reset the idle time](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#files-in-workspace) of those that you unpaused.

    Then, in the files of the release that runs at that time, set each value that you noted in step 7. Where you noted none, remove the setting from `.env`, so that the default applies. On Kubernetes, `0` is the default, so leave it.

    Apply the change:

    * **Docker Compose:** Applying the value stops the sandboxes that are running. Work in that release’s Compose directory, in a terminal where `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, `ANTHROPIC_BASE_URL`, and `CMA_SANDBOX_WORKSPACE_KEEP` aren’t set. If you exported `COMPOSE_FILE` for the stack, export it there too. Then, run `docker compose up --build -d`.
    * **Kubernetes:** From the top directory of that release’s archive, run `helm upgrade` for the sandbox chart with that release’s values files, as in step 8.
  </Step>
</Steps>
