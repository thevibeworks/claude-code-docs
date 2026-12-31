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

# LLM gateway requirements

> Check what an LLM gateway must forward for Claude Desktop on 3P: caching, streaming, usage, errors, preserved thinking, and MCP tool search

Sessions in the Claude and Code tabs run on Claude Code, which sends their requests to your [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md). Check your gateway against each requirement before you roll Claude Desktop out:

* **[Implement the Messages API](https://claude.com/docs/third-party/claude-desktop/gateway.md#connect-claude-desktop-to-your-gateway)**: affects every session
* **[Forward `cache_control`](#prompt-caching)**: affects the cost and latency of each turn
* **[Stream responses without buffering](#streaming-and-timeouts)**: affects compaction of long conversations, and Auto mode verdicts
* **[Return the provider's `usage` object](#usage-fields)**: affects when a session compacts
* **[Forward the provider's errors unchanged](#error-forwarding)**: affects recovery from too-long errors and rejected thinking blocks
* **[Accept the 1M context header value](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md#use-the-1m-context-window)**: affects models that you mark as supporting 1M tokens
* **[Forward request content unchanged](#gateway-requirements-for-preserved-thinking)**: affects models with preserved thinking
* **[Accept the tool search headers and fields](#mcp-tool-search)**: affects MCP tool search, and every message if the gateway refuses them with a status other than 400 or 422
* **[Accept the per-turn control header value](#per-turn-control-header-value)**: affects messages on newer models, such as Claude Sonnet 5.5
* **[Pass the Auto mode review through](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#gateway-requirements-for-auto-mode-checks)**: affects Auto mode, and the [review of shell commands in **Manual** mode](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#review-of-shell-commands-in-manual-mode)

For the endpoints, headers, and body fields that Claude Code uses, see the [Claude Code gateway compatibility guide](https://code.claude.com/docs/en/llm-gateway-protocol). If your gateway forwards to a provider with a different request format, such as Amazon Bedrock, start with [Format mismatch with the upstream](https://code.claude.com/docs/en/llm-gateway-protocol#format-mismatch-with-the-upstream).

## Prompt caching

Have your gateway preserve [prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching). Sessions send `cache_control` breakpoints with each turn. Forward these fields, or translate them for your upstream provider.

* **What fails without it**: a gateway that strips `cache_control`, or that changes the system prompt or tool list from one request to the next, makes the provider reprocess the whole conversation on every turn at full input-token cost and higher latency.
* **How to check**: read the [usage fields](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#tracking-cache-performance) your gateway returns or logs for Claude Desktop traffic. After the first request of a session, `cache_read_input_tokens` should be well above zero on most requests. If it is zero on every request, review the gateway's request transformation and caching settings.

In the Claude tab, the main conversation's breakpoints ask for a one-hour lifetime (`"ttl": "1h"`). In Claude Desktop 19.28495.1 or later, a run that a scheduled task's schedule starts can ask for five minutes for the conversation, and still for an hour for the tools and the system prompt.

## Streaming and timeouts

[Stream responses](https://code.claude.com/docs/en/llm-gateway-protocol#streaming) through without buffering, including the provider's SSE `ping` events. Set the response timeout on every proxy and load balancer on the route longer than your slowest complete response.

The summary request that [compacts a conversation](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md) carries the whole conversation. While the provider works on it, pings can be the only bytes on the connection.

* **If a proxy buffers the pings**: the session sees no bytes, and each attempt fails after about five minutes, or later if you raised `inferenceStreamIdleTimeoutSec`.
* **If a proxy's response timeout is shorter than the response takes**: the proxy ends the request with its own error, such as `504`.
* **How to check**: in a terminal, run a streaming `POST /v1/messages` request with `curl -N` against the hostname clients use. Confirm that events print as they are generated, not in one burst at the end.

Raise [`inferenceStreamIdleTimeoutSec`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencestreamidletimeoutsec) if your provider needs longer before its first output on a large request. The key's entry gives how long a session waits.

## Usage fields

Return the provider's `usage` object unchanged on every response, including `cache_creation_input_tokens` and `cache_read_input_tokens`.

* **What fails without it**: the session counts the conversation's tokens from the `usage` of the latest response. With the cache fields missing it undercounts, and requests reach the provider's limit before the session compacts.
* **How to check**: compare the `usage` object in the gateway's upstream response log with the one the client receives for the same request. They should be identical.

Also return the provider's `cache_creation` object in `usage`, with its `ephemeral_5m_input_tokens` and `ephemeral_1h_input_tokens` fields. Without that object, the [API request event](https://claude.com/docs/cowork/monitoring.md#api-request-event) in your OpenTelemetry export reports `0` for both `cache_creation_5m_tokens` and `cache_creation_1h_tokens`.

## Error forwarding

[Forward the provider's status code and error body unchanged](https://code.claude.com/docs/en/llm-gateway-protocol#automatic-retry-and-error-forwarding) when the provider rejects a request.

* **What fails without it**: where the provider's too-long error is the compaction trigger, the session compacts and retries only if that error reaches it unchanged.
* **How to check**: send an oversized request through the gateway and confirm that the client receives the provider's status code and error body.

## Gateway requirements for preserved thinking

On models with [preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking), the provider ties each thinking block that Claude produces to the `system`, `tools`, and `messages` content that came before it. A session sends the thinking blocks from earlier turns back in later requests, and the provider [can reject the request](#when-a-provider-rejects-thinking-blocks) if that content has changed.

On these models, your gateway needs to do the following:

* **Forward the request content unchanged**: send `system`, `tools`, and `messages` to the provider as the session sent them, including the [attribution block](https://code.claude.com/docs/en/llm-gateway-protocol#system-prompt-attribution-block) that Claude Code puts first in the `system` array. To check, compare these fields in the request that the gateway received and in the one that it sent to the provider. Apart from `cache_control` markers, their content should be identical.
* **Forward the rejection unchanged**: when the provider's status code and error body reach the session unchanged, the session removes the earlier thinking blocks and retries. The user sees only the reply. To check, see [Error forwarding](#error-forwarding).

### When a provider rejects thinking blocks

The provider can answer with a `400` in cases such as these:

* **The earlier content has changed**: this can happen, for example, in your gateway or after a Claude Desktop update. The message says that the block is `bound to a different conversation`.
* **You routed an alias to a different model**: a conversation from before the change sends the earlier model's thinking blocks to the new model. The message says that a thinking block's signature is invalid. Before Claude Desktop 19.28495.1, a conversation that a user reopens after the change leaves those blocks out if your gateway's responses name the model behind the alias.

### When your gateway changes the rejection

If your gateway changes the rejection's status code or replaces its message, Claude Desktop 18.19841.1 or later handles the rejection as follows:

* **A `422` that keeps the provider's message**: the session removes the earlier thinking blocks and retries. The user sees only the reply.
* **A `400` or `422` with only your gateway's own text**: the session can [send the request two more times](#repeated-requests-after-your-gateway-refuses-a-request). If one of these requests succeeds, the user sees only the reply.
* **Another status code, such as `403` or `500`, or an error inside a response stream that started with `200`**: the user sees the error, and each later message in the conversation fails the same way.

Keep forwarding the rejection unchanged, because the session doesn't send the two extra requests in every case. In earlier versions of Claude Desktop, if your gateway changes the rejection's status code or replaces its message, each later message in the conversation fails.

### Repeated requests after your gateway refuses a request

In Claude Desktop 18.19841.1 or later, on any model, a `400` or `422` with only your gateway's own text can lead to [two more requests](https://code.claude.com/docs/en/llm-gateway-protocol#retry-unchanged-then-without-earlier-thinking), first unchanged and then without the earlier thinking blocks. This can happen when the refused request carries thinking blocks, even when the response carries `x-should-retry: false`. Examples are a refusal by your gateway's content filter without the [code for a content policy](#refuse-a-message-under-your-content-policy) and another provider error that your gateway rewrote, such as the too-long error.

* **What your gateway receives**: both requests go through your gateway, and the second one has no `thinking` or `redacted_thinking` blocks in its `messages`. A refusal at a later message can lead to two more requests.
* **What the user sees**: if your gateway refuses every request for one message this way, the user sees the error, which can end with `If other sessions work and this one keeps failing, start a new session.`

### Refuse a message under your content policy

To refuse a message for what it contains, for example under a data loss prevention rule, have your gateway answer `400` with `dlp_request_denied` in `error.details.error_code` and your own text in `error.message`:

```json theme={null}
{
  "type": "error",
  "error": {
    "type": "invalid_request_error",
    "message": "Account numbers can't be sent to Claude. Questions? Write to data-protection@example.com.",
    "details": { "error_code": "dlp_request_denied" }
  }
}
```

* **What the user sees**: the Claude and Code tabs show a **Blocked by your organization’s policy** card with your message as plain text. Keep the message under 1,000 characters, because the card cuts off a longer one.
* **What your gateway receives**: with this code, the session doesn't send the refused request again. The refused message stays in the conversation, so each later request carries it too, until the user edits the message in the Claude tab, selects **Rewind** in Code, or starts a new task or session. Have your gateway check the whole conversation in each request, not only the newest message.

When a user reaches a budget, use the [response for a spend limit](https://claude.com/docs/third-party/claude-desktop/gateway-spend-limits.md#block-requests-at-a-spend-limit) instead.

## MCP tool search

[MCP tool search](https://code.claude.com/docs/en/mcp#scale-with-mcp-tool-search) loads MCP tool schemas on demand instead of inlining every schema into the context window. With tool search on, sessions send experimental request headers and fields to your gateway or provider. On some deployments, tool search is [off by default](#deployments-with-tool-search-off-by-default).

### Tool search on most gateway deployments

In Claude Desktop 18.57950.1 or later, tool search is on unless you set [`toolSearchEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#toolsearchenabled) to `false`. Earlier versions leave tool search off unless you set the key to `true`.

With tool search on, sessions add the tool-search request shape: the `tool-search-tool-2025-10-19` value in the `anthropic-beta` header, deferred tool loading, and `tool_reference` content blocks. LiteLLM in passthrough mode and Cloudflare AI Gateway both forward `anthropic-beta` headers and `tool_reference` content blocks.

If your gateway refuses that shape with HTTP 400 or 422, the session sends the request again without tool search.

> [!WARNING]
>
> If your gateway refuses that shape with any other status, such as HTTP 403, each message fails until you set `toolSearchEnabled` to `false` and users [quit and reopen Claude Desktop](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#when-a-configuration-change-on-a-device-takes-effect).

Claude Desktop turns off Claude Code's other experimental beta features on these deployments, apart from the provider's [Auto mode review](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md) and the [`per-turn-control-2026-07-01` value](#per-turn-control-header-value).

### Per-turn control header value

In Claude Desktop 19.28495.1 or later, sessions on newer models such as Claude Sonnet 5.5 also send the `per-turn-control-2026-07-01` value in the `anthropic-beta` header, unless `toolSearchEnabled` is `false`. This holds on [most gateway deployments](#tool-search-on-most-gateway-deployments) and on the deployments where [tool search is off by default](#deployments-with-tool-search-off-by-default).

If your gateway or provider refuses the value with HTTP 400 or 422, the session sends the request again without the value. In Claude Desktop 19.39161.0 or later, the session also does so after an HTTP 403 whose error message names the value.

> [!WARNING]
>
> After any other refusal of the value, each message on those models fails until you set `toolSearchEnabled` to `false` and users quit and reopen Claude Desktop.

### Deployments with tool search off by default

On these deployments, Claude Desktop turns off tool search together with Claude Code's other experimental beta features, apart from the provider's [Auto mode review](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md) and the [`per-turn-control-2026-07-01` value](#per-turn-control-header-value):

* Microsoft Foundry
* A [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) whose policy has `code` settings
* Any provider other than **Gateway** that is configured with a custom base URL, unless the URL is [at Amazon's or Google's own host](#tool-search-with-an-amazon-or-google-base-url)

To turn tool search on for these deployments, set [`toolSearchEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#toolsearchenabled) to `true`. Setting the `ENABLE_TOOL_SEARCH` environment variable to `true` doesn't turn it on.

> [!WARNING]
>
> On these deployments, setting the key to `true` lifts the experimental-beta suppression for the sessions, so requests also carry Claude Code's other experimental beta headers and fields for that provider. Set it to `true` only if your proxy or provider forwards and accepts what it will receive. When it doesn't, requests can fail with HTTP 400.

### Tool search with an Amazon or Google base URL

Tool search and Claude Code's experimental beta features are on by default when the base URL is at the provider's own host:

* **Amazon Bedrock and Amazon Bedrock Mantle**: Amazon's host, including a VPC endpoint
* **Google Cloud's Agent Platform**: Google's host, including a Private Service Connect name

To turn off tool search and the beta features, apart from the provider's [Auto mode review](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md), set [`toolSearchEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#toolsearchenabled) to `false`. Before Claude Desktop 19.56994.0, both are [off by default](#deployments-with-tool-search-off-by-default) with these URLs.

### Tool search on providers with no custom base URL

On Claude API, Google Cloud's Agent Platform, Amazon Bedrock, and Amazon Bedrock Mantle deployments with no custom base URL, tool search is on by default from Claude Desktop 1.49585.0 and `toolSearchEnabled` isn't needed. These versions leave Claude Code's experimental beta features on for those providers. On Google Cloud's Agent Platform, tool search applies to Claude 4.5 and later models. Tool search is also on by default on Claude Platform on AWS and Claude Models on Google Cloud (Anthropic managed).

To turn tool search off on these deployments, set `ENABLE_TOOL_SEARCH` to `false` in the `env` block of [Claude Code managed settings](https://code.claude.com/docs/en/settings#settings-files) on the device.

New managed settings can replace Claude Desktop's policy, including the sandbox, so follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md).

On earlier app versions, these providers also have tool search off by default, and `toolSearchEnabled` turns it on.
