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

### `tar` or `keep-names.sh` reports an error

The commands that [prepare the new release](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#before-you-upgrade) on Docker Compose overwrite the new `.env` and `compose.config.yaml` each time. Save any edits to those files and then retry in the same terminal. What you rerun depends on which command failed:

* **`tar`:** Fix the cause and rerun all the commands.
* **`keep-names.sh` or `cp`:** Do what the error says, and add database or volume names to the old `.env` only if it asks. Then, rerun only those two commands from the old Compose directory. Extracting the archive again would erase any fix to the new `docker-compose.yml`.

### Compose says that `CMA_PG_USER` is missing

Run `keep-names.sh` again to record your database and volume names in `.env`. Without them, Compose stops with `required variable CMA_PG_USER is missing a value`.

<Warning>
  During an upgrade, don’t add `CMA_PG_USER` or other names by hand unless [the script’s error](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#prepare-fails) asks for them. With only that variable or with a wrong volume name, the stack starts with an empty database.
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

### Existing sessions fail after a rollback to 0.16.x or earlier

Start a new session, because these releases can’t always continue one that the new release served. Whether you can get the earlier session back depends on its error:

* **`model_request_failed_error` on every turn:** The session can continue after your next upgrade. The error says `The block is bound to a different conversation` on the Claude API or `the model request failed with status 400` on other providers.
* **`unknown_error`:** The session has ended and can’t continue.

## Sessions and tools

### A session stalls at a tool call

Check that a worker, the process that runs tools such as `bash`, is polling the session’s environment. Without one, Claude still replies, but the session waits with no error at the first call that needs a worker. It continues when a worker runs the call.

A session also stalls when its [memory stores fail to mount](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-operations#memory-stores-fail-to-mount).

### A turn ends with `tool_use_limit_reached_error`

Send a `user.message` to continue. If your client does this automatically, set a [session budget](https://platform.claude.com/docs/en/managed-agents/budgets), or the session can spend an unlimited amount.

The error has two causes:

* **Too many replies in a row called tools:** The primary thread reached 500 such replies with no answer from a worker or client between them, as when an agent calls only MCP tools. You can’t change this limit.
* **Replies ran out of room during a tool call:** The error’s message begins with `This turn stopped because 5 model responses`. Ask for the work in smaller pieces.

### A `bash` call is denied without a prompt

Have the agent write any invisible or control characters in the command as escape sequences. Some of these characters can hide text, so your server denies the call under the `always_ask` permission policy. Windows line endings and pasted non-breaking spaces are likely causes.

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

### A deleted session’s last memory changes are missing

You can’t recover changes that the sandbox hadn’t saved. To give it time to save, follow these steps whenever you delete a session that uses a memory store:

1. [Point your client at your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#point-your-client-at-your-server). In cURL samples, replace `https://api.anthropic.com` with `$ANTHROPIC_BASE_URL`, or you send your credential to Anthropic.
2. Wait until the session isn’t `running`, or your server can refuse to archive it.
3. [Copy any `/workspace` files that you need](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup#copy-files), because archiving removes the volume.
4. [Archive the session](https://platform.claude.com/docs/en/managed-agents/session-operations#archiving-a-session).
5. Wait 2 minutes and then [delete the session](https://platform.claude.com/docs/en/managed-agents/session-operations#deleting-a-session).

### Disk space is low on Docker Compose

If the disk is already full, [recover from the full disk](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#full-disk). Otherwise, remove session volumes with the following steps, which permanently delete their files. Don’t prune volumes instead, because that can [delete live sessions’ files](https://platform.claude.com/docs/en/managed-agents/self-hosted/sandbox-files#disk-space).

1. [Copy the files that you need](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup#copy-files) from sessions that you’ve finished with or that are past the [idle limit](https://platform.claude.com/docs/en/managed-agents/self-hosted/sandbox-files#how-long-files-last).

2. From your API client, archive the sessions that you’ve finished with.

3. If your stack has a custom project name, export it as `COMPOSE_PROJECT_NAME`.

4. From the directory that holds `docker-compose.yml`, remove the volumes of sessions that are archived or past the idle limit:

   ```bash
   docker compose exec sandbox cma-clean-workspaces now
   ```

### Requests return a `529` error on Docker Compose

If the failing requests write data, check right away whether Docker’s disk is full, such as with `df -h` on Linux. Session volumes share that disk with the database. If the disk has room, retry the request, because your server might be under load.

On a full disk, PostgreSQL can stop within minutes, and then reads fail too. To free space and restart it, follow these steps:

<Steps>
  <Step title="Choose a volume to delete">
    From `docker system df -v`, choose the volume of a session that you no longer need. Its name is `<project>-ws-<session-id>`.
  </Step>

  <Step title="Stop the containers">
    Find that session’s container with `docker ps --filter label=cma-server.session=<session-id>` and stop it with `docker stop`, which also removes it. Do the same for any session that’s filling the disk.
  </Step>

  <Step title="Copy its files (optional)">
    Copying through a container fails on a full disk. On Linux, copy the files directly to another disk:

    ```bash
    (umask 077 && sudo tar \
      -C "$(docker volume inspect -f '{{.Mountpoint}}' <volume-name>)" \
      -cf - . > <file-on-another-disk>)
    ```

    Check and unpack the copy as in [Copy the files that you need](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup#copy-files).
  </Step>

  <Step title="Delete the volume">
    <Warning>
      This step permanently deletes the volume’s files.
    </Warning>

    Run `docker volume rm <volume-name>`.
  </Step>

  <Step title="Restart the database">
    Set up the terminal where you run Compose commands:

    * Run `unset ANTHROPIC_BASE_URL ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN`. Otherwise, Compose passes their values to your server, which uses them for model calls.
    * If your stack uses extra Compose files, list every file in `COMPOSE_FILE`, including `docker-compose.yml` and any `docker-compose.override.yml`. For example, run `export COMPOSE_FILE=docker-compose.yml:docker-compose.egress.yml`.
    * If your stack has a custom project name, export it as `COMPOSE_PROJECT_NAME`.

    From the Compose directory, restart PostgreSQL and start the stack:

    ```bash
    docker compose restart postgres
    docker compose up -d
    ```
  </Step>

  <Step title="Keep the disk from filling again">
    If an agent’s command filled the disk, it can run again, so immediately [interrupt its session](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#interrupt-the-agent). Then, [free more disk space](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#low-disk-space).
  </Step>
</Steps>

## Model gateways

### Every turn fails

Check the model gateway’s address and credential. If its log shows that it refuses part of the request, have it meet the [model gateway requirements](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider#model-gateway).

If your model gateway refuses streamed calls, every turn fails while streaming is on. If you can’t make it accept them, turn off streaming:

1. Raise the read timeouts of your model gateway and its proxies to match `limits.model_call_timeout` (20 minutes by default).
2. If you use another provider, remove any [settings that `gateway` doesn’t accept](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#inference-provider), such as `inference.model_fallback`, or your server won’t start. Then, [switch to the `gateway` provider](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider#model-gateway).
3. Set `inference.gateway.streaming` to `false` and [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file).

### Only long replies fail

Replies stream unless you use the `gateway` provider with its [`streaming` setting](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#model-gateway) off. It’s off by default for the `bedrock-invoke` and `vertex-raw-predict` formats. The fix depends on whether your replies stream:

* **With streaming:** Turn off buffering in your model gateway or, if you can’t, [turn off streaming](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#every-turn-fails). When buffering holds a reply past `limits.stream_idle_timeout` (5 minutes by default), your server retries until the turn fails. Each attempt might be billed.
* **Without streaming:** Raise the read timeouts of your model gateway and its proxies to match `limits.model_call_timeout` (20 minutes by default).

## Next steps

<CardGroup cols={2}>
  <Card title="Roll back an upgrade" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/roll-back">
    Return to the old release if you can’t fix the new one.
  </Card>

  <Card title="Differences from the hosted service" icon="arrows-left-right" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/differences">
    Check whether a feature works differently on your server.
  </Card>
</CardGroup>
