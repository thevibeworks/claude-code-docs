---
title: Resumable Messages troubleshooting
url: https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting
description: Continue a turn that has no resumption token, and fix a resuming request that fails.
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

These fixes apply to a request that enables [Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption). They replace the steps on other features’ pages for the same stop.

Resumable Messages are in beta. This is a beta feature, provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the Beta Services section of the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms).

## The response has no token

Retry, start again, or ask Claude to continue when a turn is unfinished and you have no token that you can use. An `end_turn` or `tool_use` stop has its own steps in [Stop reasons](https://platform.claude.com/docs/en/build-with-claude/resumption-responses#stop-reasons).

If the context window is full, shorten the conversation and start again.

On a message thread, send the full conversation in a new create request unless you only add a `user` message. Do the same if that request returns `thread_not_found`.

You can do one of these:

* **Retry:** Send an earlier resuming request again, with its token and its blocks, and discard the later responses. This works only until that token expires. Server tools can run again.
* **Start again:** Send the request with no token and without the blocks of the turn. Remove the turn’s output from your display.
* **Ask Claude to continue:** Send a `user` message after the complete blocks. First, follow [Prepare the turn for a new message](https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting#prepare-the-turn-for-a-new-message).

For common causes, see [Stops with no token](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#stops-with-no-token). On a cloud platform, see [Cloud platforms](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#cloud-platforms) too.

### Prepare the turn for a new message

Claude doesn’t see the incomplete block, unless you copy its text as the last step describes. Prepare the turn before you send the request:

1. Put a `tool_result` for each `tool_use` block at the start of the `user` message, apart from [skipped calls](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals#fallback-blocks). After a refusal, send error results, and don’t run the calls.
2. Remove each `server_tool_use` or `mcp_tool_use` block that has no result and isn’t skipped.
3. Remove each `connector_text` block that no tool call or `fallback` block follows.
4. To let Claude see the incomplete text, copy it into a `text` block at the end of the `assistant` message.

## A resuming request fails or never returns

The API bills each retry that it serves, and a retry can run server tools again. If a resuming request fails with a 429 error, a 5xx error, or a stream `error` event, send it again with the same token. This includes a 529 error with the code `resumption_token_check_unavailable`. Do the same if the response never arrives. For a 400 error with a `resumption_` code, use the fix in [Resumable Messages errors](https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting#errors). For a `thread_` code, follow [Thread errors](https://platform.claude.com/docs/en/build-with-claude/resumption-special-cases#thread-errors).

Each retry that the API serves generates new output. Remove the new output of a failed stream from your display.

A token arrives only at the end of a response, so you can’t resume a turn’s first request if its connection drops. Follow [Error recovery](https://platform.claude.com/docs/en/build-with-claude/streaming#error-recovery) in Streaming messages instead.

## A request on a message thread returns a `thread_` error code

Follow [Thread errors](https://platform.claude.com/docs/en/build-with-claude/resumption-special-cases#thread-errors) in Resumable Messages with other features.

## Your display shows the same output twice

In your display, skip a delta with `replayed: true` if you already showed that output, and still build the block from every delta. [Stream events](https://platform.claude.com/docs/en/build-with-claude/resumption-responses#stream-events) shows why the output repeats.

## Errors

If the API can’t resume the turn, it returns an error and doesn’t start the turn over. These 400 `invalid_request_error` responses have a code in `error.details.error_code`:

| Code | Cause | Fix |
| ----- | ----- | ----- |
| `resumption_request_changed` | A field, a beta header, the user profile, or a block differs from what the token allows, or `max_tokens` is too low. A [change in key order](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#fields-that-can-change) can count as a difference. | Correct it and send the same token. |
| `resumption_token_invalid` | The token is malformed, or Anthropic didn’t issue it. | Send the token unchanged. |
| `resumption_token_unusable` | The token expired, the request is outside the [token’s scope](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#token-lifetime-scope-and-size), or the API can’t use the token. | If the request is outside the scope, send it again from inside the scope. Otherwise, [continue without a token](https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting#the-response-has-no-token). |
| `resumption_token_required` | The request has no token, and `messages` ends in a server tool call, a server tool result, or an incomplete `thinking` block. Or, on a message thread, a continue request from a paused response has no token and empty `messages`. | Send the token. If you have none, [continue without a token](https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting#the-response-has-no-token). |
| `resumption_token_required` | The request has a [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit) token and no resumption token. | A fallback credit token comes from a request without Resumable Messages. Send its retry without `resumption` too. |

## Debugging tips

* **Report an unexpected response:** Send its [request ID](https://platform.claude.com/docs/en/api/errors#request-id) to support.

## More on Resumable Messages

<CardGroup cols={2}>
  <Card title="Resumable Messages" icon="book" href="https://platform.claude.com/docs/en/build-with-claude/resumption">
    Decide whether to use Resumable Messages, and resume a turn.
  </Card>

  <Card title="Resumable Messages pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/resumption-pricing">
    See how the requests of a turn are billed.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Resumable Messages requests and limits" icon="settings" href="https://platform.claude.com/docs/en/build-with-claude/resumption-requests">
    Fields that can change, token lifetime and size, and stops with no token.
  </Card>

  <Card title="Resumable Messages responses and streams" icon="code" href="https://platform.claude.com/docs/en/build-with-claude/resumption-responses">
    Response fields, stop reasons, and stream events.
  </Card>

  <Card title="Resumable Messages with other features" icon="link" href="https://platform.claude.com/docs/en/build-with-claude/resumption-special-cases">
    Rules for the SDK, tools, message threads, and the Message Batches API.
  </Card>

  <Card title="Refusals and fallback with Resumable Messages" icon="shield" href="https://platform.claude.com/docs/en/build-with-claude/resumption-refusals">
    How another model takes over a refused turn.
  </Card>
</CardGroup>
