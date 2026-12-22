---
title: Resumable Messages with other features
url: https://platform.claude.com/docs/en/build-with-claude/resumption-special-cases
description: Look up the rules for the SDK, tools, message threads, Message Batches, and other features when a request enables Resumable Messages.
featureMetadata:
  status: beta
  betaHeader: resumption-2026-10-08
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-mythos-5
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
    - claude-sonnet-5
    - claude-haiku-5-5
    - claude-opus-4-8
  supportedPlatforms:
    Claude API: beta
    Amazon Bedrock:
      availability: beta
      note: Not available in AWS GovCloud.
    Amazon Bedrock (bedrock-runtime):
      availability: beta
      note: Through InvokeModel only (not Converse). Not available in AWS GovCloud.
    Claude Platform on AWS: beta
    Claude Models on Google Cloud (Anthropic managed): beta
    Claude Models on Google Cloud (Google managed): beta
    Microsoft Foundry: beta
---

These rules apply to a request that enables [Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption). They replace the steps on other features’ pages for the same stop.

Resumable Messages are in beta. This is a beta feature, provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the Beta Services section of the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms).

## SDK helpers

The SDK accepts `resumption` in its beta Messages methods. These rules apply when you [resume a turn](https://platform.claude.com/docs/en/build-with-claude/resumption#resume-a-turn) with the SDK:

* Without automatic resuming, a [tool runner](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-runner) stops at `max_tokens` or the server timeout.
* To resume on the [thread helper](https://platform.claude.com/docs/en/build-with-claude/message-threads#sdk-helper-handles), start the thread’s tool runner again or send a request with no messages.
* The [fallback middleware](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback) returns an error for a request that enables Resumable Messages. Use [server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback) where it is available.

These rules apply when the client has the [SDK middleware](https://platform.claude.com/docs/en/cli-sdks-libraries/middleware) that [resumes automatically](https://platform.claude.com/docs/en/build-with-claude/resumption#resume-automatically):

* The tool runner and the thread helper resume a turn for you.
* When a turn reaches your limit or has no token, you get the turn as it is. An incomplete block is in [`incomplete_content`](https://platform.claude.com/docs/en/build-with-claude/resumption-responses#response-fields), and `content` can be empty.
* If a resuming request fails, the call returns its error and no token, so start the turn again.
* `usage` is the total of the turn. If more than one model served the turn, `usage` covers the last one, and `usage.iterations` covers them all.
* Automatic resuming doesn’t apply to token counting, the Message Batches API, or requests where you set `thread` (csharp, go: `Thread`) without the thread helper.
* Automatic resuming doesn’t work with the fallback middleware.
* Only the first request of a turn can [fall back on the server](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals#server-side-fallback).

## Client tools

A turn can pause inside a tool call. Don’t parse or run an incomplete call.

1. While the turn pauses, send each complete `tool_use` block back with the other complete blocks, without a `tool_result`.
2. When `stop_reason` is `tool_use`, run the calls from every response of the turn, apart from [skipped calls](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals#fallback-blocks). The last response might hold no `tool_use` block.
3. In a new `user` message, send one `tool_result` for each call that you ran. Keep `resumption` enabled, and leave the token out.

## Server tools

A [`pause_turn` response](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools#the-server-side-loop-and-pause-turn) has `stop_details.resumption` and no incomplete block. [Resume it with its token](https://platform.claude.com/docs/en/build-with-claude/resumption#resume-a-turn), and the API runs each server tool call that has no result, apart from [skipped calls](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals#fallback-blocks). With no token, see [The response has no token](https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting#the-response-has-no-token).

If a response of the turn returned a [`container` object](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool#container-reuse), send the latest container ID on each resuming request.

## Message threads

A [message thread](https://platform.claude.com/docs/en/build-with-claude/message-threads) stores the complete blocks, and you keep the token. A thread’s server storage expires long before the token does, so keep the conversation and the complete blocks too. If a turn ends with no complete block and you don’t resume it, keep its `assistant` message with empty `content` in your copy of the conversation. Send the `message-threads-2026-08-12` and `resumption-2026-10-08` beta headers on every request of the thread.

To resume, send a continue request from the latest paused response, with empty `messages` and the token. Leave `system` and `tools` out:

```json Resuming request on a thread
{
  "model": "claude-opus-5-6",
  "max_tokens": 32768,
  "messages": [],
  "thread": { "type": "continue", "previous_message_id": "msg_01XFDUDYJgAACzvnptvVoYEL" },
  "resumption": { "type": "enabled", "token": "Er0BCkYIBxgC..." }
}
```

A response on a thread might not get a token. With no token, see [The response has no token](https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting#the-response-has-no-token).

### Thread errors

If the continue request returns an `error_code` that starts with `thread_`, follow the [thread error table](https://platform.claude.com/docs/en/build-with-claude/message-threads#errors), with these additions:

* To resume with the full conversation, in a new thread or without `thread`, include `system`, `tools`, the earlier turns, the complete blocks, the same token, and the same beta headers.
* The limit on [fields that can change](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#fields-that-can-change) applies in a new thread too.
* If you receive a newer response, handle it as the next response of the turn. If it paused, use its token from then on.

For a `resumption_` code, a 429 error, or a 5xx error, see [Resumable Messages troubleshooting](https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting).

## Message Batches

Resumable Messages aren’t available in [Message Batches](https://platform.claude.com/docs/en/build-with-claude/batch-processing). A batch request that enables them runs without them, so its response has no resumption token. A batch request that sends a token fails with `resumption_token_unusable`.

## Other features

| Feature | With Resumable Messages enabled |
| ----- | ----- |
| [Thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) | An incomplete `thinking` block has no signature. The signature arrives when the block completes. |
| [Forced tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#forcing-tool-use) | `tool_choice` applies to the turn, so the model that paused isn’t forced to make another call. |
| [Context editing](https://platform.claude.com/docs/en/build-with-claude/context-editing) | A request with an `available` token repeats the earlier edits. It makes new edits only after a server tool result. |
| [Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback) | See [Server-side fallback rules](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals#server-side-fallback) in Refusals and fallback with Resumable Messages. |
| [Token counting](https://platform.claude.com/docs/en/build-with-claude/token-counting) | The endpoint accepts `resumption`. The count includes the incomplete block, and the token stays usable. |

## More on Resumable Messages

<CardGroup cols={3}>
  <Card title="Resumable Messages" icon="book" href="https://platform.claude.com/docs/en/build-with-claude/resumption">
    Decide whether to use Resumable Messages, and resume a turn.
  </Card>

  <Card title="Resumable Messages pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/resumption-pricing">
    See how the requests of a turn are billed.
  </Card>

  <Card title="Resumable Messages troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting">
    Continue a turn that has no token, or fix a request that fails.
  </Card>
</CardGroup>

## More reference

<CardGroup cols={3}>
  <Card title="Resumable Messages requests and limits" icon="settings" href="https://platform.claude.com/docs/en/build-with-claude/resumption-requests">
    Fields that can change, token lifetime and size, and stops with no token.
  </Card>

  <Card title="Resumable Messages responses and streams" icon="code" href="https://platform.claude.com/docs/en/build-with-claude/resumption-responses">
    Response fields, stop reasons, and stream events.
  </Card>

  <Card title="Refusals and fallback with Resumable Messages" icon="shield" href="https://platform.claude.com/docs/en/build-with-claude/resumption-refusals">
    How another model takes over a refused turn.
  </Card>
</CardGroup>
