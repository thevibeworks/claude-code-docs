---
title: Resumable Messages requests and limits
url: https://platform.claude.com/docs/en/build-with-claude/resumption-requests
description: Look up what a resuming request can change, the limits of a token, the server timeout, and the stops that have no token.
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

## Fields that can change

Apart from the appended blocks and the token, a resuming request can change only these fields:

* `max_tokens`, `stream`, [`server_timeout_minutes`](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#server-timeout), `service_tier`, and `thread`
* `cache_control`, apart from the top-level value on a thread continue request
* The [`thinking.block_binding` setting](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#preserved-thinking-controls)
* The authorization tokens in `mcp_servers`

Keep every other field, the beta headers, the [user profile](https://platform.claude.com/docs/en/manage-claude/user-profiles), and the complete blocks the same. The exceptions are the latest `container` ID and the changes that [Resumable Messages with other features](https://platform.claude.com/docs/en/build-with-claude/resumption-special-cases) and [Refusals and fallback with Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals) describe.

Keep the JSON keys in `tools` and `output_config` in the same order too. Some JSON libraries and databases reorder keys, and the request can then return `resumption_request_changed`.

A change to a field such as `thinking.block_binding` can change the blocks that Claude sees. If it does, and the token is from a stop at `max_tokens` or the server timeout, the request returns `resumption_request_changed`.

## Token lifetime, scope, and size

* **Lifetime:** A resumption token expires 24 hours after the response that returned it. An [`available_on_other_model` token](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals#retry-on-another-model) expires after 5 minutes.
* **Scope:** Only the organization and workspace that received a token can use it. An `available_on_other_model` token is also bound to the platform.
* **Size:** A token grows with the incomplete block and counts toward the [request size limit](https://platform.claude.com/docs/en/api/overview#request-size-limits). Don’t store it in a column or header with a size limit.

## Server timeout

The server timeout is how long the API works on one request. It’s 60 minutes by default. To shorten it, send the beta header and set the top-level `server_timeout_minutes` field to an integer from 15 to 60.

With Resumable Messages enabled, a request that reaches the server timeout ends in a 200 response with `stop_reason: "server_timeout"`, sometimes earlier than the value. If it has a token, resume it as you resume a `max_tokens` stop. The request ends in a [`timeout_error` response](https://platform.claude.com/docs/en/api/errors#http-errors) only when it has no new output or the API can’t stop it cleanly.

## Stops with no token

At `max_tokens`, `server_timeout`, or `pause_turn`, a stop with no token has `stop_details.resumption` of type `unavailable`. These requests can pause only directly after a server tool call or result:

* Requests to a [model that can’t continue an incomplete block](https://platform.claude.com/docs/en/build-with-claude/resumption#feature-availability)
* Requests with a [strict tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use)
* Requests with an [output format](https://platform.claude.com/docs/en/build-with-claude/structured-outputs)
* Some requests with `stop_sequences`

A [compaction request](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand) never gets a token. Neither does a response whose resuming request wouldn’t fit in the request size limit or the context window. A short response might not get a token. Other conditions can also prevent a token.

To continue such a turn, see [The response has no token](https://platform.claude.com/docs/en/build-with-claude/resumption-troubleshooting#the-response-has-no-token).

## Cloud platforms

On a [cloud platform that supports Resumable Messages](https://platform.claude.com/docs/en/build-with-claude/resumption#feature-availability), send the beta header as [Beta features on other platforms](https://platform.claude.com/docs/en/api/beta-headers#beta-features-on-other-platforms) describes. The token counts toward the platform’s [request size limit](https://platform.claude.com/docs/en/api/overview#request-size-limits).

### Amazon Bedrock (`bedrock-mantle` and `bedrock-runtime`)

* The AWS account takes the place of the organization and the workspace in the [token’s scope](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#token-lifetime-scope-and-size).
* On [Amazon Bedrock (`bedrock-runtime`)](https://platform.claude.com/docs/en/build-with-claude/claude-on-amazon-bedrock-legacy), use the InvokeModel API, with or without streaming, and not the Converse API.
* A request in an Amazon Bedrock batch inference job doesn’t get a resumption token and can’t send one.
* [Message threads](https://platform.claude.com/docs/en/build-with-claude/message-threads) are not available, with or without Resumable Messages.

### Claude Models on Google Cloud (Anthropic managed)

* A request can end after 30 minutes, which is before the default server timeout, and then has no resumption token.
* Set `server_timeout_minutes` to a value from 15 to 29 so that the turn can pause first.

### Claude Models on Google Cloud (Google managed)

* [Use streaming](https://platform.claude.com/docs/en/build-with-claude/streaming) for the first request and every resuming request. Otherwise, you might not be able to resume the turn.
* Put `resumption` after `messages` in every request body. Otherwise, a resuming request can miss the prompt cache and cost more.
* The Google Cloud project takes the place of the organization and the workspace in the [token’s scope](https://platform.claude.com/docs/en/build-with-claude/resumption-requests#token-lifetime-scope-and-size).
* A request in a Google Cloud batch prediction job doesn’t get a resumption token and can’t send one.
* [Message threads](https://platform.claude.com/docs/en/build-with-claude/message-threads) are not available, with or without Resumable Messages.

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
