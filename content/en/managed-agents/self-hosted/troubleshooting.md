---
title: Self-hosted Claude Managed Agents troubleshooting
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting
description: Fix failed upgrades and rollbacks, stalled sessions, and missing tools in self-hosted Claude Managed Agents.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

Unless you’re partway through an upgrade or a rollback, first make sure that you [run the latest release](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade) of self-hosted Claude Managed Agents. If you’re still setting up, start with [quickstart troubleshooting](https://platform.claude.com/docs/en/managed-agents/self-hosted/quickstart#troubleshooting) or the [fixes for failed sign-ins](https://platform.claude.com/docs/en/managed-agents/self-hosted/configure#if-sign-in-fails).

## Read the logs

The migration log covers the database schema change that runs before your servers start. The server log covers what happens afterward.

<Tabs>
  <Tab title="Kubernetes">
    Set `$server` to the name of your server’s Deployment:

    ```bash
    server=$(kubectl -n cma-server get deployment -l anthropic.com/role=server -o jsonpath='{.items[*].metadata.name}')
    echo "$server"
    ```

    If the output is empty, check that `kubectl` points to the right cluster.

    In the same terminal, print the migration log and the end of each server’s log:

    ```bash
    kubectl -n cma-server logs job/$server-migrate
    kubectl -n cma-server logs -l anthropic.com/role=server --prefix --tail=20
    ```

    To search the whole server log, use `--tail=-1` instead.

    During an upgrade or a rollback, read the migration log while `helm upgrade` is still waiting. That log can disappear when the migration’s Job stops retrying.
  </Tab>

  <Tab title="Docker Compose">
    In the Compose directory, where `docker-compose.yml` is, print both logs:

    ```bash
    docker compose logs migrate cma-server
    ```
  </Tab>
</Tabs>

## Upgrades

When an upgrade fails, [read the logs](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#read-the-logs), fix the cause, and [start the new release](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#start-the-new-release) again. The migration is safe to repeat. If its log is gone on Kubernetes, rerun `helm upgrade` and read the log while Helm waits.

### `helm upgrade` hangs or times out

Check on the migration before you run `helm upgrade` again. Its Job keeps running after Helm times out, and another attempt restarts any unfinished index build.

[Read the logs](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#read-the-logs) and then check the Job’s status with `kubectl -n cma-server get job $server-migrate` in the same terminal. If the log shows no problem, a large database might only need more time. Wait for the Job to finish and then run `helm upgrade` again.

If the migration log repeats `a migration still waits for {lock}` or `the database ended a migration's wait for {lock}`, another transaction is blocking the migration. Let that transaction finish if you can, because ending it discards its uncommitted work.

To end it, run `SELECT pg_terminate_backend(<pid>);` with the `pid` from the log line. If the line has none, get it from `pg_blocking_pids(pid)` on the waiting migration’s row in `pg_stat_activity`. After the Job finishes or fails, run `helm upgrade` again.

### The log says `servers of another release are still running`

Repeat the upgrade from [Stop running work](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#run-the-upgrade) and make sure that every server stops. If a server didn’t shut down cleanly, wait 20 seconds, because it counts as running until then. The refused migration left your database unchanged.

### The log says `has invalid keys`

Delete the setting that the message names and run the same command again. A message such as `'server' has invalid keys: {setting}` means that the release you’re starting has no such setting. On Kubernetes, settings are under `server.config` in the server values file.

### Helm reports a conflict on `.spec.replicas`

If `.spec.replicas` is the only field in conflict, run the same command again with `--force-conflicts`. The conflict means that something other than Helm last changed the number of replicas.

### Compose says that `CMA_PG_USER` is missing

Run `keep-names.sh` again to record your database and volume names in `.env`. Without them, Compose stops with `required variable CMA_PG_USER is missing a value`.

<Warning>
  During an upgrade, don’t add `CMA_PG_USER` by hand. With only that variable, the stack starts with an empty database.
</Warning>

To record the names, use a terminal that’s set up as in [Prepare the new release](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#before-you-upgrade):

1. Go to the old Compose directory and run `docker compose up -d`, because the script reads the old containers.

2. Run the script and overwrite the new `.env` with the result. Replace `<new-directory>` with the full path of the new Compose directory:

   ```bash
   sh "<new-directory>/keep-names.sh" && cp .env "<new-directory>/"
   ```

3. If the script failed or didn’t run the first time, also run `cp compose.config.yaml "<new-directory>/"`. Without your settings file, the server starts with default settings and no warning.

4. Redo your edits for the new release in each file that you overwrote.

5. From the old Compose directory, continue with [Start the new release](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#start-the-new-release), which stops the old stack first.

## Rollbacks and restores

### The log says `sealed under a different encryption key`

Give the old server the keys from your encryption key rotation and start it again. Set these variables in the `cma-server-keys` Secret (Kubernetes) or the old `.env` (Docker Compose):

* **`CMA_STORE__CREDENTIALS_ENCRYPTION_KEY`:** Use your newest encryption key.
* **`CMA_STORE__CREDENTIALS_ENCRYPTION_KEYS_RETIRING`:** For a redeploy, use the new release’s value if it has one. For a restore, use the encryption key that your server had when you took the backup.

### The Compose log says `no encryption key is configured`

Give the old release the encryption key that you added during the upgrade. A server with a key can’t use unencrypted secrets, so these steps also encrypt any that remain:

1. Copy the `CMA_STORE__CREDENTIALS_ENCRYPTION_KEY` line from the new `.env` to the old one.

2. In the old Compose directory, run `docker compose down`.

3. In the new Compose directory, start the server and encrypt the secrets:

   ```bash
   docker compose up --build -d cma-server
   docker compose exec cma-server sh -ec '
     case "$(uname -m)" in x86_64) plat=linux_amd64 ;; aarch64) plat=linux_arm64 ;; esac
     exec "/opt/cma-server/bin/$plat/cma-server" reseal -config /etc/cma-server/config.yaml'
   ```

4. [Redeploy the old release](https://platform.claude.com/docs/en/managed-agents/self-hosted/roll-back#deploy-the-old-release-again).

### `helm upgrade` fails although the servers are ready

Check whether you need to replace an environment key. After the servers start, a Job checks each environment’s key against the database. A key created after the backup isn’t in the restored database, so the Job fails.

To confirm the cause and replace the key, follow these steps:

1. In a second terminal, set `$server` as in [Read the logs](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#read-the-logs).
2. Run the server’s `helm upgrade` again. While it waits, run `kubectl -n cma-server logs job/$server-environment-<environment-name>` in the second terminal. Take the name from `environments` in your server values file.
3. If the log says `Secret {namespace}/{name} records key {key}`, delete that Secret with `kubectl -n <namespace> delete secret <name>`. If the log shows another error, keep the Secret and fix that error instead.
4. Run the server’s `helm upgrade` once more. It recreates a deleted Secret with a new environment key.

## Sessions and tools

### A session stalls at a tool call

Check that a worker, the process that runs tools such as `bash`, is polling the session’s environment. Without one, Claude still replies, but the session waits with no error at the first call that needs a worker. It continues when a worker runs the call.

A session also stalls when its [memory stores fail to mount](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-operations#memory-stores-fail-to-mount).

### An agent’s MCP tools are missing

Reconnect the MCP server, because a session continues without the tools of one that it can’t reach:

1. Correct the [connection or authentication failure](https://platform.claude.com/docs/en/managed-agents/mcp-connector#handle-connection-and-authentication-failures). For an MCP server inside your network, check that your server is allowed to [reach a private address](https://platform.claude.com/docs/en/managed-agents/self-hosted/mcp-servers#private-addresses).
2. Send the session a message. Your server retries most failed connections on each turn.
3. If the tools are still missing, start a new session, because your server never retries some failures. After a `401` error, give the new session a vault that holds the MCP server’s credential.

### A repository is missing from the sandbox

Look for a `session.error` event in the session and fix the cause that it names. A failed clone produces that event.

If there’s no error and you [build your own sandbox image](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#build-your-own-sandbox-image), check that it runs `cma-with-repositories` before the worker. That script clones the session’s repositories.

### An agent with web tools is refused

Change the agent to fit your server’s `web_tools` settings or change those settings. Until they agree, saving the agent or starting a session with it returns a `400` error. The end of the message shows the cause:

* **Web tools are off:** The message ends with a phrase such as `web_search is turned off`. Either [turn on web tools](https://platform.claude.com/docs/en/managed-agents/self-hosted/web-tools#turn-on-web-tools) or set `"enabled": false` in the agent’s entry for that tool.
* **The agent exceeds your limits:** The message names a domain that isn’t allowed or a maximum content size. Update the agent to stay within your [limits on what agents can read](https://platform.claude.com/docs/en/managed-agents/self-hosted/web-tools#limit-web-tools).

### `web_fetch` refuses a URL

If the tool’s error is `url_not_in_prior_context`, have your client send the URL in a user message. The tool fetches only [URLs from certain sources](https://platform.claude.com/docs/en/managed-agents/self-hosted/web-tools#considerations).

If the fetch still fails, check whether the page redirects to another site. If it does, send the final URL instead.

### A scheduled deployment stops starting sessions

[Check the scheduled deployment’s runs](https://platform.claude.com/docs/en/managed-agents/self-hosted/scheduled-deployments#check-runs) for an error. The fix depends on the scheduled deployment’s state:

* **Paused:** Have its creator fix the error and unpause it. Your server pauses it when something that it uses, such as an environment or a vault, is archived or missing. A blocked MCP server host has the same effect.
* **Archived:** Create another scheduled deployment with an active agent. Your server archives a scheduled deployment whose agent is archived.
* **Active:** Fix the error that the runs report. The schedule continues, but every run fails until you do.

If there’s no error, check these causes:

* **Your servers were busy or down:** This causes [late and skipped runs](https://platform.claude.com/docs/en/managed-agents/self-hosted/scheduled-deployments#late-and-skipped-runs).
* **You use your own authorization service:** Schedules don’t run on such a server.

## Next steps

<CardGroup cols={2}>
  <Card title="Roll back an upgrade" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/roll-back">
    Return to the old release if you can’t fix the new one.
  </Card>

  <Card title="Differences from the hosted service" icon="arrows-left-right" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/differences">
    Check whether a feature works differently on your server.
  </Card>
</CardGroup>
