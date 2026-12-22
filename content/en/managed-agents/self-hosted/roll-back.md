---
title: Roll back an upgrade
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/roll-back
description: Return a self-hosted Claude Managed Agents deployment to the release that it ran before an upgrade, with or without restoring the database backup.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

## Who needs to roll back

Roll back when an upgrade of self-hosted Claude Managed Agents causes a problem that you can’t fix. You return from the new release to the old release, the one that you ran before. If the upgrade itself failed, [troubleshoot the upgrade](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#upgrades) first, because you might be able to finish it.

If you use workload authorization grants, read the [rollback rules for grants](https://platform.claude.com/docs/en/managed-agents/self-hosted/workload-authorization-grants#if-you-roll-back-an-upgrade) before you continue. A rollback can lose their credentials or bring back access that you removed.

## Choose how to roll back

You can’t reverse an upgrade’s migration, so how you roll back depends on whether the old release can run on the migrated database.

| Method | Use when | Effect on your database |
| ----- | ----- | ----- |
| **Redeploy** the old release | The old release accepts the migrated database. | You keep every record. |
| **Restore** your backup | The old release refuses the migrated database. | You lose everything written since the backup started. |

If you aren’t sure, try a redeploy. An old release that refuses the database leaves it unchanged, so you can still restore.

<Warning>
  If you redeploy 0.16.x or earlier, sessions that the new release served can [fail or end after the rollback](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#sessions-fail-after-rollback) and can lose their `/workspace` files.
</Warning>

If your sandboxes run on Google Kubernetes Engine (GKE), return to 0.16.x or earlier only if the cluster is still on GKE 1.35. That applies whichever method you use.

Releases 0.18.0 and earlier refuse the database after either of these events:

* An agent has started a [dynamic workflow](https://platform.claude.com/docs/en/managed-agents/self-hosted/dynamic-workflows) run, even one that failed. To prevent a first run, [set `workflows.enabled` to `false`](https://platform.claude.com/docs/en/managed-agents/self-hosted/dynamic-workflows#turn-off) now.
* All of your servers have had the `skills.store` setting at the same time, even if you removed it later.

Releases 0.17.0 and earlier can refuse the `self-hosted-2026-12-01` beta. If you return to one, remove that beta from your clients while they’re stopped.

Check the new archive’s `CHANGELOG.md` for extra work to go back from each release. Add that work to the next two steps, which both methods share.

## Prepare the old release’s files

If you’ve added settings since the upgrade, look up each one’s rollback steps in the [documentation in the new archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start). You have to undo some, such as TLS for the egress gateway, while the new release still runs. Record what you undo.

The old server can’t start with a setting from a later release, so go back to the files that it had before the upgrade:

<Tabs>
  <Tab title="Kubernetes">
    1. Save a copy of the new release’s values files, because repeating the upgrade overwrites them.
    2. Put the old server values file and each old sandbox values file in the top directory of the old release’s archive.
  </Tab>

  <Tab title="Docker Compose">
    1. Save a copy of `.env` and `compose.config.yaml` from the new Compose directory. Repeating the upgrade overwrites them, and they might hold your only copy of a secret.
    2. Open the same two files in the old Compose directory, where the stack ran before the upgrade.
  </Tab>
</Tabs>

The old files can give back access that you took away later, so repeat these changes in them:

* **Sign-in issuers:** Replace `auth.issuers` with its current value. Otherwise, one person might be able to pass as another.
* **Removed access:** Remove any access that the new files don’t allow, such as a group’s role or an allowed host.
* **Replaced credentials:** Update each credential that you replaced during or after the upgrade.
* **Egress gateway:** If you turned it on after the upgrade, turn it on here too. Otherwise, sandboxes get their earlier network access back.

A session that has outgrown the old release’s limits ends permanently at its next turn, so also carry over these limits:

* **Server memory:** Repeat any memory limit that your server has now. Set it in `server.resources.limits.memory` (Kubernetes) or on the server’s service in the old `docker-compose.yml` (Docker Compose).
* **Session size:** If you raised `limits.max_event_read_bytes` or `limits.max_model_request_bytes`, copy the value. Skip this for 0.16.x or earlier, which doesn’t start with either setting.

Releases 0.18.0 and earlier can also need changes outside those files:

* **Access limits:** They ignore an environment’s own list of hosts and any changes to what a role may do. Enforce those limits in your firewall or identity provider.
* **Your own authorization service:** They ask about a whole resource, such as a memory store, and never about its parts. If your rules deny only a part, deny the whole resource before you roll back.
* **PgBouncer:** They can stall behind PgBouncer 1.26 or later in transaction mode, so [leave transaction mode](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#pgbouncer).

## Turn off idle cleanup

Idle cleanup deletes a session’s `/workspace` files after the session has been idle for a set time. On 0.17.x or earlier and after any restore, it can delete files that you still need.

Turn it off for every rollback, because a redeploy can end in a restore. Change both releases’ files so that it stays off whichever release you start.

<Tabs>
  <Tab title="Kubernetes">
    Write down any `dispatcher.retentionDays` value in the new sandbox values files. Then, change it to `0` in each old and new file that sets it.
  </Tab>

  <Tab title="Docker Compose">
    Write down any `CMA_SANDBOX_WORKSPACE_KEEP` value in the new `.env`. Then, set `CMA_SANDBOX_WORKSPACE_KEEP=0` in both `.env` files, which is safe on a release without idle cleanup. Add the line if it’s missing, because the default limit is 7 days.
  </Tab>
</Tabs>

**If you’re restoring, continue with [Restore a database backup](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup).** If you’re redeploying, go on to the next step.

## Stop using what the old release lacks

If you’ve used any of these features on 0.20.0, make the following changes while that release is still running:

* **Advisors:** Remove the [session advisor](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration#give-the-session-an-advisor) from each agent that has one. The old release can’t start sessions for those agents.
* **Long Claude Haiku 4.5 sessions:** Before you return to 0.16.x or earlier, finish any task that you need from these sessions. On those releases, one with more than 200,000 tokens of history ends permanently at its next turn.
* **The `multiagent_20261001` type:** Change the agent’s `multiagent` type to `coordinator`, or the old release refuses its sessions or drops its subagents. If the agent has no subagents, remove `multiagent` instead.
* **Async tools:** Let each session that uses async tools finish and then archive it. Its turns can fail on the old release.
* **Files API:** Stop giving agents work, let sessions finish, and [download the outputs](https://platform.claude.com/docs/en/managed-agents/self-hosted/files#download-outputs) that you need, because the old release can’t serve them. Then, have clients stop sending the `self-hosted-files-2026-12-09` beta, which the old release can refuse.

You can leave [scheduled deployments](https://platform.claude.com/docs/en/managed-agents/self-hosted/scheduled-deployments) as they are, but they don’t run until you upgrade again.

## Redeploy the old release

Plan for an outage. Stop your clients and let running sessions finish if they can. Then, stop any workers that you started yourself.

If the old release is 0.16.x or earlier, [copy the files that you need](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup#copy-files) now, because sessions can lose them when it starts. You can [recover the files only on Docker Compose](https://platform.claude.com/docs/en/managed-agents/self-hosted/roll-back#files-missing).

<Tabs>
  <Tab title="Kubernetes">
    First, set `server.resources.limits.memory` in the old server values file to the limit that you run now, which is `6Gi` unless you changed it. With the old chart’s 4 GiB limit, a session that has a thread larger than 512 MiB ends permanently.

    If a tool such as Argo CD manages your deployment, turn off its automated sync, or it can undo your changes and restart what you stop. Leave it off until everything runs again and the tool’s source matches what you deployed.

    Set `$server` to the name of your server’s Deployment:

    ```bash
    server=$(kubectl -n cma-server get deployment -l anthropic.com/role=server -o jsonpath='{.items[*].metadata.name}')
    echo "$server"
    ```

    If the output is empty, check that `kubectl` points to the right cluster.

    Then, replace the new release with the old one:

    1. Stop the dispatcher, which manages sandboxes, and end the sandbox pods. For each environment, run these commands with its namespace after `-n`:

       ```bash
       kubectl -n cma scale deployment cma-dispatcher --replicas=0
       kubectl -n cma wait --for=delete pod -l anthropic.com/role=dispatcher \
         --field-selector=status.phase=Running --timeout=2m
       kubectl -n cma delete pod -l anthropic.com/role=sandbox
       ```

    2. Stop your servers:

       ```bash
       kubectl -n cma-server scale deployment/$server --replicas=0
       kubectl -n cma-server wait --for=delete pod -l anthropic.com/role=server --timeout=90s
       ```

    3. In a second terminal, deploy the server chart from the old archive’s top directory.

       If you use autoscaling, the usual `helm upgrade` doesn’t start stopped servers. To start them, follow the two steps in [Autoscaled servers](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#autoscaling).

       ```bash
       helm upgrade cma-server kubernetes/server/chart --namespace cma-server -f cma-server-values.yaml --wait
       ```

    4. While Helm waits, read the migration log in your first terminal. A failed migration’s log disappears, so repeat step 3 if you miss it.

       ```bash
       kubectl -n cma-server logs job/$server-migrate
       ```

       The right log shows the old release’s number after `binary:`. If you see the new release’s, run the command again.

       If the log contains `cannot downgrade`, wait for Helm to fail. Then, skip the rest of this page and [restore a database backup](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup).

    5. After Helm succeeds, deploy the sandbox chart in the second terminal. Run this command for each environment with its own Helm release name, namespace, and sandbox values file:

       ```bash
       helm upgrade cma kubernetes/chart --namespace cma -f cma-values.yaml --wait
       ```
  </Tab>

  <Tab title="Docker Compose">
    Set up the terminal where you run Compose commands:

    * Run `unset ANTHROPIC_BASE_URL ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN`. Otherwise, Compose passes their values to your server, which uses them for model calls.
    * If your stack uses extra Compose files, list every file in `COMPOSE_FILE`, including `docker-compose.yml` and any `docker-compose.override.yml`. For example, run `export COMPOSE_FILE=docker-compose.yml:docker-compose.egress.yml`.
    * If your stack has a custom project name, export it as `COMPOSE_PROJECT_NAME`.

    Then, replace the new stack with the old one:

    1. Run `unset CMA_SANDBOX_WORKSPACE_KEEP`, because a value in your terminal overrides the `0` in `.env`.

    2. Let idle sandboxes save their memory store files. Wait 1 minute longer than `CMA_SANDBOX_MAX_IDLE` in the new `.env`. By default, the wait is 2 minutes.

    3. In the new Compose directory, stop the sandboxes and then the rest of the stack:

       ```bash
       docker compose stop sandbox
       docker compose down
       ```

    4. In the old Compose directory, start the stack. The command waits until the server is ready.

       ```bash
       docker compose up --build -d
       ```

       If it fails, run `docker compose logs`. If the log contains `cannot downgrade`, stop here and [restore a database backup](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup).
  </Tab>
</Tabs>

## Check the result

Restart any port-forward and any workers that you stopped. Then, [start a session](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#start-a-session) and ask the agent to run a command. If the command runs, start your clients again. If this check or an earlier step fails, [troubleshoot your deployment](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting).

## Turn idle cleanup back on later

While idle cleanup is off, idle sessions keep their files, so watch your disk space. Leave it off for as long as either of these applies:

* **You run 0.17.x or earlier:** Wait until you upgrade again.
* **You recently restored a backup:** Wait until your usual idle limit, such as 7 days, has passed since the restore.

<Warning>
  Days with cleanup off count as idle time. Within minutes of applying the limit, you can lose the `/workspace` files of every session that’s past it.
</Warning>

When neither case applies, [copy the files that you want to keep](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup#copy-files). Then, put your limit back:

<Tabs>
  <Tab title="Kubernetes">
    In the running release’s sandbox values files, set `dispatcher.retentionDays` to the values that you wrote down. To apply them, run the sandbox chart’s `helm upgrade` for each environment from that release’s archive.
  </Tab>

  <Tab title="Docker Compose">
    Set up the terminal where you run Compose commands:

    * Run `unset ANTHROPIC_BASE_URL ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN`. Otherwise, Compose passes their values to your server, which uses them for model calls.
    * If your stack uses extra Compose files, list every file in `COMPOSE_FILE`, including `docker-compose.yml` and any `docker-compose.override.yml`. For example, run `export COMPOSE_FILE=docker-compose.yml:docker-compose.egress.yml`.
    * If your stack has a custom project name, export it as `COMPOSE_PROJECT_NAME`.

    Then, change the limit and apply it:

    1. In the running release’s `.env`, set `CMA_SANDBOX_WORKSPACE_KEEP` to the value that you wrote down. If you added the line, delete it instead.
    2. Wait until no session is running, because the next command stops running sandboxes.
    3. In that release’s Compose directory, run `docker compose up --build -d`.
  </Tab>
</Tabs>

## Recover files on Docker Compose

Releases 0.16.x and earlier don’t mount session volumes. Earlier files are missing from `/workspace`, and new ones last only until the sandbox stops. The volumes are still on disk, so you can [copy the files](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup#copy-files).

<Warning>
  Before you upgrade again, copy the volumes of sessions that were archived, deleted, or lost in a restore. The upgrade deletes those volumes, even with idle cleanup off.
</Warning>

For other sessions, upgrading again returns the files to `/workspace` as they were before the rollback.

## Next steps

<CardGroup cols={2}>
  <Card title="Restore a database backup" icon="stack" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup">
    Finish the rollback when the old release refuses your database.
  </Card>

  <Card title="Upgrade self-hosted Claude Managed Agents" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade">
    Upgrade again after you’ve fixed the problem.
  </Card>
</CardGroup>
