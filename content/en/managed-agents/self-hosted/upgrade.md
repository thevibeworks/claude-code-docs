---
title: Upgrade self-hosted Claude Managed Agents
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade
description: Upgrade a self-hosted Claude Managed Agents deployment on Kubernetes or on Docker Compose to the current release from any earlier one.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

## Who needs to upgrade

Upgrade if you run a release of self-hosted Claude Managed Agents earlier than 0.20.0. Your release number is in the name of the archive that you installed from. You don’t need to install the releases in between.

Plan a maintenance window, because your server is unavailable while you switch releases.

The upgrade includes a migration, a change to the database schema that you can’t undo. To [roll back an upgrade](https://platform.claude.com/docs/en/managed-agents/self-hosted/roll-back), you might have to restore a backup, which loses everything written after that backup.

A patch release, where only the third number changes, has no migration. You can skip the “From” sections and the backup. On Kubernetes, you can also leave your servers running.

## Before you begin

You need the following on the machine where you run the upgrade:

* **The new release’s archive:** Each release comes as a `.tar.gz` file.
* **`age`:** The backup commands use the [`age` encryption tool](https://age-encryption.org). Use version 1.4.0 or later.
* **`pg_dump`, if you deploy on Kubernetes:** Use the same major version as your database server (16 or later), or a restore can fail. Check that it can connect to your database. The default install keeps the password in the `cma-server-db` Secret.

## Prepare the new release

Before the maintenance window, extract the new release and give it a copy of your settings. Keep the old archive, images, and settings for a rollback.

<Tabs>
  <Tab title="Kubernetes">
    1. Extract the new archive.
    2. [Build and push the images](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#build-and-push-the-images) from the new archive. Tag them with its release number. Leave the old sandbox image in your registry, because some existing sessions keep using it.
    3. Copy your server values file (`cma-server-values.yaml`) and each sandbox values file (such as `cma-values.yaml`) to the new archive’s top directory.
    4. In every copy, set `release: 0.20.0` at the top level. Without it, `helm upgrade` fails.
    5. If a copy sets `image.tag`, `image.reference`, or `image.references`, point it to the new images. Otherwise, the old images keep running even if Helm reports success.
    6. If you use the egress gateway, your own sandbox image, the Files API, or a separate database role for migrations, follow [Customized deployments](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#customized-deployments).
  </Tab>

  <Tab title="Docker Compose">
    Set up the terminal where you run Compose commands:

    * Run `unset ANTHROPIC_BASE_URL ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN`. Otherwise, Compose passes their values to your server, which uses them for model calls.
    * If your stack uses extra Compose files, list every file in `COMPOSE_FILE`, including `docker-compose.yml` and any `docker-compose.override.yml`. For example, run `export COMPOSE_FILE=docker-compose.yml:docker-compose.egress.yml`.
    * If your stack has a custom project name, export it as `COMPOSE_PROJECT_NAME`.

    Then, prepare the files:

    1. Put the new archive in a permanent directory, because the new stack runs from there.

    2. If your umask is stricter than `022`, run `umask 022`. Otherwise, the new stack doesn’t start.

    3. With the old stack running, go to its Compose directory, which holds its `docker-compose.yml`.

    4. Extract the archive and copy your settings to the new Compose directory. Replace `<directory>` with the full path from step 1 and `<archive>` with the archive’s file name without `.tar.gz`:

       ```bash
       releases="<directory>"
       tar -xzf "$releases/<archive>.tar.gz" -C "$releases" &&
       sh "$releases/<archive>/compose/keep-names.sh" && cp .env compose.config.yaml "$releases/<archive>/compose/"
       ```

       The `keep-names.sh` script records your database and volume names in `.env` so that the new stack finds your data. If a command fails, [resolve the error](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#prepare-fails) before you edit the new files.

    5. If you use agent identity or a separate database role for migrations, follow [Customized deployments](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#customized-deployments).

    6. Copy over any other files that you added to the old Compose directory. In your own Compose files, check that relative paths still work.

    7. If you edited other files from the old archive, repeat those edits in the new files. Copying the old files would discard the new release’s changes.
  </Tab>
</Tabs>

## Make the changes for your release

Start with the first “From” section and stop after the one for your release. Unless an item says otherwise, act before the maintenance window and edit only the new release’s files. The old release doesn’t start with a setting that it doesn’t support.

[Server settings](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#where-settings-go) go under `server.config` in the server values file (Kubernetes) or in `compose.config.yaml` (Docker Compose). Items marked Kubernetes name chart values, which go outside `server.config`.

For less common changes, read each later release’s entry in the new archive’s `CHANGELOG.md`. Look for security fixes that call for replacing keys. Use this page’s upgrade procedure in place of the changelog’s.

### From 0.18.0

<Warning>
  [Dynamic workflows](https://platform.claude.com/docs/en/managed-agents/self-hosted/dynamic-workflows) are on by default in 0.20.0. After the first workflow run, you can roll back only by restoring a backup, which loses later writes. Set `workflows.enabled` to `false` until you’re sure that you’ll keep 0.20.0.
</Warning>

Some requests that work in 0.18.0 fail in 0.20.0:

* **`web_fetch` refuses some URLs:** It [fetches only URLs from certain sources](https://platform.claude.com/docs/en/managed-agents/self-hosted/web-tools#considerations). If a URL comes from elsewhere, such as a system prompt, send it in a user message.

* **Skill names must be unique:** You can’t create a session if an agent and its subagents have two different skills with the same `name`. Remove or rename one.

* **A request can send at most 50 events:** Larger batches return a `400` error, so split them.

* **Removing an MCP server from a session takes two changes:** Remove the MCP server and its toolset in the same update. Otherwise, the update returns a `400` error, and the agent keeps its access.

* **Four routes under `/cma-server/` need another beta:** Add `self-hosted-2026-12-01` to the `anthropic-beta` header of each such request, not to your client’s defaults. If you run 0.17.0 or earlier, add it after the upgrade. Without it, these reads return a `400` error:

  * `sessions/{id}/sandbox`
  * `sessions/{id}/egress`
  * `environments/{id}/sandbox_options`
  * `admin/model_requests/{message_id}`

* **The old admin CLI’s `find-message` command fails:** Use `cma-server-admin` from the new archive.

Clients that answer tool calls might need changes:

* **A repeated answer might get no idle event:** Don’t wait for `session.status_idle` after you approve, deny, or send a result for a call that’s already closed.

Agents can also spend more:

* **Fetches cost more:** Each `web_fetch` call makes an extra model request, which your inference provider bills.
* **MCP tools can cost more:** Each model request can carry up to 256 KiB more of their input schemas. A request that overflows the context window ends the session, so [enable only the MCP tools that an agent needs](https://platform.claude.com/docs/en/managed-agents/mcp-connector#configure-which-mcp-tools-are-available).
* **A workflow run can start up to 1,000 agents:** An agent whose `multiagent` type is `multiagent_20261001` can start a run without being asked. If you leave workflows on, [limit what a run spends](https://platform.claude.com/docs/en/managed-agents/self-hosted/dynamic-workflows#limit-spend).
* **Turns can run without a limit:** A turn that calls sandbox or custom tools doesn’t stop at 500 model replies. Give every unattended session a [session budget](https://platform.claude.com/docs/en/managed-agents/budgets).

Check these security risks:

* **An impostor host can collect your database password:** Check that every connection string that uses a password has `sslmode=verify-full` or `require_auth=scram-sha-256`. The second works only if your database and any pooler support SCRAM authentication. The Compose stack’s own string needs no change.
* **Earlier releases could expose secrets:** [Check which secrets to replace](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#exposed-secrets).
* **On Kubernetes, sandboxes might be able to send data out in pings:** Some network plugins let pings bypass network policies, so [check that pings are blocked](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#check-pings).

The remaining changes depend on your setup:

| If you have | What to do |
| ----- | ----- |
| PgBouncer in transaction mode, including Azure’s built-in one | [Change how your servers connect](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#pgbouncer) before you upgrade, or sessions can end permanently. |
| Database connection strings that you wrote | [Check your connection strings](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#database-connections) for forms that stop your server from starting. |
| Your own authorization service | [Update its rules and your settings](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#authorization-service). Otherwise, your server doesn’t start, or the rules allow more than you intend. |
| A service that trusts session metadata in headers or agent tokens | Keep the `developer` role only for people that you trust. In 0.20.0, a `developer` can set that metadata to pose as someone else. |
| Vaults or credentials that you archived before 0.20.0 | Delete them before or after the upgrade, or their secrets can stay in your database or secret manager. |
| Sessions with [Git repositories](https://platform.claude.com/docs/en/managed-agents/self-hosted/git-repositories) | Check who can commit, because 0.20.0 tells agents to follow the skills in a repository’s `.claude/skills`. |
| Sandbox code that uses the egress gateway | Write hostnames in lowercase, or its requests can be refused. |
| `inference.headers`, exported traces, or `OTEL_LOGS_EXPORTER` | [Check your headers and telemetry](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#headers-and-telemetry). Otherwise, your server might not start, might export its log, or might have MCP and model calls rejected. |
| Plans to keep skills in a bucket with `skills.store` | Wait until you’re sure that you’ll keep 0.20.0. After your servers run with it, 0.18.0 and earlier don’t start on your database. |
| Kubernetes with an egress gateway whose certificate authority isn’t self-signed | If a tool such as cert-manager writes the certificate, remove that certificate from the tool permanently. After step 3 of [Stop running work](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#run-the-upgrade), [renew the certificate](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#renew-the-certificate), which creates a self-signed authority. Otherwise, the egress gateway doesn’t start. |
| Kubernetes with a quota or policy that caps memory | Allow 6 GiB for each server, or it doesn’t start. To keep the old limits on memory and session size instead, set `server.resources.limits.memory` to `4Gi`. |
| A Google Kubernetes Engine (GKE) cluster or sandbox chart that [still uses `v1alpha1`](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#choose-your-path) | [Hold cluster upgrades](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#hold-upgrades), which can break sandboxes, and rehearse the steps for your GKE version. On 1.36.3-gke.1767000 or later, you run them in step 3 of [Start the new release](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#start-the-new-release). On an earlier version, see [when to move to `v1beta1`](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#move-to-v1beta1). |
| GKE 1.36.3-gke.1767000 or later | Use either Helm 3 or Helm 4.1.1 or later. The sandbox chart can refuse Helm 4.0.0 through 4.1.0. |

If you run 0.18.0 or any later release, skip to [Stop running work](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#run-the-upgrade).

### From 0.17.0

<Warning>
  On Kubernetes, 0.17.0 and earlier can delete files that a session still needs if `dispatcher.retentionDays` is more than `0`. Before you upgrade, set it to `0` and apply the change to the old release, through Argo CD or a similar tool if you use one.
</Warning>

If you’ve paused an agent on Kubernetes, keep `dispatcher.retentionDays` at `0` until that agent’s sessions have run again.

Releases after 0.17.0 change what your agents and clients can do:

* **Custom tool names can’t start with `ant__`:** An agent with such a tool can’t start sessions. Rename the tool in a new agent version and point coordinators and clients to it. Have clients handle both names until existing sessions end.
* **Skill versions must match:** Sessions don’t start if a coordinator and its subagents write one skill’s version differently. Even `latest` differs from the newest number. Use one value and point the coordinator to the updated subagents.
* **Event streams close 1 minute after a single sign-on token expires:** The turn continues, and the client gets no error. Have clients reconnect with a fresh token and [list past events](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#list-past-events) to fill the gap.

The new release doesn’t start with any of these settings:

| If you have | What to do |
| ----- | ----- |
| `admin` for everyone through `default_role` or a group pattern such as `*` | Give `admin` only to named groups. Callers with [a lower role](https://platform.claude.com/docs/en/managed-agents/self-hosted/configure#what-each-role-can-do) see only what they created. |
| An `issuer_url` that starts with `http://` | Follow the [steps to move an issuer to HTTPS](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#issuer-https). |
| A secret manager address that starts with `http://` | Use `https://`, including in variables such as `AWS_ENDPOINT_URL`. |
| The sample server API key, `<pick-a-strong-server-api-key>` | [Replace the sample key](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#placeholder-key), which is publicly known. |

The remaining changes depend on your setup:

| If you have | What to do |
| ----- | ----- |
| An issuer that other organizations share, such as Google or GitHub Actions | [Limit who gets a role](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#shared-issuer). Otherwise, your server might not start, or strangers might be able to sign in. |
| A service that verifies agent tokens | [Update its rules for the new claims](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#agent-token-claims). Otherwise, a deny rule on `sub` lets tokens through. |
| A connection pooler or connection strings that you wrote | [Check your connection strings](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#database-connections) for forms that stop the migration or your server. |
| A model gateway, proxy, or inference provider that refuses compaction requests | Under `compaction.summary_triggers`, list each model ID with a token count that’s 60% of its context window. Otherwise, long sessions fail. |
| Kubernetes with `egress.gateway.internalCIDRs` | Delete IPv6 entries, which the chart refuses. Check that the egress gateway reaches the Kubernetes API, DNS, and your server without that list. |
| Kubernetes with the egress gateway | Set `egress.gateway.resources.limits.memory` to `1Gi` if you pass `--reuse-values` or if your sandbox values file has a lower limit. With less, the egress gateway can run out of memory and cut off your sandboxes. |
| Docker Compose with a dotless hostname, such as `proxy`, in an `issuer_url`, a vault credential, or a URL that an existing session uses | The name stops resolving. Keep it, because tokens and credentials depend on it. In `docker-compose.yml`, map it to its address under `extra_hosts` for `cma-server`. Do the same for any `cma-egress` service. |
| Docker Compose with any other dotless name for an outside host | Use the fully qualified name. |

If you run 0.17.0, skip to [Stop running work](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#run-the-upgrade).

### From 0.16.0

<Warning>
  On Kubernetes, the upgrade can permanently delete the `/workspace` volumes of sessions that were deleted or lost in a restore. While the old release still runs, [copy any files that you need](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#deleted-sessions-volumes).
</Warning>

Releases after 0.16.0 need these changes in your clients:

* **Outcomes aren’t available:** A `user.define_outcome` event returns a `400` error, so send the task in a `user.message`. Let open outcomes finish before you upgrade, or they get no verdict.
* **Event streams close after 10 minutes without an event:** The client gets no error, and the turn might still be running. Have clients reconnect and list past events. Until they do, raise `limits.event_stream_idle_timeout`.
* **Numbers for a memory store’s `access` swap meanings:** A client that sends a number gets the other permission with no error. Send `read_only` or `read_write` instead.

The remaining changes depend on your setup:

| If you have | What to do |
| ----- | ----- |
| A session with hundreds of megabytes of events (10,000 turns take about 140 MB) | Raise `limits.max_event_read_bytes` past that size and add server memory, or the session can end permanently. |
| Agents that use MCP servers | Set `mcp.max_result_bytes` to `102400` to keep the old 100 KiB limit on a stored result. After a rollback, a larger result can end its session permanently. Remove the setting when you’re sure that you’ll keep 0.20.0 and your servers have enough memory for results of up to 8 MiB. |
| Agents that use fast mode either with Claude Opus 4.8 or with any model on Amazon Bedrock, Microsoft Foundry, or a `bedrock-invoke` model gateway | Update them to meet the [requirements for fast mode](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider/feature-support#fast-mode). Otherwise, existing agents run at standard speed with no error, and you can’t save one or override a session’s model with fast mode. |
| A proxy, a firewall with path rules, or a model gateway | Follow [Proxies, firewalls, and model gateways](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#proxies) before you upgrade or change a proxy. Otherwise, requests can fail, and sessions can lose files. |
| An `@` after the host in your server’s `ANTHROPIC_BASE_URL`, AWS endpoint, or credential profile’s `base_url` | Write it as `%40`, or your server doesn’t start. |
| An `@` after the host in an `issuer_url` | Get an address without one from your identity provider, or your server doesn’t start. |
| `claude-opus-4-6` or `claude-opus-4-7` through a model gateway or Amazon Bedrock | If requests for 128,000 output tokens are refused or throttled there, set `max_tokens: 64000` for those models under `models.settings`. |
| Kubernetes with `egress.mode` set to `closed` or `gateway` | [Run the startup checks yourself](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#test-an-address) and close any open route. Sandboxes don’t start if they can reach the internet over IPv6 or reach node-level DNS, such as NodeLocal DNSCache. |
| Kubernetes with images preloaded on nodes | Set `image.pullPolicy` to `IfNotPresent` in every sandbox values file, or sandboxes don’t start. |
| Docker Compose | Leave disk space for each session’s `/workspace`, which usually stays for 7 idle days. To shorten that, set `CMA_SANDBOX_WORKSPACE_KEEP` in `.env` to a value such as `3d`. |

If you run 0.16.0, skip to [Stop running work](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#run-the-upgrade).

### From 0.15.0 or earlier

Releases after 0.15.0 use different names and defaults:

* **`cma-onprem` becomes `cma-server`:** Update the scripts, imports, and alerts that name a command or an SDK helper package.
* **On Kubernetes, `helm upgrade` requires `earlierNames`:** In the server values file, set it to `true` if your server’s Deployment is named `cma-onprem` or `false` if it’s named `cma-server`. Keep it for later upgrades. With `true`, use the [earlier object names](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#object-names) in commands.

Other changes depend on your setup:

| If you have | What to do |
| ----- | ----- |
| `inference.attribution` or `CMA_INFERENCE__ATTRIBUTION` | Delete it, or your server doesn’t start. Every model call to the Claude API [includes session, agent, and environment IDs](https://platform.claude.com/docs/en/managed-agents/self-hosted-data-and-access#what-the-server-sends-to-its-inference-provider). |
| Kubernetes with `egress.mode: gateway` | [Name your server’s Services](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#gateway-services) in the sandbox values file, or `helm upgrade` fails. |
| Kubernetes with agents that leave processes running | Set `sandbox.idleTimeout` to `30m`, the old default, in every sandbox values file. Otherwise, an idle sandbox and its processes end after about 5 minutes. |
| Docker Compose with your own Compose files or mounted files | Update the [earlier Compose paths](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#compose-paths), or the new stack doesn’t find your files. |

If you run 0.14.0 or earlier, these changes also apply:

* **Your server needs an encryption key to start:** Set `CMA_STORE__CREDENTIALS_ENCRYPTION_KEY`, one of the [database settings](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#database). If you had no encryption key, stored credentials don’t work until you run `cma-server reseal` after the upgrade.
* **Web tools are off by default:** If agents use `web_search` or `web_fetch`, [turn on web tools](https://platform.claude.com/docs/en/managed-agents/self-hosted/web-tools#turn-on-web-tools). Otherwise, an agent that names either tool and leaves that tool on can’t start sessions. Other agents lose the tools with no error.
* **Sessions paused individually in 0.14.0 can run again:** To keep one stopped, [pause its agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/pause-an-agent) before you upgrade. That stops all of the agent’s sessions.
* **On Kubernetes, `helm upgrade` requires `egress.mode`:** Set it in every sandbox values file. To keep the old default, use `publicInternet` with `egress.clusterCIDRs` and `egress.cmaServer`, as in [Deploy on Kubernetes](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#install-the-stack).
* **On Docker Compose, port 8400 listens only on `127.0.0.1`:** To serve remote clients, put a TLS proxy on the Docker host.

If your release is earlier than 0.13.0, also follow `CHANGELOG.md` in the 0.13.0 archive.

## Stop running work

Your maintenance window starts here. Stop sandboxes while your server is still running, or they lose any [memory store](https://platform.claude.com/docs/en/managed-agents/memory) files that they haven’t saved.

<Tabs>
  <Tab title="Kubernetes">
    If a tool such as Argo CD manages your deployment, turn off its automated sync, or it can undo your changes and restart what you stop. Leave it off until everything runs again and the tool’s source matches what you deployed.

    Set `$server` to the name of your server’s Deployment:

    ```bash
    server=$(kubectl -n cma-server get deployment -l anthropic.com/role=server -o jsonpath='{.items[*].metadata.name}')
    echo "$server"
    ```

    If the output is empty, check that `kubectl` points to the right cluster.

    Then, let sessions finish and stop the old release:

    1. Stop your clients from sending messages. In a second terminal that [points to your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#point-your-client-at-your-server), run `ant beta:sessions list --status running` until no session is running. If one doesn’t finish, [interrupt the agent](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#interrupt-the-agent).

    2. If you run workers outside the sandbox chart, [stop each of their sessions gracefully](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-operations#stop-a-session-gracefully). Send those requests to your server, not to `api.anthropic.com`. Wait until no work item is `stopping`.

    3. In your first terminal, stop the dispatcher, which manages sandboxes, and end the sandbox pods. Repeat for each environment, changing only the namespace after `-n`:

       ```bash
       kubectl -n cma scale deployment cma-dispatcher --replicas=0
       kubectl -n cma wait --for=delete pod -l anthropic.com/role=dispatcher \
         --field-selector=status.phase=Running --timeout=2m
       kubectl -n cma delete pod -l anthropic.com/role=sandbox
       ```

    4. Stop your servers:

       ```bash
       kubectl -n cma-server scale deployment/$server --replicas=0
       kubectl -n cma-server wait --for=delete pod -l anthropic.com/role=server --timeout=90s
       ```
  </Tab>

  <Tab title="Docker Compose">
    Set up the terminal where you run Compose commands:

    * Run `unset ANTHROPIC_BASE_URL ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN`. Otherwise, Compose passes their values to your server, which uses them for model calls.
    * If your stack uses extra Compose files, list every file in `COMPOSE_FILE`, including `docker-compose.yml` and any `docker-compose.override.yml`. For example, run `export COMPOSE_FILE=docker-compose.yml:docker-compose.egress.yml`.
    * If your stack has a custom project name, export it as `COMPOSE_PROJECT_NAME`.

    Then, let sessions finish and stop the sandboxes:

    1. Stop your clients from sending messages. In a second terminal that [points to your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#point-your-client-at-your-server), run `ant beta:sessions list --status running` until no session is running. If one doesn’t finish, [interrupt the agent](https://platform.claude.com/docs/en/managed-agents/events-and-streaming#interrupt-the-agent).

    2. If you run workers outside the stack, [stop each of their sessions gracefully](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-operations#stop-a-session-gracefully). Send those requests to your server, not to `api.anthropic.com`. Wait until no work item is `stopping`.

    3. Let idle sandboxes save their memory store files. Wait 1 minute longer than `CMA_SANDBOX_MAX_IDLE` in the old `.env`. By default, the wait is 2 minutes.

    4. In your first terminal, go to the old Compose directory and run `docker compose stop sandbox`. If you use the egress gateway, add `cma-egress` to that command.

    Leave the rest of the stack running, because the backup needs its database.
  </Tab>
</Tabs>

## Back up the database

A database dump holds all session history in plain text, so you encrypt it with a backup key. If you don’t have one, create it:

```bash
age-keygen -o cma-backup.agekey
age-keygen -y cma-backup.agekey > cma-backup.agepub
```

Store the private key, `cma-backup.agekey`, apart from your backups. You can’t restore without it. Keep the public key, `cma-backup.agepub`, in your current directory.

Then, make the backup under an unused file name, because `age` overwrites existing files.

<Tabs>
  <Tab title="Kubernetes">
    Take the connection string from `migrate.database.url` in your server values file. If that isn’t set, use `database.url`. Leave out any password, because the command prompts for it. Point any certificate path at a copy on this machine.

    Run these commands with the old release’s number in place of `<old-version>`:

    ```bash
    set -o pipefail
    PGSSLMODE=require pg_dump -d '<connection-string>' -Fc \
      | age -r "$(cat cma-backup.agepub)" -o cma_server-<old-version>.dump.age
    ```
  </Tab>

  <Tab title="Docker Compose">
    Run these commands in the old Compose directory. Replace `<old-version>` with the old release’s number and leave the variables as they are:

    ```bash
    set -o pipefail
    docker compose exec -T postgres sh -c 'pg_dump -U "$POSTGRES_USER" -d "$POSTGRES_DB" -Fc' \
      | age -r "$(cat cma-backup.agepub)" -o cma_server-<old-version>.dump.age
    ```
  </Tab>
</Tabs>

If you see any error, the backup isn’t usable. Fix the cause and make the backup again before you continue. To confirm that it loads, you can [test the backup](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup#test-a-backup).

If you ever rotated the encryption key because it might have leaked, [replace the signing key](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#exposed-secrets) now.

## Start the new release

The new release migrates the database and then starts your server.

<Tabs>
  <Tab title="Kubernetes">
    1. In your database, check that `pg_stat_activity` shows no long-running query or transaction. Either one can block the migration.

    2. From the new archive’s top directory, upgrade the server chart. If your database is larger than a few gigabytes, add `--timeout 30m` so that Helm waits for the migration.

       If you use autoscaling, the usual `helm upgrade` doesn’t start stopped servers. To start them, follow the two steps in [Autoscaled servers](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#autoscaling).

       ```bash
       helm upgrade cma-server kubernetes/server/chart --namespace cma-server -f cma-server-values.yaml --wait
       ```

    3. After that command succeeds, upgrade the sandbox chart, which starts the dispatcher again.

       On GKE 1.36.3-gke.1767000 or later with sandboxes on the `v1alpha1` API, follow the [steps for your GKE version](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#choose-your-path). On any other cluster, run this command for each environment with its Helm release name, namespace, and sandbox values file:

       ```bash
       helm upgrade cma kubernetes/chart --namespace cma -f cma-values.yaml --wait
       ```

    4. If you reach your server through `kubectl port-forward`, restart that command.
  </Tab>

  <Tab title="Docker Compose">
    <Warning>
      Don’t add `-v` to `docker compose down`. That option deletes your database.
    </Warning>

    To switch stacks, run these commands with the full path of the new archive’s `compose` directory as `<new-directory>`:

    1. From the old Compose directory, check that the new `.env` exists and stop the old stack:

       ```bash
       ls "<new-directory>/.env" && docker compose down
       ```

    2. Build and start the new stack. The command waits until your server is healthy:

       ```bash
       cd "<new-directory>" && docker compose up --build -d
       ```
  </Tab>
</Tabs>

## Check the result

[Start a session](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#start-a-session) and ask the agent to run a command. If the command runs, your clients can send messages again. Then, finish any changes that had to wait for the upgrade, such as replacing exposed secrets.

On Docker Compose, the old and new directories control the same stack, so `docker compose down -v` in either one deletes your database.

If the new release doesn’t start or the command doesn’t run, [troubleshoot the upgrade](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#upgrades). If you can’t fix the cause, [roll back the upgrade](https://platform.claude.com/docs/en/managed-agents/self-hosted/roll-back).

## Next steps

<CardGroup cols={2}>
  <Card title="Differences from the hosted service" icon="arrows-left-right" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/differences">
    See which features work differently on your server.
  </Card>
</CardGroup>
