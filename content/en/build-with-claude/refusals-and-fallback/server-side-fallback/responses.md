---
title: Server-side fallback responses
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses
description: What a response holds after a fallback, with and without streaming, and what to send back on the next turn.
featureMetadata:
  status: beta
  betaHeader: server-side-fallback-2026-07-01
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-5
  supportedPlatforms:
    Claude API: beta
    Claude Models on Google Cloud (Anthropic managed): beta
---

## Which model answered

The top-level `model` names the model that produced the returned message. A `fallback_message` entry in `usage.iterations` is the signal that a fallback model ran.

| Turn | `fallback` blocks | `usage.iterations` |
| ----- | ----- | ----- |
| The requested model answered | None | No `fallback_message` entry |
| A fallback model answered | One for each model that declined | A `message` entry for each model that declined, then `fallback_message` |
| Every model declined | One for each handover | The same, and `stop_reason` is `refusal` |
| Sticky routing served it | None | `fallback_message`, and no entry for the requested model |

An attempt that runs server tools has more than one entry.

```json
{
  "id": "msg_01XFDUDYJgAACzvnptvVoYEL",
  "type": "message",
  "role": "assistant",
  "model": "claude-opus-4-8",
  "content": [
    {
      "type": "fallback",
      "from": { "model": "claude-fable-5" },
      "to": { "model": "claude-opus-4-8" },
      "trigger": { "type": "refusal", "category": "cyber" }
    },
    {
      "type": "text",
      "text": "Start with bounds checks on every copy into a buffer."
    }
  ],
  "stop_reason": "end_turn",
  "stop_sequence": null,
  "stop_details": null,
  "usage": {
    "input_tokens": 412,
    "output_tokens": 264,
    "iterations": [
      {
        "type": "message",
        "model": "claude-fable-5",
        "input_tokens": 535,
        "output_tokens": 0,
        "cache_read_input_tokens": 0,
        "cache_creation_input_tokens": 0
      },
      {
        "type": "fallback_message",
        "model": "claude-opus-4-8",
        "input_tokens": 412,
        "output_tokens": 264,
        "cache_read_input_tokens": 0,
        "cache_creation_input_tokens": 0
      }
    ]
  }
}
```

## The `fallback` block

(See `beta_fallback_block` on `beta/messages` in [the API reference](https://platform.claude.com/docs/en/api/beta/messages#beta_fallback_block).)

## Non-streaming responses

The `fallback` blocks come first, then the fallback model’s content. After a refusal partway through, the response leaves out the first model’s output, and the fallback model starts without it. That output still shows in `usage.iterations` and is billed.

## Streaming responses

The retry continues on the same stream, and nothing that you already received is withdrawn.

| Refusal | `message_start` names | What follows |
| ----- | ----- | ----- |
| Before any output | The fallback model | The `fallback` block, then the answer. The first event waits for the fallback attempt to start |
| Partway through | The requested model | The open block closes, the `fallback` block arrives, and the fallback model continues |

* The `fallback` block is a `content_block_start` and a `content_block_stop`, with no deltas.
* The fallback model continues from the first model’s `text` blocks only. The other blocks stay in `content`, and it doesn’t read them.
* After a refusal partway through, read the model from the last `fallback` block’s `to.model` or from the `fallback_message` entry in the final `message_delta`.
* `usage.service_tier`, `usage.inference_geo`, and `usage.speed` come from `message_start`, so they describe the attempt that opened the stream.

## Tool use

A fallback model can call tools, as the requested model can.

A refusal in a stream isn’t retried while a tool-use block is still open, for a client tool, a server tool, or an MCP tool. The refusal is returned, and the open block’s input can be cut off. It can still have a token for your own retry, as [When a refusal has a token](https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption#when-a-refusal-has-a-token) says. A non-streaming request is retried at this point.

## When no fallback runs

In these cases, the response is the previous model’s refusal, and no later entry runs.

| Cause | `stop_details.recommended_model` |
| ----- | ----- |
| The fallback model is rate limited or overloaded | That model |
| A workspace rate limit of 0 blocks the fallback model | `null` |
| Default routing has no model for the category | `null` |
| A tool-use block is open in a stream | `null` |
| A compaction summary was declined | `null` |

The fallback model’s 429 or 529 error isn’t returned. A server error after its attempt has started is returned, as on a direct request.

## Send the turn back

Send the assistant turn back with these changes. They matter only after a refusal partway through a stream, when blocks come before the last `fallback` block.

| Block | On the next turn |
| ----- | ----- |
| `fallback` | Keep it where it appeared |
| Any block after the last `fallback` block | Keep |
| `text` | Keep |
| `server_tool_use` before the last `fallback` block | Keep it with its result. Leave it out when it has no result |
| `tool_use` before the last `fallback` block | Leave it out and send no `tool_result` for it |
| `thinking`, `redacted_thinking`, or `connector_text` before the last `fallback` block | Leave it out |

* A `fallback` block is accepted only with a `server-side-fallback` beta, even on a request that doesn’t set `fallbacks`.
* The API uses the block’s position to validate the thinking around it. A request that sends thinking from both sides is rejected if the block is missing or moved.
* A `connector_text` block holds the text that some responses have between tool calls.

## Sticky routing

After a fallback model answers, later requests for that conversation that set `fallbacks` go straight to it. The requested model doesn’t run and isn’t billed.

* **Match:** The request must start with the same `system`, `tools`, and messages, and it must name the same model.
* **Entry:** The settings of that model’s entry in `fallbacks` apply.
* **Scope:** One workspace.
* **Duration:** About 1 hour from the latest request that it served.
* **Storage:** A hash of the conversation’s start and the model’s ID. The content isn’t stored. Nothing is recorded under zero data retention (ZDR) or with customer-managed encryption keys, so those requests have no sticky routing.
* **Threads:** A request that continues a message thread never starts or uses it.
* **Best effort:** The requested model can run again at any time, so your code has to handle both.
* **Streams:** The routing applies before the stream opens, so `message_start` names the fallback model.

## Rate limits

Each attempt that runs counts against its own model’s limits, including one that declined. A turn that sticky routing served counts only against the fallback model’s. An attempt that a rate limit blocks uses no tokens and counts as one request.

## More on server-side fallback

<CardGroup cols={2}>
  <Card title="Server-side fallback" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback">
    Have the API retry a refused request on another model and return one response.
  </Card>

  <Card title="Server-side fallback pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/pricing">
    How each attempt of a request is billed, and where the response reports it.
  </Card>

  <Card title="Server-side fallback troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/troubleshooting">
    Fixes for requests that didn’t fall back, responses from an unexpected model, and errors on the fallbacks field.
  </Card>
</CardGroup>

## More reference

<CardGroup cols={2}>
  <Card title="Server-side fallback requests" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/requests">
    The rules for the fallbacks field, how each attempt’s settings resolve, and how it works with other features.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Streaming a response with server-side fallback" icon="lightning" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/streaming-a-response-with-server-side-fallback">
    Show text as it streams, mark the point where another model takes over, and find the model that answered.
  </Card>
</CardGroup>
