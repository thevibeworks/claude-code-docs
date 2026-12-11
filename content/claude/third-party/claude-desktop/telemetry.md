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

# Telemetry and egress

> What Claude Desktop on 3P sends to Anthropic, how to disable it, and the network paths your firewall needs to allow

When Claude Desktop on third-party (3P) is configured with Google Cloud's Agent Platform, Amazon Bedrock, or Microsoft Foundry, the app sends conversation content only to your configured inference endpoint. The app does, by default, send a small amount of operational telemetry (crash reports and product analytics) that helps Anthropic diagnose issues and improve the product. It also checks for updates and fetches the published model catalog, and in [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions Claude Code checks each fetched domain with Anthropic. Each of these connections can be disabled independently via managed configuration, and [Disabling all Anthropic-bound connections](#disabling-all-anthropic-bound-connections) lists them with the key that turns each one off.

Data handling at the inference endpoint depends on the provider. For Google Cloud's Agent Platform and Amazon Bedrock, data handling is governed by the cloud provider. For Microsoft Foundry, Anthropic operates the Claude models and handles conversation data as an independent processor for Microsoft. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider) on the Overview page for each provider's data path.

## Telemetry categories

To find out whether a managed profile's keys apply on a device that uses the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), see [Which settings apply on a device with a managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console.md#which-settings-apply-on-a-device-with-a-managed-profile).

On a device that gets its configuration from a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), essential and non-essential telemetry are each off unless the server's response sets the category's key to `false`.

On a deployment that runs every session on a server and none on the device, `disableEssentialTelemetry` and `disableNonessentialTelemetry` don't apply. The app sends Anthropic no crash, error, or performance reports and no product analytics. Where that server sends Anthropic a usage report and accepts counts from the app, the app gives the server counts of the app's starts and failures, and the totals go into that report.

### Essential telemetry

Crash reports, error stack traces, and performance timings. Contains diagnostic metadata (app version, OS, error type, redacted stack frames) but **never prompt or response content**. Tagged with an organization ID. Set [`deploymentOrganizationUuid`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentorganizationuuid) so Anthropic support can find issues you report.

| Setting | Default | Effect when `true` |
| - | - | - |
| `disableEssentialTelemetry` | `false` (`true` with a bootstrap server) | No crash or error data leaves the device. |

