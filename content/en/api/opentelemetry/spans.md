---
title: OpenTelemetry span reference
url: https://platform.claude.com/docs/en/api/opentelemetry/spans
description: The OpenTelemetry spans and span attributes that the Claude API and the Anthropic SDK emit.
featureMetadata:
  topic:
    title: OpenTelemetry
    url: https://platform.claude.com/docs/en/manage-claude/opentelemetry
  status: stable
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-mythos-5
    - claude-mythos-preview
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
    - claude-sonnet-5
    - claude-haiku-5-5
    - claude-haiku-4-5-20251001
    - claude-opus-4-8
    - claude-opus-4-7
    - claude-opus-4-6
    - claude-sonnet-4-6
    - claude-opus-4-5-20251101
  supportedPlatforms:
    Claude API: stable
    Amazon Bedrock: stable
    Amazon Bedrock (bedrock-runtime): stable
    Claude Platform on AWS: stable
    Claude Models on Google Cloud (Anthropic managed): stable
    Claude Models on Google Cloud (Google managed): stable
    Microsoft Foundry: stable
---

To get spans, see [Set up OpenTelemetry with the Anthropic SDK](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk) and [Set up OpenTelemetry with the Claude API](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api).

## Span names and kinds

| Property | SDK spans | API spans |
| ----- | ----- | ----- |
| `service.name` | The application’s `service.name` | `claude-platform` |
| Instrumentation scope | `com.anthropic.sdk.<language>` or `com.anthropic.sdk.cli`, plus `.<platform>` on a cloud platform’s client, with the package’s version | `com.anthropic.claude-platform` |
| Span kind | `CLIENT` on the span for a request, `INTERNAL` otherwise | `SERVER` on the span for a request, `CLIENT` on an [MCP client span](https://platform.claude.com/docs/en/api/opentelemetry/spans#mcp-client-spans), `INTERNAL` otherwise |

* **Spans for requests** have the name of the request’s API method: `anthropic.` followed by the method’s path in the API reference, with dots instead of slashes and without `beta`. For example, `client.beta.sessions.events.send()` (csharp, go: `client.Beta.Sessions.Events.Send()`; java: `client.beta().sessions().events().send()`; php: `$client->beta->sessions->events->send()`; ruby: `client.beta.sessions.events.send_()`) sends a request to [send session events](https://platform.claude.com/docs/en/api/beta/sessions/events/send), and its spans have the name [`anthropic.sessions.events.send`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-sessions-events-send).
* **Tool spans** have a fixed name, a space, and the tool name, for example [`anthropic.tool_use bash`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-tool-use-anthropic-mcp-tool-use-and-anthropic-custom-tool-use).

## Span status

* **`OK`:** The step completed.
* **`ERROR`:** The step failed.
* **Unset:** The step stopped without completing or failing, for example when the application sent a [`user.interrupt`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_user_interrupt_event) event.

A stream’s span ends when the stream ends. If the application closes the stream before the API does, the span’s status is unset. If the API closes the stream without a failure, the API span is `OK`. The SDK span for a stream that never completes, such as [`anthropic.sessions.events.stream`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-sessions-method), has the status unset, or `ERROR` if the stream fails.

## Attributes

Attributes use the [OpenTelemetry semantic conventions for generative AI](https://github.com/open-telemetry/semantic-conventions-genai) (`gen_ai.*`) where one exists. Anthropic attributes start with `anthropic.`. The spans follow the conventions at commit [`e57c543b`](https://github.com/open-telemetry/semantic-conventions-genai/tree/e57c543b4889619eb2a05702471937db5119165d) of September 24, 2026. The conventions are still in development.

### Common attributes

Spans can have the following attributes:

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `gen_ai.provider.name` | `string` | The platform that serves the request: `aws.bedrock` on Amazon Bedrock, including [Amazon Bedrock (`bedrock-mantle`)](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock), `gcp.vertex_ai` on Claude Models on Google Cloud (Google managed), and `anthropic` everywhere else. On every span. |
| `anthropic.organization.id` | `string` | The organization ID. |
| `anthropic.workspace.id` | `string` | The ID of the workspace that the work runs in. |
| `user.id` | `string` | Your end user’s ID, if you send one in the request’s W3C `baggage` header, as [Identify your end users](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk#identify-your-end-users) shows. It’s on the request’s API span and the API spans under it, with an [exception for turns](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-session-turn).<br />**Do not put an email address in this value.** To protect user privacy, the API drops any `user.id` that contains one. |

### Request span attributes

Every span for a request also has the following attributes, except where a description says otherwise:

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `anthropic.request.id` | `string` | The value of the `request-id` response header. |
| `http.request.method` | `string` | The request’s HTTP method, for example `POST`. |
| `http.route` | `string` | The endpoint’s path, with placeholders for its path parameters, for example `/v1/sessions/{session_id}`. |
| `http.response.status_code` | `int` | The final response’s HTTP status code. For a stream, the status code sent with the headers. Absent when there was no response. |
| `server.address` | `string` | The host that the request was sent to, for example `api.anthropic.com`. |
| `server.port` | `int` | The request URL’s port, or the default port of its scheme when the URL doesn’t have one. |
| `url.scheme` | `string` | The URL’s scheme, for example `https`. |
| `url.path` | `string` | The URL’s path, for example `/v1/messages`. |
| `url.query` | `string` | The URL’s query string, with only the query parameters that the endpoint defines. Absent when there are none. |
| `url.full` | `string` | The request’s URL. |
| `error.type` | `string` | A failed request’s [error type](https://platform.claude.com/docs/en/api/errors#http-errors), for example `rate_limit_error`.<br />**SDK:** Also the other values in [SDK spans for requests](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-resources-method).<br />**API:** `api_error` when a failure in the API ends the request or its stream without an error response. |

API spans for requests sent through a cloud platform, such as Claude Platform on AWS, don’t have `server.address`, `server.port`, or `url.full`.

### Session attributes

In a Managed Agents session, spans have the following attributes. A session’s spans can be in more than one trace, so to assemble a view of the session, such as a transcript, [group its spans by these IDs](https://platform.claude.com/docs/en/manage-claude/opentelemetry#a-managed-agents-session).

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `anthropic.session.id` | `string` | The session ID. Absent on the spans for methods that don’t act on one session, such as [`anthropic.sessions.list`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-sessions-method). |
| `gen_ai.conversation.id` | `string` | The ID of the session thread that the span belongs to. The SDK’s [`conversation_id` (typescript, java, php: `conversationId`; csharp: `ConversationId`; go: `option.WithOpenTelemetryConversationID()`) option](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk#configure-the-sdk) replaces it with your own conversation ID. Absent on SDK spans with no thread unless you set the option, and on API spans for Sessions API requests other than requests to one thread. |

### Content attributes

Attributes tagged with <Badge>Content</Badge> are only on spans with [Full content](https://platform.claude.com/docs/en/manage-claude/opentelemetry#choose-a-content-mode), from the SDK and the API alike. When this content is too large, the SDK and the API shorten it to fit the [content limits](https://platform.claude.com/docs/en/manage-claude/opentelemetry#content-limits) and set `anthropic.content.truncated` to `true`. If Anthropic’s safeguards withhold content from a response, the API’s spans don’t include that content either.

The message attributes are JSON strings in the message format of the OpenTelemetry GenAI conventions. Each Anthropic content block becomes one GenAI conventions message part, on the Messages API and in Managed Agents message events such as `agent.message`:

| Anthropic content block | GenAI conventions message part |
| ----- | ----- |
| `text` | `text` |
| `tool_use`, `server_tool_use` | `tool_call`, with `anthropic_toolset_name` for a `tool_use` block that has a `toolset_name`, such as `computer` |
| `mcp_tool_use` | `tool_call` with `anthropic_mcp_server_name` |
| `tool_result`, `mcp_tool_result`, a server tool’s result block such as `web_search_tool_result` | `tool_call_response` |
| `thinking` | `reasoning`, without the `thinking` block’s signature. Not in Managed Agents spans, because the `agent.thinking` event doesn’t include the thinking content. |
| Any other block, such as `image` | The block’s `type` with the prefix `anthropic_`, such as `anthropic_image`. The part has no other fields. |

Each Managed Agents tool use or tool result event also becomes one GenAI conventions message part:

| Managed Agents event | GenAI conventions message part |
| ----- | ----- |
| `agent.tool_use`, `agent.custom_tool_use` | `tool_call` |
| `agent.mcp_tool_use` | `tool_call` with `anthropic_mcp_server_name` |
| `user.tool_result`, `user.custom_tool_result`, `agent.tool_result`, `agent.mcp_tool_result` | `tool_call_response` |

### Token usage

The spans that have the following attributes say so in their sections. The values are for the span’s own step, for example the request or the model request. To count each token once, see [how to count tokens in the guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry#count-tokens).

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `gen_ai.usage.input_tokens` | `int` | The input tokens, cache reads and writes included. |
| `gen_ai.usage.output_tokens` | `int` | The output tokens. |
| `gen_ai.usage.cache_write.input_tokens` | `int` | The tokens written to the prompt cache. |
| `anthropic.usage.cache_creation.ephemeral_5m_input_tokens` | `int` | The tokens written to the 5-minute cache. Only on the spans for Messages API requests. On a streaming response’s SDK span, only the tokens written before the first output token. |
| `anthropic.usage.cache_creation.ephemeral_1h_input_tokens` | `int` | The tokens written to the 1-hour cache. Only on the spans for Messages API requests. On a streaming response’s SDK span, only the tokens written before the first output token. |
| `gen_ai.usage.cache_read.input_tokens` | `int` | The tokens read from the prompt cache. |

For a Messages API request, the token counts can differ between the API spans and the SDK span:

* **API spans:** The token counts can include tokens that aren’t billed. For example, a [refusal before any output](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/pricing) isn’t billed in some categories, but its span still has its tokens. The counts are kept even when the application cancels the request.
* **SDK span:** The token counts are the ones that the response reports. For a failed or canceled request, they can be lower than on the API span, or absent.

## Spans

A span can come from the SDK in the application or from the API, so each span in this reference lists its sources. Descriptions that start with **Messages API:** or **Managed Agents:** are for that product’s spans. Attribute descriptions that start with a source, such as **SDK:** or **API:**, are for that source’s spans.

### `anthropic.messages.create`

* **Source:** The SDK and the API.

* **Kind:** `CLIENT` from the SDK, `SERVER` from the API.

* **Parent of the SDK span:** The span that is current in the application when it calls the method. If no span is current, there’s no parent.

* **Parent of the API span:** The span in the request’s `traceparent` header, which is the SDK span when the request comes from the SDK. Without the header, the API span has no parent. See [how to send the `traceparent` header](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#connect-api-spans-to-your-own-traces).

* **Children of the SDK span:** The API span for that request.

* **Children of the API span:**

  * [`anthropic.model_request`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-model-request) spans.
  * A [tool span](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-tool-use-anthropic-mcp-tool-use-and-anthropic-custom-tool-use) for each use of a server tool or an MCP connector tool that the API runs in the request.
  * [MCP client spans](https://platform.claude.com/docs/en/api/opentelemetry/spans#mcp-client-spans), except those for tool calls.
  * An [`anthropic.compaction`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-compaction) span for each compaction.

The SDK emits this span for each Messages request, streamed or not.

The API emits this span for each [`POST /v1/messages`](https://platform.claude.com/docs/en/api/messages/create) request that it authenticates.

The API emits one span for a request, even when a [fallback model](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback) serves it.

The span has the [request span attributes](https://platform.claude.com/docs/en/api/opentelemetry/spans#request-span-attributes) and the [token usage attributes](https://platform.claude.com/docs/en/api/opentelemetry/spans#token-usage). The SDK span also has the attributes of every [SDK span for a request](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-resources-method).

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `gen_ai.operation.name` | `string` | `chat` |
| `gen_ai.request.model` | `string` | The request’s [`model`](https://platform.claude.com/docs/en/api/messages/create#create.model). |
| `gen_ai.response.id` | `string` | The response’s [`id`](https://platform.claude.com/docs/en/api/messages/create#message). |
| `gen_ai.response.model` | `string` | The model that served the request. It differs from the requested model when the request uses a model alias, or when a [fallback model](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback) served the request. |
| `anthropic.message.stop_reason` | `string` | The response’s [`stop_reason`](https://platform.claude.com/docs/en/api/messages#stop_reason), for example `end_turn`. |
| `anthropic.message.stop_details.category` | `string` | The response’s refusal category, [`stop_details.category`](https://platform.claude.com/docs/en/api/messages#refusal_stop_details.category), for example `cyber`. |
| `anthropic.response.service_tier` | `string` | The service tier that served the request: the response’s [`usage.service_tier`](https://platform.claude.com/docs/en/api/messages#usage). See [how requests get assigned tiers](https://platform.claude.com/docs/en/api/service-tiers#how-requests-get-assigned-tiers). |
| `gen_ai.response.time_to_first_chunk` | `double` | Only on a streaming response’s spans. The seconds to the stream’s first `content_block_delta` event, if it has one. |
| `gen_ai.usage.reasoning.output_tokens` | `int` | The thinking tokens, which are part of the output tokens. Absent when the thinking tokens aren’t counted separately from the other output tokens, for example on a model whose responses don’t have details for the output tokens. |
| `anthropic.usage.compaction.input_tokens` | `int` | Input tokens of the request’s [compactions](https://platform.claude.com/docs/en/build-with-claude/compaction), including cache reads and writes. Not part of `gen_ai.usage.input_tokens`. Absent when the request has no compaction. |
| `anthropic.usage.compaction.output_tokens` | `int` | Output tokens of the request’s compactions. Not part of `gen_ai.usage.output_tokens`. Absent when the request has no compaction. |
| `gen_ai.request.max_tokens` | `int` | The request’s [`max_tokens`](https://platform.claude.com/docs/en/api/messages/create#create.max_tokens). |
| `gen_ai.request.stream` | `boolean` | `true` when the request sets [`stream: true`](https://platform.claude.com/docs/en/api/messages/create#create.stream). Absent otherwise. |
| `gen_ai.request.reasoning.level` | `string` | The [`effort`](https://platform.claude.com/docs/en/api/messages/create#create.output_config.effort) in the request’s [`output_config`](https://platform.claude.com/docs/en/api/messages/create#create.output_config). Absent when the request doesn’t set it. |
| `gen_ai.output.type` | `string` | `json` when the request sets the output format to JSON. Absent otherwise. |
| `anthropic.request.service_tier` | `string` | The request’s [`service_tier`](https://platform.claude.com/docs/en/api/messages/create#create.service_tier). Absent when the request doesn’t set it. |
| `anthropic.thinking.type` | `string` | The request’s [`thinking.type`](https://platform.claude.com/docs/en/api/messages/create#create.thinking). Absent when the request doesn’t set it. |
| `anthropic.thinking.budget_tokens` | `int` | The [`budget_tokens`](https://platform.claude.com/docs/en/api/messages#thinking_config_enabled.budget_tokens) in the request’s [`thinking`](https://platform.claude.com/docs/en/api/messages/create#create.thinking) object. Absent when the request doesn’t set it. |
| `anthropic.beta` | `string[]` | The beta names in the request’s [`anthropic-beta`](https://platform.claude.com/docs/en/api/beta/messages/create#create.betas) header. |
| `gen_ai.system_instructions` | `string` | <Badge>Content</Badge> A JSON string that follows the OpenTelemetry [`SystemInstructions`](https://github.com/open-telemetry/semantic-conventions-genai/blob/e57c543b4889619eb2a05702471937db5119165d/model/gen-ai/gen-ai-system-instructions.json) schema. The request’s [`system`](https://platform.claude.com/docs/en/api/messages/create#create.system) prompt. |
| `gen_ai.input.messages` | `string` | <Badge>Content</Badge> A JSON string that follows the OpenTelemetry [`InputMessages`](https://github.com/open-telemetry/semantic-conventions-genai/blob/e57c543b4889619eb2a05702471937db5119165d/model/gen-ai/gen-ai-input-messages.json) schema. The request’s [`messages`](https://platform.claude.com/docs/en/api/messages/create#create.messages). |
| `gen_ai.output.messages` | `string` | <Badge>Content</Badge> A JSON string that follows the OpenTelemetry [`OutputMessages`](https://github.com/open-telemetry/semantic-conventions-genai/blob/e57c543b4889619eb2a05702471937db5119165d/model/gen-ai/gen-ai-output-messages.json) schema. The response’s [`content`](https://platform.claude.com/docs/en/api/messages/create#message), as one `assistant` message.<br />**SDK:** On a stream, only when the application reads the stream as [Tracing a stream](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk#trace-a-stream) describes.<br />**API:** On a stream that fails or that the application stops, only when the API had already finished the response. |
| `gen_ai.request.stop_sequences` | `string[]` | <Badge>Content</Badge> The request’s [`stop_sequences`](https://platform.claude.com/docs/en/api/messages/create#create.stop_sequences). |

A request’s spans don’t have the response’s server tool usage counts, such as `web_search_requests`. Instead, the API emits a [tool span](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-tool-use-anthropic-mcp-tool-use-and-anthropic-custom-tool-use) for each use of a server tool.

### `anthropic.messages.create` for a request in a Message Batch

The same as the API’s [`anthropic.messages.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-create) span, except for the following differences and additional attributes:

* **Source:** The API, when it processes a request in a [Message Batch](https://platform.claude.com/docs/en/build-with-claude/batch-processing).
* **Parent:** None.
* **Absent attributes:** `user.id`, `anthropic.request.service_tier`, and the [request span attributes](https://platform.claude.com/docs/en/api/opentelemetry/spans#request-span-attributes) other than `error.type`.

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `anthropic.message.batch.id` | `string` | The ID of the batch that the request is in. |
| `anthropic.message.batch.request.custom_id` | `string` | The request’s [`custom_id`](https://platform.claude.com/docs/en/api/messages/batches/create#create.requests.custom_id), which also labels the request’s entry in the batch’s results. |

The API can process a request more than once, so a request can have more than one span, each in its own trace. If an attempt fails and the API retries it, that attempt’s span can have the status `ERROR` even though the request succeeds later. The batch’s results have each request’s outcome. With [Full content](https://platform.claude.com/docs/en/manage-claude/opentelemetry#choose-a-content-mode), only the trace for the attempt that produces the result has the reply and the content on tool spans.

A large batch can send many spans. If your destination can’t keep up, the API drops these spans before the spans for your other requests. To turn off these spans for a batch, send its create request with a [`traceparent` header](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#connect-api-spans-to-your-own-traces) with the sampled flag off, for example `traceparent: 00-4bf92f3577b34da6a3ce929d0e0e4736-00f067aa0ba902b7-00`. In the SDK, the flag follows your sampler.

### `anthropic.chat.completions.create`

The same as the API’s [`anthropic.messages.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-create) span, except for the following source, children, and attributes:

* **Source:** The API, for each authenticated request to the [OpenAI-compatible endpoint](https://platform.claude.com/docs/en/cli-sdks-libraries/libraries/openai-sdk), `POST /v1/chat/completions`.
* **Children:** An [`anthropic.model_request`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-model-request) span for each model request.

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `gen_ai.response.finish_reasons` | `string[]` | The response’s `finish_reason`, for example `["stop"]`. The span has it in place of `anthropic.message.stop_reason` and `anthropic.message.stop_details.category`. |
| `anthropic.request.id` | `string` | The value of the `x-request-id` response header. |
| `gen_ai.response.time_to_first_chunk` | `double` | Only on a streaming response’s span. The seconds to the first chunk that has content or a tool use. |
| `gen_ai.output.messages` | `string` | <Badge>Content</Badge> As on `anthropic.messages.create`, with only the text and the tool uses that the endpoint returns. |

The endpoint translates your request into a Messages API request, so what this page says about Messages API requests applies here too. Other attributes that come from a field of the request or the response have the Messages API value, which can differ from what you sent or received. For example, `anthropic.thinking.type` is `adaptive` when the endpoint [converts `enabled` to adaptive thinking](https://platform.claude.com/docs/en/cli-sdks-libraries/libraries/openai-sdk#thinking-support).

### `anthropic.messages.count_tokens`

* **Source:** The SDK and the API, for [`POST /v1/messages/count_tokens`](https://platform.claude.com/docs/en/api/messages/count_tokens) requests.
* **Kind and parent:** The same as for [`anthropic.messages.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-create).
* **Children of the SDK span:** The API span for that request.
* **Children of the API span:** None.

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `gen_ai.request.model` | `string` | Only on the SDK span. The request’s model. |
| `anthropic.message.count_tokens.input_tokens` | `int` | Only on the SDK span. The token count in the response. This count isn’t usage. Don’t include it when you sum token usage. |

### `anthropic.sessions.create`

The same as [`anthropic.sessions.<method>`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-sessions-method), except for the following children and attributes:

* **Children of the SDK span:** The API span for that request.
* **Children of the API span:** The [`anthropic.session.turn`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-session-turn) span for the first turn and any retry of it, when the request has non-empty [`initial_events`](https://platform.claude.com/docs/en/api/beta/sessions/create#create.initial_events), plus [MCP client spans](https://platform.claude.com/docs/en/api/opentelemetry/spans#mcp-client-spans).

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `gen_ai.agent.id` | `string` | The ID of the agent that the session was created from. |
| `gen_ai.agent.name` | `string` | That agent’s name.<br />**SDK:** Absent when the request failed. |
| `gen_ai.request.model` | `string` | The model of that agent, which runs the primary thread.<br />**SDK:** Absent when the request failed. |
| `anthropic.session.environment.id` | `string` | The ID of the session’s environment. |

### `anthropic.sessions.events.send`

The same as [`anthropic.sessions.<method>`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-sessions-method), except for the API span’s children.

* **Children of the SDK span:** The API span for that request.
* **Children of the API span:** The [`anthropic.session.turn`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-session-turn) span for each turn that starts because of the request’s events, plus [MCP client spans](https://platform.claude.com/docs/en/api/opentelemetry/spans#mcp-client-spans).

### `anthropic.sessions.update`

The same as [`anthropic.sessions.<method>`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-sessions-method), except for the API span’s children.

* **Children of the SDK span:** The API span for that request.
* **Children of the API span:** The [`anthropic.session.turn`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-session-turn) span for each turn that resumes because the request raises or removes the [session budget](https://platform.claude.com/docs/en/managed-agents/budgets#resume-a-session-at-its-budget), plus [MCP client spans](https://platform.claude.com/docs/en/api/opentelemetry/spans#mcp-client-spans).

### `anthropic.session.turn`

A turn is the work that the agent does on a [session thread](https://platform.claude.com/docs/en/managed-agents/session-threads) for one trigger, such as a message. It starts when the thread enters the `running` state and ends when the thread leaves it. If the agent reads a new message during a turn, that turn ends and another one starts. On a thread that uses [async tools](https://platform.claude.com/docs/en/managed-agents/async-tools), the message joins the current turn instead.

* **Source:** The API, for Managed Agents sessions.

* **Kind:** `INTERNAL`.

* **Parent:** Depends on what starts the turn, as the table after this list shows.

* **Children:**

  * [`anthropic.model_request`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-model-request) spans.
  * An [`anthropic.compaction`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-compaction) span for each compaction that completes in the turn.
  * A tool span each time the API runs a tool in the turn, except in the [cases listed in the tool span section](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-tool-use-anthropic-mcp-tool-use-and-anthropic-custom-tool-use).
  * [MCP client spans](https://platform.claude.com/docs/en/api/opentelemetry/spans#mcp-client-spans), except those for tool calls.
  * An `anthropic.session.turn` span for each turn on another thread that this turn or its reply starts.
  * An [`anthropic.session.outcome_evaluation`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-session-outcome-evaluation) span for each iteration of an outcome evaluation that this turn starts.

| What starts the turn | Parent span |
| ----- | ----- |
| A request that creates a session with [`initial_events`](https://platform.claude.com/docs/en/api/beta/sessions/create#create.initial_events) | The [`anthropic.sessions.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-sessions-create) span for that request |
| An event that a request sends, such as a [`user.message`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_user_message_event) | The [`anthropic.sessions.events.send`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-sessions-events-send) span for that request. If the turn reads several messages, the span for the first message’s request. |
| A request that raises or removes the session budget | The [`anthropic.sessions.update`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-sessions-update) span for that request |
| A turn on another thread, which starts this turn or whose reply starts it | The `anthropic.session.turn` span for that turn |
| A retry after a [`session.thread_status_rescheduled`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_session_thread_status_rescheduled_event) event | The parent of the retried turn’s span |
| Anything else, such as the end of a [workflow run](https://platform.claude.com/docs/en/managed-agents/workflow-runs) | None, so the span starts a new trace |

The status is unset when a `user.interrupt` event ends the turn or when a new message ends it before the agent gives its final response.

A turn’s spans follow the [sampled flag](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#connect-api-spans-to-your-own-traces) of the request that led to the turn. The API still emits a turn that starts when a workflow run ends, even when the session’s requests had the flag off. When a new message ends a turn that the API didn’t emit, it doesn’t emit the next turn either.

A turn’s span has [`user.id`](https://platform.claude.com/docs/en/api/opentelemetry/spans#user.id) only if all of the turn’s messages have the same one. After a message with a different ID, the spans under the turn don’t have it either.

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `gen_ai.operation.name` | `string` | `invoke_agent` |
| `gen_ai.agent.id` | `string` | The ID of the agent that runs the turn’s thread. Absent on an [advisor](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration#advisor-threads) thread. |
| `gen_ai.agent.name` | `string` | That agent’s name. `anthropic.advisor` on an advisor thread. |
| `gen_ai.agent.description` | `string` | That agent’s description. Absent on an advisor thread or when the agent doesn’t have one. |
| `gen_ai.request.model` | `string` | That agent’s model. On an advisor thread, the advisor’s model. |
| `anthropic.session.turn.stop_reason` | `string` | Why the turn ended: the [`session.thread_status_idle`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_session_thread_status_idle_event) event’s [`stop_reason.type`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_session_thread_status_idle_event), for example `requires_action`. Absent when the thread didn’t go idle. |
| `error.type` | `string` | The [`error.type`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_session_error_event) of the [`session.error`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_session_error_event) event that ended the turn, if the turn failed. |
| `gen_ai.system_instructions` | `string` | <Badge>Content</Badge> A JSON string that follows the OpenTelemetry [`SystemInstructions`](https://github.com/open-telemetry/semantic-conventions-genai/blob/e57c543b4889619eb2a05702471937db5119165d/model/gen-ai/gen-ai-system-instructions.json) schema. The system prompt in effect for the turn. Only on a thread’s first turn. Absent on an advisor thread. |
| `gen_ai.input.messages` | `string` | <Badge>Content</Badge> A JSON string that follows the OpenTelemetry [`InputMessages`](https://github.com/open-telemetry/semantic-conventions-genai/blob/e57c543b4889619eb2a05702471937db5119165d/model/gen-ai/gen-ai-input-messages.json) schema. The turn’s input events: user messages and tool results, [`system.message`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_system_message_event_params) events, and messages from other threads. Absent on an advisor thread. |
| `gen_ai.output.messages` | `string` | <Badge>Content</Badge> A JSON string that follows the OpenTelemetry [`OutputMessages`](https://github.com/open-telemetry/semantic-conventions-genai/blob/e57c543b4889619eb2a05702471937db5119165d/model/gen-ai/gen-ai-output-messages.json) schema. The turn’s output events: the agent’s messages, tool uses, and tool results. |

### `anthropic.model_request`

* **Source:** The API, for Messages API requests and Managed Agents sessions.

* **Kind:** `INTERNAL`.

* **Parent:** The span of the step that makes the model request:

  * The API request’s span, such as [`anthropic.messages.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-create).
  * An [`anthropic.session.turn`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-session-turn) span.
  * An [`anthropic.compaction`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-compaction) span.
  * A [tool span](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-tool-use-anthropic-mcp-tool-use-and-anthropic-custom-tool-use) on the Messages API, if the tool calls a model, such as the [advisor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool).

* **Children:** None.

A model request is one run of a model. An API request can have several, for example one before and one after the API runs a server tool.

The span has the [token usage attributes](https://platform.claude.com/docs/en/api/opentelemetry/spans#token-usage). On an API request’s span, these attributes are the total for only the model requests directly under it.

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `gen_ai.operation.name` | `string` | `chat`. Absent when the parent is the API request’s span, which has it instead. |
| `gen_ai.request.model` | `string` | The model that the model request asks for. |
| `gen_ai.response.model` | `string` | Only on the spans for Messages API requests. The model that ran the model request. |
| `error.type` | `string` | The [error type](https://platform.claude.com/docs/en/api/errors#http-errors), if the model request failed, for example `rate_limit_error`. `api_error` if it failed without an error response.<br />**Advisor tool:** The `error_code` of the tool’s [error result](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool#error-results). |

### `anthropic.tool_use`, `anthropic.mcp_tool_use`, and `anthropic.custom_tool_use`

* **Source:** The SDK and the API.

* **Name:** `anthropic.tool_use <tool>`, `anthropic.mcp_tool_use <tool>`, or `anthropic.custom_tool_use <tool>`, where `<tool>` is the tool’s name.

* **Kind:** `INTERNAL`.

* **Parent of the SDK span:** The span that is current in the application when the tool starts, which in the Messages tool runner is the [`anthropic.messages.tool_runner`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-tool-runner) span. If no span is current, there’s no parent.

* **Parent of the API span:**

  * **Messages API:** The [`anthropic.messages.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-create) span for the request in which the API runs the tool.
  * **Managed Agents without async tools:** The [`anthropic.session.turn`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-session-turn) span for the turn in which the tool runs. For a tool use that waits for a [`user.tool_confirmation`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_user_tool_confirmation_event) event, that is the turn that starts because of the confirmation.
  * **Managed Agents with [async tools](https://platform.claude.com/docs/en/managed-agents/async-tools):** The `anthropic.session.turn` span for the turn in which the tool runs. The script that the agent writes to call its tools has no span. If the thread is `running` when it reads a `user.tool_confirmation`, no turn span starts. The tool use and its confirmation can then be in one turn span. If the confirmation takes an idle thread to `running`, it starts a turn span, even when other calls still wait on the application.
  * For a tool use from code that another tool runs, the tool span for that tool. On the Messages API, that tool is the [code execution tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool).

* **Children of the SDK span:** The spans that the tool’s code starts.

* **Children of the API span:** The spans for steps within the tool use, such as a tool span for `web_search` when code that the code execution tool runs uses it, or the [MCP client spans](https://platform.claude.com/docs/en/api/opentelemetry/spans#mcp-client-spans) for an MCP tool’s call.

The span name prefix depends on the type of tool:

* `anthropic.tool_use <tool>` is the span for each use of a [server tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools) on the Messages API or of a tool from the agent toolset of Managed Agents. The API runs the agent toolset tools, except in a [self-hosted sandbox](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk#trace-a-self-hosted-sandbox), where the environment worker runs them.
* `anthropic.mcp_tool_use <tool>` is the span for each use of an MCP tool, in the SDK, on the Messages API, and on Managed Agents. In the SDK, it’s a tool from an MCP helper that the [Messages tool runner](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-runner) or the [session tool runner](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-reference#session-tool-runner) runs. On the Messages API, the tool comes from the [MCP connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector). On Managed Agents, if the [connection to the MCP server fails](https://platform.claude.com/docs/en/managed-agents/mcp-connector#handle-connection-and-authentication-failures), the span name doesn’t include the tool name.
* `anthropic.custom_tool_use <tool>` is the span for each use of a tool that the application defines and a tool runner runs. Only the SDK emits this span.

The API doesn’t emit a tool span in the following cases:

* The model asks to use a tool that the application runs, such as a [custom tool](https://platform.claude.com/docs/en/managed-agents/tools). If a tool runner in the SDK runs the tool, the tool runner emits its span.
* **Managed Agents:** The agent uses a tool that runs in a self-hosted sandbox. The worker in the SDK, which runs the tool, emits its span. See [how to trace a self-hosted sandbox](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk#trace-a-self-hosted-sandbox).
* **Managed Agents:** The agent uses a [multiagent](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration) tool or the [advisor tool](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration#give-the-session-an-advisor).
* **Managed Agents:** The agent asks to use a tool, but the server denies the use under the [`auto` permission policy](https://platform.claude.com/docs/en/managed-agents/permission-policies#let-the-server-evaluate-each-call-with-auto), or the application denies it in a [`user.tool_confirmation`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_user_tool_confirmation_event) event.

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `gen_ai.operation.name` | `string` | `execute_tool` |
| `gen_ai.tool.name` | `string` | The tool’s name, for example `bash`. On API spans, an MCP tool’s name doesn’t have the server name. On Managed Agents, if the connection to the MCP server failed, it’s the name that the model generated and is only on spans with Full content. |
| `gen_ai.tool.call.id` | `string` | **Messages API:** The `id` of the block in which the model asked to use the tool: a [`tool_use`](https://platform.claude.com/docs/en/api/messages#tool_use_block), [`server_tool_use`](https://platform.claude.com/docs/en/api/messages#server_tool_use_block), or [`mcp_tool_use`](https://platform.claude.com/docs/en/api/beta/messages#beta_mcp_tool_use_block) block.<br />**Managed Agents:** The ID of the event in which the agent asked to use the tool: an [`agent.tool_use`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_agent_tool_use_event), [`agent.mcp_tool_use`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_agent_mcp_tool_use_event), or [`agent.custom_tool_use`](https://platform.claude.com/docs/en/api/beta/sessions/events#beta_managed_agents_agent_custom_tool_use_event) event. |
| `anthropic.mcp.server.name` | `string` | Only on the API spans for MCP tools. The name of the tool’s MCP server. On the Messages API, the [`mcp_tool_use`](https://platform.claude.com/docs/en/api/beta/messages#beta_mcp_tool_use_block) block’s [`server_name`](https://platform.claude.com/docs/en/api/beta/messages#beta_mcp_tool_use_block.server_name). |
| `anthropic.toolset.name` | `string` | The [`tool_use`](https://platform.claude.com/docs/en/api/messages#tool_use_block) block’s `toolset_name`, such as `computer`, if it has one. |
| `gen_ai.conversation.id` | `string` | The session thread ID, as [Session attributes](https://platform.claude.com/docs/en/api/opentelemetry/spans#session-attributes) describes. In the Messages tool runner, the conversation ID passed with the [`conversation_id` (typescript, java, php: `conversationId`; csharp: `ConversationId`; go: `option.WithOpenTelemetryConversationID()`) option](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk#configure-the-sdk), and absent without one. Absent on the API spans for a Messages API request. |
| `anthropic.session.id` | `string` | The session ID. Absent for a tool use outside a Managed Agents session, such as on the Messages API or in the Messages tool runner. |
| `anthropic.session.thread.id` | `string` | Only on the session tool runner’s SDK spans. The session thread ID. Absent for a tool use on the primary thread. |
| `anthropic.tool.evaluated_permission` | `string` | Only on the spans that the API emits in Managed Agents sessions. The result of evaluating the [permission policy](https://platform.claude.com/docs/en/managed-agents/permission-policies) for the tool use: `allow` or `ask`. |
| `error.type` | `string` | The error type, if the tool use failed: `tool_error` when the tool’s code raises an error or when the tool returns an error result.<br />**API:** On the Messages API, a server tool’s error result instead has its [`error_code`](https://platform.claude.com/docs/en/api/messages#web_search_tool_result_error_code), for example `max_uses_exceeded`. On Managed Agents, if the connection to the MCP server failed, `mcp_authentication_failed_error` when authentication failed, otherwise `mcp_connection_failed_error`. If the request failed during the tool use, the request’s [error type](https://platform.claude.com/docs/en/api/errors#http-errors). |
| `gen_ai.tool.description` | `string` | Only on SDK spans. The description in the tool definition. Absent when the description is empty. |
| `gen_ai.tool.type` | `string` | Only on SDK spans. `function` |
| `gen_ai.tool.call.arguments` | `string` | <Badge>Content</Badge> A JSON string that follows the OpenTelemetry [`ToolCallArguments`](https://github.com/open-telemetry/semantic-conventions-genai/blob/e57c543b4889619eb2a05702471937db5119165d/model/gen-ai/gen-ai-tool-call-arguments.json) schema. The tool use’s [`input`](https://platform.claude.com/docs/en/api/messages#tool_use_block). |
| `anthropic.tool_result.content` | `string` | <Badge>Content</Badge> A JSON string with an array of content blocks. The `content` of the tool result that goes back to the model. Also for an error result, except on Managed Agents when the connection to the MCP server failed. A string `content` becomes an array with one [`text`](https://platform.claude.com/docs/en/api/messages#text_block) block.<br />**API:** On the Messages API, when a server tool’s result `content` is one object, such as a `code_execution_result`, it becomes an array with that object. |

### MCP client spans

* **Source:** The API, for each request or notification that it sends to an MCP server through the [Messages API’s MCP connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector) or the [Managed Agents MCP connector](https://platform.claude.com/docs/en/managed-agents/mcp-connector).

* **Name:** The MCP method, for example `initialize` or `tools/list`. For a tool call, `tools/call <tool>`, where `<tool>` is the tool’s name.

* **Kind:** `CLIENT`.

* **Parent:** For a `tools/call` request and any message about it, such as its cancellation, the [`anthropic.mcp_tool_use`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-tool-use-anthropic-mcp-tool-use-and-anthropic-custom-tool-use) span for that tool use. For other messages:

  * **Messages API:** The [`anthropic.messages.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-create) span for the request.
  * **Managed Agents, during a turn:** The [`anthropic.session.turn`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-session-turn) span.
  * **Managed Agents, while a turn is starting:** The parent of that turn’s span, if it has one.
  * **Managed Agents, before the session’s first event:** The [`anthropic.sessions.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-sessions-create) span.
  * **Managed Agents, at any other time:** None.

* **Children:** None from the API. Your MCP server can [add its own spans](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#trace-context-for-mcp-servers).

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `mcp.method.name` | `string` | The MCP method, for example `tools/list`. |
| `mcp.protocol.version` | `string` | The MCP version that the API sends with the message. |
| `anthropic.mcp.server.name` | `string` | The server’s `name` in the request’s or the agent’s `mcp_servers` (java, php: `mcpServers`; csharp: `McpServers`; go: `MCPServers`). |
| `gen_ai.tool.name` | `string` | Only on a `tools/call` span. The tool’s name, as on its `anthropic.mcp_tool_use` span. |
| `jsonrpc.request.id` | `string` | The message’s JSON-RPC `id`. Absent on a notification. |
| `server.address` | `string` | The host in the server’s `url`. |
| `server.port` | `int` | The port in the server’s `url`, or the default port of its scheme. |
| `network.protocol.name` | `string` | `http` |
| `network.transport` | `string` | `tcp` |
| `rpc.status_code` | `string` | The JSON-RPC error’s `code`, if the server returned one, for example `-32602`. |
| `error.type` | `string` | If the message failed, a value from the next table. |

A failed message’s `error.type` comes from the first row that applies:

| What failed | `error.type` |
| ----- | ----- |
| The server returned a JSON-RPC error | The error’s `code`, for example `-32602` |
| The Messages API request failed first | The request’s [error type](https://platform.claude.com/docs/en/api/errors#http-errors) |
| A `tools/call` request or a message about it | `tool_error` |
| Connecting to the server or listing its tools | **Messages API:** `invalid_request_error`, or `tool_error` when the API connects for a tool use.<br />**Managed Agents:** `mcp_authentication_failed_error` if authentication failed, otherwise `mcp_connection_failed_error`. |

A `server/discover` request’s status is unset when the API then connects with `initialize` instead, even if the server returned an error.

### `anthropic.compaction`

* **Source:** The API, for Messages API requests and Managed Agents sessions.
* **Kind:** `INTERNAL`.
* **Parent:** The span of the request or turn in which the API compacts the context: [`anthropic.messages.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-create) or [`anthropic.session.turn`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-session-turn).
* **Children:** An [`anthropic.model_request`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-model-request) span for each of the compaction’s model requests.

The compaction’s model and [token usage](https://platform.claude.com/docs/en/api/opentelemetry/spans#token-usage) are on its `anthropic.model_request` spans.

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `error.type` | `string` | Only on the spans for Messages API requests. The API request’s [error type](https://platform.claude.com/docs/en/api/errors#http-errors), if it failed during the compaction. |

### `anthropic.session.outcome_evaluation`

* **Source:** The API, for Managed Agents sessions.
* **Kind:** `INTERNAL`.
* **Parent:** The [`anthropic.session.turn`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-session-turn) span for the turn that started the iteration, even if that turn ends before the iteration.
* **Children:** None.

The status is unset when the result is `interrupted` and `OK` for any other result.

The span has the four `gen_ai.usage.*` [token usage attributes](https://platform.claude.com/docs/en/api/opentelemetry/spans#token-usage).

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `anthropic.session.outcome.id` | `string` | The ID of the outcome that the iteration evaluates. |
| `anthropic.session.outcome_evaluation.result` | `string` | The iteration’s result: `satisfied`, `needs_revision`, `max_iterations_reached`, `failed`, or `interrupted`. |
| `anthropic.session.outcome_evaluation.iteration` | `int` | The iteration number. |
| `anthropic.session.outcome_evaluation.explanation` | `string` | <Badge>Content</Badge> The grader’s explanation of the result, as plain text. |

### `anthropic.messages.tool_runner`

* **Source:** The SDK.
* **Kind:** `INTERNAL`.
* **Parent:** The span that is current in the application when the loop starts, or none if no span is current.
* **Children:** The [`anthropic.messages.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-create) span for each request in the loop and the [tool span](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-tool-use-anthropic-mcp-tool-use-and-anthropic-custom-tool-use) for each tool use that the runner runs.

The span ends with the loop. If the application stops the runner, the status is unset. If a tool’s code raises an error, its tool span has the status `ERROR` and the loop continues. The span doesn’t have usage attributes, so read the usage from its [`anthropic.messages.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-create) children.

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `gen_ai.operation.name` | `string` | `invoke_agent` |
| `gen_ai.request.model` | `string` | The model of the loop’s first request. |
| `gen_ai.conversation.id` | `string` | The conversation ID passed with the [`conversation_id` (typescript, java, php: `conversationId`; csharp: `ConversationId`; go: `option.WithOpenTelemetryConversationID()`) option](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk#configure-the-sdk). Absent without one. |
| `error.type` | `string` | The [error type](https://platform.claude.com/docs/en/api/errors#http-errors) of the request that ended the loop, if the loop failed. `client_error` when the runner itself failed. |
| `gen_ai.output.type` | `string` | `json` when the requests set the output format to JSON. Absent otherwise. |

### `anthropic.messages.batches.<method>`

* **Source:** The SDK and the API, for [Message Batches API](https://platform.claude.com/docs/en/build-with-claude/batch-processing#message-batches-api) requests.
* **Kind and parent:** The same as for [`anthropic.messages.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-create).
* **Children of the SDK span:** The API span for that request.
* **Children of the API span:** None.

The SDK span also has the attributes of every [SDK span for a request](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-resources-method).

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `anthropic.message.batch.id` | `string` | The ID of the batch that the method acts on, or of the new batch for `create`. Absent on `list` and on a failed `create`. |
| `anthropic.message.batch.request_count` | `int` | Only on `create`. The number of items in the [`requests`](https://platform.claude.com/docs/en/api/messages/batches/create#create.requests) array. |

### `anthropic.sessions.<method>`

* **Source:** The SDK and the API.
* **Kind:** `CLIENT` from the SDK, `SERVER` from the API.
* **Parent of the SDK span:** The span that is current in the application when it calls the method, or none if no span is current.
* **Parent of the API span:** The span in the request’s [`traceparent` header](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#connect-api-spans-to-your-own-traces), which is the SDK span when the request comes from the SDK, or none without the header.
* **Children of the SDK span:** The API span for that request.
* **Children of the API span:** None.

The API emits an `anthropic.sessions.<method>` span for each authenticated request to an endpoint of the [Sessions API](https://platform.claude.com/docs/en/managed-agents/sessions). Requests that the platform sends on a user’s behalf, such as a message sent in the Claude Console or a session that a [scheduled deployment](https://platform.claude.com/docs/en/managed-agents/scheduled-deployments) starts, also have one, each in a new trace.

<Accordion title="Span names and endpoints">
  | Span | Endpoint |
  | ----- | ----- |
  | `anthropic.sessions.create` | [`POST /v1/sessions`](https://platform.claude.com/docs/en/api/beta/sessions/create) |
  | `anthropic.sessions.list` | [`GET /v1/sessions`](https://platform.claude.com/docs/en/api/beta/sessions/list) |
  | `anthropic.sessions.retrieve` | [`GET /v1/sessions/{session_id}`](https://platform.claude.com/docs/en/api/beta/sessions/retrieve) |
  | `anthropic.sessions.update` | [`POST /v1/sessions/{session_id}`](https://platform.claude.com/docs/en/api/beta/sessions/update) |
  | `anthropic.sessions.delete` | [`DELETE /v1/sessions/{session_id}`](https://platform.claude.com/docs/en/api/beta/sessions/delete) |
  | `anthropic.sessions.archive` | [`POST /v1/sessions/{session_id}/archive`](https://platform.claude.com/docs/en/api/beta/sessions/archive) |
  | `anthropic.sessions.events.send` | [`POST /v1/sessions/{session_id}/events`](https://platform.claude.com/docs/en/api/beta/sessions/events/send) |
  | `anthropic.sessions.events.list` | [`GET /v1/sessions/{session_id}/events`](https://platform.claude.com/docs/en/api/beta/sessions/events/list) |
  | `anthropic.sessions.events.stream` | [`GET /v1/sessions/{session_id}/events/stream`](https://platform.claude.com/docs/en/api/beta/sessions/events/stream) |
  | `anthropic.sessions.resources.add` | [`POST /v1/sessions/{session_id}/resources`](https://platform.claude.com/docs/en/api/beta/sessions/resources/add) |
  | `anthropic.sessions.resources.list` | [`GET /v1/sessions/{session_id}/resources`](https://platform.claude.com/docs/en/api/beta/sessions/resources/list) |
  | `anthropic.sessions.resources.retrieve` | [`GET /v1/sessions/{session_id}/resources/{resource_id}`](https://platform.claude.com/docs/en/api/beta/sessions/resources/retrieve) |
  | `anthropic.sessions.resources.update` | [`POST /v1/sessions/{session_id}/resources/{resource_id}`](https://platform.claude.com/docs/en/api/beta/sessions/resources/update) |
  | `anthropic.sessions.resources.delete` | [`DELETE /v1/sessions/{session_id}/resources/{resource_id}`](https://platform.claude.com/docs/en/api/beta/sessions/resources/delete) |
  | `anthropic.sessions.threads.list` | [`GET /v1/sessions/{session_id}/threads`](https://platform.claude.com/docs/en/api/beta/sessions/threads/list) |
  | `anthropic.sessions.threads.retrieve` | [`GET /v1/sessions/{session_id}/threads/{thread_id}`](https://platform.claude.com/docs/en/api/beta/sessions/threads/retrieve) |
  | `anthropic.sessions.threads.archive` | [`POST /v1/sessions/{session_id}/threads/{thread_id}/archive`](https://platform.claude.com/docs/en/api/beta/sessions/threads/archive) |
  | `anthropic.sessions.threads.events.list` | [`GET /v1/sessions/{session_id}/threads/{thread_id}/events`](https://platform.claude.com/docs/en/api/beta/sessions/threads/events/list) |
  | `anthropic.sessions.threads.events.stream` | [`GET /v1/sessions/{session_id}/threads/{thread_id}/stream`](https://platform.claude.com/docs/en/api/beta/sessions/threads/events/stream) |
</Accordion>

The span has the [session attributes](https://platform.claude.com/docs/en/api/opentelemetry/spans#session-attributes). The SDK span also has the attributes of every [SDK span for a request](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-resources-method).

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `anthropic.session.thread.id` | `string` | The ID of the session thread that the method acts on. |
| `anthropic.session.resource.id` | `string` | The ID of the session resource that the method acts on, or of the new resource for `anthropic.sessions.resources.add`. |

### `anthropic.environment.work`

* **Source:** The CLI and the SDK in Python, TypeScript, and Go.
* **Kind:** `INTERNAL`.
* **Parent:** The span that is current in the application when the environment worker or the work poller gets the work item, or none if no span is current. In `ant beta:worker poll`, the span is a root span.
* **Children:** The spans for the requests that the environment worker sends while it handles the work item and the [tool span](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-tool-use-anthropic-mcp-tool-use-and-anthropic-custom-tool-use) for each tool that it runs for the work item.

The environment worker and the work poller are the [SDK helpers](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes-reference#sdk-helpers) that claim work items in a self-hosted sandbox. They emit one `anthropic.environment.work` span for each work item, from when a poll returns the work item until its handling ends.

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `anthropic.environment.id` | `string` | The environment ID. |
| `anthropic.environment.work.id` | `string` | The work item ID. |
| `anthropic.session.id` | `string` | The ID of the session that the work item belongs to. |
| `error.type` | `string` | The `error.type` of the span for the failed request, if a request ended the handling. `client_error` for any other failure. |

### `anthropic.<resources>.<method>`

* **Source:** The SDK.
* **Kind:** `CLIENT`.
* **Parent:** The span that is current in the application when it calls the method, or none if no span is current.
* **Children:** None.

Each SDK method that sends a request and doesn’t have a section on this page emits an `anthropic.<resources>.<method>` span, for example `anthropic.models.list` or `anthropic.files.upload`. The request for each later page of a list has its own span.

A span covers its whole request, retries included, and has each attribute of the same-named API span when the SDK has the value. The SDK sets `http.request.method` and `http.route` when it starts the span, so a sampler can use them.

Every SDK span for a request, including [`anthropic.messages.create`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-create), [`anthropic.messages.count_tokens`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-count-tokens), and [`anthropic.messages.batches.<method>`](https://platform.claude.com/docs/en/api/opentelemetry/spans#anthropic-messages-batches-method), has the following attributes:

| Attribute | Type | Description |
| ----- | ----- | ----- |
| `gen_ai.conversation.id` | `string` | The conversation ID passed with the [`conversation_id` (typescript, java, php: `conversationId`; csharp: `ConversationId`; go: `option.WithOpenTelemetryConversationID()`) option](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk#configure-the-sdk). Without one, the ID of the session thread that the span belongs to, as in [Session attributes](https://platform.claude.com/docs/en/api/opentelemetry/spans#session-attributes), and absent on spans with no thread. |
| `anthropic.<resource>.id` | `string` | One attribute for each ID in the request’s path and one for the ID of an object that the method creates. The name comes from the path, in the singular, for example `anthropic.session.id` or `anthropic.session.thread.id`. |
| `gen_ai.agent.id` | `string` | The agent ID, on the agent methods. |
| `gen_ai.memory.store.id` | `string` | The memory store ID, on the memory store methods. |
| `gen_ai.memory.record.id` | `string` | The memory ID, on the memory methods. |
| `http.request.resend_count` | `int` | The number of times that the SDK resent the request, for any reason, such as a retry. Absent when the SDK didn’t resend it. |
| `error.type` | `string` | A failed call’s [error type](https://platform.claude.com/docs/en/api/errors#http-errors), for example `rate_limit_error`. The HTTP status code, for example `502`, when the error response doesn’t have an error type. `connection_error`, `client_timeout_error`, or `client_error` when the call failed in the SDK. `api_error` when the server ended a Messages API stream early. |
| `server.address` | `string` | The host of the client’s base URL, `api.anthropic.com` by default. On a cloud platform’s client, that platform’s host. |
| `url.query` | `string` | The URL’s query string, with only the query parameters that the endpoint defines. Absent when there are none. In metadata-only mode, absent when the query has a sensitive parameter, such as `email`. |
| `url.full` | `string` | The URL, made of `url.scheme`, `server.address`, the port when the base URL has one, `url.path`, and `url.query`. In metadata-only mode, absent whenever that mode leaves out `url.query`. |
