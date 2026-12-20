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

# Configure a custom OpenTelemetry collector

> Route the Claude for M365 audit trail, including prompts, tool inputs and outputs, and document references, to an OpenTelemetry collector you operate.

Route audit telemetry from Claude for Excel, PowerPoint, Word,
and Outlook to your own OpenTelemetry (OTEL) collector. This gives you
control over retention and encryption and lets you feed the data into a
SIEM or observability platform.

This capability is available to Claude Enterprise organizations and to
direct-provider deployments on Amazon Bedrock, Google Cloud Vertex AI,
Microsoft Foundry, or an LLM gateway.

## What the collector receives

When a custom collector is configured, the add-in sends trace data for
every user turn. Each turn produces a tree of spans covering the prompt,
model calls, tool executions, and context compaction. Each uploaded file
has a span of its own, outside that tree.

Each span is sent when it ends. The prompt is on the turn's root span,
`agent.query`, which ends when the turn ends: when Claude finishes, the
user presses Stop, an error ends the turn, or the user starts a new chat.
A prompt therefore reaches the collector at the end of its turn.

If the task pane closes or reloads before then, the add-in ends the
turn's open spans with an error status and sends them, the prompt's span
first. Delivery is best effort:

* Some Office apps close the task pane without notifying the add-in.
  Nothing is sent then.
