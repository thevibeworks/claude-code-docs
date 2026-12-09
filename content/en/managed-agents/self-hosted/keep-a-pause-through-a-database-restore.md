---
title: Keep a pause through a database restore
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/keep-a-pause-through-a-database-restore
description: Learn how to keep agents paused when you restore the database of a self-hosted Claude Managed Agents server.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

A restore undoes each pause, forced stop, archive, and delete that came after the backup. Keep sandboxes from starting until you repeat them.

This page covers the same releases as [Pause an agent on your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#pause-the-agent).

## Before you begin

You need an administrator’s credential and a terminal, set up as for [pausing an agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#before-you-begin).

## Keep the pause

These steps restore your backup and pause the agents again before any sandbox starts:

<Steps>
  <Step title="Stop what starts work, and list the paused agents">
    Before the restore, stop your own workers, the applications that call the server, and what starts sandboxes. On Docker Compose, stop the `sandbox` service. On Kubernetes, scale each `cma-dispatcher` Deployment to 0. Pods keep running, so [stop each sandbox](https://platform.claude.com/docs/en/managed-agents/self-hosted/stop-a-sandbox) that you suspect.

    Last, read every page of [`GET /v1/agents?include_archived=true`](https://platform.claude.com/docs/en/api/beta/agents/list) on your server as an administrator, and note each agent that has a `status`. If no server runs, first start the new release’s servers as in step 4. If they can’t start, wait until step 5 to read the list.
  </Step>

  <Step title="Revoke credentials that can’t wait">
    If the agent must not use a vault credential even for a few minutes, revoke it at the service that issued it. [Unfinished turns](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#end-unfinished-turns) can restart as soon as the servers start, with their model and MCP calls.
  </Step>

  <Step title="Restore the backup">
    Follow [Restore the backup on Kubernetes](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#restore-the-backup-on-kubernetes) or [Restore the backup on Docker Compose](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#restore-the-backup-on-docker-compose) until you reach the step that starts the old release. On Kubernetes, read the list of agents again just before you stop the servers.

    Read the step that starts the old release, but don’t run its commands yet, because they also start sandboxes. Steps 4 and 8 here say what to start.
  </Step>

  <Step title="Start only the servers">
    After the restore, start only the servers:

    * **Docker Compose:** If you replaced the server API key, first set `CMA_SERVER__API_KEY` to the new key in the `.env` file of the release that you’re starting. Otherwise, the old key works again. Then, start the `cma-server` service, not the whole stack. Compose passes `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, and `ANTHROPIC_BASE_URL` to that service, so use a terminal where they aren’t set. If you exported `COMPOSE_FILE` for the stack, export it there too. If you use `docker-compose.scale.yml`, start its load balancer, `lb`, too.
    * **Kubernetes:** Run `helm upgrade` only on the server chart. Skip the second command, for the sandbox chart, even where a step on the Upgrade page or [If the key check fails](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#if-the-key-check-fails) says to run it.
  </Step>

  <Step title="Pause agents again">
    As an administrator, [pause agents again](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#pause-the-agent).

    * **You read the list in step 1:** Pause each agent that you noted.
    * **You couldn’t read it:** Read it now, and note each agent that has a `status`. The list lacks the pauses that came after the backup, so pause every agent, including archived agents. Later, [unpause an agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#unpause-the-agent) that you didn’t note only if you’re sure that it wasn’t paused before the restore.

    Then, in both cases, [repeat each forced stop](https://platform.claude.com/docs/en/managed-agents/self-hosted/stop-a-sandbox#stop-a-sandbox), and [revoke keys again](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#after-a-restore). Archive each session that ended after the backup, and delete again each one that you deleted.

    A `running` session refuses both, and an `idle` one with a queued message can refuse the archive. Pause its agent, and try again when the agent is `paused`. If you interrupt the session instead, the agent can answer a queued message again. If you read the list in step 1 and didn’t note or archive that agent, [unpause the agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#unpause-the-agent) after the last archive and delete.

    Don’t start applications or workers before step 8.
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

  <Step title="Start everything else">
    Start your applications and workers again, and start sandboxes in a way that applies that value:

    * **Docker Compose:** Run `docker compose up --build -d` from the terminal of step 4. `docker compose start` keeps the old value.
    * **Kubernetes:** Run `helm upgrade` on each release of the sandbox chart, which starts its dispatcher. If the command stops on a conflict over `.spec.replicas` alone, run it again with `--force-conflicts`. Don’t scale the dispatcher up first, and don’t use `helm rollback`, which can raise the value again.
  </Step>

  <Step title="Finish the restore">
    Return to the restore steps, and continue with “Delete the database that you set aside.”
  </Step>

  <Step title="Set the value back later">
    Set the value back only after [your usual limit](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#files-in-workspace) has passed since the restore. On 0.17.x or earlier, also wait until you upgrade. Sessions that have been idle for longer then lose `/workspace`, so first [reset the idle time](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent#files-in-workspace) of those that you unpaused.

    Then, in the files of the release that runs at that time, set each value that you noted in step 7. Where you noted none, remove the setting from `.env`, so that the default applies. On Kubernetes, `0` is the default, so leave it.

    Apply the change:

    * **Docker Compose:** Applying the value stops the sandboxes that are running. Work in that release’s Compose directory, in a terminal where `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, `ANTHROPIC_BASE_URL`, and `CMA_SANDBOX_WORKSPACE_KEEP` aren’t set. If you exported `COMPOSE_FILE` for the stack, export it there too. Then, run `docker compose up --build -d`.
    * **Kubernetes:** From the top directory of that release’s archive, run `helm upgrade` for the sandbox chart with that release’s values files, as in step 8.
  </Step>
</Steps>
