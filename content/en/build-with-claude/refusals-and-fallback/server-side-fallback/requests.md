---
title: Server-side fallback requests
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/requests
description: The rules for the fallbacks field, how each attempt's settings resolve, and how it works with other features.
featureMetadata:
  status: beta
  betaHeader: server-side-fallback-2026-07-01
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
  supportedPlatforms:
    Claude API: beta
    Claude Models on Google Cloud (Anthropic managed): beta
---

## The `fallbacks` field

(See `create.fallbacks` on `beta/messages/create` in [the API reference](https://platform.claude.com/docs/en/api/beta/messages/create#create.fallbacks).)

Only a refusal from a safety classifier triggers a fallback. The beta alone changes nothing: a request without `fallbacks` doesn’t fall back.

## Default routing

With `"default"`, the refusal’s category selects the model. Anthropic sets the routing for each model and can change it.

* The routing is one level deep. If the selected model declines too, its refusal is the response.
* A category with no recommended model returns the refusal. `reasoning_extraction` has none.
* A model that you can’t access is dropped with no error. If that leaves no model for the category, the refusal stands.
* On a model with no fallback models, the request runs on that model alone.
* No entry exists to set, so name your models to control their settings.

## Lists

| Limit | Value | At the limit |
| ----- | ----- | ----- |
| Entries | 1–3 | 400 error |
| Attempts for each entry | 1 | The next entry runs |

* Entries run in order. Each must differ from the requested model and from the other entries, after aliases resolve.
* Each must be one of the requested model’s [permitted fallback models](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#permitted-fallback-models).
* An entry takes `model`, `max_tokens`, `thinking`, `output_config`, and `speed`. Any other key returns a 400 error.
* The API validates the request against every named model before the first one runs. The request must be valid as a direct request to each, after the settings resolve. The API can also accept a schema that it can’t enforce on a fallback model. Then, no attempt runs on that model or on later entries, and you receive the refusal. See [Structured outputs and strict tool use](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#structured-outputs-and-strict-tool-use).
* On Claude Opus 5.6 and Claude Sonnet 5.6, server-side fallback never retries a `general_harms` or `reasoning_extraction` refusal, even when you name fallback models. For `reasoning_extraction`, [change the prompt](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction) instead.
* `fallbacks` covers one request. It doesn’t carry over to model calls that your tools make.

## Settings for each attempt

Each attempt starts from the original request, plus its own entry. Attempts never inherit from each other. `messages`, `system`, `tools`, `tool_choice`, and the other fields carry over unchanged.

With the `server-side-fallback-2026-07-01` beta, `output_config.effort`, `output_config.task_budget`, `thinking`, and `speed` resolve in this order:

1. The entry’s own value.
2. The request’s value, if the fallback model supports it.
3. The fallback model’s default, with no error.

The rows of the [`fallbacks` field](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/requests#the-fallbacks-field) give the test for each setting.

* `null` on an entry skips step 2, so the attempt gets the model’s default.
* Each attempt’s `max_tokens` limits only its own output, so a stream’s total can be higher.
* A client library that sends unset fields as `null` clears these settings on every entry. The SDK leaves unset fields out.
* An entry’s `thinking` can’t have the type `between_tools`.
* When a Claude Sonnet 5.5 request with `between_tools` falls back to Claude Sonnet 5, the attempt runs with `thinking: {"type": "disabled"}` and returns no thinking text.
* An invalid value on a supported field still returns a 400 error, such as an entry’s `speed: "fast"` on a model with no fast mode.
* The response doesn’t report what an attempt resolved to, apart from `usage.speed`. [Fallback with fast mode](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fast-mode) covers speed.

## Betas

|  | `server-side-fallback-2026-07-01` | `server-side-fallback-2026-06-01` |
| ----- | ----- | ----- |
| `"default"` | Accepted | 400 error |
| List | Accepted | Accepted |
| Unsupported `thinking`, effort, or task budget | Falls to the model’s default | 400 error. Set the whole field on the entry |
| Unsupported `speed: "fast"` from the request | Standard speed | Standard speed |
| `output_config` on an entry | Combines field by field | Replaces the whole object |
| `null` on an entry | Unsets the value. For `max_tokens`, counts as not set | Counts as not set |

With any other `server-side-fallback` beta, `fallbacks` returns a 400 error. Both are also [fallback credit betas](https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption#betas), so a refusal has the token fields.

## Other features

| Feature | With `fallbacks` |
| ----- | ----- |
| [Batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing) | Not accepted |
| [Fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit) token | Not accepted in the same request. A refusal can still return a token |
| [Client-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback) | The SDK raises an error. Use a client with no middleware |
| [Prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching) | Caches belong to one model, so the fallback model doesn’t read the first model’s cache |
| [Server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools), [MCP connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector), [advisor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool) | Carried over. The fallback model can call them |
| [Forced tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#forcing-tool-use) | Each listed model must accept it |
| [Async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#fallback-models) | Each listed model must support them. Default routing skips models that don’t |
| [Mid-conversation changes](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#feature-availability) | Each listed model must support `system` messages. Claude Sonnet 5 doesn’t |
| [Per-message effort](https://platform.claude.com/docs/en/build-with-claude/effort-per-message) | Claude Opus 4.8 ignores it, with no error. It’s a `system` message, so the rule for mid-conversation changes applies |
| [Structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) | The format carries over. With `server-side-fallback-2026-07-01`, a `null` `output_config` or `format` on an entry clears it. With `server-side-fallback-2026-06-01`, an entry’s `output_config` with no `format` clears it. After a refusal partway through a stream, unfinished JSON can come before the `fallback` block, so read the last `text` block. A request with a schema might get no fallback. See [Structured outputs and strict tool use](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#structured-outputs-and-strict-tool-use) |
| [Tool runner](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-runner) | Works without streaming. A stream can fail after a fallback |
| [Message threads](https://platform.claude.com/docs/en/build-with-claude/message-threads#fallbacks) | Send `fallbacks` on every request of a thread or on none. A turn that a fallback model wrote isn’t stored. The API might skip a fallback model |
| [Compaction](https://platform.claude.com/docs/en/build-with-claude/compaction), [context editing](https://platform.claude.com/docs/en/build-with-claude/context-editing) | Carried over. A declined summary doesn’t fall back |
| [Preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking) | The fallback model answers without the [thinking blocks](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#thinking-blocks) that it can’t read |
| Images with `"oversized_image": "error"` | Checked up front against every listed model, and the error’s target size fits all of them. Default routing drops a model that would [resize the image](https://platform.claude.com/docs/en/build-with-claude/vision-coordinates#oversized-image-error) |
| [Token counting](https://platform.claude.com/docs/en/build-with-claude/token-counting) | Not accepted. Count with each model’s ID |
| [Service tiers](https://platform.claude.com/docs/en/api/service-tiers) | Each attempt uses the request’s `service_tier` |
| [Images from MCP tools](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector#handle-images-that-the-api-leaves-out) | Left out after a fallback model takes over, with no error |
| [Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals#server-side-fallback) | The fallback model starts the interrupted text again. No fallback runs on a request that resumes after `max_tokens` or the server timeout |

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
  <Card title="Server-side fallback responses" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses">
    What a response holds after a fallback, with and without streaming, and what to send back on the next turn.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Streaming a response with server-side fallback" icon="lightning" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/streaming-a-response-with-server-side-fallback">
    Show text as it streams, mark the point where another model takes over, and find the model that answered.
  </Card>
</CardGroup>