* Browsers limit the requests sent as a task pane closes to 64 KB in
  total. A span or log record that does not fit is not sent. A prompt
  can pass that limit by itself if you raise the
  [attribute size cap](#attribute-size-cap).
* The `agent.subagent_stream` span of a model call that a tool makes and
  the `file.upload` span of an upload in progress are not ended, so they
  are not sent.

For the setups described under [Set up the collector](#set-up-the-collector),
all span attributes are included. They carry user-generated content:
prompt text, tool inputs and outputs, and document URLs. The allowlist
filter that strips sensitive attributes on the Anthropic path does not
run on this path. On spans, tool names are still normalized: MCP
connector tool names are recorded as the literal `mcp_tool` rather than the
connector-specific name, and any other name that is not one of the
add-in's own tools is recorded as `unknown_tool`. For these setups,
assistant response text is not included. Your organization owns the
collected data; treat the endpoint as containing prompt, document,
mailbox, and calendar content when you scope access controls and
retention.

When the collector is instead delivered by an administrator-managed
settings document, such as the one Claude for Government delivers, the
add-in follows that document: it includes only the content categories
the administrator selected, sends log records for prompts, model calls,
and tool calls to `{your_url}/v1/logs`, and sends the spans only while
the administrator has turned traces on.

One of those categories is Claude's responses: when selected, the reply
is recorded as `response` on each model call's span and sent as its own
log record, `office_agent.assistant_response`. Each turn's spans and log
records also name the signed-in member as `user.email` and
`user.account_uuid`, and with a Claude for Government sign-in the
organization as `organization.id`, except a model call Claude makes while
running a tool, which is reported with the model and token counts only.

The add-in sends these log records to such a collector:

| Log record | Sent for |
| - | - |
| `office_agent.user_prompt` | Each prompt, when its turn ends |
| `office_agent.api_request` | Each model call that completes |
| `office_agent.api_error` | Each model call that is refused, fails, is cut off, or that the user stops |
| `office_agent.assistant_response` | Each completed model call whose reply contains text, when the Claude's responses category is selected |
| `office_agent.tool_result` | Each tool call that the add-in records as an `agent.tool_execution` span, whether or not traces are turned on |

Auxiliary model calls the add-in makes for itself, such as context
compaction (the `agent.compaction` span), the short progress headline
shown while Claude works, and connection checks, yield no log record.

Every record except `office_agent.assistant_response` carries
`event.name`, `duration_ms`, and the attributes of the span it reports,
as listed in the [span reference](#span-reference), minus tool output
and the reply text. `office_agent.assistant_response` carries
`event.name`, the reply as `response` and `response_chars`, `model`,
`request_id`, and the same surface, session, member, and organization
attributes as its model call.

In Claude for Outlook, tool inputs and outputs can hold mail and
calendar content, including the names, email addresses, and emails of
people other than the user.

Tool outputs can include:

* Emails, attachments, and calendar entries that Claude reads with a
  tool, with the names and email addresses of senders, recipients, and
  attendees.
* Other people's free and busy times, when Claude looks for a meeting
  time. If a person's calendar sharing lets the user see that person's
  meeting titles, the collector can receive those titles as well.

Tool inputs can include:

* The emails Claude drafts: the body, and any recipients and subject
  Claude sets.
* The meeting invitations Claude drafts, with their title, attendees,
  time, location, and body.
* Notes Claude saves to its scratchpad, which the add-in keeps on the
  user's device for later conversations. These notes can name other
  people and give their email addresses.

A tool input is recorded when the tool starts and sent when the tool's
span ends, so it reaches the collector even if the user then declines a
change the tool asks to make, or never sends the draft. If the pane
closes while the tool is still running, the add-in tries to send the
span, as [What the collector receives](#what-the-collector-receives)
describes. That span and its log record have no `tool.success`.

Without Microsoft Graph consent, the add-in's own tools read the email
or event the user has open. With
[Microsoft Graph consent](https://claude.com/docs/office-agents/outlook.md#grant-microsoft-graph-consent),
they can read mail and calendar entries from anywhere in the user's own
mailbox and calendar, and look up other people's free and busy times.

A collector delivered by an administrator-managed settings document
receives tool inputs only if the administrator selected the content
category for tool inputs. It receives tool outputs only if the
administrator selected the category for tool outputs and turned traces
on.

In every add-in, tool inputs include the words of a web search and the
full address of a web page that Claude fetches, when that call has a
tool span. The address includes any query string, and leaves out a user
name, a password, and the part after `#`. The values of the query
parameters `AWSAccessKeyId`, `Signature`, `sig`, `X-Goog-Signature`,
`X-Amz-Signature`, `X-Amz-Credential`, and `X-Amz-Security-Token`, in any
mix of upper and lower case, are replaced by `REDACTED`. The first four
are the ones that OpenTelemetry's URL convention lists. An address
carried as a parameter's value, as in a link that a mail filter has
rewritten, is treated the same way, one level deep. Every other
parameter, other tokens and keys included, is recorded as written. Text
that is not an `http` or `https` address is not recorded. The
[span reference](#span-reference) lists the calls that have no tool
span. Web search runs with a Claude account sign-in and on the
third-party platform connections that
[Differences from signing in with a Claude account](https://claude.com/docs/office-agents/third-party-platforms.md#differences-from-signing-in-with-a-claude-account)
lists. Web fetch runs only with a Claude account sign-in.

The tool output of a web search holds the number of results and the
API's error code, or `ok`. The tool output of a web fetch holds that
code, the host of the address, and the length of the page's data in
characters, which for a PDF is the length of its base64 text. Neither
holds the search results or the page's text.

Code that Claude runs with the code execution tool is recorded as that
tool's input, and what the code prints as that tool's output, each up to
the attribute size cap. An address that the code fetches can appear in
either, and the fetch can have a tool span of its own.

Metrics are not sent to custom collectors. The `office_agent.*` counter
namespace routes to Anthropic only. Token usage is the only counter that
also appears in the spans, as the `office_agent.token.usage` event
described under [Span events](#span-events).

Telemetry is sent over OTLP/HTTP to `{your_url}/v1/traces`, and the log
records above to `{your_url}/v1/logs`. gRPC is not supported because of
Office WebView constraints.

Every custom collector, however it is configured, also receives the
add-in's own diagnostic log records at `{your_url}/v1/logs`. This
includes a collector whose settings document turns traces off. Unlike
the records in the table above, these carry no `event.name`.

The add-in sends a record when it logs a warning or an error.

The body of a record is a fixed message from the add-in's code. It is
not text from the conversation, the document, or an error message. For
example, a tool call that fails in the main conversation sends a record
whose body is `tool_execution_failed`.

The records are not a count of failures:

* A tool call that fails in a way the add-in expects, such as a change
  the user declined or a tool a policy blocked, sends no
  `tool_execution_failed` record. Some policy refusals send a record of
  their own.
* When a script that Claude wrote for `execute_office_js` throws an
  error or Office rejects one of its calls, the add-in sends a record
  for about one in a hundred of those failures.
* A script that times out or that the add-in refuses to run sends a
  record each time.
* A PowerPoint slide worker's failed tool call sends no
  `tool_execution_failed` record.

A record can carry these attributes, in addition to the
[resource attributes](#resource-attributes).

| Attribute | Description |
| - | - |
| `component` | Part of the add-in that logged the record |
| `tool_name` | Tool the record is about, when there is one. Unlike on spans, a connector tool appears as `mcp__<server>__<tool>`, not as `mcp_tool` |
| `error_type`, `tool_error_type` | The add-in's error category and, for a tool, its failure class |
| `exception.type` | The error's name, usually its class name |
| `error_code` | Error code from Office or from the failed request, when there is one |
| `http_status` | Status of a failed HTTP request, when there is one |
| `stack_frames` | Up to three stack frames, each a function name, a script file or URL, and a line number, without the error message. By default the add-in cuts each URL down to its scheme, host, port, and path |
| `code_position`, `code_positions`, `react.component_positions` | On a `pane_crash` record, where in the add-in's own script files an uncaught error happened, each as a file name, line, and column. [Data storage](https://claude.com/docs/office-agents/data-storage.md) says when the add-in sends crash log records |
| `ms_since_page_load`, `script_sandbox_locked_down`, `top_level_commits_in_task`, `react.component_stack_state` | On a `pane_crash` record for the add-in's error page, numbers and fixed values that describe the add-in's state |
| `reason`, `outcome`, `kind`, `attempts`, `count`, `cap` | Values that add detail to some messages, usually a fixed code or a count. A few hold a short phrase from the add-in's code. The `reason` of a settings document the add-in could not read can quote a value from that document |
| `session_id` | Same value as `session.id` on spans |
| `surface`, `vendor` | Same values as `agent.surface` and `agent.vendor` on spans |
| `office.platform`, `office.host_detail` | The Office platform and, in Outlook, the Outlook client, when the add-in recorded them |

A collector delivered by an administrator-managed settings document that
does not select tool inputs, the `toolDetails` category, receives these
records in a reduced form. The add-in replaces the server and tool parts
of each connector tool name with hashes, so one tool always has the same
value, and adds a `body.length` attribute that holds the length of the
message.

## Endpoint requirements

The add-in exports telemetry from each user's browser: the taskpane at
`https://pivot.claude.ai` posts directly to your collector, so every
export is a cross-origin request. The endpoint must:

* Answer the `OPTIONS` preflight with `Access-Control-Allow-Origin`
  covering `https://pivot.claude.ai` and `Access-Control-Allow-Headers`
  covering `Content-Type` plus any headers you configure, such as
  `Authorization`.
* Return the same `Access-Control-Allow-Origin` header on the `POST`
  response.

Managed OTLP ingest endpoints such as Grafana Cloud are built for
server-to-server export and generally do not answer browser CORS
preflights. Point the add-in at an OpenTelemetry Collector you run,
configure the `cors` block on its OTLP HTTP receiver, and have that
collector forward to your backend. The collector makes the authenticated
call to your backend, so no credential needs to appear in export headers
that reach every signed-in user's browser.

### Address format

Set `otlp_endpoint` to the collector's base URL: a full URL that starts
with `https://` and does not end in `/v1/traces`. The add-in appends
`/v1/traces` for spans and `/v1/logs` for log records.

Browsers block requests from the add-in to most `http://` addresses. Some
browsers allow the user's own machine, such as `localhost`, and others do
not.

Browsers can also refuse requests from the add-in, which is served from
the public internet, to a host whose address is in a private IP range,
such as `10.0.0.0/8`. A collector there may receive nothing, and the
add-in shows no message in the task pane. Confirm in the browser's
developer tools that exports arrive. If they do not, put the collector,
or a relay to it, at a public IP address. A firewall can still limit who
reaches it, and it should require the authentication header that you set
with `otlp_headers`.

The add-in refuses an address that has any of these faults:

* It is not a valid URL. A space in or just after the host name makes it
  invalid.
* It uses a scheme other than `https://` or `http://`. This happens when a host
  name and port leave out `https://`: the browser reads the host name as the
  scheme.
* It contains a user name or password. If your collector needs credentials,
  send them in `otlp_headers`.
* It leads to the add-in's own server. This happens when an address leaves out
  `https://`, or has a stray space after `https:`.

Once the add-in has loaded a refused address, and until a corrected address
takes effect:

* The add-in sends no traces or logs, to your collector or to Anthropic, and
  does not send the headers you configured.
* The metrics and usage events that the add-in sends to Anthropic, which
  [What leaves the device](https://claude.com/docs/office-agents/data-storage.md#what-leaves-the-device)
  describes, are not affected. They report that an address was refused,
  without the address.
* The task pane shows no message. The browser console of the task pane shows
  one warning that starts with `[claude] Telemetry collector not used`.

When a corrected address takes effect depends on where you set it:

| Where the address is set | When the correction takes effect |
| - | - |
| Claude admin console | The next time the add-in loads |
| Enterprise Admin Console | As [Change settings or turn off sign-in](https://claude.com/docs/office-agents/admin-console.md#change-settings-or-turn-off-sign-in) describes |
| Bootstrap endpoint response | When the add-in next loads, or at its next scheduled call to the endpoint, before the response expires |
| Manifest URL or Entra ID claim | For users who are already connected, after they log out and sign in again. Logging out deletes their saved Outlook conversations and writing style |

## Set up the collector

Configuration differs by how your users sign in.

### Claude Enterprise organizations

An organization administrator sets the collector endpoint in the
Claude admin console under Organization settings, Data and privacy,
Monitoring, Office Agents. Three settings are available:

| Setting | Description |
| - | - |
| `otlp_endpoint` | Base URL of your OTLP collector. The add-in appends `/v1/traces` |
| `otlp_protocol` | Required: `http/json` or `http/protobuf`. Unless Anthropic has turned on Protobuf export for your organization, the add-in sends OTLP/JSON with either choice |
| `otlp_headers` | Optional authentication headers in OpenTelemetry `key1=value1,key2=value2` format |

The add-in reads these settings when it loads and when a user signs in,
and waits up to 15 seconds for the answer. If a read fails, the add-in
tries up to three more times over the next two minutes. Only a collector
set in the Claude admin console is read this way.

Traces and diagnostic logs sent before an answer arrives go to
Anthropic's collector through the allowlist filter, which strips prompt
and tool content, and not to yours. If all four reads fail, traces and
diagnostic logs go the same way, and none to your collector, until a
later read succeeds, which is usually when the add-in next loads.

### Direct-provider deployments

Deployments that authenticate against Bedrock, Vertex AI, Foundry, or a
gateway supply these keys through the customer-configuration channels
described in
[Use Claude for M365 with third-party platforms](https://claude.com/docs/office-agents/third-party-platforms.md).

| Key | Format | Description |
| - | - | - |
| `otlp_endpoint` | HTTPS URL | Collector base URL. One trailing slash is stripped |
| `otlp_headers` | `key1=value1,key2=value2` | Optional authentication headers |
| `otlp_resource_attributes` | `key1=value1,key2=value2` | Optional attributes added to the resource of every span and log record. See [Label spans with resource attributes](#label-spans-with-resource-attributes) |

The `claude-for-msft-365-install` setup plugin writes these for you. To
set them by hand, use either channel below. A value in the bootstrap
response overrides the manifest parameter. If `entra_sso=1` is set and
the add-in signs in through your own Entra app registration, you can also
deliver these keys as ID token claims, as
[Per-user configuration](https://claude.com/docs/office-agents/third-party-platforms.md#per-user-configuration)
describes. Leave `otlp_headers` out of the claims when it holds a credential,
because
[other users can likely read extension attributes](https://claude.com/docs/office-agents/third-party-platforms.md#keep-credentials-out-of-extension-attributes).
Deliver it through a bootstrap endpoint instead.

**Manifest URL parameter.** Append the keys to the taskpane URL in your
custom manifest, with `otlp_headers` after `#` so the credential stays out of [server request logs](https://claude.com/docs/office-agents/third-party-platforms.md#keep-credentials-out-of-the-manifest-url-query-string).

```text theme={null}
https://pivot.claude.ai/?otlp_endpoint=https://otel-collector.example.com#otlp_headers=Authorization=Bearer%20<token>
```

**Bootstrap endpoint response.** Include the keys in the JSON body your
bootstrap endpoint returns.

```json theme={null}
{
  "otlp_endpoint": "https://otel-collector.example.com",
  "otlp_headers": "Authorization=Bearer <token>"
}
```

### Label spans with resource attributes

The `otlp_resource_attributes` configuration key adds attributes of your
choice to the OpenTelemetry resource of every span and log record the
add-in sends to your collector. Use it when your collector or tracing
backend routes or filters on resource attributes, or to record which
team or user a span belongs to.

Set the key through a manifest, ID token claims, or a bootstrap
endpoint, the channels that
[Per-user configuration](https://claude.com/docs/office-agents/third-party-platforms.md#per-user-configuration)
describes. The add-in ignores the key when users sign in with a Claude
account. It then takes its collector settings from the Claude admin
console or, for members who sign in through the
[Enterprise Admin Console](https://claude.com/docs/office-agents/admin-console.md), from that
console.

Write the value as one string of comma-separated `key=value` pairs. A
value cannot contain a comma, and the add-in ignores a pair with an empty
key or value. In a bootstrap response or an ID token claim, the add-in
uses each value as written and does not percent-decode it.

If one of your keys is one the add-in already sets, such as
`service.name`, your value replaces the add-in's.

The add-in adds your attributes only to the spans and log records it
sends to your collector. It does not add them to the metrics it sends to
Anthropic.

Use the manifest for a value shared by everyone. In the manifest URL,
percent-encode any space, `&`, `#`, `+`, or `%` in a value.

The browser sends a value after `?` to `pivot.claude.ai` each time the
add-in loads, as
[Keep credentials out of the manifest URL query string](https://claude.com/docs/office-agents/third-party-platforms.md#keep-credentials-out-of-the-manifest-url-query-string)
explains. Put the key after `#` if a value names a person or team.

The following taskpane URL adds the key to the URL already in a
manifest and labels every user's spans with an environment. It writes
`&` as `&amp;`, as the manifest XML requires.

```text theme={null}
https://pivot.claude.ai/?gateway=1&amp;m=excel3p-1.0.0.1&amp;otlp_endpoint=https://otel-collector.example.com&amp;otlp_resource_attributes=deployment.environment=prod
```

Use a bootstrap endpoint or a claim for a value that differs per user.
With `entra_sso=1`, the add-in sends the user's Microsoft Entra token
with each bootstrap request, so your endpoint can return a different
value for each user or team. With
[your own Entra app registration](https://claude.com/docs/office-agents/outlook.md#use-your-own-entra-app-instead),
an ID token claim can also carry a per-user value.

Unless members sign in through the Enterprise Admin Console, spans from
a direct-provider deployment carry no Claude user identity. A per-user
attribute is one way to attribute them to a user.

The following bootstrap response labels one user's spans with that
user's ID and team. The value must be a JSON string, not an object or an
array.

```json theme={null}
{
  "otlp_endpoint": "https://otel-collector.example.com",
  "otlp_resource_attributes": "enduser.id=alice@example.com,team.name=platform"
}
```

### Attribute size cap

Prompt, reply, tool-input, and tool-output attributes are truncated in
the add-in at 4,000 characters each by default and marked with a
trailing `…[truncated]`. Set the `otlp_attr_max_chars` configuration key to a
positive integer to change the cap. Values are clamped to between 256
and 32,000. Before raising the cap, confirm your collector and tracing
backend accept attribute values of the configured size: many backends
truncate or drop over-limit attributes at ingest, and a dropped span is
lost from the audit trail entirely.

## Deployment modes

The audit trail differs slightly depending on the sign-in path. With
either sign-in, each file a user attaches produces a `file.upload` span
whenever your collector receives spans, and `agent.query` carries the
MCP connection counts.

The add-in takes the MCP connection counts and the three `mcp.fetch_*`
attributes when it finishes loading the connectors of the user's Claude
account. The counts cover every MCP server that is connected or has
failed at that moment, including servers from your deployment's
configuration. On a third-party platform
connection, including one that your organization manages from the
Enterprise Admin Console, the add-in does not load a Claude account's
connectors, so the counts read 0 even while MCP servers from your
deployment's configuration are connected.

**Claude Enterprise (OAuth):** prompts, tool inputs and outputs, and
document URLs, plus user identity (`user.email`, `user.account_uuid`,
`organization.id`).

**Direct provider (Bedrock, Vertex AI, Foundry, gateway):** core audit
trail with prompts, tool inputs and outputs, and document URLs. No
Claude user identity unless members sign in through the Enterprise Admin
Console.
[Reconstruct a user session](#reconstruct-a-user-session) describes how
to attribute activity to a user.

## Span reference

Each user turn produces up to six span types. `agent.query` is the
root, and `agent.stream` and `agent.compaction` are its children.
`agent.tool_execution` is a child of `agent.stream`, or of `agent.query`
when the tool starts after its model call has ended. A PowerPoint slide
worker's tool call is a child of the `agent.tool_execution` span of its
`delegate_slides` call.
`agent.subagent_stream` is usually a child of the `agent.tool_execution`
span of the tool that made the request, which for a PowerPoint slide
worker is the `delegate_slides` span. `file.upload` arrives as a
separate root span.

`agent.query`, `agent.stream`, `agent.tool_execution`, and
`agent.compaction` each carry `agent.surface`, `agent.vendor`, and
`session.id`, so each can be filtered on its own. With a Claude account
or Claude for Government sign-in, they also carry `user.email`,
`user.bucket`, `user.account_uuid`, and `organization.id`.
`agent.subagent_stream` carries none of these. `file.upload`
carries `session.id` and, with one of those sign-ins, `user.email`;
correlate it to a turn by `session.id` and timestamp, since it has its
own trace ID.

The attribute tables use three marks:

* *content*: the attribute carries user-generated data.
* *Claude sign-in only*: the attribute is sent only when users sign in
  with a Claude account or a Claude for Government sign-in. Members who
  sign in through the Enterprise Admin Console also get `user.email`,
  `user.bucket`, and `user.account_uuid`, and no other attribute with
  this mark. Claude for Government sign-ins never get
  `org.rate_limit_tier`.
* *managed settings document only*: the attribute is sent only to a
  collector delivered by an administrator-managed settings document, and
  only when the administrator selected the attribute's category, as
  described under [What the collector receives](#what-the-collector-receives).

### Resource attributes

These are set on every span and log record. A deployment configured
through a manifest, ID token claims, or a bootstrap endpoint can add its
own with the
[`otlp_resource_attributes` key](#label-spans-with-resource-attributes).

| Attribute | Description |
| - | - |
| `service.name` | Fixed value `office-agent` |
| `service.version` | Fixed value `1.0.0`. Use `git.sha` to identify the build |
| `git.sha` | Build commit |

### agent.query

Root span, one per user turn, sent when the turn ends. SpanKind `INTERNAL`.

| Attribute | Description |
| - | - |
| `agent.surface` | `sheet`, `doc`, `slide`, or `mail` |
| `agent.vendor` | `m`, for Microsoft |
| `user.message` *content* | User prompt, truncated per the attribute cap |
| `user.message_chars` | Pre-truncation length of the prompt |
| `session.id` | Random identifier the add-in generates when the task pane loads. A new one replaces it when the chat is cleared, for example when the user starts a new chat, deletes all chats, or signs out. Opening an earlier chat from the history list keeps it, so one value can cover several chats |
| `document.url` *content* | URL of the open Office document |
| `agent.selected_model` | Model selected for the session |
| `office.platform` | `PC`, `Mac`, `OfficeOnline`, `iOS`, `Android`, or `Universal` |
| `office.version` | Office build number |
| `user.email` *Claude sign-in only* | User email |
| `user.bucket` *Claude sign-in only* | A whole number from 0 to 29 that the add-in computes from a SHA-256 hash of the user's email, for approximate counts of users. The same email address always gives the same number. Different users can share a number, and the email cannot be worked out from it |
| `user.account_uuid` *Claude sign-in only* | Claude account UUID |
| `organization.id` *Claude sign-in only* | Claude organization UUID |
| `org.rate_limit_tier` *Claude sign-in only* | Subscription tier |
| `org.type` *Claude sign-in only* | The plan type of the user's Claude organization, such as `claude_team` or `claude_enterprise`. With a Claude for Government sign-in, the fixed value `external_gateway` |
| `mcp.configured_count` | MCP servers connected or failed when the add-in finished loading the connectors of the user's Claude account, including servers from your deployment's configuration. 0 on a third-party platform connection, including one managed from the Enterprise Admin Console |
| `mcp.connected_count` | Of the servers in `mcp.configured_count`, those that were connected |
| `mcp.failed_count` | Of the servers in `mcp.configured_count`, those that had failed to connect |
| `mcp.fetch_status` | How the add-in's reading of the list of the user's Claude account connectors ended, in the load that `mcp.configured_count` describes: `success`, `error`, `timeout`, `no_auth`, or `not_attempted` |
| `mcp.fetch_duration_ms` | Time the add-in spent reading that list, in milliseconds. The add-in reads the list in pages of up to 100 connectors, so the time can cover several requests. About 0 when `mcp.fetch_status` is `no_auth`, since no request is sent. Absent when `mcp.fetch_status` is `not_attempted` |
| `mcp.fetch_http_status` | HTTP status of the last response the add-in received while reading that list. With `error` or `timeout` it can be 200, from an earlier page of the list or from a response the add-in could not read. Absent when `mcp.fetch_status` is `not_attempted` or `no_auth`, and when no response arrived |
| `file.upload.count` | Files attached to the turn |
| `file.upload.image_count` | Of those files, images: MIME type `image/*` |
| `file.upload.document_count` | Of those files, documents: `application/pdf`, `application/json`, `application/xml`, any `text/*` type, and any MIME type that contains `document`, `spreadsheet`, or `presentation`, such as those of .docx, .xlsx, and .pptx files. Any other type, such as `application/msword` or `application/vnd.ms-excel`, counts under `file.upload.other_count` |
| `file.upload.other_count` | Of those files, all others |
| `file.upload.total_bytes` | Total uploaded bytes |
| `error.name` | Exception class name, on failure |
| `agent.query_phase` | Phase at failure, on failure |
| `sandbox.function_freeze` | `on` or `off`: whether an extra protection for the scripts Claude runs was active in this task pane. `off` needs no action. Not set until the task pane has run its first script |

`mcp.fetch_status` takes one of five values:

* **success**: the add-in read the list.
* **error**: a request for the list was refused or failed.
* **timeout**: a response took more than 5 seconds.
* **no\_auth**: the add-in had no Claude sign-in token to send.
* **not\_attempted**: the load that `mcp.configured_count` describes had not
  finished by the end of the turn, or the add-in does not load the
  connectors of the user's Claude account, as on a third-party platform
  connection, including one managed from the Enterprise Admin Console.

### agent.stream

One span per model API call of the main conversation, child of
`agent.query`. SpanKind `CLIENT`. The model requests that tools make by
themselves, which the `agent.subagent_stream` section below lists, have
that span instead. Some others, such as the check of a memory before it
is saved, have no span.

| Attribute | Description |
| - | - |
| `model` | Model ID used |
| `max_tokens` | Maximum output tokens requested |
| `agent.message_count` | Messages in the conversation at stream start |
| `input_tokens` | Input tokens billed |
| `output_tokens` | Output tokens billed |
| `cache_read_tokens` | Tokens served from prompt cache |
| `cache_creation_tokens` | Tokens written to prompt cache |
| `stop_reason` | `end_turn`, `tool_use`, `max_tokens`, and similar |
| `request_id` | The `id` field of the message the provider returned for this call. It is not the `request-id` response header. Absent when the call fails |
| `response` *content, managed settings document only* | Text of Claude's reply (its text blocks), truncated per the attribute cap |
| `response_chars` *managed settings document only* | Full reply length in characters, sent with `response` |
| `error.name` | On failure, the exception class name (`APIUserAbortError` when the user stops the call; `Aborted` when the add-in abandons the call to retry it, because the conversation was reset, or because the task pane closed or reloaded) |

The add-in requests prompt caching on every call. Cache token attributes
are set from the provider's response and omitted when the provider does
not return them.

### agent.tool\_execution

At most one span per tool call. Its parent is the `agent.stream` span of
the model call that requested the tool, or `agent.query` when the tool
starts after that model call has ended. A PowerPoint slide worker's call
has another parent, described below. SpanKind `INTERNAL`. This is the
primary record of what the model did to the document.

In Claude for PowerPoint, with a Claude account sign-in, Claude can build
several slides at once with `delegate_slides`. Each tool call that the
add-in runs or refuses for a slide worker has a span of this type too.
Its parent is the span of the `delegate_slides` call. It carries no
`tool.accept_decision`: a worker's call never asks for approval, and the
one decision that covers the workers' edits is recorded on the
`delegate_slides` span. When the call succeeds, its `tool.output` holds
the text that the worker received, without pictures. Its duration
includes any wait behind the worker's earlier edits and checks of the
same slide, and it has no `tool_run` event.

A call that the add-in refuses because it names another slide carries
`tool.error_type` `blocked`, and one that names a tool outside the
worker's set carries `unknown_tool`. A call that the add-in drops without
running has no span: one in a reply that is cut off at its length limit,
that arrives after the worker's last look at its slide, after Stop, or
after the worker's time limit, or that also holds a tool that the model
provider runs.

Other tool calls have no span of this type either. They show only as the
`agent.subagent_stream` spans of the model requests that made them. A
slide worker that starts a web search, a web fetch, a tool search, or
code execution is stopped when the reply that holds that call arrives,
and the call has no span. A web search that the check behind Word's
`explain_edits` tool runs has no span either.

| Attribute | Description |
| - | - |
| `tool_name` | Tool identifier, for example `get_cell_ranges` or `execute_office_js`. MCP connector tools are recorded as `mcp_tool`. Any other name that is not one of the add-in's own tools is recorded as `unknown_tool` |
| `tool.id` | Unique invocation ID |
| `tool.caller` | `direct` for tools the add-in runs, or `server_tool` for tools the model provider runs |
| `tool.owner` | `first_party` for built-in tools, or `third_party` for MCP connector tools |
| `tool.read_write` | `read` or `write`. For `execute_office_js` and the other tools listed under `deferred` below, the value follows the permission mode and not what the tool does: `write` in "Ask before edits" and "Accept all edits" mode, `read` in "Skip all permissions" mode |
| `tool.accept_decision` | Whether the add-in required the user's approval before it started the tool: `manual`, `auto_accept`, or `deferred`. Not set when `tool.caller` is `server_tool`, or on a PowerPoint slide worker's call |
| `tool.input` *content* | Serialized tool input, truncated per the attribute cap. For `web_search` and `tool_search_tool_bm25`, the `query`. For `web_fetch`, the `url_host` and the full `url`, including any query string, without a user name, a password, or the part after `#`, and with the values of the seven query parameters that [What the collector receives](#what-the-collector-receives) names replaced by `REDACTED`. For text that is not an `http` or `https` address, no `url` and the `url_host` `unknown`. Web fetch and tool search run only with a Claude account sign-in |
| `tool.success` | Boolean |
| `tool.output` *content* | Serialized tool output, truncated per the attribute cap. For `web_search`, the number of results and the API's error code, or `ok`. For `web_fetch`, that code, the host, and the length of the page's data in characters, which for a PDF is the length of its base64 text. For `tool_search_tool_bm25`, the number of results |
| `tool.output_chars` | Full output length in characters |
| `tool.error_type` | Error classification, on failure |
| `tool.office_error_code` | Error code from Microsoft's Office.js API, set mainly on failed `execute_office_js` calls, for example `PropertyNotLoaded` or `InvalidArgument`. The add-in records a code it does not recognize as `other`. Absent when the error has no such code, such as a JavaScript error in the script. `blob_not_found` is the add-in's own code, for a script that tried to attach an image but had none |
| `tool.office_error_location` | `chart` if Office.js reports that a failed call's error came from a chart object, otherwise `other`. Absent when Office.js reports no location |
| `sandbox.function_freeze` | `on` or `off`: whether an extra protection for the scripts Claude runs was active in this task pane. `off` needs no action. Not set until the task pane has run its first script |
| `tool.script_mentions_charts` | Boolean. Whether the script of an `execute_office_js` call contains `.charts`, the Office.js property that holds a worksheet's charts. Set when the span starts, so some calls that the user declines carry it too. Sheet surface only |

The add-in sets `tool.accept_decision` when the tool starts. The value
records whether the add-in required the user's approval at that moment.
It does not record whether an approval card was shown, before or during
the run, or what the user answered.

* **manual**: the add-in required the user's approval before the tool
  ran. If the user declined, or pressed Stop before answering, the span
  carries `tool.success` `false` and `tool.error_type` `user_rejected`.
* **auto\_accept**: the add-in required no approval when the tool started.
  This is the value for most tools that only read, for most built-in
  edit tools while the permission mode is "Accept all edits" or "Skip
  all permissions", and for a connector tool after the user chose to
  always allow that connector's tools.
* **deferred**: the add-in required no approval when the tool started,
  and the tool is one of six that the add-in does not hold for approval
  before they start: `execute_office_js`, which runs a script Claude
  wrote, `store_blob`, and Outlook's `present_draft_email`,
  `present_draft_event`, `set_appointment_recurrence`, and
  `update_writing_style`.

Of the `deferred` tools, `execute_office_js` asks only if its script
reaches a step that needs approval, for example a change to the document
in "Ask before edits" mode or a mailbox search the user has not yet
allowed, so it can finish without showing an approval card.
`set_appointment_recurrence` and `update_writing_style` ask before they
write. The other three never ask. When the user declines an approval
card during the run, the call usually ends with `tool.success` `false`
and `tool.error_type` `user_rejected`.

The six tools are usually recorded as `deferred` in both "Ask before
edits" and "Accept all edits" mode, whether or not they change anything.
A script that only reads is `deferred` too. In "Skip all permissions"
mode they are usually recorded as `auto_accept`. They can still ask
there: `execute_office_js` before a mailbox search the user has not yet
allowed or a step the add-in treats as a security risk, and
`set_appointment_recurrence` and `update_writing_style` before they
write.

To see every script Claude ran, including the ones that changed the
document, filter on `tool_name` `execute_office_js`. A filter or alert
on `auto_accept` alone misses every script in the first two modes.

`auto_accept` tools can ask during the run too. Examples are
`update_instructions`, which changes the user's saved instructions, and
`update_setting`, which changes a setting such as web search. When the
user declines one of those changes, the span still carries
`tool.success` `true`, and `tool.output` holds the outcome.

### agent.subagent\_stream

One span per model request that one of these makes by itself:

* the visual check of a slide or a document
* each request of a PowerPoint slide worker
* the check behind Word's `explain_edits` tool

Its parent is the `agent.tool_execution` span of the tool call that
started it. For a slide worker's requests and visual checks, that is the
`delegate_slides` span, not the span of the worker's own call. When
several tools are running and the add-in cannot tell which one made the
request, it is a root span with a trace ID of its own. SpanKind
`CLIENT`.

| Attribute | Description |
| - | - |
| `model` | Model ID used |
| `max_tokens` | Maximum output tokens requested |
| `input_tokens` | Input tokens billed |
| `output_tokens` | Output tokens billed |
| `cache_read_tokens` | Tokens served from prompt cache |
| `cache_creation_tokens` | Tokens written to prompt cache |
| `stop_reason` | As on `agent.stream` |
| `error.name` | Exception class name, on failure |

A request that completes carries `model`, `input_tokens`, and
`output_tokens`. Which of the other attributes it carries depends on the
tool.

### agent.compaction

One span per automatic conversation summarization when context nears
the window limit, child of `agent.query`. SpanKind `CLIENT`. Also
carries `office.platform` and `office.version` beside the identity
attributes the other `agent.*` spans carry.

| Attribute | Description |
| - | - |
| `compaction.pre_tokens` | Token count before summarization |
| `compaction.post_tokens` | Token count after summarization |
| `compaction.tokens_saved` | Delta |
| `compaction.success` | Boolean |
| `compaction.trigger` | `reactive` when the request was too long, `proactive` when the summary ran ahead of that |

### file.upload

One span per uploaded file, emitted as its own root span rather than
under `agent.query`. SpanKind `CLIENT`. Sent with either sign-in. Also
carries `session.id` and, with a Claude account or Claude for Government
sign-in, `user.email`. Correlate to the turn by `session.id` and
timestamp.

| Attribute | Description |
| - | - |
| `file.upload.size_bytes` | File size |
| `file.upload.mime_type` | MIME type |
| `file.upload.file_id` | Anthropic Files API identifier. When the file stays in the add-in instead, `local_` followed by a random UUID. Absent when the upload fails |
| `file.upload.success` | Boolean |

## Span events

Spans carry timestamped events for lifecycle transitions:

* `agent.query`: `exception`, `file_upload`
* `agent.stream`: `first_token`, `stream_complete`, `stream_error`
* `agent.tool_execution`: `tool_init`, `tool_run`, `tool_result`, `tool_error`
* `agent.subagent_stream`: `exception`, when a slide's visual check or a slide worker's request fails. A failed request of another kind shows only as `error.name` and an error status
* `agent.compaction`: `compaction_start`, `compaction_complete`, `compaction_error`
* `file.upload`: `exception`

Each `file_upload` event on `agent.query` describes one file attached to
the turn and carries three attributes:

| Attribute | Description |
| - | - |
| `file_id` | The same value as [`file.upload.file_id`](#file-upload) on that file's `file.upload` span |
| `mime_type` | The file's MIME type. It can differ from `file.upload.mime_type`, which records the type the browser reported before the upload |
| `content_category` | `image`, `document`, or `other`, by the same rules as `file.upload.image_count`, `file.upload.document_count`, and `file.upload.other_count` |

Every collector that receives spans gets these three attributes,
whichever [content categories](#what-the-collector-receives) it
receives.

One counter also appears as a span event. `office_agent.token.usage` is
emitted on each `agent.stream` span whose call completes, once for each
token type with a nonzero count, with `token_usage.type` (`input`,
`output`, `cacheRead`, or `cacheCreation`), `token_usage.model`, and
`token_usage.token_count`. A collector that receives only some content
categories gets this event without its attributes. The same counts are
on the `agent.stream` span as `input_tokens`, `output_tokens`,
`cache_read_tokens`, and `cache_creation_tokens`.

The add-in's other counters, such as the Excel cell-edit collision count
and the Word document-edit counts, are not sent to custom collectors and do
not appear on spans.

## Reconstruct a user session

The span tree produces an ordered record of each turn's prompt and of
the tool calls that have `agent.tool_execution` spans, in both
deployment modes. When closing or reloading the pane cuts a turn off,
its `agent.query` span usually still arrives, with an error status. If it
does not, as [What the collector receives](#what-the-collector-receives)
explains, the prompt is missing and the turn's other spans name a parent
that never arrives. For the setups described under
[Set up the collector](#set-up-the-collector), it does not include the
text of Claude's replies. It also leaves out the clarifying questions
that Claude asks the user with answer choices, and the user's answers.

For Claude Enterprise deployments, filter `agent.query` spans by
`user.email` or `user.account_uuid` and `session.id`, order them by
timestamp, and read `user.message` and `document.url` for each turn.
Then follow each `agent.query` span's trace ID to its
`agent.tool_execution` descendants, ordered by timestamp, to see what
was attempted (`tool.input`), the result (`tool.output`), and whether
the add-in required the user's approval before the tool started
(`tool.accept_decision`).

For direct-provider deployments, filter `agent.query` spans by
`session.id` to isolate one session, and use `document.url` to identify
the file. Per-turn reconstruction then follows the same trace-ID walk.

Where users sign in with neither a Claude account nor a Claude for
Government sign-in, the spans do not name the user. The add-in does not
send `session.id` to your model provider,
gateway, bootstrap endpoint, or identity provider, so their logs cannot
be joined on it. The chat's model requests carry a different
identifier: the `session_id` key inside `metadata.user_id` holds an ID
the add-in keeps for each saved chat, which does not match
`session.id`.

To attribute a session to a user, take `request_id` from one of its
completed `agent.stream` spans and look for the same message `id` in the
logs of the service the add-in calls: your gateway, or your cloud
provider when the add-in connects to it directly. The response is
streamed, and the `id` arrives near the start of the stream, in the
`message_start` event. This works only if those logs record that `id`
and identify each user, which a gateway token shared by all users does
not do by itself.