On Claude Desktop 2.7032.0 and later, the [**Keep only your organization ID and restrictions on disk**](https://claude.com/docs/third-party/claude-desktop/admin-console.md#configuration-kept-on-devices) switch in the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) also stops the app's crash reports, even while `disableEssentialTelemetry` is `false`. Error stack traces and performance timings still leave the device while `disableEssentialTelemetry` is `false`.

> [!WARNING]
>
> Disabling essential telemetry opts you into a **manual support model**. Anthropic will have zero remote visibility into failures on your fleet, so to get help with an issue your team will need to collect application logs from affected machines and send them to Anthropic directly. Leave this enabled during initial rollout.

### Non-essential telemetry

Product-usage analytics: feature adoption, session counts, UI interactions. Used to understand how Claude Desktop is used in aggregate. Contains no prompt or response content.

| Setting | Default | Effect when `true` |
| - | - | - |
| `disableNonessentialTelemetry` | `false` (`true` with a bootstrap server) | No product analytics leave the device. [Automatic plugin updates](https://claude.com/docs/third-party/claude-desktop/extensions.md#automatic-plugin-updates-in-local-code-sessions) in local Code sessions stop, unless a user sets Claude Code's `FORCE_AUTOUPDATE_PLUGINS` variable. |

Claude Code's usage telemetry is part of this category and goes to `api.anthropic.com`. While this category is on, allow that host at the perimeter, as listed under [Non-essential telemetry](#non-essential-telemetry-disablenonessentialtelemetry-false). Claude Code sends this telemetry from outside the agent's sandbox, so the host needs no entry in `coworkEgressAllowedHosts`.

Claude Code's usage telemetry includes these names:

* **Skills, slash commands, and plugins**: Claude Code sends their names.
* **Marketplaces**: Claude Code sends the name of a marketplace that is in the device's [Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings). In Code sessions, Claude Code also sends the name of a marketplace that the user adds or that a project's Claude Code settings list. For plugins from [`allowedPluginMarketplaces`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmarketplaces) or the [`org-plugins/` directory](https://claude.com/docs/third-party/claude-desktop/extensions#organization-plugins-admin), Claude Code sends the word `inline` instead of a marketplace name.
* **Connectors and their tools**: Claude Code sends a hash of each connector's name, each connector's address, and each tool's name. Someone who guesses a name or an address can match the guess to its hash. Claude Code can send the names without hashing when Anthropic lists the connector publicly, or when a user runs a slash command that the connector provides.
* **Models**: Claude Code sends the model ID as you entered it, but masks the AWS account ID in an Amazon Bedrock ARN. On a gateway or the Claude API, Claude Code sends a placeholder word for an ID that doesn't name a Claude model.

The hashes for connector and tool names in Cowork and Chat, and the masked AWS account ID, require Claude Desktop 18.19841.1 or later.

### Non-essential services

These are cosmetic third-party fetches: favicons for connectors shown in the UI, the sandboxed iframe that renders interactive artifact previews, and the sandboxed iframes that render [MCP Apps](https://claude.com/docs/connectors/building/mcp-apps/getting-started.md), the interactive widgets connectors can display. Disabling these degrades the UI (generic icons, static artifact previews, and an error in place of each connector widget).

| Setting | Default | Effect when `true` |
| - | - | - |
| `disableNonessentialServices` | `false` | Favicon, artifact-preview, and MCP App widget fetches are blocked. In place of an MCP App widget, the conversation shows "There was a problem displaying content from" and the connector's name. On Linux, the setting also applies to the spellcheck dictionary download. Without the dictionary, misspelled words aren't underlined. In Code sessions, the app doesn't read the status of GitLab merge requests or Gerrit changes. GitHub pull requests aren't affected. |

Claude can draw charts, diagrams, and question forms in a conversation, without an approval prompt. Claude Desktop shows each drawing in a frame that the app serves itself. The frame has no network access, so `disableNonessentialServices` doesn't turn drawings off. When a drawing asks to open a link, Claude Desktop asks the user first. To turn drawings off, add `mcp__visualize__show_widget` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools). In an organization managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), Claude doesn't draw if the organization is [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans). Drawings require Claude Desktop 19.9903.0 or later.

### Auto-updates

The app checks Anthropic's update feed and downloads new builds.

| Setting | Default | Effect when `true` |
| - | - | - |
| `disableAutoUpdates` | `false` | The app never checks for or downloads updates. Your IT team must redistribute new builds. [Automatic plugin updates](https://claude.com/docs/third-party/claude-desktop/extensions.md#automatic-plugin-updates-in-local-code-sessions) in local Code sessions stop, unless a user sets Claude Code's `FORCE_AUTOUPDATE_PLUGINS` variable. |

On Linux, installing the `claude-desktop` package adds Anthropic's apt repository. `apt upgrade` then installs new versions from `downloads.claude.ai`, and so do unattended upgrades on devices that have them turned on, whatever the value of `disableAutoUpdates`. To keep Linux devices on the versions you distribute, add the line `CLAUDE_DESKTOP_ADD_REPO=false` to `/etc/default/claude-desktop`, creating the file if it doesn't exist, before you install the package. On a device that already has the package, also delete `/etc/apt/sources.list.d/claude-desktop.list`.

## Sending telemetry to your own collector

Independently of what's sent to Anthropic, you can export session activity to your own OpenTelemetry collector by setting `otlpEndpoint`. This is the recommended way to retain an audit trail in environments that disable Anthropic-bound telemetry. The export isn't a complete record of a session; see [Content capture](#content-capture).

For third-party deployments, the export includes session metadata (event names, durations, token counts, result counts, errors) by default, but not message content. It also identifies the signed-in user; see [User attribution](#user-attribution). Records of skill scans are an exception to leaving out message content. If you turn on [skill scanning](https://claude.com/docs/third-party/claude-desktop/extensions.md#skill-scanning), the export also carries `custom3p_skill_scan_completed` records of scan results, and a record's summary can quote the skill. Claude Desktop sends the summary even when [content capture](#content-capture) (`otlpContentCapture`) is off. See [Monitoring](https://claude.com/docs/cowork/monitoring.md) for the event schema and the [`otlp*` keys](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint) in the configuration reference.

The export carries logs and metrics. Cowork sessions, Code sessions, and the desktop application's own events arrive under the `service.name` values `cowork`, `claude-code-desktop`, and `claude-desktop` respectively. If [`otlpResourceAttributes`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpresourceattributes) sets `service.name`, Code sessions arrive under that name instead. With [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) on, a Cowork session started from the home screen also arrives under `cowork`. If you [manage Claude Code in the terminal from the Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md), signed-in terminals also export to your collector, under `claude-code` or the `service.name` that you set. The export isn't checked against the [agent egress allowlist](#required-egress-paths), so `otlpEndpoint` doesn't need an entry in `coworkEgressAllowedHosts`; your perimeter firewall still needs to allow the host.

For static collector headers, extra resource attributes, and the log level of the desktop application's own event stream, see [`otlpHeaders`, `otlpResourceAttributes`, and `otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpheaders) in the configuration reference.

Events on the `claude-desktop` stream include:

* **`desktop_ssh_sandbox_check_failed`**: see [Sandbox status on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#sandbox-status-on-the-remote-host)
* **`desktop_ssh_policy_check_failed`**: see [Policy status on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#policy-status-on-the-remote-host)
* **`desktop_local_policy_check_failed`**: see [Policy status on the device](https://claude.com/docs/third-party/claude-desktop/code.md#policy-status-on-the-device)
* **`builtin_m365_call`**: see [Audit local connector tool calls](https://claude.com/docs/third-party/claude-desktop/connectors-m365.md#audit-local-connector-tool-calls)

### Collector endpoint and headers

Set [`otlpEndpoint`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint) to the base address of your collector's OTLP/HTTP receiver, for example `https://otel-collector.example.com:4318`. The app appends the OpenTelemetry request paths itself (`/v1/logs`, `/v1/metrics`, and `/v1/traces` when [traces](#traces-beta) are enabled), so enter the address without those suffixes. A path prefix in front of them, such as `https://observability.example.com/otlp`, is kept.

> [!NOTE]
>
> With `otlpEndpoint` set, all signals go to this one address. Claude Desktop sets Claude Code's per-signal endpoint variables (`OTEL_EXPORTER_OTLP_LOGS_ENDPOINT`, `OTEL_EXPORTER_OTLP_METRICS_ENDPOINT`, and `OTEL_EXPORTER_OTLP_TRACES_ENDPOINT`) itself. Chat, Cowork, and Code sessions ignore the same variables in Claude Code's own settings on the device, including managed settings. To send signals to different places, route them in your collector.

The receiver must implement the OpenTelemetry protocol (OTLP) over HTTP in both its protobuf and JSON encodings, as an OpenTelemetry Collector does by default. If your logging or SIEM platform accepts only its own HTTP ingestion format, run an OpenTelemetry Collector that receives OTLP and forwards to that platform, and set `otlpEndpoint` to the collector's address. Each device opens its own connection to the collector, so with an `https://` endpoint the collector must present a TLS certificate the operating system trusts. See [TLS-intercepting proxies](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#tls-intercepting-proxies) if a TLS-intercepting proxy sits in between.

[`otlpHeaders`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpheaders) is a JSON object that maps each header name to its value, for example `{"X-Scope-OrgID":"tenant-a","X-Tenant":"agency"}`. Write the object as a JSON string, as described under [Value types](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types).

The app reads `otlpEndpoint` and `otlpHeaders` at launch, so users must restart the app after a change. If the collector refuses requests or cannot be reached, the app keeps working, shows no error, and drops the affected telemetry batches. Check the collector's own request logs to confirm data is arriving.

To send a credential to your collector, use one of these keys:

* **[`otlpHeadersHelper`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpheadershelper)**: set it to the full path of a script on the device that prints the headers as a JSON object, for example `{"Authorization":"Bearer <token>"}`
* **[`otlpAuthMode`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpauthmode)**: set it to `inference-credential` to send the user's own inference bearer token, which suits only a collector you operate

If you set a credential in `otlpHeaders` from an MDM profile, the local configuration file, or your own [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), the app sends it to the collector. The app treats the value of `otlpHeaders` as routing settings, not a credential, and doesn't encrypt that value on the device. The [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#what-you-can-configure) refuses to save a credential in `otlpHeaders`.

### User attribution

Every record sent to your collector carries the user's identity as two resource attributes, on all three `service.name` streams:

* `enduser.id`: the signed-in user's identity. With a sign-in that carries identity claims (for example, Workforce Identity Federation or Google sign-in on Google Cloud's Agent Platform), this is the identity from the provider's claims, normally the user's email address. Some credential methods carry no identity claims, such as a static key, a credential helper, an application default credentials file, [in-app AWS sign-in](https://claude.com/docs/third-party/claude-desktop/bedrock.md#in-app-aws-sign-in), or a [named AWS profile](https://claude.com/docs/third-party/claude-desktop/bedrock.md#named-profile). With one of those, on a device managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), it is the email address of the user's Claude account. On other devices, it is the operating-system login name.
* `process.owner`: the operating-system login name.

`enduser.id` is the same identity the app shows in the account menu, and is controlled by the [`endUserAttribution`](https://claude.com/docs/third-party/claude-desktop/configuration#enduserattribution) key: set it to `false` to remove the identity from both the app and the export. `process.owner` is not controlled by that key and is always present. A static value set under [`otlpResourceAttributes`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpresourceattributes) overrides either attribute: a static `enduser.id` takes precedence over the signed-in identity and is still sent when `endUserAttribution` is `false`, and a static `process.owner` replaces the login name.

These attributes are attached only to the OpenTelemetry export; the Anthropic-bound telemetry does not carry them.

### Project tags (beta)

To see what each project's work costs, define tags for Cowork projects. For example, an organization that bills its work to clients can define a `client` tag. Users fill in the tag on each project, and your collector receives the value with the usage of that project's work.

Define the tags in the [`usageTags`](https://claude.com/docs/third-party/claude-desktop/configuration#usagetags) setting:

```json theme={null}
{
  "usageTags": [
    { "name": "client", "required": true },
    { "name": "team", "values": ["Audit", "Tax"] }
  ]
}
```

| Field | Description |
| - | - |
| `name` | The tag's name: up to 64 letters, digits, dots, hyphens, and underscores. |
| `values` | Optional. The values that users can choose from. Without this field, users type any text. |
| `required` | Optional. When `true`, users must fill in the tag to create a project. |

Users fill in tags when they create a project, and in the **Tags** section of [the project's page](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-page-of-a-project).

Your collector receives each value as an attribute named `claude.project.` followed by the tag's name, for example `claude.project.client`. The attribute is on the telemetry of Cowork tasks in the project, and of Code sessions in a folder that belongs to the project. To see the cost by client, sum the `claude_code.cost.usage` metric by `claude.project.client`.

Project tags require Claude Desktop 18.57950.1 or later.

### Exporter protocol

The `otlpProtocol` key selects the transport for the telemetry export to your collector: `http/protobuf` (the default), `http/json`, or `grpc`. The protocol applies per session type:

* [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions export over the protocol as configured, including `grpc`.
* Cowork and [Chat](https://claude.com/docs/third-party/claude-desktop/chat.md) sessions export over the protocol as configured, except that when `otlpProtocol` is `grpc` they export over `http/protobuf` instead on Windows, and on other platforms whenever the Claude Code engine is given an HTTP proxy (from the operating system's proxy settings, a [pinned proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#pin-a-proxy-from-managed-configuration), or `HTTPS_PROXY`/`HTTP_PROXY` in a Claude Code settings file).
* The desktop application's own event stream (`claude-desktop`) always exports over `http/json`, whatever `otlpProtocol` is set to.

These substitutions change the protocol only, not the endpoint. If `otlpProtocol` is `grpc` and `otlpEndpoint` is your collector's OTLP/gRPC receiver (conventionally port 4317), a stream that exports over HTTP never reaches the collector. To receive all three streams with one collector, set `otlpProtocol` to `http/protobuf` and set `otlpEndpoint` to the address of the collector's OTLP/HTTP receiver (conventionally port 4318).

### Content capture

To include content in the export, set `otlpContentCapture` to an array of categories:

| Category | Captures |
| - | - |
| `userPrompts` | User message text and conversation titles |
| `assistantResponses` | Model response text, up to the [content length limit](#content-length-limit) |
| `toolDetails` | Tool input arguments (for example, the web-search query string) |
| `toolContent` | Tool output content, up to the [content length limit](#content-length-limit) |
| `rawApiBodies` | Inference request and response bodies, up to the [content length limit](#content-length-limit) |

Your collector doesn't get a [`user_prompt`](https://claude.com/docs/cowork/monitoring#user-prompt-event) event for some messages that people send. On Claude Desktop 5.11492.5 and later, your collector gets the event for more of these messages. Don't rely on content capture alone to keep what people type.

Listing `userPrompts` also captures model responses by default, even if `assistantResponses` isn't listed. Model responses include the messages that Claude sends in the middle of a Cowork task.

To capture user prompts and redact model response text, set `OTEL_LOG_ASSISTANT_RESPONSES` to `0` in the `env` block of [Claude Code's own managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings), and leave `rawApiBodies` out of `otlpContentCapture`. Your collector still receives [`assistant_response`](https://claude.com/docs/cowork/monitoring#model-response-event) events, with `<REDACTED>` in place of the text. Requires Claude Desktop 2.37337.1 or later.

Check these points before you deploy the setting:

* **Where to set it**: in the highest-priority Claude Code managed settings on the device, not in a per-user Windows registry policy. See **More detail** under [`otlpContentCapture`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpcontentcapture).
* **No Claude Code managed settings on the device yet**: also set `parentSettingsBehavior` to `"merge"` in the settings you create, or Claude Code can drop the restrictions that Claude Desktop passes to it
* **Background agents in Code sessions**: when an agent that Claude runs in the background finishes, Claude Code passes the agent's final response back to the conversation as a prompt. With the variable set to `0`, the `user_prompt` event for that prompt holds `<REDACTED>` in place of the text. The prompt's trace span does the same when [traces](#traces-beta) are on. Before Claude Desktop 5.11492.5, your collector can receive the text in the event and on the span. Cowork and Chat sessions don't run agents in the background.
* **Agents in Auto mode**: in [**Auto mode**](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled), an agent passes its final response back as a tool input, whether it runs in the foreground or the background. With `toolDetails` listed, the [`tool_result`](https://claude.com/docs/cowork/monitoring#tool-result-event) event for that call holds the response, whole or in part, even with the variable set to `0`. New Code sessions start in **Auto mode** by default.
* **Other text that Claude writes**: the variable doesn't redact other text from Claude. For example, with `toolDetails` listed, a `tool_result` event holds the input that Claude wrote for the tool, whole or in part. Some of Claude's text also arrives as a prompt in a `user_prompt` event, such as a message that Claude sends from one Code session to another.

Conversation titles arrive on the desktop application's own stream (`claude-desktop`) as a `desktop_session_title_set` event that carries each Cowork and Code session's title and the Claude Code `session.id` to join on. The event is exported only when [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) is `info` or `debug`, and the title text is included only when `otlpContentCapture` includes `userPrompts`.

With `rawApiBodies`, Claude Code always redacts Claude's extended-thinking content. See [API request body event](https://code.claude.com/docs/en/monitoring-usage#api-request-body-event) in the Claude Code documentation.

Content is exported only to your configured `otlpEndpoint`. Anthropic does not receive it.

### Content length limit

In Chat, Cowork, and Code sessions, the OpenTelemetry export by default cuts [captured](#content-capture) model responses, tool content, and request and response bodies at 61,440 characters each. User prompts are not cut. When a request or response body is cut, the [body event](https://code.claude.com/docs/en/monitoring-usage#api-request-body-event) carries `body_truncated` set to `"true"`, and `body_length` holds the full length in characters.

To change the limit, set [`otlpAttrMaxChars`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpattrmaxchars) to a number of characters from 256 to 15,000,000. The key doesn't change the smaller limits of `tool_input`, an attribute of the `toolDetails` category. To capture whole bodies, find the largest `body_length` on the events where `body_truncated` is `"true"`, and set `otlpAttrMaxChars` slightly above it.

Before you raise the limit, make sure that both of these are true:

* **Collector**: your collector's request size limit is a few times the size of your longest body, since one export request can carry several bodies. The key counts characters and the collector counts bytes, and one character can use more than one byte.
* **Backend**: your backend accepts attribute values of the new length.

`otlpAttrMaxChars` requires Claude Desktop 2.31226.0 or later.

### Traces (beta)

The export doesn't include traces unless you set `otlpTracesEnabled` to `true`. Cowork and Code sessions then record a trace for each user interaction, with spans for model requests and tool executions, and every event emitted during a span carries that span's `trace_id` and `span_id`.

Traces use the same `otlpEndpoint` and `otlpProtocol` as the rest of the export, including the gRPC fallbacks described in [Exporter protocol](#exporter-protocol). Span and span-event content is controlled by the same `otlpContentCapture` categories as events: with no categories enabled, traces carry metadata only (timing, tool names, durations, token counts).

Trace export has these limits:

* The metrics in this export don't carry trace context, so trace-based correlation covers traces and events. Correlate metrics with a session via the `session.id` attribute.
* Trace export uses Claude Code's session-tracing beta, and the span structure may change while the feature is in beta.

With `otlpEndpoint` set, `otlpTracesEnabled` alone decides whether Cowork and Code sessions export traces. Leaving it unset or `false` keeps traces off even when Claude Code's own settings on the device, including managed settings, turn tracing on (Claude Desktop 1.52386.0 or later).

### EDR install events

If you [run an EDR sensor in Cowork](https://support.claude.com/en/articles/17828685-run-your-endpoint-detection-and-response-edr-sensor-in-claude-cowork), Claude Desktop reports the result of the install to your collector at each start of the Cowork workspace VM, on the `claude-desktop` stream. Claude Desktop sends at most one record for a start, either of these:

| Event | Severity | Sent when |
| - | - | - |
| `lam_vm_edr_extension_install_completed` | `info` | The VM reports that the package's `install.sh` exited with code 0, and Claude Desktop accepts the report. |
| `lam_vm_edr_extension_install_failed` | `error` | The run ended any other way. A cause that lasts is reported again at every start. |

Your collector receives both at every [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) except `off`, including the default, `error`. A collector pipeline that keeps only `error` records drops the completed event, so filter on the event name instead.

Before Claude Desktop 5.1231.0, the completed event needs `info` or `debug`.

Read these events as a report from the VM, not as proof that a sensor is protecting a device:

* A completed event means only that the script exited 0 at that start. It says nothing about what the script did or whether the sensor still runs.
* The VM reports most of these fields about itself, and root in the VM can report anything.
* A missing record proves nothing. Claude Desktop sends each batch once and drops it if your collector doesn't accept it, and a record can be lost when the app quits.
* Claude Desktop sends no record if the VM fails to start, if `coworkEDRIntegration` isn't set, or if its name is misspelled in the managed configuration.

Each record carries the identity described in [User attribution](#user-attribution), plus these attributes where they apply:

| Attribute | Events | Description |
| - | - | - |
| `edr_outcome_kind` | Failed | How the run ended. See the table of kinds below. |
| `edr_outcome_reason` | Failed | Why, within that kind. It is absent when Anthropic switched the integration off for every vendor. |
| `edr_vendor_id` | Both | The vendor the VM says signed the package. For `switched_off` with reason `vendor_blocked`, the vendor you named in `coworkEDRIntegrationVendor`. |
| `edr_vendor_verified` | Both | Whether the VM says a signature check backs `edr_vendor_id`. |
| `edr_package_sha256` | Both | The SHA-256 of the VM's copy of the package, as the VM reports it. |
| `edr_root_kind` | Both | Which of the VM's key lists matched the signature: `production` or `test`. |
| `edr_signature_expires_epoch_s` | Completed | When the VM says the signature expires, in Unix seconds. |
| `exit_code` | Failed | The script's exit code, for `script_exit_nonzero` and `script_not_started`. |
| `edr_last_observed` | Failed | For a run that was cut off, the last state Claude Desktop saw. |
| `edr_malformed_check` | Failed | For `malformed_status`, which check the VM's answer failed. |
| `duration_ms` | Both | How long the run took, in milliseconds. A failed event has it only for `script_failed` and `unknown`. |
| `guest_reported` | Both | `false` for `switched_off` and `refused_host`, which Claude Desktop or its Windows VM service decides. `true` for every other result, including `unknown` when the VM never answered. |
| `test_hooks_latched` | Both | Should be `false`. If it is `true` on a completed event from a released build, treat that install as unconfirmed and check how the app was started. |

`edr_outcome_kind` has these values:

| Kind | Meaning | Common reasons |
| - | - | - |
| `switched_off` | Anthropic switched the integration off. A fully third-party deployment has no such switch. | `vendor_blocked` |
| `refused_host` | Claude Desktop or its Windows VM service declined, and the script didn't run. Check your device management settings and the package's location. `flag_state_unknown` means that the app couldn't recently check Anthropic's switch, and doesn't occur in a fully third-party deployment. | `not_machine_managed`, `config_invalid`, `vendor_not_named`, `path_unresolvable`, `path_unreadable`, `path_bad_size`, `flag_state_unknown` |
| `refused_guest` | The VM declined, and the script didn't run. Check the package and its signature with your vendor. | `signature_file_missing`, `signature_invalid`, `signature_expired`, `vendor_unknown`, `script_missing` |
| `script_failed` | The script ran and failed, or the VM couldn't start it or lost track of it. | `script_exit_nonzero`, `script_timeout`, `script_signaled`, `script_not_started`, `script_outcome_unknown` |
| `unknown` | Claude Desktop couldn't learn the result: the VM didn't answer in time, stopped or restarted, or gave an answer that the app doesn't accept. The script may or may not have run. | `deadline_exceeded`, `vm_stopped`, `malformed_status` |

These two events are the only ones for this feature, and their reason values can grow as Claude Desktop changes. Treat a value you don't recognize as a failed install.

## Required egress paths

Claude Desktop on 3P has **two** independent network boundaries:

1. **Perimeter firewall:** your corporate network controls what the device can reach. The hostnames below are what you allowlist here.
2. **Agent egress allowlist:** the [`coworkEgressAllowedHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#coworkegressallowedhosts) key controls what the agent's web-fetch and shell tools can reach. This is independent of the perimeter. See [Web Fetch](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch) for where the key applies.

> [!NOTE]
>
> The **Egress** section of the in-app configuration window is the authoritative source for your deployment. It computes the exact allowlist from your current settings, updates as you change them, and can export the list as a text file for your firewall team. Use these tables as a static reference, and defer to the configuration window for the precise set your build requires.

Traffic to the hosts that these tables spell out, such as `downloads.claude.ai`, is HTTPS on port 443, unless a row says otherwise. A URL that you configure, such as `inferenceGatewayBaseUrl` or `otlpEndpoint`, can name another port, and `otlpEndpoint` can use plain `http://`. The list that the configuration window exports shows such an entry as `host:port`. Allowlist HTTPS traffic by hostname (SNI); path-level rules aren't required.

### Always required

| Host | Purpose |
| - | - |
| `downloads.claude.ai` | VM workspace bundle and Claude CLI binary, fetched in the background or at session start |
| `downloads.claude.ai` | Claude Code model catalog (signed picker metadata), polled every 5–15 minutes |

Without this host reachable, Chat conversations, Cowork tasks, and Code sessions cannot start on a device that has not yet downloaded these components. App updates often change one or both of these components, and the app then downloads the new versions from the same host. Devices installed with the [offline installer variant](https://claude.com/docs/third-party/claude-desktop/installation.md#offline-installation), which includes both components in the installer package, are not affected. The model catalog fetch is not needed to run the app: set [`modelCatalogEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogenabled) to `false` to turn it off, or [`modelCatalogUrl`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogurl) to fetch the catalog from a mirror inside your network. While the catalog is unreachable, sessions still start and the model picker keeps the names and effort options the app last fetched or shipped with.

### Inference provider

The host(s) for your configured provider. Conversation content goes to the host whose purpose is model inference.

After a local Code session loses its connection to the model inference host, Claude Desktop sends that host `HEAD` requests with no API key, token, or conversation content. When the host answers, Claude Desktop sends **Try again** in the session, up to three times.

> [tab] Google Cloud's Agent Platform
>
> | Host | Purpose |
> | - | - |
> | `<region>-aiplatform.googleapis.com` | Model inference for single regions. The `global` region uses `aiplatform.googleapis.com`, and the `eu` / `us` multi-regions use `aiplatform.eu.rep.googleapis.com` / `aiplatform.us.rep.googleapis.com`. Replaced by the host of `inferenceVertexBaseUrl` if set. |
> | `oauth2.googleapis.com` | Google auth token exchange |
> | `sts.googleapis.com` | Google auth token exchange |
> | `accounts.google.com` | Google auth token exchange |
> | `iamcredentials.googleapis.com` | Google auth token exchange |

> [tab] Amazon Bedrock
>
> | Host | Purpose |
> | - | - |
> | `bedrock-runtime.<region>.amazonaws.com` | Model inference. Replaced by the host of `inferenceBedrockBaseUrl` if set. |
> | `bedrock.<region>.amazonaws.com` | Control plane (model discovery) |
> | `sts.amazonaws.com`, `sts.<region>.amazonaws.com` | STS token exchange (profile auth only) |
> | `portal.sso.<sso-region>.amazonaws.com`, `oidc.<sso-region>.amazonaws.com` | IAM Identity Center sign-in and token refresh, for [in-app AWS sign-in](https://claude.com/docs/third-party/claude-desktop/bedrock.md#in-app-aws-sign-in) and for named profiles that use IAM Identity Center. `<sso-region>` is `inferenceBedrockSsoRegion` (or the profile's `sso_region`) and can differ from the inference region. |
>
> With `inferenceBedrockBearerToken` set, the runtime and control-plane hosts are required.
>
> For AWS GovCloud regions (`us-gov-*`), the app automatically uses the FIPS endpoints instead: `bedrock-runtime-fips.<region>.amazonaws.com` and `bedrock-fips.<region>.amazonaws.com`.

> [tab] Amazon Bedrock Mantle
>
> | Host | Purpose |
> | - | - |
> | `bedrock-mantle.<region>.api.aws` | Model inference. Replaced by the host of `inferenceBedrockBaseUrl` if set. |

> [tab] Microsoft Foundry
>
> | Host | Purpose |
> | - | - |
> | `<resource>.services.ai.azure.com` | Model inference. Replaced by the host of `inferenceFoundryBaseUrl` if set. |
> | `login.microsoftonline.com` | Entra ID auth (interactive sign-in only) |

> [tab] Gateway
>
> | Host | Purpose |
> | - | - |
> | Host of `inferenceGatewayBaseUrl` | Model inference |

> [tab] Claude API
>
> | Host | Purpose |
> | - | - |
> | `api.anthropic.com` | Model inference; token exchange, renewal, and revocation for browser sign-in |
> | `platform.claude.com` | Browser sign-in page. Contacted only when no static key or credential helper is configured. Browser sign-in also needs the hosts listed for **Sign in with Claude Console** under [Optional features](#optional-features). |

### Auto-updates (`disableAutoUpdates: false`)

| Host | Purpose |
| - | - |
| `claude.ai` | Update feed |
| `api.anthropic.com` | Update feed (releases.claude.com when updateViaUpdatesHost is set) |
| `downloads.claude.ai` | Update binaries |

With [`updateViaUpdatesHost`](https://claude.com/docs/third-party/claude-desktop/configuration#updateviaupdateshost) set to `true`, the app reads the update feed from `releases.claude.com` instead of `api.anthropic.com`, so updates no longer need `api.anthropic.com`. Update binaries still come from `downloads.claude.ai`.

### Essential telemetry (`disableEssentialTelemetry: false`)

| Host | Purpose |
| - | - |
| `claude.ai` | Crash and error reporting |
| `claude.ai` | Performance timing |
| `browser-intake-datadoghq.com` | Performance timing |
| `browser-intake-us3-datadoghq.com` | Performance timing |
| `browser-intake-us5-datadoghq.com` | Performance timing |
| `browser-intake-ap1-datadoghq.com` | Performance timing |
| `browser-intake-ap2-datadoghq.com` | Performance timing |
| `browser-intake-datadoghq.eu` | Performance timing |
| `browser-intake-ddog-gov.com` | Performance timing |

Claude Desktop 18.19841.0 and later send the app's crash and error reports to `claude.ai`, so blocking the Sentry hosts doesn't stop the reports from these versions. To stop the reports, set [`disableEssentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disableessentialtelemetry) to `true`. Earlier versions send the reports to Sentry, at `sentry.io`, `*.sentry.io`, and `*.ingest.us.sentry.io`, so keep those hosts allowed until every device has updated.

### Non-essential telemetry (`disableNonessentialTelemetry: false`)

| Host | Purpose |
| - | - |
| `claude.ai` | Analytics events |
| `api.anthropic.com` | Claude Code usage telemetry, Anthropic’s list of plugins, which Claude Code checks for plugin updates, and, on Gateway and Claude API only, Anthropic’s list of MCP servers, which Claude Code reads when it starts |

### Non-essential services (`disableNonessentialServices: false`)

| Host | Purpose |
| - | - |
| `www.google.com` | Connector favicons |
| `*.gstatic.com` | Connector favicons |
| `www.claudeusercontent.com` | Artifact preview iframe |
| `cdnjs.cloudflare.com` | Artifact preview asset CDNs |
| `fonts.googleapis.com` | Artifact preview asset CDNs |
| `cdn.jsdelivr.net` | Artifact preview asset CDNs |
| `*.claudemcpcontent.com` | MCP App widget iframe |
| `assets.claude.ai` | Fonts loaded by MCP App widget iframes |
| `redirector.gvt1.com` | Spellcheck dictionary download (Linux) |
| `*.gvt1.com` | Redirect targets of the spellcheck dictionary download (Linux) |

`*.claudemcpcontent.com` serves [MCP Apps](https://claude.com/docs/connectors/building/mcp-apps/getting-started.md), the interactive widgets connectors can render. Each widget loads in a sandboxed iframe on its own generated subdomain, so allowlist the wildcard.

### Optional features

| Host | Required when |
| - | - |
| Host of `otlpEndpoint` | OpenTelemetry export is configured |
| `github.com`, `objects.githubusercontent.com`, `pypi.org`, `files.pythonhosted.org` | Python-based desktop extensions are enabled |
| Hosts of each entry in `managedMcpServers` (server URL, plus `oauth.authorizationServer` and `login.microsoftonline.com` if configured) | Managed MCP servers are configured |
| `login.microsoftonline.com`, `graph.microsoft.com`, your tenant's SharePoint and OneDrive hosts, and `*.svc.ms` | The local Microsoft 365 connector is configured. Allow these hosts even when the in-app Egress list doesn't show them. For the GCC High and DoD hosts, see the network hosts step of [Set up the local connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365.md#set-up-the-local-connector) |
| Search provider host of a built-in `websearch` server (`api.search.brave.com`, `api.tavily.com`, `api.exa.ai`, or the host of your `customUrl`) | [Built-in web search](https://claude.com/docs/third-party/claude-desktop/web-tools.md#built-in-web-search) is configured |
| Hosts in `coworkEgressAllowedHosts` | Sandbox web access is configured |
| Host of each plugin marketplace that has auto-update on, and the hosts that its plugins come from, such as `github.com` | You want [automatic plugin updates](https://claude.com/docs/third-party/claude-desktop/extensions.md#automatic-plugin-updates-in-local-code-sessions) in local Code sessions to work. Claude Code reaches a Git host over HTTPS where the marketplace's or the plugin's address starts with `https://`, and over SSH (port 22) where the address starts with `git@`. A plugin that a marketplace lists only by a GitHub `owner/repo` name updates only over SSH, so that plugin needs port 22 to `github.com` and a device with SSH set up for GitHub. Allow these hosts even when the in-app Egress list doesn't show them. If a host is blocked, sessions still start and a plugin that Claude Code can't fetch stays at its installed version |
| `api.anthropic.com` | [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions can use Web Fetch and [`skipWebFetchPreflight`](https://claude.com/docs/third-party/claude-desktop/configuration#skipwebfetchpreflight) is not `true` (Claude Code's Web Fetch [domain check](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch)) |
| `platform.claude.com`, `hcaptcha.com`, `*.hcaptcha.com`, `challenges.cloudflare.com`, and, if users sign in to Claude Console with single sign-on, `api.workos.com` and `sso.claude.com` | Users sign in with **Sign in with Claude Console** (the [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md) with no static key or credential helper). `platform.claude.com` serves the Claude Console sign-in and approval pages, which open in the user's default browser and run a browser check from the two `hcaptcha.com` hosts. Cloudflare can check the browser before a Claude Console page loads, and the check loads from `challenges.cloudflare.com`. Allow the hosts in this row even when the in-app Egress list doesn't show them. If the two `hcaptcha.com` hosts are blocked, signing in or approving can fail with a message that the browser couldn't be verified |
| `claude.ai`, `assets-proxy.anthropic.com`, `hcaptcha.com`, `*.hcaptcha.com`, `challenges.cloudflare.com`, `api.anthropic.com`, `storage.googleapis.com`, and, if users sign in to claude.ai with single sign-on, `api.workos.com` and `sso.claude.com` | [Import from claude.ai](https://claude.com/docs/third-party/claude-desktop/import.md) is enabled (`claudeAiImport` with `enabled` set to `true`). Used only while a user signs in to claude.ai and fetches an export in the import wizard; importing a downloaded export file needs none of them. `assets-proxy.anthropic.com` serves the scripts of the claude.ai sign-in and approval pages, and the two `hcaptcha.com` entries serve their browser check. Cloudflare can check the browser before a claude.ai page loads, and the check loads from `challenges.cloudflare.com`. Allow the hosts in this row even when the in-app Egress list doesn't show them |
| `releases.claude.com` | The [built-in browser](https://claude.com/docs/third-party/claude-desktop/browser.md) is turned on (`builtinBrowserEnabled` set to `true`), for its [site safety check](https://claude.com/docs/third-party/claude-desktop/browser.md#site-safety-check) |
| `downloads.claude.ai` | [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) are enabled (`sshHostAllowlist` set). See [Host requirements](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#host-requirements) for what devices and hosts download, and for the offline installer |

### Updates inside the Cowork virtual machine

The virtual machine that runs Cowork's shell commands checks these hosts for security updates to its own operating system, about once a day while the virtual machine is running.

| Host | Port | Used for |
| - | - | - |
| `archive.ubuntu.com`, `security.ubuntu.com` | HTTPS, port 443 | Ubuntu updates on x64 devices |
| `ports.ubuntu.com` | HTTPS, port 443 | Ubuntu updates on Arm devices, including Macs with Apple silicon |
| `deb.nodesource.com` | HTTPS, port 443 | The Node.js package list |

These requests connect directly from the device. They don't use your [proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#traffic-that-bypasses-the-app-proxy), and `coworkEgressAllowedHosts` doesn't limit them. If your firewall blocks the hosts, Cowork keeps working, and the virtual machine's operating system gets updates only when a Claude Desktop update brings a new version of the virtual machine. Before Claude Desktop 19.9903.0, the virtual machine reaches the three Ubuntu hosts over HTTP, port 80.

## Disabling all Anthropic-bound connections

Each connection in the following table has a managed-configuration key that turns it off, except `apt` updates on Linux, which you turn off on the device.

| Connection | What it carries | Key that turns it off |
| - | - | - |
| Crash, error, and performance reporting | Diagnostic metadata, never prompt or response content. See [Essential telemetry](#essential-telemetry). | [`disableEssentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disableessentialtelemetry) set to `true` |
| Product analytics | Feature adoption, session counts, and UI interactions, plus Claude Code usage telemetry. No prompt or response content. The same key stops the requests for Anthropic's list of plugins that Claude Code makes for automatic plugin updates in local Code sessions. See [Non-essential telemetry](#non-essential-telemetry). | [`disableNonessentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialtelemetry) set to `true` |
| Connector favicons, artifact previews, and MCP App widgets | Icon fetches, and the sandboxed iframe pages that render previews and widgets. Some of these requests go to third-party hosts rather than to Anthropic, such as the icon fetches to `www.google.com` and `*.gstatic.com`. See [Non-essential services](#non-essential-services) and, for each host, [Required egress paths](#required-egress-paths). | [`disableNonessentialServices`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialservices) set to `true` |
| Auto-updates | Requests to Anthropic's update feed, and downloads of new builds. On Linux, `apt` downloads new versions from `downloads.claude.ai`. See [Auto-updates](#auto-updates). | [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) set to `true`. On Linux, also keep Anthropic's apt repository off the device, as described under [Auto-updates](#auto-updates). |
| Model catalog | The signed model catalog that labels the model picker, fetched from `downloads.claude.ai` at launch and then every 5 to 15 minutes, including on devices installed with the offline installer. A blocked catalog request affects nothing else. | [`modelCatalogEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogenabled) set to `false`, or [`modelCatalogUrl`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogurl) set to a mirror inside your network |
| Web Fetch domain check in [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions | The hostname of each page Claude Code fetches, sent to `api.anthropic.com` before the fetch. See [Web Fetch](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch). | [`skipWebFetchPreflight`](https://claude.com/docs/third-party/claude-desktop/configuration#skipwebfetchpreflight) set to `true`, or `WebFetch` added to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools) |

With all six connections turned off, the only remaining Anthropic-operated egress is `downloads.claude.ai`, for the VM workspace bundle and Claude CLI binary at session start. The only other required egress is your inference provider. With the [offline installer variant](https://claude.com/docs/third-party/claude-desktop/installation.md#offline-installation), `downloads.claude.ai` is not needed either, and your inference provider is the only required egress.

These optional features add hosts back when you turn them on:

* [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) download the remote-session components from `downloads.claude.ai`. See [SSH remote sessions with the offline installer](https://claude.com/docs/third-party/claude-desktop/installation.md#ssh-remote-sessions-with-the-offline-installer).
* **Sign in with Claude Console** (the [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md) with no static key or credential helper) reaches `platform.claude.com` for the Claude Console sign-in and approval pages, which load a browser check from `hcaptcha.com` and `*.hcaptcha.com`. Cloudflare can check the browser before a Claude Console page loads, and the check loads from `challenges.cloudflare.com`. If users sign in to Claude Console with single sign-on, their browsers also need to reach `api.workos.com` and `sso.claude.com`.
* [Import from claude.ai](https://claude.com/docs/third-party/claude-desktop/import.md) reaches `claude.ai`, `api.anthropic.com`, and `storage.googleapis.com` (for the export download) only while a user signs in to claude.ai and fetches an export in the import wizard. The claude.ai sign-in and approval pages also load their scripts from `assets-proxy.anthropic.com` and a browser check from `hcaptcha.com` and `*.hcaptcha.com`. Cloudflare can check the browser before a claude.ai page loads, and the check loads from `challenges.cloudflare.com`. If users sign in to claude.ai with single sign-on, their browsers also need to reach `api.workos.com` and `sso.claude.com`.
* The [built-in browser](https://claude.com/docs/third-party/claude-desktop/browser.md) contacts `releases.claude.com` for its [site safety check](https://claude.com/docs/third-party/claude-desktop/browser.md#site-safety-check).
* With the [remote Microsoft 365 connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365.md#remote-connector), the app connects to the connector service that Anthropic hosts, at the host in the entry's `url` (`microsoft365.mcp.claude.com` in the setup steps).

An app that receives its configuration from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) still connects to Anthropic with all of these keys set. It never fetches the model catalog (its model names and options come from the console's settings), and it contacts `api.anthropic.com` at every launch and at each configuration check (every 10 minutes by default) to download its configuration. The app contacts `claude.ai` when the user signs in. Whichever sign-in method your organization uses, the `claude.ai` sign-in and approval pages load their scripts from `assets-proxy.anthropic.com` and a browser check from `hcaptcha.com` and `*.hcaptcha.com`. Cloudflare can check the browser before a `claude.ai` page loads, and the check loads from `challenges.cloudflare.com`. If your organization uses single sign-on, users' browsers also need to reach `api.workos.com` and `sso.claude.com`. While the organization's **Report desktop usage to this organization** switch is on, the app also sends [usage analytics](https://claude.com/docs/third-party/claude-desktop/admin-console.md#usage-analytics) counts to `api.anthropic.com` every few minutes during use. You turn the telemetry categories for these apps on and off on the console's **Telemetry & updates** page.

These settings control only the application's telemetry, update, and non-essential service connections. They do not change how your inference provider handles conversation content at the endpoint. On Microsoft Foundry, the Claude models behind your inference endpoint run in an Anthropic-operated service, so conversation content reaches Anthropic-operated infrastructure regardless of these settings. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider) on the Overview page.

See the [Locked down profile](https://claude.com/docs/third-party/claude-desktop/configuration.md#recommended-security-profiles) for a complete configuration.

## Proxy support

Claude Desktop and the Claude Code engine it runs follow the operating system's proxy settings by default, including PAC files, and on macOS and Windows so does Cowork's sandboxed shell. You can also pin a specific proxy from managed configuration for the app, the engine, and (on macOS and Windows) the shell. See [Network proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md) for the default behavior, the pinned-proxy keys, the traffic that bypasses the proxy, and [TLS-intercepting proxies](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#tls-intercepting-proxies).
