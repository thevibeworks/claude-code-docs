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

# Monitoring

> Track Cowork usage and activity across your organization with OpenTelemetry

Track Cowork usage and activity across your organization by exporting events through [OpenTelemetry](https://opentelemetry.io/) (OTel). Cowork exports events via the OTel logs/events protocol, giving you visibility into user prompts, model responses, API requests, tool usage, and errors.

> [!NOTE]
>
> Monitoring is available for Team and Enterprise plans. For sessions that run on a user's computer, OTel monitoring requires Claude desktop app version 1.1.4173 or later.

See [Retrieve session transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-sessions) in the Compliance API documentation to retrieve the transcripts of Cowork sessions on request. Requires an Enterprise plan.

## Setup

Configure monitoring from **Organization settings > Data and privacy**:

1. Go to **Organization settings > Data and privacy**

2. Under **Monitoring**, find the item for Cowork, such as **Cowork and Cowork in the cloud**

3. Configure the following fields:

   | Field | Description | Example |
   | - | - | - |
   | **OTLP endpoint** | Your OpenTelemetry collector URL. See [Collector requirements for cloud sessions](#collector-requirements-for-cloud-sessions). | `https://collector.example.com` |
   | **OTLP protocol** | Transport protocol | `http/json` or `http/protobuf` |
   | **OTLP headers** | Authentication headers for your collector | `Authorization=Bearer your-token` |
   | **Resource attributes** | OTel resource attributes attached to exported events | `deployment.environment=prod,team=platform` |
   | **Content capture** | Optional. Content that events carry in addition to metadata. See [Set content capture for your organization](#set-content-capture-for-your-organization). | **Tool inputs** |

4. Save your settings

5. Start a new Cowork session. Cowork loads settings when a session starts, so sessions that are already running can keep the old configuration.

> [!NOTE]
>
> By default, Cowork runs the OTel exporter on the user's device and sends events over that device's network connection. Make sure your collector is reachable from users' devices.
>
> You don't need to add your collector to the **Additional allowed domains** field in **Organization settings > Capabilities**. If sessions run in the Cowork VM and your organization restricts network egress, Cowork adds your collector's hostname to the session's allowlist for you.

### Collector requirements for cloud sessions

To receive events from Cowork sessions that run in the cloud, your collector must be reachable from the public internet, because those events come from Anthropic's servers. For these sessions, the URL you enter in the **OTLP endpoint** field in **Organization settings > Data and privacy** must also meet these requirements, among others:

* The URL starts with `https://`
* The URL has no username or password in it
* The URL uses a hostname, not an IP address
* The hostname uses only the letters a to z, digits, hyphens, and dots
* The hostname resolves in public DNS, and only to public IP addresses

If the URL doesn't meet these requirements, Cowork sessions that run in the cloud send no events to it. You can still save the settings, and sessions on users' devices can send events to that URL.

For cloud sessions, make your collector available on port 443, the port that an `https://` URL uses when it names no port. If the URL names another port, such as `:4318`, events from cloud sessions can fail to reach your collector. If your collector listens on another port, put a load balancer or reverse proxy that listens on port 443 in front of it. Then enter the URL of that load balancer or reverse proxy in the **OTLP endpoint** field in **Organization settings > Data and privacy**.

If a firewall in front of your collector filters requests by IP address, allow all of [Anthropic's outbound IP addresses](https://platform.claude.com/docs/en/api/ip-addresses#outbound-ip-addresses).

> [!WARNING]
>
> Because your collector is reachable from the public internet, configure it to require authentication. Use a credential that can only send events, and enter it as a header in the **OTLP headers** field in **Organization settings > Data and privacy**.

With customer-managed encryption keys (CMEK), cloud sessions send no events. See [What CMEK covers on Claude Enterprise](https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-enterprise).

To find out whether events from cloud sessions carry content, see [Content capture settings by session type](#content-capture-settings-by-session-type).

## Content capture

Events can carry content, such as user prompt text, model response text, and tool inputs, in addition to metadata. You choose which content your collector receives with these settings:

* **Content capture**: checkboxes in **Organization settings > Data and privacy** that you set once for your organization
* **`otlpContentCapture`**: a [managed configuration key](https://claude.com/docs/third-party/claude-desktop/configuration.md#otlpcontentcapture), also called a device policy, that you deploy to each user's device. Cowork sessions that run on that device follow the key. Cowork sessions that run in the cloud and start from Claude Desktop on that device [can follow it too](#content-capture-settings-by-session-type). A chat in the [unified Claude experience](https://support.claude.com/en/articles/16761823-claude-cowork-and-chat-are-one-claude) follows the checkboxes and not the key.

Find the settings that a session follows under [Content capture settings by session type](#content-capture-settings-by-session-type), and what a change does to sessions that already started under [When a content capture change takes effect](#when-a-content-capture-change-takes-effect). To keep content out of events, see [Send metadata only](#send-metadata-only).

With neither setting, events carry metadata only on current versions of Claude Desktop, on the web, and in the mobile app. [Some older versions](#set-content-capture-on-a-device) of Claude Desktop send content.

Metadata includes `workspace.host_paths` and, on first-party deployments, `user.email`. Neither content capture setting controls them. See [Security and privacy](#security-and-privacy).

### Set content capture for your organization

To choose content for your organization, select the **Content capture** checkboxes. You need a role that can change **Data and privacy** settings, such as Owner.

> [!NOTE]
>
> The **Content capture** checkboxes aren't available to every organization yet. If your organization's settings don't show them, [set content capture on each device](#set-content-capture-on-a-device).

1. Go to **Organization settings > Data and privacy**
2. Under **Monitoring**, open the item for Cowork, such as **Cowork and Cowork in the cloud**
3. Under **Content capture**, select a checkbox for each kind of content that you want your collector to receive
4. Save your settings

The table shows what each checkbox adds.

| Checkbox | What it adds | Matching `otlpContentCapture` category |
| - | - | - |
| **User prompts** | User prompt text. Selecting this checkbox also selects **Claude's responses**, and once saved, clearing it leaves **Claude's responses** selected. | `userPrompts` |
| **Claude's responses** | Model response text | `assistantResponses` |
| **Tool inputs** | The [`toolDetails` content](#security-and-privacy), such as the arguments a tool was called with | `toolDetails` |
| **Full model API traffic** | The request and response bodies of calls to the model. The bodies include prompts, responses, tool inputs, and tool results, whichever other checkboxes you select. | `rawApiBodies` |

Cowork sessions that run on the user's computer carry the **Full model API traffic** content, and so do some Cowork sessions that run in the cloud. Don't count on it being present or absent in the cloud. Chats don't carry it.

**Content capture** shows a **Set by admin** badge once your organization has a saved selection. With no saved selection, the `otlpContentCapture` key alone decides for the Cowork sessions that [follow the key](#content-capture-settings-by-session-type).

### Set content capture on a device

To set the [`otlpContentCapture`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpcontentcapture) key, deploy it with your device management tool to the [managed configuration location for each operating system](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#how-keys-are-read). To list no content in the key, set `otlpContentCapture` to an empty list, written as the two characters `[]`. Claude Desktop reads an empty string as if the key weren't set. The key takes effect when Claude Desktop restarts.

The table shows what events carry on current versions of Claude Desktop, for a Cowork session that runs on the user's computer, when your organization has no saved [**Content capture**](#set-content-capture-for-your-organization) selection.

| `otlpContentCapture` on the device | Content that events carry |
| - | - |
| Not set | No content. Events carry metadata only |
| Set to a list of [categories](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#content-capture) | By default, the content in the listed categories, and model response text when `userPrompts` is listed |
| Set to an empty list, `[]` | No content. Events carry metadata only |

On first-party deployments, some older versions of Claude Desktop send user prompt text, model response text, and the [`toolDetails` content](#security-and-privacy) when the key isn't set.

### Content capture settings by session type

The table shows whether these kinds of session follow the [**Content capture**](#set-content-capture-for-your-organization) checkboxes, the [`otlpContentCapture`](#set-content-capture-on-a-device) key, or both.

| Session | Settings that the session follows |
| - | - |
| Cowork session that runs on the user's computer | The checkboxes and the key |
| Cowork session that runs in the cloud and starts from Claude Desktop | The checkboxes, and the key when Claude Desktop sends the key's list as the session starts. A session that starts without the list follows the checkboxes alone. |
| Cowork session that runs in the cloud and starts on the web or in the mobile app | The checkboxes |
| Chat in the [unified Claude experience](https://support.claude.com/en/articles/16761823-claude-cowork-and-chat-are-one-claude) | The checkboxes. A chat can carry the content that you select from its first message. |
| Scheduled task that runs in the cloud | The checkboxes and not the key, for a run that starts its own session. With no saved selection, that run carries metadata only. A run that continues an existing session carries what that session carries. |
| Session on a [third-party deployment](https://claude.com/docs/third-party/claude-desktop/overview.md) | The key |

Sessions that run in the cloud, and chats, send events only to a collector that meets the [collector requirements for cloud sessions](#collector-requirements-for-cloud-sessions).

A session that follows both combines them:

* **You set both**: events carry only the content that both include. For example, you select **User prompts** and **Tool inputs**, and a device's key lists only `toolDetails`. Cowork sessions that run on that device then carry tool inputs and no prompt text.
* **You set one**: events carry the content that it includes

When your saved selection includes a kind of content, don't rely on the key alone to hold that content back from a session that runs in the cloud. Save a [selection](#set-content-capture-for-your-organization) that leaves it out.

A saved selection counts as set even when every checkbox is clear. To save an empty selection when the checkboxes show and your organization has [none saved](#set-content-capture-for-your-organization), go to **Organization settings > Data and privacy**. Under **Monitoring**, click the **Save with none selected** button, which shows once your other changes are saved.

When you save a selection, include each category that your devices' keys list, or Cowork sessions from those devices carry less content than before. The key's `toolContent` category has no checkbox, so a saved selection leaves it out.

Each setting requires a minimum Claude Desktop version, and an earlier version ignores that setting:

* **The key, for a session that runs on the user's computer**: 1.15962.0
* **The key, for a session that runs in the cloud**: 1.22209.3
* **The checkboxes, for a session that runs on the user's computer**: 1.26832.0

In the unified Claude experience, some chats, including Incognito chats, send no events, so don't rely on events as a record of chats. For that, use the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api), which requires an Enterprise plan.

### When a content capture change takes effect

* **Content capture checkboxes, new chats and sessions**: Cowork sessions follow the selection that is saved when they start, and chats can follow it too. A Cowork session that runs on the user's computer reads your selection when it starts, and carries no content if it can't read it.
* **Content capture checkboxes, chats and cloud sessions that already started**: a later save reaches a session or chat only after it next stops running, not while it stays in use. From then on it carries only content that your saved selection still includes. Clearing a checkbox removes that content, and selecting the checkbox again brings it back. To get content from a checkbox that was clear when a session or chat started, start a new one.
* **Content capture checkboxes, scheduled tasks in the cloud**: a save also applies to existing tasks, from the next run that starts its own session. If a user continues an earlier run's session, new events can carry content that you selected after that run. With **Full model API traffic** selected, those events can also carry the session's earlier prompts, responses, tool inputs, and tool results.
* **Content capture checkboxes, sessions on a user's computer that already started**: these sessions can keep the selection that they started with.
* **Clear**: the **Clear** button under **Monitoring** removes the collector settings and, if the checkboxes show, your selection. New chats, and new sessions in the cloud, then send no events. New Cowork sessions on a user's computer send none once Claude Desktop has loaded the change, and until then they can still send events to the removed collector. Chats, and sessions in the cloud, that are already running can keep sending events, with content, until they stop running, even to a collector that you save in the meantime. Cowork sessions that already started on a user's computer can keep sending events to the removed collector.
* **Collector settings saved again after Clear**: until you save a selection again, a Cowork session in the cloud that started while a checkbox was selected can carry that content again, even though every checkbox is clear. An empty selection, saved with the **Save with none selected** button, removes the content after the session next stops running.
* **`otlpContentCapture` key**: a change takes effect when Claude Desktop restarts. A change doesn't reach a Cowork session that already runs in the cloud.

### Send metadata only

To keep content out of events, use the [**Content capture**](#set-content-capture-for-your-organization) checkboxes and the [`otlpContentCapture`](#set-content-capture-on-a-device) key together:

* **Save an empty selection**: if your organization's settings show the checkboxes, go to **Organization settings > Data and privacy**, clear every **Content capture** checkbox and save. If they show the checkboxes and your organization has [no saved selection](#set-content-capture-for-your-organization), click the **Save with none selected** button instead. New chats, and new Cowork sessions that [follow the checkboxes](#content-capture-settings-by-session-type), then carry no content. Chats and sessions that already started [can carry content for longer](#when-a-content-capture-change-takes-effect).
* **Set the key to `[]`**: deploy `otlpContentCapture` with the value `[]` to each device. Cowork sessions that run on that device then carry no content.
* **Update Claude Desktop**: keep each device on version 1.26832.0 or later, which follows both settings. Versions before 1.15962.0 ignore both settings and can send content.

## Events

Cowork exports the following events to your OTel collector. Whether events include user prompt text, model response text, and tool inputs depends on your [content capture](#content-capture) settings.

The collector settings in [Setup](#setup) apply to these sessions:

* **Sessions on a user's computer**: every Cowork session that runs on a user's computer in Claude Desktop
* **Sessions in the cloud**: Cowork sessions that run in the cloud, and chats in the [unified Claude experience](https://support.claude.com/en/articles/16761823-claude-cowork-and-chat-are-one-claude), can also send events to the collector, if it meets the [collector requirements for cloud sessions](#collector-requirements-for-cloud-sessions). Under some compliance configurations, such as the HIPAA configuration, neither these sessions nor these chats send events.

The collector settings don't apply to Code tab sessions.

### Event correlation

When a user submits a prompt, Cowork may make multiple API calls and run several tools. The `prompt.id` attribute links all events back to the single prompt that triggered them.

| Attribute | Description |
| - | - |
| `prompt.id` | UUID v4 identifier linking all events produced while processing a single user prompt |
| `event.sequence` | Counter for ordering events that share an `event.timestamp` |

To trace all activity triggered by a single prompt, filter your events by a specific `prompt.id` value.

To order a session's events, sort by `event.timestamp` and use `event.sequence` to order events that share a timestamp. A session can stop running between prompts, for example when a task sits idle or Claude Desktop restarts. When the session resumes, it keeps its [`session.id`](#standard-attributes) and `event.sequence` starts over. A later event in the session can therefore carry a lower value than an earlier one, or repeat one.

On third-party deployments, you can additionally enable OpenTelemetry trace export with the [`otlpTracesEnabled`](https://claude.com/docs/third-party/claude-desktop/telemetry-export#traces-beta) setting (beta). When it is enabled, events emitted while a prompt is processed also carry `trace_id` and `span_id`, linking them to the session's trace spans for end-to-end correlation in your observability backend.

### Standard attributes

Events include these attributes:

| Attribute | Description |
| - | - |
| `session.id` | Unique session identifier |
| `organization.id` | Organization UUID |
| `user.account_uuid` | User's account UUID |
| `user.account_id` | Account ID in tagged format matching Anthropic admin APIs (for example, `user_01BWBeN28...`) |
| `user.id` | Anonymous device/installation identifier. The value [can change during a cloud session](#user-attributes-in-cloud-sessions). |
| `user.email` | User email. The attribute [can be absent in a cloud session](#user-attributes-in-cloud-sessions). |
| `workspace.host_paths` | Paths of the folders the user connected to the task (string array) |
| `terminal.type` | Terminal type (`non-interactive` for Cowork) |

> [!NOTE]
>
> The account attributes (`organization.id`, `user.account_uuid`, `user.account_id`, and `user.email`) appear on first-party deployments only. On [third-party deployments](https://claude.com/docs/third-party/claude-desktop/overview.md) these attributes are absent; instead, the export carries the signed-in user's identity as the `enduser.id` resource attribute, described under [User attribution](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#user-attribution). The `process.owner` resource attribute (the operating-system login name) is standard OpenTelemetry process metadata and is present on all deployments.

### User attributes in cloud sessions

In a session that runs in the cloud, `user.id` is a random value that isn't derived from the user's account or device. The value can change each time the session [stops running and resumes](#event-correlation), so one session's events can carry several `user.id` values.

`user.email` can be absent in a cloud session, for example when a scheduled task runs in the cloud. To group events from cloud sessions by user, use the [`user.account_uuid`](#standard-attributes) attribute.

### User prompt event

Logged when a user submits a prompt.

**Event name**: `user_prompt`

**Attributes**:

All [standard attributes](#standard-attributes), plus:

| Attribute | Description |
| - | - |
| `event.timestamp` | ISO 8601 timestamp |
| `event.sequence` | Counter for ordering events that share an `event.timestamp`, described under [Event correlation](#event-correlation) |
| `prompt_length` | Length of the prompt |
| `prompt` | Prompt content |

### Model response event

Logged when the model completes a response that includes text output. Requires Claude desktop app version 1.17377 or later.

Claude can also write to the user by calling a message tool, for example to show a code snippet in the middle of a task. If [model response text is captured](#content-capture), that message is logged as a separate event, with the text in `response` and a `tool_use_id` attribute. Otherwise the message has no model response event. The separate event requires Claude Desktop 18.19841.0 or later. For the names of the message tools, see [Assistant response event](https://code.claude.com/docs/en/monitoring-usage#assistant-response-event) in the Claude Code documentation.

**Event name**: `assistant_response`

**Attributes**:

All [standard attributes](#standard-attributes), plus:

| Attribute | Description |
| - | - |
| `event.timestamp` | ISO 8601 timestamp |
| `event.sequence` | Counter for ordering events that share an `event.timestamp`, described under [Event correlation](#event-correlation) |
| `model` | Model that produced the response |
| `request_id` | API request identifier |
| `response_length` | Length of the response |
| `response` | Model response text. Includes text output only; thinking content is excluded. Truncated to 60 KB. When model response capture is disabled, the value is the literal string `<REDACTED>`. |
| `tool_use_id` | Present when Claude sent the text by calling a message tool. The [tool result event](#tool-result-event) for that call has the same value. |

By default, model responses are captured when [content capture](#content-capture) includes `assistantResponses`, and also whenever user prompts are captured.

### Tool result event

Logged when a tool completes execution.

**Event name**: `tool_result`

**Attributes**:

All [standard attributes](#standard-attributes), plus:

| Attribute | Description |
| - | - |
| `event.timestamp` | ISO 8601 timestamp |
| `event.sequence` | Counter for ordering events that share an `event.timestamp`, described under [Event correlation](#event-correlation) |
| `tool_name` | Name of the tool. A tool from an MCP server, such as a connector, is recorded as the literal `mcp_tool`, unless it replaces a built-in tool such as `Bash` and takes that tool's name. |
| `tool_use_id` | Unique identifier for this tool call. To see how the call was approved, find the [tool decision event](#tool-decision-event) with the same value. |
| `success` | `"true"` or `"false"` |
| `duration_ms` | Execution time in milliseconds |
| `error` | Error message (if failed) |
| `tool_result_size_bytes` | Size of the tool result in bytes |
| `mcp_server_scope` | MCP server scope identifier (for MCP tools) |
| `tool_parameters` | JSON string containing tool-specific parameters, including `mcp_server_name` and `mcp_tool_name` for MCP tools. When [content capture](#content-capture) doesn't include `toolDetails`, this attribute, including those two names, can be absent. |
| `tool_input` | JSON-serialized tool arguments. Individual strings over 512 characters are truncated; entire string limited to \~4K characters. Applies to all tools including MCP tools. |

### API request event

Logged for each API request to Claude.

**Event name**: `api_request`

**Attributes**:

All [standard attributes](#standard-attributes), plus:

| Attribute | Description |
| - | - |
| `event.timestamp` | ISO 8601 timestamp |
| `event.sequence` | Counter for ordering events that share an `event.timestamp`, described under [Event correlation](#event-correlation) |
| `model` | Model used (e.g., `claude-sonnet-5`) |
| `cost_usd` | Estimated cost in USD |
| `duration_ms` | Request duration in milliseconds |
| `input_tokens` | Number of input tokens |
| `output_tokens` | Number of output tokens |
| `cache_read_tokens` | Number of tokens read from cache |
| `cache_creation_tokens` | Number of tokens used for cache creation |
| `cache_creation_5m_tokens` | Portion of `cache_creation_tokens` written with a 5-minute cache lifetime |
| `cache_creation_1h_tokens` | Portion of `cache_creation_tokens` written with a 1-hour cache lifetime |
| `speed` | `"fast"` or `"normal"` |

Claude Desktop 3.1623.0 and later send `cache_creation_5m_tokens` and `cache_creation_1h_tokens`. Both are `0` when the API response doesn't report the split, even when `cache_creation_tokens` is above zero. If your deployment uses an [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md), confirm that the gateway returns the `cache_creation` object in each response's `usage`.

### API error event

Logged when an API request to Claude fails.

**Event name**: `api_error`

**Attributes**:

All [standard attributes](#standard-attributes), plus:

| Attribute | Description |
| - | - |
| `event.timestamp` | ISO 8601 timestamp |
| `event.sequence` | Counter for ordering events that share an `event.timestamp`, described under [Event correlation](#event-correlation) |
| `model` | Model used |
| `error` | Error message |
| `status_code` | HTTP status code as a string, or `"undefined"` for non-HTTP errors |
| `duration_ms` | Request duration in milliseconds |
| `attempt` | Attempt number (for retried requests) |
| `speed` | `"fast"` or `"normal"` |

### Tool decision event

Logged when a tool permission decision is made.

**Event name**: `tool_decision`

**Attributes**:

All [standard attributes](#standard-attributes), plus:

| Attribute | Description |
| - | - |
| `event.timestamp` | ISO 8601 timestamp |
| `event.sequence` | Counter for ordering events that share an `event.timestamp`, described under [Event correlation](#event-correlation) |
| `tool_name` | Name of the tool. A tool from an MCP server, such as a connector, is recorded as the literal `mcp_tool`, unless it replaces a built-in tool such as `Bash` and takes that tool's name. |
| `tool_use_id` | Unique identifier for this tool call. A [tool result event](#tool-result-event) for the same call has the same value. |
| `tool_source` | `"builtin"` for a built-in tool, or `"mcp"` or `"sdk_host_builtin_mcp"` for a tool from an MCP server |
| `decision` | Either `"accept"` or `"reject"` |
| `source` | Decision source. One of `"config"`, `"hook"`, `"user_permanent"`, `"user_temporary"`, `"user_abort"`, or `"user_reject"` |
| `permission_mode` | [Permission mode](https://code.claude.com/docs/en/permission-modes) active when the call's permission check began, such as `"default"` for **Manually approve**, `"auto"` for **Automatically approve**, or `"bypassPermissions"` for **Skip all approvals** |
| `classifier_verdict` | The [Auto mode](https://code.claude.com/docs/en/permission-modes#eliminate-prompts-with-auto-mode) classifier's verdict on the call, or why Cowork denies the call when the classifier gives no verdict |
| `classifier_category` | Built-in rule that the classifier names when it blocks the call, such as `"data_exfiltration"`. Sent when [content capture](#content-capture) includes `toolDetails`. |
| `request_id` | API request identifier of the model response that contained this tool call. Absent when that response has no request ID, or when no model response contained the call. |
| `tool_parameters` | JSON string containing tool-specific parameters, including `mcp_server_name` and `mcp_tool_name` for MCP tools. When [content capture](#content-capture) doesn't include `toolDetails`, this attribute, including those two names, can be absent. |

Cowork shows Auto mode as **Automatically approve**. An event has `classifier_verdict` when the Auto mode classifier decides the call, or when Cowork denies the call because the classifier gives no verdict. An event with `classifier_verdict` reports `source` as `"config"`. The attribute takes one of these values:

* `"allow"`: the classifier approves the call
* `"block"`: the classifier blocks the call. A check that fails partway through can also end as `"block"`.
* `"no_verdict"`: the classifier's check runs but gives no usable verdict, so Cowork denies the call
* `"unavailable"`: the check can't run or can't finish, for example because the request to the classifier fails, so Cowork denies the call

For what each `source` and `classifier_verdict` value covers, and for the Auto mode calls that have no `classifier_verdict`, see [Tool decision event](https://code.claude.com/docs/en/monitoring-usage#tool-decision-event) in the Claude Code documentation. Cowork tasks follow what that section says for Agent SDK sessions.

Claude Desktop 3.1623.0 and later send `permission_mode`, `classifier_verdict`, and `classifier_category`. Claude Desktop 4.16336.0 and later send `request_id`.

## Event analysis

The exported events support a range of analyses:

**Tool usage patterns**: Analyze tool result events to identify most frequently used tools, success rates, average execution times, and error patterns.

**Cost monitoring**: Track `cost_usd` from API request events to understand usage trends across users and teams. Group by `user.account_uuid` or `organization.id` for per-user or per-team breakdowns.

**Performance monitoring**: Track API request durations and tool execution times to identify performance bottlenecks.

> [!NOTE]
>
> Cost values from events are approximations. For official billing data, refer to your billing dashboard.

## Backend considerations

Your choice of logs backend determines the types of analyses you can perform:

* **Log aggregation systems** (e.g., Elasticsearch, Loki): Full-text search and log analysis
* **Columnar stores** (e.g., ClickHouse): Structured event analysis and complex queries
* **Observability platforms** (e.g., Honeycomb, Datadog): Advanced querying, visualization, and alerting

## Service information

All events are exported with the following resource attributes:

| Attribute | Description |
| - | - |
| `service.name` | `cowork` |
| `service.version` | Claude app version |
| `host.arch` | Host architecture (e.g., `arm64`) |
| `os.type` | Operating system type (e.g., `darwin`) |
| `os.version` | Operating system version string |
| `enduser.id` | The signed-in user's identity, on third-party deployments only. Controlled by the [`endUserAttribution`](https://claude.com/docs/third-party/claude-desktop/configuration#enduserattribution) setting; see [User attribution](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#user-attribution). |
| `process.owner` | Operating-system login name |

## Security and privacy

* Events are only exported when an admin configures the OTLP endpoint
* You choose which content events carry with your [content capture](#content-capture) settings. The [full category list](https://claude.com/docs/third-party/claude-desktop/telemetry.md#content-capture) has two more categories than these three:
  * `userPrompts`: user prompt text
  * `assistantResponses`: model response text
  * `toolDetails`: the arguments a tool was called with, in `tool_input` and `tool_parameters`, such as shell commands, file paths, URLs, and search patterns. It also covers the text of a failed tool's error message, in `error` on the [tool result event](#tool-result-event), and the classifier's rule name in `classifier_category` on the [tool decision event](#tool-decision-event)
* On Claude Desktop version 1.17377 or later, events that carry user prompt text also carry model response text by default, even when content capture doesn't include `assistantResponses`
* With neither content capture setting, current versions of Claude Desktop send metadata only. To keep content out of events, follow [Send metadata only](#send-metadata-only)
* Metadata includes `workspace.host_paths`, the paths of the folders a user connects to a task. Neither content capture setting controls this attribute, so events carry the paths even when the `otlpContentCapture` key is `[]`. If folder names can be sensitive, configure your telemetry backend to filter or redact it
* On first-party deployments, `user.email` is included in event attributes, so configure your telemetry backend to filter or redact it if this is a concern
* On third-party deployments, `user.email` is absent; the export identifies users with the `enduser.id` resource attribute, controlled by the [`endUserAttribution`](https://claude.com/docs/third-party/claude-desktop/configuration#enduserattribution) setting
