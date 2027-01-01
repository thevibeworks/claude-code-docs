---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Export telemetry to your collector

> Send session activity from Claude Desktop on 3P to your own OpenTelemetry collector, and choose which content, identity, and traces the export carries

Claude Desktop on third-party (3P) can export session activity to your own OpenTelemetry collector, independently of [what's sent to Anthropic](https://claude.com/docs/third-party/claude-desktop/telemetry.md). This is the recommended way to retain an audit trail in environments that disable Anthropic-bound telemetry. The export isn't a complete record of a session. See [Content capture](#content-capture).

## Set up the export

Set the keys in these steps where your devices [get their configuration](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device). Before you start, check [what the export carries](#what-the-export-carries), which includes each user's identity.

**1. Prepare a collector**

Run a receiver that implements the OpenTelemetry protocol (OTLP) over HTTP in both its protobuf and JSON encodings, as an OpenTelemetry Collector does by default.

* **A logging or SIEM platform that accepts only its own HTTP ingestion format**: run an OpenTelemetry Collector that receives OTLP and forwards to that platform, and set `otlpEndpoint` to the collector's address
* **An `https://` endpoint**: each device opens its own connection to the collector, so the collector must present a TLS certificate the operating system trusts. See [TLS-intercepting proxies](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#tls-intercepting-proxies) if a TLS-intercepting proxy sits in between.

**2. Allow the collector's host**

Allow the collector's host on your [perimeter firewall](https://claude.com/docs/third-party/claude-desktop/firewall.md). The export isn't checked against the agent egress allowlist, so `otlpEndpoint` doesn't need an entry in `allowedEgressHosts`.

**3. Set the endpoint**

Set [`otlpEndpoint`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint) to the base address of your collector's OTLP/HTTP receiver:

```json theme={null}
{
  "otlpEndpoint": "https://otel-collector.example.com:4318"
}
```

The app appends the OpenTelemetry request paths itself (`/v1/logs`, `/v1/metrics`, and `/v1/traces` when [traces](#traces-beta) are enabled), so enter the address without those suffixes. A path prefix in front of them, such as `https://observability.example.com/otlp`, is kept. Before you change `otlpProtocol` from its default, read [Exporter protocol](#exporter-protocol).

> [!NOTE]
>
> With `otlpEndpoint` set, all signals go to this one address. Sessions in the Claude and Code tabs ignore Claude Code's per-signal endpoint variables (`OTEL_EXPORTER_OTLP_LOGS_ENDPOINT`, `OTEL_EXPORTER_OTLP_METRICS_ENDPOINT`, and `OTEL_EXPORTER_OTLP_TRACES_ENDPOINT`) in Claude Code's own settings on the device, including managed settings. To send signals to different places, route them in your collector.

**4. Add a credential or headers, if your collector needs them**

To send a credential to your collector, use one of these keys:

* **[`otlpHeadersHelper`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpheadershelper)**: set it to the full path of a script on the device that prints the headers as a JSON object, for example `{"Authorization":"Bearer <token>"}`
* **[`otlpAuthMode`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpauthmode)**: set it to `inference-credential` to send the user's own inference bearer token, which suits only a collector you operate

For routing headers, set [`otlpHeaders`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpheaders) to a JSON object that maps each header name to its value, for example `{"X-Scope-OrgID":"tenant-a","X-Tenant":"agency"}`. Write the object as a JSON string, as described under [Value types](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types).

> [!WARNING]
>
> If you set a credential in `otlpHeaders` from an MDM profile, the local configuration file, or your own [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), the app sends it to the collector. The app treats the value of `otlpHeaders` as routing settings, not a credential, and doesn't encrypt that value on the device. The [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#keep-secrets-out-of-the-console) refuses to save a credential that it recognizes in `otlpHeaders`, such as an `Authorization` header.

**5. Restart the app and check the collector**

The app reads `otlpEndpoint` and `otlpHeaders` at launch, so users must restart the app after a change. Then send a message in the app, and check the collector's own request logs to confirm data is arriving. If the collector refuses requests or can't be reached, the app keeps working and drops the affected telemetry batches. The app shows no error, except to a user who sends a [rating of a reply](#what-the-export-carries), because the rating fails.

## What the export carries

For third-party deployments, the export includes session metadata (event names, durations, token counts, result counts, errors) by default, but not message content. It also identifies the signed-in user, as [User attribution](#user-attribution) describes. In Claude Desktop 20.12914.0 or later, it also carries a project ID, as [Cost by project](#cost-by-project) describes. See [Monitoring](https://claude.com/docs/cowork/monitoring.md) for the event schema and the [`otlp*` keys](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint) in the configuration reference. The export carries nothing about [incognito chats](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#let-users-start-incognito-chats).

> [!NOTE]
>
> Two kinds of records can carry text from the user even when [content capture](#content-capture) (`otlpContentCapture`) is off:
>
> * **Skill scans**: if you turn on [skill scanning](https://claude.com/docs/third-party/claude-desktop/extensions.md#skill-scanning), the export also carries `custom3p_skill_scan_completed` records of scan results. In Claude Desktop 20.10192.0 or later, it also carries `custom3p_plugin_scan_completed` records for uploaded plugins. A record's summary can quote the skill or plugin.
> * **Ratings of Claude's replies**: in Claude Desktop 20.3155.0 or later, users can rate a reply in the Claude tab with **Good response** or **Bad response**. For each rating, the export carries a `custom3p_reply_rated` record with the rating, the reason that the user picked, and the comment that the user typed, but not the conversation. Claude Desktop sends ratings to your collector, not to Anthropic. To remove the rating buttons, in Claude Desktop 20.10192.0 or later, set [`rateChatsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#ratechatsenabled) to `false`. Update your devices first, because an [earlier version doesn't recognize the key](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize). In any version, setting [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) to `off` also removes the buttons, and stops all of the [desktop application's own events](#streams-in-the-export).

### Streams in the export

The export carries logs and metrics, under these `service.name` values:

* **`cowork`**: chats and [tasks](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#what-users-see-with-unified-claude)
* **`claude-code-desktop`**: Code sessions, unless [`otlpResourceAttributes`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpresourceattributes) sets another `service.name`
* **`claude-desktop`**: the desktop application's own events
* **`claude-code`**, or the `service.name` that you set: signed-in terminals, if you [manage Claude Code in the terminal from the Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md)

Events on the `claude-desktop` stream include:

* **`desktop_ssh_sandbox_check_failed`**: see [Sandbox events in your collector](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#sandbox-events-in-your-collector)
* **`desktop_ssh_policy_check_failed`**: see [Policy events in your collector](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#policy-events-in-your-collector)
* **`desktop_local_policy_check_failed`**: see [Policy status on the device](https://claude.com/docs/third-party/claude-desktop/code-policy-status.md)
* **`builtin_m365_call`**: see [Audit local connector tool calls](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#audit-local-connector-tool-calls)
* **`custom3p_token_limit_reached`**: in Claude Desktop 20.12914.0 or later, a user reached the [token limit](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemaxtokensperwindow) that you set. The event carries the tokens counted, the limit, and the minutes until the limit resets. A device can send the event again in the same window, for example after the app restarts, so count each user once in an alert.
* **`lam_vm_edr_extension_install_completed`** and **`lam_vm_edr_extension_install_failed`**: see [EDR install events](https://claude.com/docs/third-party/claude-desktop/telemetry-edr-events.md)

[`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) sets this stream's log level. To add attributes, use [`otlpResourceAttributes`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpresourceattributes), or [define tags](https://claude.com/docs/third-party/claude-desktop/usage-tags.md) that users fill in.

In Claude Desktop 20.10192.0 or later, a value in `otlpResourceAttributes` can also be a number, `true`, or `false` without quotes, such as `{"cost.center": 4711}`. Before Claude Desktop 20.10192.0, one such value makes the app ignore all of the attributes. Keep the quotes around an ID whose digits must arrive unchanged, such as an ID with leading zeros or more than 15 digits.

### Cost by project

In Claude Desktop 20.12914.0 or later, the telemetry of a chat or task in a project, and of a Code session in a project's folder on the user's computer, carries the project's ID as `claude.project.id`. To see what each project costs, sum the `claude_code.cost.usage` metric by that attribute.

The ID says nothing about the project. The project's name comes as `claude.project.name` only in these cases:

* **Projects that you publish with [`managedProjects`](https://claude.com/docs/third-party/claude-desktop/configuration#managedprojects)**: in chats and tasks, always, with the name that you gave the project. Code sessions carry only the ID.
* **Projects that users create**: only if `otlpContentCapture` includes `userPrompts`

To see costs by a label that you define, such as a client, use [tags](https://claude.com/docs/third-party/claude-desktop/usage-tags.md).

### User attribution

Every record sent to your collector carries the user's identity as two resource attributes, on the streams from the Claude tab, Code sessions, and the app. For signed-in terminals, see [Where data goes](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#where-data-goes).

`process.owner` is the operating-system login name. `enduser.id` is the signed-in user's identity, the same identity the app shows in the account menu, and its value depends on the sign-in:

| Sign-in | Value of `enduser.id` |
| - | - |
| A sign-in that carries identity claims, for example Workforce Identity Federation or Google sign-in on Google Cloud's Agent Platform | The identity from the provider's claims, normally the user's email address |
| A credential method with no identity claims, on a device managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) | The email address of the user's Claude account |
| A credential method with no identity claims, on other devices | The operating-system login name |

Credential methods that carry no identity claims include a static key, a credential helper, an application default credentials file, [in-app AWS sign-in](https://claude.com/docs/third-party/claude-desktop/bedrock.md#in-app-aws-sign-in), and a [named AWS profile](https://claude.com/docs/third-party/claude-desktop/bedrock.md#named-profile).

These keys change the two attributes:

* **[`endUserAttribution`](https://claude.com/docs/third-party/claude-desktop/configuration#enduserattribution)**: set it to `false` to remove the `enduser.id` identity from both the app and the export. `process.owner` is not controlled by that key and is always present.
* **[`otlpResourceAttributes`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpresourceattributes)**: a static value overrides either attribute. A static `enduser.id` takes precedence over the signed-in identity and is still sent when `endUserAttribution` is `false`. A static `process.owner` replaces the login name.

These attributes are attached only to the OpenTelemetry export. The Anthropic-bound telemetry does not carry them.

## Content capture

Content is exported only to your configured `otlpEndpoint`. Anthropic does not receive it. To include content in the export, set [`otlpContentCapture`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpcontentcapture) to an array of categories:

| Category | Captures |
| - | - |
| `userPrompts` | User message text, conversation titles, [names of users' projects](#cost-by-project), and, by default, model responses |
| `assistantResponses` | Model response text, up to the [content length limit](#content-length-limit) |
| `toolDetails` | Tool input arguments (for example, the web-search query string) |
| `toolContent` | Tool output content, up to the [content length limit](#content-length-limit). Requires [traces](#traces-beta). |
| `rawApiBodies` | Inference request and response bodies, up to the [content length limit](#content-length-limit) |

Check what these categories include before you list them:

* **Model responses with `userPrompts`**: listing `userPrompts` also captures model responses by default, even if `assistantResponses` isn't listed. Model responses include the messages that Claude sends in the middle of a task. See [Redact model responses](#redact-model-responses).
* **Missing prompts**: your collector doesn't get a [`user_prompt`](https://claude.com/docs/cowork/monitoring#user-prompt-event) event for some messages that people send. On Claude Desktop 5.11492.5 and later, your collector gets the event for more of these messages. Don't rely on content capture alone to keep what people type.
* **Conversation titles**: titles arrive on the desktop application's own stream (`claude-desktop`) as a `desktop_session_title_set` event that carries the title of each task and Code session and the Claude Code `session.id` to join on. The event is exported only when [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) is `info` or `debug`, and the title text is included only when `otlpContentCapture` includes `userPrompts`.
* **Extended thinking**: with `rawApiBodies`, Claude Code always redacts Claude's extended-thinking content. See [API request body event](https://code.claude.com/docs/en/monitoring-usage#api-request-body-event) in the Claude Code documentation.

### Redact model responses

To capture user prompts and redact model response text, set `OTEL_LOG_ASSISTANT_RESPONSES` to `0` in the `env` block of [Claude Code's own managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings), and leave `rawApiBodies` out of `otlpContentCapture`. Your collector still receives [`assistant_response`](https://claude.com/docs/cowork/monitoring#model-response-event) events, with `<REDACTED>` in place of the text. Requires Claude Desktop 2.37337.1 or later.

Check these points before you deploy the setting:

* **Where to set it**: in the highest-priority Claude Code managed settings on the device, not in a per-user Windows registry policy. See **More detail** under [`otlpContentCapture`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpcontentcapture).
* **Your Claude Desktop policy**: new managed settings can replace Claude Desktop's policy, including the sandbox, so follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md)
* **Background agents in Code sessions**: when an agent that Claude runs in the background finishes, Claude Code passes the agent's final response back to the conversation as a prompt. With the variable set to `0`, the `user_prompt` event for that prompt holds `<REDACTED>` in place of the text. The prompt's trace span does the same when [traces](#traces-beta) are on. Before Claude Desktop 5.11492.5, your collector can receive the text in the event and on the span. Sessions in the Claude tab don't run agents in the background.
* **Agents in Auto mode**: in [**Auto mode**](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled), an agent passes its final response back as a tool input, whether it runs in the foreground or the background. With `toolDetails` listed, the [`tool_result`](https://claude.com/docs/cowork/monitoring#tool-result-event) event for that call holds the response, whole or in part, even with the variable set to `0`. New Code sessions start in **Auto mode** by default.
* **Other text that Claude writes**: the variable doesn't redact other text from Claude. For example, with `toolDetails` listed, a `tool_result` event holds the input that Claude wrote for the tool, whole or in part. Some of Claude's text also arrives as a prompt in a `user_prompt` event, such as a message that Claude sends from one Code session to another.

### Content length limit

In the Claude and Code tabs, the OpenTelemetry export by default cuts [captured](#content-capture) model responses, tool content, and request and response bodies at 61,440 characters each. User prompts are not cut. When a request or response body is cut, the [body event](https://code.claude.com/docs/en/monitoring-usage#api-request-body-event) carries `body_truncated` set to `"true"`, and `body_length` holds the full length in characters.

To change the limit, set [`otlpAttrMaxChars`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpattrmaxchars) to a number of characters from 256 to 15,000,000. The key doesn't change the smaller limits of `tool_input`, an attribute of the `toolDetails` category. To capture whole bodies, find the largest `body_length` on the events where `body_truncated` is `"true"`, and set `otlpAttrMaxChars` slightly above it.

Before you raise the limit, make sure that both of these are true:

* **Collector**: your collector's request size limit is a few times the size of your longest body, since one export request can carry several bodies. The key counts characters and the collector counts bytes, and one character can use more than one byte.
* **Backend**: your backend accepts attribute values of the new length.

## Traces (beta)

The export doesn't include traces unless you set `otlpTracesEnabled` to `true`. Chats, [tasks](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#what-users-see-with-unified-claude), and Code sessions then record a trace for each user interaction, with spans for model requests and tool executions, and every event emitted during a span carries that span's `trace_id` and `span_id`.

Traces use the same `otlpEndpoint` and `otlpProtocol` as the rest of the export, including the gRPC fallbacks described in [Exporter protocol](#exporter-protocol). Span and span-event content is controlled by the same `otlpContentCapture` categories as events: with no categories enabled, traces carry metadata only (timing, tool names, durations, token counts).

Trace export has these limits:

* The metrics in this export don't carry trace context, so trace-based correlation covers traces and events. Correlate metrics with a session via the `session.id` attribute.
* Trace export uses Claude Code's session-tracing beta, and the span structure may change while the feature is in beta.

With `otlpEndpoint` set, `otlpTracesEnabled` alone decides whether chats, tasks, and Code sessions export traces. Leaving it unset or `false` keeps traces off even when Claude Code's own settings on the device, including managed settings, turn tracing on (Claude Desktop 1.52386.0 or later).

## Exporter protocol

The [`otlpProtocol`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpprotocol) key selects the transport for the telemetry export to your collector: `http/protobuf` (the default), `http/json`, or `grpc`. To receive the streams from the Claude tab, Code sessions, and the app with one collector, set `otlpProtocol` to `http/protobuf` and set `otlpEndpoint` to the address of the collector's OTLP/HTTP receiver (conventionally port 4318).

The protocol applies per session type:

* **[Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions**: export over the protocol as configured, including `grpc`
* **Sessions in the Claude tab**: export over the protocol as configured, except that when `otlpProtocol` is `grpc` they export over `http/protobuf` instead in these cases:
  * On Windows
  * On other platforms, whenever the Claude Code engine is given an HTTP proxy (from the operating system's proxy settings, a [pinned proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#pin-a-proxy-from-managed-configuration), or `HTTPS_PROXY`/`HTTP_PROXY` in a Claude Code settings file)
* **The desktop application's own event stream (`claude-desktop`)**: always exports over `http/json`, whatever `otlpProtocol` is set to

These substitutions change the protocol only, not the endpoint. If `otlpProtocol` is `grpc` and `otlpEndpoint` is your collector's OTLP/gRPC receiver (conventionally port 4317), a stream that exports over HTTP never reaches the collector.

## Store the OpenTelemetry logs in files

To analyze usage later, have your OpenTelemetry Collector write the export's logs to files.

Claude Desktop's records [identify the user](#user-attribution). With [content capture](#content-capture) on, the records also hold content such as what people type and what Claude answers. The other exporters in your logs pipeline also receive that content.

In your collector's configuration, add one of these exporters to the logs pipeline. The files then hold every log that the pipeline receives, including logs from other applications. The [file exporter](https://github.com/open-telemetry/opentelemetry-collector-contrib/tree/main/exporter/fileexporter) and the S3 exporter are part of the OpenTelemetry Collector's contrib distribution.

> [tab] Folder
>
> Before you restart the collector, create the folder `/var/log/claude-otlp`. Let the collector's account write to the folder, and let only that account and the people who analyze the files open the folder. If the collector runs in a container, put the folder on a volume that outlives the container.
>
> ```yaml theme={null}
> exporters:
>   file/claude:
>     path: /var/log/claude-otlp/logs.jsonl
>     # Without rotation, the collector empties the file each time it starts.
>     rotation:
>       max_megabytes: 100  # start a new file at this size
>       max_backups: 0      # no limit on the number of earlier files
>       max_days: <days>    # delete earlier files after this many days
> service:
>   pipelines:
>     logs:
>       receivers: [otlp]
>       exporters: [file/claude]  # plus your existing exporters
> ```
>
> Restart the collector. After someone runs a task or a Code session, `logs.jsonl` gains lines of OTLP JSON.

> [tab] S3 bucket
>
> Give the collector credentials that can write to the bucket, as the [S3 exporter](https://github.com/open-telemetry/opentelemetry-collector-contrib/tree/main/exporter/awss3exporter) documentation describes. Let only the people who analyze the files read the bucket.
>
> ```yaml theme={null}
> exporters:
>   awss3/claude:
>     s3uploader:
>       region: <region>
>       s3_bucket: <bucket-name>
>       s3_prefix: desktop
>       unique_key_func_name: uuidv7  # no two files get the same name
>     marshaler: otlp_json
> service:
>   pipelines:
>     logs:
>       receivers: [otlp]
>       exporters: [awss3/claude]  # plus your existing exporters
> ```
>
> Restart the collector. After someone runs a task or a Code session, OTLP JSON files appear in the bucket under `desktop/year=<YYYY>/month=<MM>/day=<DD>/hour=<HH>/minute=<mm>/`.

### Check content capture on a device

To check whether a device sends what people type and the inputs of Claude's tools, search the [stored files](#store-the-opentelemetry-logs-in-files) for a test prompt.

**1. Send a test prompt**

On the device, send the prompt `Run this command: echo laptop1-capture-check` in a new task or a new [Code](https://claude.com/docs/third-party/claude-desktop/code.md) session, and approve the command if Claude asks. For each check, replace `laptop1` in the prompt and in the search with a new name of letters, digits, and hyphens, so that the search finds only this check's lines.

**2. Search the files**

About ten seconds after Claude replies, run this search in a terminal on the collector's host:

```bash wrap theme={null}
grep -rohE '(prompt|tool_input)"[^}]*laptop1-capture-check' \
  /var/log/claude-otlp | sort -u
```

For an S3 bucket, create an empty folder and download into it the files written since you sent the prompt. Search that folder instead, and then delete it.

A line that starts with `prompt` shows that `userPrompts` is on. A line that starts with `tool_input` shows that `toolDetails` is on.

* **The line for a category that you set is missing**: check [`otlpContentCapture`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpcontentcapture), restart Claude Desktop, and run the check again.
* **The files gained no records**: check [`otlpEndpoint`](#set-up-the-export) and the collector's own log.
