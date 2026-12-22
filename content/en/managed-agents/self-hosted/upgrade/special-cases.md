---
title: Special cases for self-hosted upgrades
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases
description: Look up the extra upgrade work for particular Kubernetes, Docker Compose, database, sign-in, and network setups of self-hosted Claude Managed Agents.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

Some setups need extra work when you [upgrade self-hosted Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade). Unless a section says otherwise, do that work while the old release is still running and change settings only in the new release’s files.

## Kubernetes and Docker Compose

### Customized deployments

Each of these customizations adds a step to every upgrade:

* **A separate database role for migrations:** Your servers need privileges on new tables to start. Set `migrate.grantTo` in the server values file (Kubernetes) or `store.migrate_grant_to` in `compose.config.yaml` (Docker Compose) to the role that your servers use.
* **The egress gateway on Kubernetes:** Build and push the [egress gateway’s image](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#turn-on-the-gateway-on-kubernetes) with the same tag as the new release’s other images.
* **Your own sandbox image on Kubernetes:** Compare your Dockerfile with `kubernetes/sandbox/Dockerfile` in the new archive. Then, rebuild and push [your own sandbox image](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#what-an-image-of-your-own-needs). With an outdated image, sessions can lack features or fail to start.
* **The Files API on Kubernetes:** If you [copy files in and out of sandboxes](https://platform.claude.com/docs/en/managed-agents/self-hosted/files#copy-on-kubernetes), build and push the `cma-filesync` image from the new archive. Sandbox pods can’t start without that image.
* **Agent identity on Docker Compose:** Copy the `agent-identity` directory, which holds the key that signs agent tokens, to the new Compose directory. Use `cp -a` and add `sudo` if root owns the directory. Then, repeat your `volumes:` edit in the new `docker-compose.yml`.

### Autoscaled servers

**Applies if:** You autoscale your servers on Kubernetes, and you stop them for an upgrade, a rollback, or a restore.

The server’s usual `helm upgrade` command leaves them at zero replicas. To start them, run it twice in a row:

1. Run the command with `--set server.autoscaling.enabled=false --set server.replicas=2` added. If it fails, keep those options when you retry.
2. When the servers are ready, run it without those options to turn autoscaling back on. The number of servers briefly drops to one.

If Helm reports a conflict, follow the [fix for `.spec.replicas` conflicts](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#replicas-conflict).

### Volumes of deleted sessions

**Applies if:** You upgrade from 0.16.0 or earlier on Kubernetes.

The upgrade can permanently delete the `/workspace` volumes of sessions that were deleted or lost in a restore. To keep their files, copy them while the old release is still running:

1. Find the sessions in the log of the dispatcher, which manages an environment’s sandboxes. Run this command for each environment with its namespace in place of `cma`:

   ```bash
   kubectl -n cma logs deployment/cma-dispatcher --since=6m \
     | grep "could not check the claim's session" | grep "403 Forbidden"
   ```

   Each line names a session after `session_id`. The dispatcher writes these lines every 5 minutes, so if a session is missing, wait and run the command again.

2. Copy the files that you need from those sessions’ volumes with your own Kubernetes tools.

### Earlier object and command names

**Applies if:** You first installed 0.15.0 or earlier, which uses the name `cma-onprem` where later releases use `cma-server`.

#### Kubernetes object names

With `earlierNames: true` in the server values file, your objects keep their earlier names through every upgrade. When a command in these docs names one of the following objects, use your name for it:

| Object | Name in these docs | Your name |
| ----- | ----- | ----- |
| Server’s Deployment and Service | `cma-server` | `cma-onprem` |
| Migration Job | `cma-server-migrate` | `cma-onprem-migrate` |
| Each environment’s Job | `cma-server-environment-<name>` | `cma-onprem-environment-<name>` |
| Secret for the database password | `cma-server-db` | `cma-onprem-db` |
| Secret for the inference provider’s credential | `cma-server-upstream` | `cma-onprem-upstream` |
| Secret for the server API key and encryption key | `cma-server-keys` | `cma-onprem-server` |

The setting doesn’t affect the `cma-server` namespace or the `cma-server-image` image.

#### Service names for the egress gateway

Each sandbox values file that sets `egress.mode: gateway` must name the server’s two Services, or `helm upgrade` fails. With `earlierNames: true`, add these values:

```yaml
egress:
  gateway:
    serverService: cma-onprem
    serverEgressService: cma-onprem-egress
```

With `earlierNames: false`, use `cma-server` and `cma-server-egress` instead.

#### Command names in a rollback

When you roll back, use the old release’s names in your commands:

* **0.15.0 or earlier:** The `cma-server` Compose service is named `cma-onprem`.
* **0.14.0 or earlier:** The `cma-server-admin` command is named `cma-onprem-admin`.

### Earlier Compose paths

**Applies if:** You upgrade from 0.15.0 or earlier on Docker Compose, and you added your own Compose files or mounts.

The new release keeps its Compose files one level down in `compose` and uses different paths inside containers. Make these changes in the new `.env`, `compose.config.yaml`, and Compose files, or the server can’t find your files:

| What to change | From | To |
| ----- | ----- | ----- |
| Relative paths in your own Compose files | `./bin`, for example | `../bin` |
| The server’s service in your own Compose files | `cma-onprem` | `cma-server` |
| Container paths under `/etc` | `/etc/cma-onprem/` | `/etc/cma-server/` |
| Container paths under `/run` | `/run/cma-onprem/` | `/run/cma-server/` |

In a `volumes:` line, the container path comes after the first colon. Don’t rename the host path before that colon, or Docker mounts an empty directory.

## Database

### PgBouncer in transaction mode

**Applies if:** Your servers reach the database through PgBouncer in transaction mode, including Azure’s built-in PgBouncer.

In transaction mode, release 0.20.0 needs PgBouncer 1.26 or later, or agents’ sessions can end permanently. However, the old release can stall behind 1.26 or later, so leave transaction mode before you upgrade. Requests can fail while you switch, so choose a quiet time.

In the database and any pool, allow 29 connections for each server on Docker Compose or 58 on Kubernetes. Then, switch to either of these:

* **A direct connection:** Point your servers’ connection string (`database.url` on Kubernetes) at the database itself. Change both releases’ files so that a rollback connects directly too. Then, apply the change only to the release that’s running now.
* **Session mode:** Keep PgBouncer and change its mode.

If PgBouncer changes mode without a restart, some API requests fail, and sessions can stop answering for several minutes unless you restart your servers. To switch to session mode, follow these steps:

<Steps>
  <Step title="Set the mode">
    Set `pool_mode` to `session` in `pgbouncer.ini` or in your provider’s settings, including any override for your database or user.
  </Step>

  <Step title="Reconnect your servers">
    If you run PgBouncer yourself, stop it with its `SHUTDOWN` command and start it again.

    If you reload PgBouncer instead or your provider manages it, restart your servers right after the change:

    * **Kubernetes:** Run `kubectl -n cma-server rollout restart deployment -l anthropic.com/role=server`.
    * **Docker Compose:** In the running stack’s directory, run `docker compose restart cma-server` (`cma-onprem` on 0.15.0 or earlier).
  </Step>
</Steps>

After either switch, wait for any restart to finish. Then, [start a session](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#start-a-session) to check that your servers work.

When you’re sure that you’ll keep 0.20.0, you can return to transaction mode on PgBouncer 1.26 or later.

### Connection strings

Check each connection string in your [database settings](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#database).

Whichever release you upgrade from, the server starts only if your strings follow these rules:

* **Host:** Name the host in the string, in its PostgreSQL service file, or in `PGHOST`.
* **Ports:** Give either a single port or one port for each host.
* **Username:** Don’t use `:` within it.
* **Password:** Put it only after the username in a URL, in the `password` key, or in `PGPASSWORD`. Don’t put `password=` inside another value.
* **Quotes in a `key=value` string:** If another key follows `password` or `sslpassword`, put the password in single quotes. Escape any quote or backslash in it with a backslash.
* **Repeated values in a URL:** The query (the part after the `?`) must not give a different user, password, host, port, or database from the rest of the URL. If it does, keep the query’s value and delete the other.
* **TLS:** Use the `sslmode` parameter instead of `ssl`.
* **Channel binding:** Delete `channel_binding=require` if the login uses a token or any other method besides a SCRAM password.

If you upgrade from 0.17.0 or earlier, the migration or the server also fails in these cases:

* **The migration connects through a pooler in transaction mode:** Give it a direct connection in `migrate.database.url` in the server values file (Kubernetes) or in `store.migrate_database_url` (Docker Compose).
* **The strings reach different databases:** If you set `store.control_database_url` or `store.listen_database_url`, point it at the same database as `store.database_url`.

## Sign-in and access

### Your own authorization service

**Applies if:** Your own authorization service, also called a policy engine, controls access in place of the built-in roles.

Release 0.20.0 renames some of the actions that your rules allow or deny, and it splits others into narrower actions.

<Warning>
  Rules written for the old action names can silently grant more access than you intend. A rule that denies an old name doesn’t deny the new one.
</Warning>

To keep access the same, update your service before you upgrade your servers:

1. Add the new action names to your rules and grants. For the table of names, search the [documentation in the new archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start) for `authorizer@v1`.
2. Review each rule that matches actions by a pattern. For example, allowing every `list` action lets people read each other’s memories in 0.20.0.
3. In the new release’s settings (`server.config` on Kubernetes), change `auth.server/authorizer@v1` to `auth.server/authorizer@v2`. Release 0.20.0 doesn’t start with `@v1`, and the old release accepts only `@v1`.
4. If your service or its proxy checks the `X-Cma-Extension-Interface` header, have it accept both versions.

Keep the old action names in your rules for as long as you might roll back, because the old release still uses them.

### An issuer that other organizations share

**Applies if:** You upgrade from 0.17.0 or earlier, and your identity provider has one `issuer_url` for all its customers. Google and GitHub Actions are examples.

People outside your organization can get valid tokens from such a provider, so only your `roles` entries keep them out. The new release refuses to start with some unsafe entries, but it doesn’t detect them all.

Change the provider’s [issuer entry](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#issuer-entries) to follow the rules in [Providers that other organizations share](https://platform.claude.com/docs/en/managed-agents/self-hosted/configure#shared-issuer).

### An issuer without HTTPS

**Applies if:** You upgrade from 0.17.0 or earlier, and an `issuer_url` starts with `http://`. The quickstart’s [mock sign-in provider](https://platform.claude.com/docs/en/managed-agents/self-hosted/quickstart#try-the-console-on-your-server) is exempt.

The new release doesn’t start until your [identity provider](https://platform.claude.com/docs/en/managed-agents/self-hosted/configure#single-sign-on) uses HTTPS. Your server records who owns a resource by the issuer entry’s `name` and the caller’s subject, which is the ID that `subject_claim` selects.

<Warning>
  Keep the same provider, entry `name`, and subjects. Otherwise, callers can lose access to their own resources or take over someone else’s.
</Warning>

To move the issuer to HTTPS, follow these steps:

1. Check that every caller has the same subject at the HTTPS address. If not, stop and follow the [documentation in the new archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start).

2. In your other services, add the HTTPS URL to every rule that matches the issuer’s URL. If you miss a deny rule, it silently stops applying. Check these places:

   * Your own authorization service’s rules and grants
   * Rules on the `actor_iss` claim of [agent tokens](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#agent-identity)
   * Rules on headers that you fill with `from: creator_issuer`
   * Rules on `principal.issuer` in callback requests for [short-lived tokens](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider#short-lived-tokens)

3. Change the provider’s `iss` claim and the running release’s `issuer_url` at the same time. While they differ, your server refuses all of that provider’s tokens.

4. Set the same `issuer_url` in the new release’s settings.

### Agent token claims

**Applies if:** You upgrade from 0.17.0 or earlier, and one of your services [verifies agent tokens](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#agent-identity).

The `sub` claim has a different format in the new release, so a deny rule on the old format silently stops applying. Match on `agent_id` instead. If your service trusts several issuers, match on `iss` too.

If a rule must use `sub`, have it match both its current value and the new format. The new format ends with `/issuers/<tenant>/agent/<agent-id>`, where `<tenant>` is normally `default`.

The new release also adds an `nbf` claim, set to 15 seconds before `iat`. If your service limits a token’s lifetime, measure it from `iat`. Don’t require `nbf` while you might still roll back, because the old release doesn’t send it.

## Keys and secrets

### Secrets that earlier releases could expose

A secret that an earlier release exposed stays valid until you replace it. You can fix these cases before you upgrade:

* **You gave `cma-server-admin` an environment key in place of an ID:** The key might be in the server log. Search your logs for environment keys (`sk-ant-oat01-...`) and [replace each environment key](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#replace-an-environment-key-for-your-own-workers) that you find.
* **Your own worker has the server API key in an environment variable:** Agents can read the key. Remove it from the worker first. Then, replace it as you would the [sample server API key](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#placeholder-key) and replace your environment keys.
* **Your own workers use the `srt` sandboxing script:** Sandbox code could read the environment key. Set up the script and its policy again from the [documentation in the new archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start). Then, replace the environment key.

If you rotated the encryption key because it might have leaked, anyone with the earlier key and an old backup can still sign workers’ tokens. Replace the signing key during the upgrade, right after you [back up the database](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#back-up-the-database):

1. Make sure that every server has stopped. On Docker Compose, stay in the old Compose directory and run `docker compose stop cma-server` (`cma-onprem` on 0.15.0 or earlier).

2. Run `DELETE FROM store_config WHERE key = 'worker_token_key';` in your database. The new release creates another key when it starts. On Docker Compose, use this command:

   ```bash
   echo "DELETE FROM store_config WHERE key = 'worker_token_key';" \
     | docker compose exec -T postgres sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
   ```

If you’ve already upgraded, first [stop running work](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#run-the-upgrade). Then, follow those two steps and [start the new release](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#start-the-new-release) again. On Docker Compose, use the running stack’s directory throughout.

If you use the egress gateway, also look for `environment_variable` credentials whose value contains `%25` or ends in `%2`. Sandbox code could read those values. Replace them after you upgrade every egress gateway so that the replacements aren’t exposed too.

The [documentation in the new archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start) covers what else to check after a leak.

### The sample server API key

**Applies if:** You upgrade from 0.17.0 or earlier, and your server API key is the sample value `<pick-a-strong-server-api-key>`.

That value is publicly known, and the new release doesn’t start with it. Replace it on the running release while no session is running. After you restart your servers, clients that still send the sample key get a `401` error.

<Tabs>
  <Tab title="Kubernetes">
    If a tool such as Argo CD manages your deployment, turn off its automated sync, or it can undo your changes and restart what you stop. Leave it off until everything runs again and the tool’s source matches what you deployed.

    Then, replace the key:

    1. Stop your clients and any workers of your own, as in steps 1 and 2 of [Stop running work](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#run-the-upgrade). Wait 1 minute longer than `sandbox.idleTimeout` so that sandboxes save their memory store files. By default, the wait is 6 minutes (31 on 0.15.0 or earlier).
    2. Generate a key with `openssl rand -hex 32`.
    3. Set it as `CMA_SERVER__API_KEY` in the `cma-server-keys` Secret. Change only that value, because the Secret also holds your encryption key. If your objects have the [earlier names](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#object-names), the Secret is `cma-onprem-server`.
    4. Run `kubectl -n cma-server logs -l anthropic.com/role=server --prefix --tail=-1 > incident.log`. The restart erases the logs, which you need to check for misuse.
    5. Scale the server’s Deployment to zero. When its pods are gone, scale it back up.
    6. Give the key to your clients. Then, start them and your own workers again.
  </Tab>

  <Tab title="Docker Compose">
    Set up the terminal where you run Compose commands:

    * Run `unset ANTHROPIC_BASE_URL ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN`. Otherwise, Compose passes their values to your server, which uses them for model calls.
    * If your stack uses extra Compose files, list every file in `COMPOSE_FILE`, including `docker-compose.yml` and any `docker-compose.override.yml`. For example, run `export COMPOSE_FILE=docker-compose.yml:docker-compose.egress.yml`.
    * If your stack has a custom project name, export it as `COMPOSE_PROJECT_NAME`.

    Then, replace the key:

    1. Stop your clients and any workers of your own, as in steps 1 and 2 of [Stop running work](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#run-the-upgrade). Wait 1 minute longer than `CMA_SANDBOX_MAX_IDLE` in the running release’s `.env` so that sandboxes save their memory store files. By default, the wait is 2 minutes.
    2. Generate a key with `openssl rand -hex 32`.
    3. Set it as `CMA_SERVER__API_KEY` in both the old and the new `.env`.
    4. In the terminal where you run Compose commands, go to the running release’s Compose directory. After an upgrade, that’s the new directory. Run `docker compose logs --no-color > incident.log`. The restart erases the logs, which you need to check for misuse.
    5. Run `docker compose up -d` to restart the server.
    6. Give the key to your clients. Then, start them and your own workers again.
  </Tab>
</Tabs>

In case someone used the sample key, [revoke any environment key](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#replace-an-environment-key-for-your-own-workers) that you don’t recognize. Check your agents and vault credentials for changes too. The [documentation in the new archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start) has further checks for a leaked key.

## Network

### Proxies, firewalls, and model gateways

**Applies if:** You upgrade from 0.16.0 or earlier, and traffic to or from your server passes through a proxy, firewall, or model gateway.

#### Traffic to your server

<Warning>
  On Kubernetes, the dispatcher that manages sandboxes can delete sessions’ files if you change its proxy or `ANTHROPIC_BASE_URL` while it runs.
</Warning>

To change the dispatcher’s proxy or address on Kubernetes, follow these steps:

1. Follow [Stop running work](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade#run-the-upgrade) through step 3, which stops the dispatcher and its sandboxes. Leave your servers running.
2. Set up the new proxy or address and read a session through it. Continue only when that request returns `200`.
3. Add any dispatcher settings to both releases’ sandbox values files. Apply them with the running release’s chart and [resolve any `.spec.replicas` conflict](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#replicas-conflict). After they apply, start each environment’s dispatcher with `kubectl -n cma scale deployment cma-dispatcher --replicas=1`, changing only the namespace.
4. Start your own workers and your clients again.

Requests to the new release can fail in these cases:

* **Your proxy or firewall has rules for `/cma-onprem/` paths:** Add the same rules for `/cma-server/`, which the new release calls. Keep the old rules too, because old sandboxes and the console on your server still use them.
* **A Kubernetes dispatcher’s `ANTHROPIC_BASE_URL` answers with a redirect:** Set it to your server’s final address, because the new dispatcher doesn’t follow redirects.

#### Traffic to your inference provider

Model calls from the new release can fail in these cases:

* **A proxy adds `cache_control` to model calls:** Turn off that behavior.
* **A proxy filters requests to the Claude API:** Allow the `anthropic-beta` header and the `thinking.block_binding` field. If you can’t, [turn off earlier thinking](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#earlier-thinking).
* **An `anthropic-messages` model gateway rejects streaming:** Set `inference.gateway.streaming` to `false`.
* **An `anthropic-messages` model gateway rejects web tools:** Delete every `web_tools` setting. Your server then refuses agents that name a web tool and leave that tool on. Other agents lose the tools with no error.

### Custom headers and telemetry

Release 0.20.0 treats these settings differently from 0.18.0:

* **Custom headers:** The server reads an underscore in an `inference.headers` name as a hyphen, and it doesn’t start with a reserved or repeated name. For example, delete `x_api_key`, which becomes the reserved `x-api-key`. If two names differ only by `_` and `-`, keep one.
* **Trace export:** If you export traces, the server forwards a caller’s `tracestate` header along with `traceparent`. Allow `tracestate` on any MCP server or model gateway that rejects unknown headers.
* **Log export:** Unset `OTEL_LOGS_EXPORTER`, which 0.18.0 ignores, unless you want to export the server log. With `otlp`, the log goes to your OpenTelemetry collector, and its lines can identify people. With a value other than `otlp`, `console`, or `none`, the server doesn’t start.

## Next steps

<CardGroup cols={2}>
  <Card title="Upgrade self-hosted Claude Managed Agents" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade">
    Return to the upgrade steps.
  </Card>

  <Card title="Self-hosted Claude Managed Agents troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting">
    Fix an upgrade that hangs or fails.
  </Card>
</CardGroup>
