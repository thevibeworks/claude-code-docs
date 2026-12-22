---
title: Configuration reference
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference
description: See where the settings of a self-hosted Claude Managed Agents server go, and look up each setting's key, environment variable, default, and purpose.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

This page shows where the settings of a self-hosted Claude Managed Agents server go, and lists them. To set up a feature, see [Single sign-on](https://platform.claude.com/docs/en/managed-agents/self-hosted/configure), [Agent identity and credentials](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity), and [Inference provider](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider).

## Where settings go

The server reads its settings from one YAML file, and its credentials from its environment.

* **Docker Compose:** The file is `compose.config.yaml`, beside `docker-compose.yml` in the extracted archive.
* **Kubernetes:** The file is the `server.config` value of the server Helm chart. Edit it in your values file. See [Deploy on Kubernetes](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes).

If the server rejects a setting that the self-hosted pages show, [upgrade the server](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade). `cma-server.example.yaml`, at the top of the archive, annotates the common keys.

Credentials never go in the file. The server reads them from environment variables, or from the identity that your cloud attaches to the host.

### Apply a change to the settings file

After you edit the file, restart your servers and check that they started:

<Tabs>
  <Tab title="Docker Compose">
    1. From the directory that holds the file, run `docker compose restart cma-server`.
    2. Check that `docker compose ps cma-server` shows `healthy`. The restart succeeds even if the server can’t start.
  </Tab>

  <Tab title="Kubernetes">
    1. Use the installed release’s archive, not a newer one. Unless your values set `image.tag` or `image.reference`, the chart deploys its own release’s image. A newer archive can therefore upgrade your servers and your database without the backup that [Upgrade self-hosted Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade) calls for. Helm can also drop any values file or `--set` value that you leave out. From the archive’s top directory, run `helm upgrade cma-server kubernetes/server/chart --namespace cma-server --wait` with every values file and `--set` value that your servers use now.
    2. Restart the servers with `kubectl -n cma-server rollout restart deployment -l anthropic.com/role=server`.
    3. Check the result with `kubectl -n cma-server rollout status deployment -l anthropic.com/role=server --timeout=5m`, and fix a failure right away. If the new servers can’t start, the old ones keep the old settings only until they restart.
  </Tab>
</Tabs>

### Pass a credential to the Compose stack

Unless a page says to, don’t set a variable for a setting that belongs in the settings file. If the file depends on that setting, `docker compose up` can fail and leave the server down.

In the Compose stack, the server container receives only the variables in the `environment:` list of the `cma-server` service in `docker-compose.yml`. To pass another one:

1. Add its name to that list, and set its value in `.env`.
2. If the credential is a file, put the file beside `docker-compose.yml`, and add a line such as `- ./gcp-key.json:/etc/cma-server/gcp-key.json:ro` to the `x-server-mounts` list in `docker-compose.yml`. The path after the first colon is the file’s path inside the container. Use that path as the variable’s value in `.env`, or as the value of the setting that names the file.
3. Run `docker compose up -d`. A restart doesn’t reread `.env`.

An upgrade replaces `docker-compose.yml`, so repeat these edits in the new release’s file before you start its stack.

## How to read the tables

Each setting has a key in the [settings file](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#where-settings-go), and most settings also have an environment variable. A variable overrides the file, and the file overrides the default. The server doesn’t start if its settings file has an unknown key, and the error says where the key is.

* **Keys:** Each dot in a key is a level of nesting in the file. For example, `server.addr` is the `addr` key in the `server` section.
* **Variables:** A variable’s name is `CMA_` and then the key in capitals, with two underscores in place of each dot.
* **File only:** The setting has no variable.
* **Environment only:** The server doesn’t start if the setting is in the file.
* **`bedrock` only, and similar labels:** The setting works only with that provider, store, or secret manager. If you set it while you use a different one, the server doesn’t start.
* **Lists:** A list is a YAML list in the file, and a comma-separated string in a variable.
* **Durations:** A duration is a number with a unit, such as `30s`, `5m`, or `1h`.
* **Integers:** An integer is plain digits, with no sign, leading zero, or underscore.
* **Text:** In the file, quote text that looks like a number or boolean, such as `"0123"`. Otherwise, the server might not start, or Helm might change the value with no error.

At startup, the server logs the settings that you set and most defaults, each with where its value came from, such as `server.addr=0.0.0.0:8400 (file)`. It logs `***` in place of a secret.

## Server and logging

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `server.addr`<br />`CMA_SERVER__ADDR` | `127.0.0.1:8400` | The address that the server listens on. |
| `server.api_key`<br />`CMA_SERVER__API_KEY` | None | The [server API key](https://platform.claude.com/docs/en/managed-agents/self-hosted#the-three-credentials). Required with `store.backend: postgres`, unless `auth.refuse_server_api_key` is `true`. With `memory`, if you set no key, the server generates one, saves it in a file, and logs the file’s path. |
| `server.id_marker`<br />`CMA_SERVER__ID_MARKER` | `local` | What follows the prefix in each ID that the server creates. `local` gives `sesn_local_01…`, and `none` gives `sesn_01…`, as on the hosted service. |
| `server.shutdown_delay`<br />`CMA_SERVER__SHUTDOWN_DELAY` | `0s` | How long the server keeps serving after a stop signal, while its readiness probe answers `not_ready`. The maximum is `5m`. |
| `server.max_connections`<br />`CMA_SERVER__MAX_CONNECTIONS` | `0` | The most connections that the server holds open at once on `server.addr`. `0` means no limit. At the limit, a new connection waits until another closes or its client gives up. Event streams, worker polls, and health probes all count. On Kubernetes, the kubelet restarts a pod whose probes wait too long. |
| `logging.format`<br />`CMA_LOGGING__FORMAT` | `text` | The log format, `text` or `json`. |
| `logging.level`<br />`CMA_LOGGING__LEVEL` | `info` | The lowest level that the server logs. The values are `debug`, `info`, `warn`, and `error`. |
| `logging.errors`<br />`CMA_LOGGING__ERRORS` | `false` | Whether the log includes the error messages of `4xx` and `5xx` responses. A message can quote a value that the client sent. |
| `health.check_interval`<br />`CMA_HEALTH__CHECK_INTERVAL` | `60s` | How often the server checks its inference credential for the readiness probe. The minimum is `5s`. |
| `health.upstream_affects_readiness`<br />`CMA_HEALTH__UPSTREAM_AFFECTS_READINESS` | `true` | Whether the readiness probe answers `503` while the inference provider rejects the server’s credential. |

## Database

Every setting in this table except `store.backend` applies only with `store.backend: postgres`.

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `store.backend`<br />`CMA_STORE__BACKEND` | `memory` | Where the server keeps its data. The values are `memory`, which a restart erases, and `postgres`. |
| `store.database_url`<br />`CMA_STORE__DATABASE_URL` | None | The PostgreSQL connection string. Required with `postgres`. If you write your own, follow the [connection string rules](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#database-connections). |
| `store.control_database_url`<br />`CMA_STORE__CONTROL_DATABASE_URL` | The value of `store.database_url` | The connection string for the server’s own upkeep connections, such as its heartbeat. |
| `store.listen_database_url`<br />`CMA_STORE__LISTEN_DATABASE_URL` | The value of `store.database_url` | The connection string for the one connection on which the server listens for notifications. A connection pooler in transaction mode can’t carry that connection. |
| `store.migrate_database_url`<br />`CMA_STORE__MIGRATE_DATABASE_URL` | The value of `store.database_url` | The connection string that the server’s `migrate` command uses. A connection pooler in transaction mode can’t carry that connection. |
| `store.migrate_grant_to`<br />`CMA_STORE__MIGRATE_GRANT_TO` | None | The database role that your servers use if a different role runs `migrate`. Each migration grants your servers’ role the privileges that it needs. On Kubernetes, set the chart’s `migrate.grantTo` instead. |
| `store.pool_max_conns`<br />`CMA_STORE__POOL_MAX_CONNS` | `24` | The most database connections that one server’s pool opens. The minimum is `4`. |
| `store.event_poll_interval`<br />`CMA_STORE__EVENT_POLL_INTERVAL` | `25ms` | How often each server asks the database for the latest events in the sessions that its clients are streaming. An event that another server recorded waits at most about this long to reach the stream. |
| `store.credentials_encryption_key`<br />`CMA_STORE__CREDENTIALS_ENCRYPTION_KEY`<br />Environment only | None | The key that encrypts stored credentials in the database, as 32 random bytes in base64. The Docker Compose and Kubernetes installs set it. The server doesn’t start without it, unless `store.allow_unencrypted_credentials` is `true`. |
| `store.allow_unencrypted_credentials`<br />`CMA_STORE__ALLOW_UNENCRYPTED_CREDENTIALS` | `false` | Whether the server can start without `store.credentials_encryption_key`. Without the key, it stores credentials in the database in plain text. Some deployments [always need the key](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#encryption-key). |
| `store.credentials_encryption_keys_retiring`<br />`CMA_STORE__CREDENTIALS_ENCRYPTION_KEYS_RETIRING`<br />Environment only | None | Earlier encryption keys that the server can still decrypt with during a key rotation. This setting needs `store.credentials_encryption_key`. |

### Encryption key

If you lose or overwrite your only copy of the encryption key, you lose the credentials that it encrypted. Even with `store.allow_unencrypted_credentials`, you need a key in these cases:

* The database has ever had one.
* You use Docker Compose.
* You set `git.allowed_hostnames`.
* You store [OAuth credentials](https://platform.claude.com/docs/en/managed-agents/self-hosted/mcp-servers#oauth) without a secret manager.

On Kubernetes, the Secret that holds your server’s keys must have a `CMA_STORE__CREDENTIALS_ENCRYPTION_KEY` entry, even an empty one.

## Inference provider

To set up a provider, see [Inference provider](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider).

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `inference.provider`<br />`CMA_INFERENCE__PROVIDER` | `anthropic` | Where the server sends model calls. The values are `anthropic`, `bedrock`, `vertex`, `foundry`, and `gateway`. |
| `inference.headers`<br />File only | None | Request headers that the server adds to every model call, as a map of header name to value. Quote every fixed value. The server refuses to start on an unquoted value that YAML doesn’t read as text, such as `true` or `0042`. A value can also [identify the call or its session](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#request-headers). |
| `inference.model_fallback`<br />`CMA_INFERENCE__MODEL_FALLBACK` | `true` | `anthropic` only. Whether model calls ask for [server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback). Those calls carry a `fallbacks` field and the header `anthropic-beta: server-side-fallback-2026-07-01`. A proxy that you name in `ANTHROPIC_BASE_URL` might reject the field or the header. If it answers with a `400` or a `422`, the server sends the call again without them. |
| `inference.metadata.user_id`<br />`CMA_INFERENCE__METADATA__USER_ID` | None | `anthropic` and `foundry` only, or `gateway` with `format: anthropic-messages`. One identifier that the server sends as `metadata.user_id` with every model call. The startup log prints it. Without this setting, the server sends the label `cma-server`. You can’t turn `metadata.user_id` off. If the provider or a proxy rejects it, every model call fails. See [What leaves your network](https://platform.claude.com/docs/en/managed-agents/self-hosted-data-and-access#what-leaves-your-network). |

### Request headers

To meter usage by agent or person, write a value in `inference.headers` as `{ from: <source> }`. The sources include the following:

| Source | Value |
| ----- | ----- |
| `request_id` | The ID of the model call |
| `session_id` | The ID of the session |
| `agent_id` | The ID of the session’s agent, even on a subagent’s calls |
| `environment_id` | The ID of the session’s environment |
| `creator_subject` | The single sign-on subject of the session’s creator (`server` for the server API key) |
| `creator_issuer` | The `issuer_url` of the creator’s identity provider (`cma` for the server API key) |

The two creator sources are for metering at your own model gateway, not for granting access. The server omits them from calls to an inference provider’s own hostname. A subject can be an email address, so have your model gateway remove both headers before it forwards a call.

### Earlier thinking

The server can send a model’s earlier thinking back with each call so that the model [keeps its reasoning](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#outcomes).

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `inference.thinking_binding`<br />`CMA_INFERENCE__THINKING_BINDING` | `true` (`false` with `gateway`) | `anthropic` and `bedrock` only, or `gateway` with `format: anthropic-messages`. Whether the server sends the `thinking.block_binding` field and the `thinking-binding-controls-2026-08-01` beta. |

Where the setting is off or unavailable, [models that omit thinking text by default](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#display-defaults-by-model) lose their earlier reasoning with no error.

Change the default in these cases:

* **Your model gateway [forwards the field and the beta](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider#model-gateway):** Turn the setting on for the `gateway` provider.
* **Turns fail because your provider or model gateway refuses the field or the beta:** Turn the setting off. Some refusals don’t fail the turn, because the server resends the call without the field and the beta.

### Cloud providers

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `inference.region`<br />`CMA_INFERENCE__REGION` | None | `bedrock` and `vertex` only. The AWS Region, or the location in Google Cloud’s Agent Platform. Required with `vertex`. Without it, `bedrock` uses the Region that the AWS SDK’s default chain finds. |
| `inference.project_id`<br />`CMA_INFERENCE__PROJECT_ID` | None | `vertex` only. The Google Cloud project that the calls are made in. Required unless the Google credential names a project. |
| `inference.api`<br />`CMA_INFERENCE__API` | `invoke_model` | `bedrock` only. The Amazon Bedrock API that carries the calls, `invoke_model` or `messages`. `messages` is the endpoint that [Claude in Amazon Bedrock (`bedrock-mantle`)](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock) describes. With it, the server’s AWS role needs `bedrock-mantle:CreateInference` in place of `bedrock:InvokeModel` and `bedrock:InvokeModelWithResponseStream`. |
| `inference.list_models`<br />`CMA_INFERENCE__LIST_MODELS` | `true` | `bedrock` only. Whether the server reads Amazon Bedrock’s lists of Claude models. With those lists, agents can use a model that came out after your server’s release. |
| `inference.model_id_prefix`<br />`CMA_INFERENCE__MODEL_ID_PREFIX` | `us.anthropic.` | `bedrock` only. The text that the server puts before each model ID. With `inference.api: messages`, the default is `anthropic.`. |
| `inference.model_id_overrides`<br />File only | None | `bedrock`, `vertex`, and `foundry` only. A map of model ID to the exact ID that the provider expects. With `foundry`, that ID is a deployment name. |
| `inference.foundry.resource`<br />`CMA_INFERENCE__FOUNDRY__RESOURCE` | None | `foundry` only. The name of the Foundry resource. Set this or `inference.foundry.base_url`, not both. |
| `inference.foundry.base_url`<br />`CMA_INFERENCE__FOUNDRY__BASE_URL` | None | `foundry` only. By default, calls go to `https://<resource>.services.ai.azure.com/anthropic`. To reach the resource at another address, such as a proxy, set that URL here instead. It ends in `/anthropic`. |

### Model gateway

These settings apply only with `inference.provider: gateway`. See [Model gateway](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider#model-gateway).

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `inference.gateway.url`<br />`CMA_INFERENCE__GATEWAY__URL` | None | Required. The URL that receives model calls. With `bedrock-invoke` and `vertex-raw-predict`, `{model}` marks where the model ID goes. With `vertex-raw-predict`, the URL must end in `/{model}:rawPredict`. |
| `inference.gateway.format`<br />`CMA_INFERENCE__GATEWAY__FORMAT` | None | Required. The request format that the gateway accepts: `bedrock-invoke`, `anthropic-messages`, or `vertex-raw-predict`. |
| `inference.gateway.model_map`<br />File only | None | Required. A map of each model ID that agents can name to the ID that the gateway expects. Quote every value, as for `inference.headers`. |
| `inference.gateway.streaming`<br />`CMA_INFERENCE__GATEWAY__STREAMING` | `true` with `anthropic-messages` and `false` with other formats | Whether the server sends the format’s streamed call, so that replies arrive as the model produces them. With `bedrock-invoke`, that call goes to the same URL with `-with-response-stream` appended. With `vertex-raw-predict`, that call goes to the same URL with `:streamRawPredict` in place of `:rawPredict`. Leave `:rawPredict` in `inference.gateway.url`. |
| `inference.credentials.supplier`<br />`CMA_INFERENCE__CREDENTIALS__SUPPLIER` | None | Required. Where the gateway’s credential comes from. `env` means one long-lived key, `oauth_exchange` means short-lived tokens, and `azure` means Microsoft Entra ID tokens issued to the server’s own Azure identity. |
| `inference.credentials.env.var`<br />`CMA_INFERENCE__CREDENTIALS__ENV__VAR` | None | Required with `env`. The name of the environment variable that holds the key. |
| `inference.credentials.azure.scope`<br />`CMA_INFERENCE__CREDENTIALS__AZURE__SCOPE` | None | Required with `azure`. The scope that the server requests tokens for: the application ID URI or the application ID of your gateway’s app registration, followed by `/.default`. |
| `inference.credentials.send_as.header`<br />`CMA_INFERENCE__CREDENTIALS__SEND_AS__HEADER` | `Authorization` | The request header that carries the credential. |
| `inference.credentials.send_as.scheme`<br />`CMA_INFERENCE__CREDENTIALS__SEND_AS__SCHEME` | `Bearer` | The word that precedes the credential in the header. Under any header other than `Authorization`, the default is no scheme. |
| `inference.credentials.renew_before`<br />`CMA_INFERENCE__CREDENTIALS__RENEW_BEFORE` | `90s` | With `oauth_exchange`, how early the server replaces a token. It stops using a cached token this long before the token expires, and gets another one for the next model call. Keep the value below your tokens’ lifetime. The server refuses any token that is valid for less than this value. |

### Short-lived gateway tokens

These settings apply only with `inference.credentials.supplier: oauth_exchange`. See [Short-lived tokens](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider#short-lived-tokens). The `exchange` settings are optional as a group. Without them, the server sends the gateway what the callback returns.

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `inference.credentials.assertion.url`<br />`CMA_INFERENCE__CREDENTIALS__ASSERTION__URL` | None | Required. The URL of the HTTP callback that returns a signed assertion. |
| `inference.credentials.assertion.auth.type`<br />`CMA_INFERENCE__CREDENTIALS__ASSERTION__AUTH__TYPE` | None | Required. How the server authenticates to the callback, `mtls` or `bearer_file`. |
| `inference.credentials.assertion.auth.cert_file`<br />`CMA_INFERENCE__CREDENTIALS__ASSERTION__AUTH__CERT_FILE` | None | Required with `mtls`. The path of the server’s client certificate. |
| `inference.credentials.assertion.auth.key_file`<br />`CMA_INFERENCE__CREDENTIALS__ASSERTION__AUTH__KEY_FILE` | None | Required with `mtls`. The path of the client certificate’s private key. |
| `inference.credentials.assertion.auth.token_file`<br />`CMA_INFERENCE__CREDENTIALS__ASSERTION__AUTH__TOKEN_FILE` | None | Required with `bearer_file`. The path of a file that holds the bearer token. |
| `inference.credentials.assertion.auth.ca_file`<br />`CMA_INFERENCE__CREDENTIALS__ASSERTION__AUTH__CA_FILE` | None | The path of a PEM file with the certificate authorities that the server trusts for the callback. |
| `inference.credentials.assertion.forward_metadata`<br />`CMA_INFERENCE__CREDENTIALS__ASSERTION__FORWARD_METADATA` | None | The session metadata keys whose values the server sends to the callback. They arrive as `session.metadata` in the request body. The values are whatever the API caller wrote, so check them against your own records. |
| `inference.credentials.exchange.token_url`<br />`CMA_INFERENCE__CREDENTIALS__EXCHANGE__TOKEN_URL` | None | Required for an exchange. The OAuth token endpoint where the server exchanges the assertion for a token. |
| `inference.credentials.exchange.grant_type`<br />`CMA_INFERENCE__CREDENTIALS__EXCHANGE__GRANT_TYPE` | None | Required for an exchange. The `grant_type` that the server sends, such as `urn:ietf:params:oauth:grant-type:jwt-bearer`. |
| `inference.credentials.exchange.client_id`<br />`CMA_INFERENCE__CREDENTIALS__EXCHANGE__CLIENT_ID` | None | Required with `exchange.auth`. The server’s OAuth client ID. |
| `inference.credentials.exchange.scope`<br />`CMA_INFERENCE__CREDENTIALS__EXCHANGE__SCOPE` | None | The scopes that the server requests, separated by spaces. |
| `inference.credentials.exchange.params`<br />File only | None | Up to 16 extra request parameters, as a map of parameter name to value. |
| `inference.credentials.exchange.auth.type`<br />`CMA_INFERENCE__CREDENTIALS__EXCHANGE__AUTH__TYPE` | None | How the server authenticates to the token endpoint. For a client secret, use `client_secret_basic` or `client_secret_post`. |
| `inference.credentials.exchange.auth.secret_file`<br />`CMA_INFERENCE__CREDENTIALS__EXCHANGE__AUTH__SECRET_FILE` | None | Required with `client_secret_basic` or `client_secret_post`. The path of a file that holds the client secret. |
| `inference.credentials.exchange.encoding`<br />`CMA_INFERENCE__CREDENTIALS__EXCHANGE__ENCODING` | `form` | How the server encodes the exchange request, `form` or `multipart`. |
| `inference.credentials.exchange.expiry`<br />`CMA_INFERENCE__CREDENTIALS__EXCHANGE__EXPIRY` | `expires_in` | Where the server reads the token’s lifetime. `expires_in` means the earlier of the response’s `expires_in` and the token’s `exp` claim. `jwt_exp` means the `exp` claim alone. |
| `inference.credentials.exchange.headers`<br />File only | None | Extra request headers for the token endpoint, as a map of header name to value. Quote every value, as for `inference.headers`. |
| `inference.credentials.exchange.ca_file`<br />`CMA_INFERENCE__CREDENTIALS__EXCHANGE__CA_FILE` | None | The path of a PEM file with the certificate authorities that the server trusts for the token endpoint. |

## Single sign-on

To set up sign-in, see [Single sign-on](https://platform.claude.com/docs/en/managed-agents/self-hosted/configure).

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `auth.issuers`<br />File only | None | The OpenID Connect issuers whose tokens the server accepts. See [Issuer entries](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#issuer-entries). |
| `auth.refuse_server_api_key`<br />File only | `false` | Whether the server refuses the server API key on every route. `true` needs at least one issuer. Every admin CLI command that takes the key then fails. |

### Issuer entries

Each entry of `auth.issuers` takes these fields:

| Field | Default | Description |
| ----- | ----- | ----- |
| `name` | None | Required. A label for the issuer in log lines. The server also records it as part of the creator of each resource. |
| `issuer_url` | None | Required. The issuer’s URL, exactly as in the `iss` claim of its tokens. The server fetches signing keys from this host and from the `jwks_uri` host that the issuer’s discovery document names. If your network limits outbound connections, admit both hosts. |
| `audiences` | None | Required. The values that a token’s `aud` claim can carry. To accept tokens that an application already holds, list its client ID. Do this only if its tokens go nowhere else, because the server accepts them from anyone who holds one. |
| `roles` | None | A list of `group` and `role` pairs. A group matches exactly, or as a pattern in which `*` stands for any run of characters and `?` for one character. A role is `admin`, `developer`, or `user`. The highest matching role wins. Set `roles`, `default_role`, or both. |
| `default_role` | None | The role of a caller whose groups match no `roles` entry. Set it only if everyone who can get a token for this audience should have access. |
| `subject_claim` | `sub` | The claim that identifies the caller. A name that starts with `/` is a JSON Pointer into nested claims. |
| `stable_subject` | `false` | Applies only if `subject_claim` names a claim other than `sub` or `oid`. Set `true` to confirm that your provider never changes a person’s value of that claim and never gives it to someone else. The server doesn’t check this. With `false`, [agent tokens](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#agent-identity) omit the `actor_sub` and `actor_iss` claims. |
| `groups_claim` | `groups` | The claim that lists the caller’s groups. A name that starts with `/` is a JSON Pointer into nested claims. |
| `jwks_file` | None | The path of a JSON Web Key Set file. The server reads signing keys from it and never contacts the issuer. |
| `login_client_id` | None | The client ID of the application that [terminal login](https://platform.claude.com/docs/en/managed-agents/self-hosted/configure#let-developers-log-in-from-a-terminal) uses. Only one issuer can set it. |
| `login_scopes` | `[openid]` | The scopes that the login requests. This field needs `login_client_id`. |

## Secret manager

To set up a store, see [Secret manager](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#secret-manager).

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `secret_store.type`<br />`CMA_SECRET_STORE__TYPE` | None | The secret manager that holds vault credentials. The values are `aws_secrets_manager`, `gcp_secret_manager`, `azure_key_vault`, and `hashicorp_vault`. Without it, vault credentials stay in the database. |
| `secret_store.prefix`<br />`CMA_SECRET_STORE__PREFIX` | None | Required with `secret_store.type`. The start of the name of every secret that the server creates. It must end with `/` for `aws_secrets_manager` and `hashicorp_vault`, with `-` or `_` for `gcp_secret_manager`, and with `-` for `azure_key_vault`. |
| `secret_store.region`<br />`CMA_SECRET_STORE__REGION` | None | `aws_secrets_manager` only, and required there. The AWS Region that holds the secrets. |
| `secret_store.project`<br />`CMA_SECRET_STORE__PROJECT` | None | `gcp_secret_manager` only, and required there. The ID of the Google Cloud project that holds the secrets. |
| `secret_store.vault_url`<br />`CMA_SECRET_STORE__VAULT_URL` | None | `azure_key_vault` only, and required there. The key vault’s URL, such as `https://my-vault.vault.azure.net`. |

### HashiCorp Vault

These settings apply only with `secret_store.type: hashicorp_vault`. Set exactly one login method: `token_file`, `kubernetes`, or `approle`.

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `secret_store.address`<br />`CMA_SECRET_STORE__ADDRESS` | None | Required. The Vault server’s `https://` URL. |
| `secret_store.namespace`<br />`CMA_SECRET_STORE__NAMESPACE` | None | The Vault Enterprise namespace that holds the mount and the login method. |
| `secret_store.mount`<br />`CMA_SECRET_STORE__MOUNT` | `secret` | The path of the KV version 2 secrets engine. |
| `secret_store.ca_cert_file`<br />`CMA_SECRET_STORE__CA_CERT_FILE` | None | The path of a PEM file with the certificate authority that signed Vault’s certificate. |
| `secret_store.token_file`<br />`CMA_SECRET_STORE__TOKEN_FILE` | None | The path of a file with a Vault token that another process, such as Vault Agent, keeps current. |
| `secret_store.kubernetes.role`<br />`CMA_SECRET_STORE__KUBERNETES__ROLE` | None | Required with `kubernetes`. The Vault role that the server logs in as. Bind it to the server’s service account. |
| `secret_store.kubernetes.mount_path`<br />`CMA_SECRET_STORE__KUBERNETES__MOUNT_PATH` | `kubernetes` | Where Vault mounts the Kubernetes login method. |
| `secret_store.kubernetes.service_account_token_file`<br />`CMA_SECRET_STORE__KUBERNETES__SERVICE_ACCOUNT_TOKEN_FILE` | `/var/run/secrets/kubernetes.io/serviceaccount/token` | The path of the service account token that the server presents at each login. |
| `secret_store.approle.role_id`<br />`CMA_SECRET_STORE__APPROLE__ROLE_ID` | None | Required with `approle`. The ID of the AppRole role that the server logs in as. |
| `secret_store.approle.secret_id_file`<br />`CMA_SECRET_STORE__APPROLE__SECRET_ID_FILE` | None | Required with `approle`. The path of a file with the role’s `secret_id`. |
| `secret_store.approle.mount_path`<br />`CMA_SECRET_STORE__APPROLE__MOUNT_PATH` | `approle` | Where Vault mounts the AppRole login method. |

## Agent identity

To set up agent tokens, see [Agent identity](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#agent-identity). Any setting in this table turns the feature on. The server then needs `agent_identity.issuer` and exactly one place for the signing key: `key_file`, `key_secret`, or `kms_key`.

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `agent_identity.issuer`<br />`CMA_AGENT_IDENTITY__ISSUER` | None | The `https://` URL that agent tokens carry as their `iss` claim. |
| `agent_identity.key_file`<br />`CMA_AGENT_IDENTITY__KEY_FILE` | None | The path of the PEM private key that signs the tokens. |
| `agent_identity.key_secret`<br />`CMA_AGENT_IDENTITY__KEY_SECRET` | None | The name of the secret that holds the PEM private key in your secret manager, without `secret_store.prefix`. |
| `agent_identity.kms_key.provider`<br />`CMA_AGENT_IDENTITY__KMS_KEY__PROVIDER` | None | The key management service that holds the signing key, `aws_kms` or `gcp_kms`. |
| `agent_identity.kms_key.key`<br />`CMA_AGENT_IDENTITY__KMS_KEY__KEY` | None | Required with `kms_key.provider`. The key’s ARN for `aws_kms`, or the resource name of one key version for `gcp_kms`. |
| `agent_identity.published_key_files`<br />`CMA_AGENT_IDENTITY__PUBLISHED_KEY_FILES` | None | The paths of extra PEM public keys for the key set. Listing a key doesn’t make the server sign with it. The list reaches your web host only after you give it to `export-issuer` and publish its files again. Use this setting when you [rotate the signing key](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#set-up-the-issuer). |
| `agent_identity.token_lifetime`<br />`CMA_AGENT_IDENTITY__TOKEN_LIFETIME` | `5m` | The time from a token’s `iat` claim to its `exp` claim. A token already sent stays valid until its `exp`. The minimum is `limits.mcp_call_timeout` plus `1m`, and the maximum is `15m`. |
| `agent_identity.jwks_uri`<br />`CMA_AGENT_IDENTITY__JWKS_URI` | `<issuer>/.well-known/jwks.json` | The URL that the issuer’s discovery document gives for the key set. Set it only if you host the key set somewhere other than under the issuer URL. Give it to `export-issuer` too. After each key change, update the key set at every URL that serves your keys. |
| `agent_identity.direct.audiences`<br />File only | None | The receivers that can get a token. Each entry has an `audience` URL and `urls`, the URL prefixes of that receiver’s MCP servers. |
| `agent_identity.actor.enabled`<br />`CMA_AGENT_IDENTITY__ACTOR__ENABLED` | `true` | Whether the server adds the `actor_sub` and `actor_iss` claims to the token of a tool call. `actor_sub` is the subject of the caller that created the session. `actor_iss` is the `issuer_url` of the `auth.issuers` entry that the caller signed in through. Neither claim means that the caller approved the call. |

## Egress gateway

To set up the gateway, see [Environment variable credentials](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#environment-variable-credentials). Set the other settings in this table only with `egress.gateway_enabled: true`. Without it, the server doesn’t start if any of them is set.

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `egress.gateway_enabled`<br />`CMA_EGRESS__GATEWAY_ENABLED` | `false` | Whether the server works with the egress gateway and accepts `environment_variable` vault credentials. |
| `egress.allowed_hostnames`<br />`CMA_EGRESS__ALLOWED_HOSTNAMES` | None | The exact public hostnames that sandboxes can reach through the gateway. An entry with no port, such as `api.example.com`, allows port 443 for `https` URLs and port 80 for `http` URLs. An entry with a port, such as `api.example.com:8443`, allows that port alone. |
| `egress.swap_header_names`<br />`CMA_EGRESS__SWAP_HEADER_NAMES` | `Authorization` | The request headers in which the gateway can put a credential’s value. A list of your own replaces the default, so include `Authorization` in it. |
| `egress.gateway_listen`<br />`CMA_EGRESS__GATEWAY_LISTEN` | `:8410` | The address of the server’s second listener, which serves only the gateway. The default listens on every interface. |
| `egress.gateway_key_file`<br />`CMA_EGRESS__GATEWAY_KEY_FILE` | None | Required. The path of a file with the key that the gateway presents to the server. |
| `egress.ca_cert_file`<br />`CMA_EGRESS__CA_CERT_FILE` | None | Required. The path of the PEM certificate of the gateway’s certificate authority. |
| `egress.gateway_proxy_address`<br />`CMA_EGRESS__GATEWAY_PROXY_ADDRESS` | None | Required. The `host:port` at which sandboxes reach the gateway’s proxy port. |

## MCP servers

To allow an MCP server, see [MCP servers for self-hosted Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/self-hosted/mcp-servers).

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `mcp.allowed_hostnames`<br />`CMA_MCP__ALLOWED_HOSTNAMES` | None | The exact hostnames of the MCP servers that the server can connect to. Without it, the server connects to none. List a host either alone, which allows every port, or as one `host:port` entry for each port. The server doesn’t start if you list a host both ways. |
| `mcp.private_hostnames`<br />File only | None | The hostnames from `mcp.allowed_hostnames` that can resolve to a private address. |
| `mcp.max_result_bytes`<br />`CMA_MCP__MAX_RESULT_BYTES` | `8388608` (8 MiB) | The most bytes of one MCP tool result that a session keeps. The server drops the rest. The minimum is `1024`. Even with a higher value, the server refuses a response over 8 MiB. |

## Workload authorization grant settings

To set up grants, see [Workload authorization grants](https://platform.claude.com/docs/en/managed-agents/self-hosted/workload-authorization-grants). They also need the [agent identity settings](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#agent-identity) and entries in [`mcp.allowed_hostnames`](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#mcp-servers).

The file-only setting `agent_identity.wag.authorization_servers` lists the OAuth authorization servers to ask for an agent’s access token. Without it, your server accepts no new vault credential of type `wag`, and calls under a stored one fail. Each entry takes these fields:

| Field | Default | Description |
| ----- | ----- | ----- |
| `issuer` | None | Required. The exact issuer URL in the authorization server’s metadata. |
| `urls` | None | Required. The URL prefixes of the MCP servers that it protects. A prefix matches whole path segments on the same scheme, host, and port. A prefix with no path covers every path. |
| `client_id` | None | The OAuth client ID, if the authorization server needs a registered client. The agent identity signing key authenticates the client, so there’s no client secret. |
| `allowed_step_up_scopes` | None | A list of the values beyond the credential’s scope that an MCP server can request with an `insufficient_scope` error. If the authorization server allows it, any MCP server under the entry can then add them to any agent’s token with no person’s approval. |

## Git repositories

To allow a Git host, see [Git repositories for self-hosted Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/self-hosted/git-repositories).

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `git.allowed_hostnames`<br />`CMA_GIT__ALLOWED_HOSTNAMES` | None | The Git hosts that a session’s repositories can be on. Hostnames match exactly, with no wildcards, and an entry doesn’t cover its subdomains. An entry allows port 443, or the one port that it names, as in `git.example.com:8443`. Without this setting, the server accepts no repositories. |
| `git.private_hostnames`<br />File only | None | The hostnames from `git.allowed_hostnames` that resolve to a private address, written without a port. For any other hostname, the server connects only to its public addresses. |
| `git.allowed_push_refs`<br />`CMA_GIT__ALLOWED_PUSH_REFS` | None | The branches that agents can push to, each under `refs/heads/`. An entry that ends in `/` allows every branch under it. Any other entry allows that one branch. Without this setting, agents can’t push. |
| `git.commit_author_name`<br />`CMA_GIT__COMMIT_AUTHOR_NAME` | `Claude` | The author name on the agent’s commits. Set it together with `git.commit_author_email`. |
| `git.commit_author_email`<br />`CMA_GIT__COMMIT_AUTHOR_EMAIL` | `noreply@anthropic.com` | The author email address on the agent’s commits. Set it together with `git.commit_author_name`. |
| `git.max_concurrent_transfers`<br />`CMA_GIT__MAX_CONCURRENT_TRANSFERS` | `32` | The most Git requests that one server carries at once. The minimum is `1`. |
| `git.max_session_transfer_bytes`<br />`CMA_GIT__MAX_SESSION_TRANSFER_BYTES` | `8589934592` (8 GiB) | The most Git traffic, in bytes, that one server carries for one session, uploads and downloads together. The count restarts at zero each time a sandbox picks up the session. At the limit, the server refuses the session’s next Git requests with a `403`. `0` means no limit. Otherwise, the minimum is `1048576`. |
| `git.max_push_bytes`<br />`CMA_GIT__MAX_PUSH_BYTES` | `2147483648` (2 GiB) | The most bytes that one push can send. The minimum is `1048576`. |

These limits apply to Git repositories:

* **Protocols:** The server doesn’t support SSH or Git LFS, and it refuses redirects, such as the one for a renamed repository.
* **Tokens:** The Git host must accept the token as the password of HTTP Basic authentication, under the username `x-access-token`.
* **URLs:** A repository URL has one owner and one repository name, so you can’t use a repository in a GitLab subgroup.
* **Hosts:** For a URL on a host that `git.allowed_hostnames` doesn’t list, the server returns a `400`. The error message says that the URL must be on `github.com`, even if you list other hosts.
* **Pushes:** The server always refuses a push that deletes a branch, or that changes anything other than a branch, such as a tag.

### Skills in repositories

An agent can follow skills in the `.claude/skills` directory of its session’s repositories, so anyone who can commit there can instruct the agent.

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `git.repository_skills`<br />`CMA_GIT__REPOSITORY_SKILLS` | `true` | Whether the server tells a session’s agent to look for skills in that directory. With `false`, an agent that lists the repository’s files can still find a skill and follow it. |

## Web tools and skills

To turn on the web tools, see [Web tools for self-hosted Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/self-hosted/web-tools).

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `web_tools.enabled`<br />`CMA_WEB_TOOLS__ENABLED` | `false` | Whether agents can use the `web_search` and `web_fetch` tools. If you set another `web_tools` setting, the default is `true`. |
| `web_tools.allowed_domains`<br />`CMA_WEB_TOOLS__ALLOWED_DOMAINS` | None | The only domains that agents can read through the web tools. An entry covers its subdomains. |
| `web_tools.blocked_domains`<br />`CMA_WEB_TOOLS__BLOCKED_DOMAINS` | None | Domains that no agent can read through the web tools. Set this or `web_tools.allowed_domains`, not both. |
| `web_tools.max_content_tokens`<br />`CMA_WEB_TOOLS__MAX_CONTENT_TOKENS` | None | The most tokens of one fetched page that `web_fetch` returns to the model. |
| `skills.max_name_chars`<br />`CMA_SKILLS__MAX_NAME_CHARS` | `64` | The longest `name` that a `SKILL.md` file can have. The maximum is `255`. |
| `skills.max_description_chars`<br />`CMA_SKILLS__MAX_DESCRIPTION_CHARS` | `1024` | The longest `description` that a `SKILL.md` file can have. |

## Dynamic workflows

To limit, end, or turn off workflow runs, see [Dynamic workflows for self-hosted Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/self-hosted/dynamic-workflows).

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `workflows.enabled`<br />`CMA_WORKFLOWS__ENABLED` | `true` | Whether agents can start workflow runs. Before you set `false`, read [Turn off dynamic workflows](https://platform.claude.com/docs/en/managed-agents/self-hosted/dynamic-workflows#turn-off), because agents that have workflows then can’t start sessions. |
| `workflows.max_agents_per_run`<br />`CMA_WORKFLOWS__MAX_AGENTS_PER_RUN` | `1000` | The most agents that one run can start in total. A run that requests more ends in an error. The minimum is `1`. The maximum is `10000` with `store.backend: postgres` and `2000` with `memory`. |
| `workflows.max_live_threads_per_run`<br />`CMA_WORKFLOWS__MAX_LIVE_THREADS_PER_RUN` | `64` | The most agents that one run can have at once. The others wait. The minimum is `1`. The maximum is `2000` with `store.backend: postgres` and `128` with `memory`. |
| `workflows.max_live_threads`<br />`CMA_WORKFLOWS__MAX_LIVE_THREADS` | `128` | The most agents that all of one session’s runs can have at once. They don’t count toward `limits.max_live_subagent_threads`. The range is the same as for `workflows.max_live_threads_per_run`. |
| `workflows.max_open_runs`<br />`CMA_WORKFLOWS__MAX_OPEN_RUNS` | `10` | The most runs that one session can have open. At the limit, the server refuses to start another. The minimum is `1`, and the maximum is `10`. |

## File store

To set up a file store, see [Files API for self-hosted Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/self-hosted/files).

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `files.store.backend`<br />`CMA_FILES__STORE__BACKEND` | None | Where the server keeps the contents of files. Without it, the Files API is off. The values are `azure`, `gcs`, `s3`, and `directory`. The first three need `store.backend: postgres`, and `directory` is for servers on one host. |
| `files.store.azure.account`<br />`CMA_FILES__STORE__AZURE__ACCOUNT` | None | `azure` only. The storage account. |
| `files.store.azure.container`<br />`CMA_FILES__STORE__AZURE__CONTAINER` | None | `azure` only. The container in that storage account. |
| `files.store.gcs.bucket`<br />`CMA_FILES__STORE__GCS__BUCKET` | None | `gcs` only. The name of the bucket. |
| `files.store.s3.bucket`<br />`CMA_FILES__STORE__S3__BUCKET` | None | `s3` only. The name of the bucket. |
| `files.store.s3.region`<br />`CMA_FILES__STORE__S3__REGION` | The value of `AWS_REGION` | `s3` only. The bucket’s AWS Region. Required unless `AWS_REGION` is set. |
| `files.store.directory.path`<br />`CMA_FILES__STORE__DIRECTORY__PATH` | None | `directory` only. The path of an existing directory. |

## Limits, timeouts, and scheduling

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `limits.max_active_sessions`<br />`CMA_LIMITS__MAX_ACTIVE_SESSIONS` | `64` | `store.backend: memory` only. The most sessions that run a turn at once. `0` means no limit. |
| `limits.max_live_subagent_threads`<br />`CMA_LIMITS__MAX_LIVE_SUBAGENT_THREADS` | `25` | The most subagent threads that one session can hold at once. A thread counts until it’s archived or terminated, so an idle thread counts. At the limit, the agent can’t start another subagent. The minimum is `1`, and the maximum is `4000`. |
| `limits.max_streams_per_session`<br />`CMA_LIMITS__MAX_STREAMS_PER_SESSION` | `64` | The most event streams that clients can have open on each server for one session and its threads. At the limit, opening another returns a `429` error. `0` means no limit. |
| `scheduler.max_concurrent_turns`<br />`CMA_SCHEDULER__MAX_CONCURRENT_TURNS` | `128` | `store.backend: postgres` only. The most turns that one server runs at once. The minimum is `1`. The server keeps extra slots for subagent turns alone. Their number is a quarter of this value, and at least `4`. With the default, one server can run 128 turns plus 32 subagent turns. Workflow agents have a separate limit of the same size as this setting. |
| `scheduler.claim_poll_interval`<br />`CMA_SCHEDULER__CLAIM_POLL_INTERVAL` | `1s` | `store.backend: postgres` only. How often a server with a free turn slot looks in the database for waiting work. The minimum is `50ms`. |
| `scheduler.sandbox_claim`<br />`CMA_SCHEDULER__SANDBOX_CLAIM` | `immediate` | When a worker can start a session’s sandbox. `immediate` means as soon as the session is created, so the first tool call waits least. `tool_call` means at the session’s first tool call that needs the sandbox, so a session that makes none uses no sandbox. |
| `limits.event_stream_idle_timeout`<br />`CMA_LIMITS__EVENT_STREAM_IDLE_TIMEOUT` | `10m` | How long a client’s event stream can go without an event before the server closes it. The value must be greater than zero. |
| `limits.model_call_timeout`<br />`CMA_LIMITS__MODEL_CALL_TIMEOUT` | `20m` | How long one model call can run, retries included, before the server cancels it. |
| `limits.stream_idle_timeout`<br />`CMA_LIMITS__STREAM_IDLE_TIMEOUT` | `5m` | How long a model call’s response can deliver nothing before the server gives up that attempt. |
| `limits.mcp_call_timeout`<br />`CMA_LIMITS__MCP_CALL_TIMEOUT` | `4m` | How long one MCP tool call can run before the server gives it up. |

### Session size

Two limits can permanently end a very long or large session. If you change either one from its default, use at least 1 MiB.

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `limits.max_event_read_bytes`<br />`CMA_LIMITS__MAX_EVENT_READ_BYTES` | `0` (based on memory) | The most bytes of one thread’s events that the server reads into memory. If a turn reads a larger thread, the session ends. |
| `limits.max_model_request_bytes`<br />`CMA_LIMITS__MAX_MODEL_REQUEST_BYTES` | `67108864` (64 MiB) | The most bytes of messages that one model call can hold. If dropping images and PDFs and then summarizing doesn’t make the messages fit, the session ends. Raise this limit only for a model gateway that accepts larger calls. |

By default, `limits.max_event_read_bytes` depends on the container’s memory limit. The startup log’s `event read limit` line shows the value in effect.

Raising only the setting can make a server run out of memory. For longer sessions, raise the memory limit instead. A 6 GiB memory limit gives a read limit of 1 GiB, and 10 GiB gives 2 GiB.

<Tabs>
  <Tab title="Docker Compose">
    By default, the `cma-server` container has no memory limit, which gives a read limit of 512 MiB. To raise the read limit:

    1. In `docker-compose.yml`, give the `cma-server` service a memory limit of 6 GiB or more.

    2. Wait for sessions to go idle and for their [sandboxes to stop](https://platform.claude.com/docs/en/managed-agents/self-hosted/sandbox-files#how-long-files-last), so that you don’t interrupt sessions or lose unsaved memories.

    3. In a terminal with no `ANTHROPIC_`, `CMA_`, `SSL_CERT_`, or proxy variables set, run the following command. Use the same `COMPOSE_FILE` value or `-f` options that started the stack:

       ```bash
       docker compose up -d --force-recreate cma-server
       ```

    4. Check that `docker compose ps cma-server` shows `healthy`.
  </Tab>

  <Tab title="Kubernetes">
    Raise the chart’s `server.resources.limits.memory` from its default of 6 GiB. If you set `server.goMemLimit`, raise that too. Then, [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file).
  </Tab>
</Tabs>

## Models and compaction

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `models.settings`<br />File only | None | Changes to the server’s built-in model catalog, keyed by model ID. See [Model entries](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#model-entries). |
| `compaction.triggers`<br />File only | About 90% of each model’s context window | The context size, in tokens, at which a turn on a model compacts its history, keyed by model ID. The minimum is `50000`. Each model must support compaction. |

### Model entries

Each entry of `models.settings` changes a model in the catalog or adds one. For a model in the catalog, a field that you leave out keeps its built-in value.

| Field | Description |
| ----- | ----- |
| `fast_supported` | Whether the model accepts `speed: "fast"`. Required for a model that you add, unless its ID is a known model’s ID followed by a hyphen and more text. |
| `inference_geo_supported` | Whether the model accepts `inference_geo`. |
| `forced_tool_choice_supported` | Whether the model accepts a request that forces it to call one tool. The server sends such a request only to run a `web_search` or `web_fetch` call. With `false`, it never forces a tool on this model. |
| `system_message_supported` | Whether sessions on the model accept `system.message` events. Set `true` only after you confirm that your inference provider accepts a message with the `system` role on this model. If the provider refuses it, every later turn of a session that received the event fails, even after you set `false`. |
| `effort_supported` | Whether the model accepts an effort level. |
| `effort_levels` | The effort levels that the model accepts, from `low`, `medium`, `high`, `xhigh`, and `max`. Required with `effort_supported: true` on a model with no built-in levels. |
| `effort_default` | The effort level of a session whose agent names none. It must be one of `effort_levels`. Required with `effort_supported: true` on a model with no built-in default. |
| `thinking` | The thinking mode that the server requests, `enabled` or `adaptive`. |
| `thinking_budget` | The thinking budget, in tokens, that the server sends with `thinking: enabled`. |
| `max_tokens` | The `max_tokens` value of each model call, which can’t exceed the model’s output limit. For a model that you add, the default is `64000`, unless its ID is a known model’s ID followed by a hyphen and more text. |

### Prices

The server uses these prices to compute a session’s cost for [session budgets](https://platform.claude.com/docs/en/managed-agents/budgets). In the settings file, put each price in quotes.

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `pricing.models`<br />File only | Anthropic’s list prices as of your server’s release | A map of model ID to its `input` and `output` prices, in US dollars per million tokens. Models that you omit keep their defaults. |
| `pricing.session_runtime_per_hour`<br />`CMA_PRICING__SESSION_RUNTIME_PER_HOUR` | `"0"` | The price in US dollars per hour that a session runs. |

You can’t give a session a budget if any of its models has no price. If an ID that you added or mapped doesn’t start with a known model’s ID, give it a price:

```yaml
pricing:
  models:
    acme-sonnet:
      input: "3"
      output: "15"
```

## Console on your server

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `console.serve`<br />`CMA_CONSOLE__SERVE` | `true` | Whether to serve the [console on your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/console). |
