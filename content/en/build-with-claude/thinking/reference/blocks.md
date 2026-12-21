---
title: Thinking blocks
url: https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks
description: The thinking and redacted thinking blocks in a response, their summaries and signatures, how they stream, and how to send them back.
featureMetadata:
  status: stable
  zdr:
    eligibility: eligible
    note: Restrictions apply to [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements).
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

## Block fields

(See `thinking_block` on `messages` in [the API reference](https://platform.claude.com/docs/en/api/messages#thinking_block).)

* When Claude thinks, thinking blocks come first in `content`, ahead of `text` and `tool_use` blocks. With server tools, more can follow a tool result in the same response.
* A response can have no thinking blocks, one, or several in a row.
* A block holds either reasoning or one [progress update](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates).
* `thinking` can be an empty string with any `display` value. The block is still valid if it has a signature.

## Summaries

With `display` set to `"summarized"`, `thinking` holds a summary, not the raw thinking.

* A different model writes the summary, and the thinking model never receives it.
* The summary keeps the key ideas. Depending on the model, it streams while Claude thinks or [arrives after the reasoning ends](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#summaries-that-dont-stream).
* On Claude Opus 4.6, Claude Sonnet 4.6, Claude Opus 4.5, and Claude Haiku 4.5, the first few lines are more detailed than the rest.
* Output tokens count the full thinking, not the summary. [Thinking pricing](https://platform.claude.com/docs/en/build-with-claude/thinking/pricing#how-usage-is-counted) shows the usage fields.

## Signatures

`signature` holds the full thinking, encrypted. The API uses it to verify that Claude wrote the block and to restore the reasoning on later requests.

* It’s opaque, so don’t parse it or depend on its length.
* It’s the same for every `display` value.
* It works across platforms. Blocks from some models work only in the account that produced them or a linked one, as [Preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking) describes.

## Redacted thinking blocks

When part of the reasoning is redacted for safety, the API can return a `redacted_thinking` block, with encrypted data and no text.

(See `redacted_thinking_block` on `messages` in [the API reference](https://platform.claude.com/docs/en/api/messages#redacted_thinking_block).)

Send it back like any thinking block. Code that keeps only blocks of type `thinking` drops these with no warning, which breaks the turn. A redacted block isn’t the same as an empty `thinking` block from `display: "omitted"`.

## Send thinking blocks back

Add the response’s `content` to `messages` as one assistant message, unchanged.

| Case | Rule |
| ----- | ----- |
| Returning tool results | Required. Send every thinking block of the turn in progress. |
| A later user turn | Recommended. The API keeps or strips blocks by model and bills only the ones that it keeps. |
| Leaving out earlier turns’ thinking | Allowed outside a tool loop, but not for a block between two that you keep |
| Editing, reordering, or dropping part of a run of blocks | 400 error |
| Text added to an empty block | Ignored |
| An assistant message with no thinking block | Valid with adaptive thinking, including history from a model or setting that didn’t think |
| A thinking block in a `user` message | 400 error |
| `cache_control` on a thinking block | 400 error |
| A request that ends with a thinking block | 400 error |
| A block that `max_tokens` cut off, with a `user` message after it | Accepted |
| Blocks from another model | Send them. The API drops the ones that the model can’t read, with no charge. Stripping them yourself also loses a [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit). |

On models with [preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking), a block is also tied to the system prompt, tools, and messages before it. [Prefix checks on thinking blocks](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#what-counts-as-an-edit) says what counts as a change, and [Which model switches keep the reasoning](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#which-model-switches-keep-reasoning) lists which models read each other’s blocks.

## Streaming

A thinking block opens with an empty `thinking` string, streams `thinking_delta` events, sends one `signature_delta`, and closes. A `redacted_thinking` block arrives whole in `content_block_start`, and an [estimated token count](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#showing-progress) can follow it. [Event types](https://platform.claude.com/docs/en/build-with-claude/streaming#event-types) has the order of all events.

(See `thinking_delta` on `messages` in [the API reference](https://platform.claude.com/docs/en/api/messages#thinking_delta).)

(See `signature_delta` on `messages` in [the API reference](https://platform.claude.com/docs/en/api/messages#signature_delta).)

| `display` | `thinking_delta` events carry |
| ----- | ----- |
| `"summarized"` | The summary text, which on some models [arrives after the reasoning ends](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#summaries-that-dont-stream) |
| `"omitted"` | An empty string, in at least one event |
| `"updates"` | Text in progress update blocks, and an empty string in reasoning blocks |
| `"titles"` | One [thinking title](https://platform.claude.com/docs/en/build-with-claude/thinking/titles) in each event that has text |

```sse Stream with display summarized wrap
event: content_block_start
data: {"type":"content_block_start","index":0,"content_block":{"type":"thinking","thinking":"","signature":""}}

event: content_block_delta
data: {"type":"content_block_delta","index":0,"delta":{"type":"thinking_delta","thinking":"Compare both orders, then add tax."}}

event: content_block_delta
data: {"type":"content_block_delta","index":0,"delta":{"type":"signature_delta","signature":"EqQBCgIYAhIM1gbcDa9GJwZA2b..."}}

event: content_block_stop
data: {"type":"content_block_stop","index":0}

event: content_block_start
data: {"type":"content_block_start","index":1,"content_block":{"type":"text","text":""}}
```

* Build the final message with the SDK’s helper, so that each block keeps its signature. [Get the final message without handling events](https://platform.claude.com/docs/en/build-with-claude/streaming#get-the-final-message-without-handling-events) names the helper for each language.
* Thinking text can arrive in large chunks between smaller ones, because the stream processes content in batches.
* An empty `thinking_delta` can arrive in a block that also carries text, so it doesn’t mean that the block is empty.

## Summaries that don’t stream

On Claude Opus 5.6 and Claude Sonnet 5.6, each `thinking` block’s summary arrives after the reasoning in that block ends. No request setting makes it stream while Claude thinks.

If you stream with `display: "summarized"`, expect a pause with no text, then the summary in `thinking_delta` events. The rest of the response streams as usual, including [progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates).

### Show progress while Claude thinks

To show what Claude is working on, request [thinking titles](https://platform.claude.com/docs/en/build-with-claude/thinking/titles) in place of summaries.

To show how much Claude has thought so far, stream an estimated token count (in beta). Send the `thinking-token-count-2026-05-13` beta header ([how to send it on cloud platforms](https://platform.claude.com/docs/en/api/beta-headers#beta-features-on-other-platforms)). It adds an `estimated_tokens` field to `thinking_delta` events:

```sse Output wrap
event: content_block_delta
data: {"type":"content_block_delta","index":0,"delta":{"type":"thinking_delta","thinking":"","estimated_tokens":150}}
```

Each value is the approximate number of reasoning tokens since the last estimate, or `null` if the event has no estimate. Add the values for a running total. For billed tokens, read `usage` instead. If you build blocks from the stream yourself, allow for these events in `redacted_thinking` blocks, which have no text field.

Estimates arrive at irregular intervals, so a pause doesn’t mean that the response has stalled. On Claude Opus 5.6 and Claude Sonnet 5.6, you get them with any display value. On other models, you get them with any value except `"summarized"`.

### Avoid timeouts while Claude thinks

While Claude thinks, the API keeps the stream open with events that carry no text, such as empty `thinking_delta` events. If your client or proxy times out while it waits for text, reset its timer on every event or raise its timeout.

If you use the LiteLLM gateway, its OpenAI-format routes, such as `/chat/completions`, drop the empty events. Long thinking can then cause a timeout, even if you never show summaries. To avoid it, do one of the following:

* Raise your client’s timeout.
* Use LiteLLM’s `/v1/messages` route.
* On a LiteLLM proxy, set `sse_keepalive_ping_interval_seconds` to `15` under `litellm_settings` in its configuration file.

### Handle a missing summary

A [summary that doesn’t stream](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#summaries-that-dont-stream) arrives after the reasoning ends. If a refusal, an error, or a limit such as `max_tokens` cuts the reasoning off, the block has no summary. That’s true for both streaming and non-streaming requests. To handle those cases, see [Stop reasons and fallback](https://platform.claude.com/docs/en/build-with-claude/handling-stop-reasons) and [Error events](https://platform.claude.com/docs/en/build-with-claude/streaming#error-events).

A summary can also be missing from a response that ends normally, so always allow for an empty `thinking` field. If the block has a signature, [send it back](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#send-thinking-blocks-back) as usual.

## More on thinking

<CardGroup cols={2}>
  <Card title="Thinking" icon="brain" href="https://platform.claude.com/docs/en/build-with-claude/thinking">
    Let Claude reason through a problem before it answers, and choose how much of that reasoning you see.
  </Card>

  <Card title="Pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/thinking/pricing">
    How thinking tokens are billed, where the response reports them, and how to limit what thinking costs.
  </Card>

  <Card title="Troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting">
    Fix empty or missing thinking blocks, cut-off answers, lost cache hits, and errors about thinking blocks.
  </Card>

  <Card title="FAQ" icon="help" href="https://platform.claude.com/docs/en/build-with-claude/thinking/faq">
    Short answers about what thinking shows, what it costs, and what to store and send back.
  </Card>
</CardGroup>

## More reference

<CardGroup cols={2}>
  <Card title="Thinking configuration" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration">
    The `thinking` field, what each model does with each value, display defaults, and the limits that apply with thinking.
  </Card>

  <Card title="Thinking with tool use" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/reference/tool-use">
    How thinking works in a tool loop, with the blocks to send back, changes during a turn, tool choice, and where thinking appears.
  </Card>

  <Card title="Thinking context and caching" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/reference/context-and-caching">
    Which earlier thinking blocks each model keeps, how thinking counts against the context window, and what invalidates the prompt cache.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Streaming thinking summaries" icon="lightbulb" href="https://platform.claude.com/docs/en/build-with-claude/thinking/examples/streaming-thinking-summaries">
    Show a summary of Claude’s thinking as it arrives, and then the answer.
  </Card>

  <Card title="Build an agent that thinks across tool calls" icon="graduation-cap" href="https://platform.claude.com/docs/en/build-with-claude/thinking/examples/think-with-tools-across-turns">
    Build a small inventory agent that reasons between tool calls and keeps its reasoning from one turn to the next.
  </Card>
</CardGroup>
