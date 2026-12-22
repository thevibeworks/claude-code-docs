---
title: Fallback credit redemption
url: https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption
description: When a refusal has a credit token, what a retry must match, and how each mode and platform handles it.
featureMetadata:
  status: beta
  betaHeader: fallback-credit-2026-07-01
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
    Amazon Bedrock:
      availability: beta
      note: On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, the token is bound to your caller identity (there are no workspaces).
    Amazon Bedrock (bedrock-runtime):
      availability: beta
      note: On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, the token is bound to your caller identity (there are no workspaces).
    Claude Platform on AWS: beta
    Claude Models on Google Cloud (Anthropic managed): beta
    Claude Models on Google Cloud (Google managed):
      availability: beta
      note: On Claude Models on Google Cloud (Google managed) and Amazon Bedrock, the token is bound to your caller identity (there are no workspaces).
    Microsoft Foundry: beta
---

## Betas

Send one of these on the request that might be refused and one on the retry. They don’t have to be the same. The outcome is the `usage.fallback_credit` object.

| Beta | Token fields on a refusal | Object form and outcome |
| ----- | ----- | ----- |
| `fallback-credit-2026-07-01` | Yes | Yes |
| `fallback-credit-2026-06-01` | Yes | No |
| `server-side-fallback-2026-07-01` | Yes | No |
| `server-side-fallback-2026-06-01` | Yes | No |

Amazon Bedrock and Claude Models on Google Cloud (Google managed) return a 400 error for `server-side-fallback-2026-07-01`.

## When a refusal has a token

`stop_details.fallback_credit_token` has a value only when all of these hold. Otherwise, it and `fallback_has_prefill_claim` are `null`.

* The model supports [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit#feature-availability).
* The request read tokens from the cache or produced output that another model can continue.
* The request isn’t part of a batch.
* The refusal doesn’t come after a tool call that didn’t match your schema, as [Structured outputs and strict tool use](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#structured-outputs-and-strict-tool-use) describes.
* The request doesn’t turn on `resumption`. With it, [resume on another model](https://platform.claude.com/docs/en/build-with-claude/resumption-refusals#retry-on-another-model).

In a stream, both fields arrive in the final `message_delta`. A token from partial output alone lets the retry continue and credits nothing. A retry that’s refused too can return a new token.

## The token field

(See `create.fallback_credit_token` on `beta/messages/create` in [the API reference](https://platform.claude.com/docs/en/api/beta/messages/create#create.fallback_credit_token).)

## Retry forms

(See `beta_refusal_stop_details.fallback_has_prefill_claim` on `beta/messages` in [the API reference](https://platform.claude.com/docs/en/api/beta/messages#beta_refusal_stop_details.fallback_has_prefill_claim).)

* With `true`, the unchanged request also redeems, unless server or MCP tools ran before the refusal.
* `output_format` stands for `output_config.format` too, and a forced `tool_choice` has the type `any` or `tool`.
* The field can be missing while the token has a value. [Cloud platforms](https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption#cloud-platforms) says where, and which form to send.
* Thinking stays on for a continued response only when the partial output ended with a server or MCP tool result. Otherwise, the model resumes the text directly.

### Content to send back

When the token can continue the response, `content` holds only the model’s output, and the explanation is in `stop_details.explanation`. Make these changes, in order:

1. Leave out each client `tool_use` block that has no `tool_result`.
2. Leave out a `fallback` block from an earlier server-side fallback. To keep it in place, send a `server-side-fallback` beta, which the block needs.
3. If the last block is `text`, strip its trailing whitespace.

## Fields that must match

The API compares the parsed requests, so key order and whitespace don’t matter.

| Rule | Fields |
| ----- | ----- |
| Must match | `system`, `messages`, `tools`, `tool_choice`, `thinking`, `cache_control`, `output_config`, `mcp_servers`, `context_management`, and `container` |
| Can change | `model`, `max_tokens`, `stop_sequences`, `stream`, `metadata`, `service_tier` |
| Can be removed, not added | `speed: "fast"`. It can stay only where the fallback model has fast mode |
| Must be removed | `fallbacks` |

* Don’t remove `thinking`, `redacted_thinking`, or `connector_text` blocks from earlier turns. The API handles them.
* On the Claude API, Claude Platform on AWS, and Microsoft Foundry, the retry can change, add, or remove the top-level `output_config.effort`, unless the token came from a message thread or the retry also has to leave out `thinking` or `output_config.task_budget`.
* If the refused request left out `thinking`, the retry can send `{"type": "disabled"}`, unless it also leaves out a field under the next rule.
* A token from a request with `server-side-fallback-2026-07-01` also lets the retry leave out `thinking`, `output_config.effort`, or `output_config.task_budget` when the fallback model rejects that value. Remove the field. Don’t substitute a value.
* With any other token, a setting that the fallback model rejects leaves no valid retry, apart from effort and speed. Retry without the token.

### Betas that must match

Send the same betas on both requests. Don’t add or drop one because of the model. These are exempt:

* `server-side-fallback` and `fallback-credit` betas. The retry still needs one of them.
* `fast-mode-2026-02-01`, on the Claude API. On Claude Models on Google Cloud (Google managed), the retry must leave it out.
* `thinking-binding-controls-2026-08-01`, except on Amazon Bedrock and Claude Models on Google Cloud (Google managed).

`context-1m-2025-08-07` has no effect on models whose context window is 1M tokens, so leave it off both requests.

## Redemption modes

|  | `strict` | `best_effort` |
| ----- | ----- | ----- |
| A token check fails | 400 error, and nothing is billed | The retry is served at the normal price |
| Redemption is unavailable | 529 error | The retry is served at the normal price |
| The token must continue the response, and the retry doesn’t | 400 error | Served, so server tools run and are billed again |
| A continued response whose token fails | 400 error | 400 error on models that reject prefill |

Besides the two failures that `mode` lists, a continued response for a request that can’t be continued returns a 400 error in both modes.

## Outcome

(See `beta_fallback_credit_usage` on `beta/messages` in [the API reference](https://platform.claude.com/docs/en/api/beta/messages#beta_fallback_credit_usage).)

In a stream, the object arrives in `message_start` and again in the final `message_delta`. It describes that response only.

| `reason` | Meaning | To redeem within the 5 minutes |
| ----- | ----- | ----- |
| `body_mismatch` | A field, a message, or a beta differs from the refused request | Restore it or leave out the assistant message that you added |
| `variant_fields_present` | The fallback model doesn’t accept some settings | Remove the fields in `remove_to_redeem` |
| `continuation_only` | Server tools ran, and the retry didn’t continue the response | Add the refused `content` |
| `invalid_target_model` | The model isn’t a permitted fallback model for this refusal | Use a [permitted one](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#permitted-fallback-models) |
| `wrong_organization`, `wrong_workspace`, `wrong_platform` | The token was issued somewhere else | Retry from where the refusal came |
| `temporarily_unavailable` | The token couldn’t be checked | Send the same request again |
| `expired` | The 5 minutes have passed, or a single-use token can’t be used | Not possible |
| `reprice_unavailable`, `not_enabled` | The request was served with no credit. These two appear in either mode | Nothing to change |
| `continuation_excluded` | Not returned, because that case is a 400 error in both modes | Nothing to handle |

## Scope and lifetime

| Limit | Value | At the limit |
| ----- | ----- | ----- |
| Lifetime | 5 minutes from the refusal | 400 error, or `expired` |
| Scope | The organization and workspace that got the refusal | 400 error, or `wrong_organization` or `wrong_workspace` |
| Uses | Any number within the lifetime. 1 for a token from a message thread | 400 error, or `expired` |

Outside message threads, a token is stateless: the API stores nothing about it. No endpoint reads or revokes a token. Token counting rejects the field.

## Message threads

With [message threads](https://platform.claude.com/docs/en/build-with-claude/message-threads), a refused request returns a single-use token. Retry with a request that creates a thread or uses none. Send the whole conversation with the `system` and `tools` in effect. A continue request can’t redeem a token. A failure such as a timeout can use up the token without saying so.

## Cloud platforms

| Platform | Difference |
| ----- | ----- |
| Amazon Bedrock | The token is bound to your caller identity and redeems only with the unchanged request |
| Claude Models on Google Cloud (Google managed) | The token is bound to your caller identity and redeems only with the unchanged request |
| Microsoft Foundry | The token is bound to the organization and workspace, as on the Claude API |

On these platforms, `fallback_has_prefill_claim` can be missing while the token has a value. On Microsoft Foundry, try continuing the response first, then the unchanged request. On the other two, send the unchanged request. A token from Amazon Bedrock or Claude Models on Google Cloud (Google managed) redeems only on the platform that issued it.

## More on fallback credit

<CardGroup cols={2}>
  <Card title="Fallback credit" icon="scales" href="https://platform.claude.com/docs/en/build-with-claude/fallback-credit">
    Retry a refused request on another model without paying to cache the conversation twice.
  </Card>

  <Card title="Fallback credit pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/fallback-credit/pricing">
    What the credit takes off a retry’s bill, and where the response shows it.
  </Card>

  <Card title="Fallback credit troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/fallback-credit/troubleshooting">
    Fixes for a missing token, a credit that didn’t apply, and each error that a retry can return.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Recovering from a rejected fallback credit retry" icon="scales" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/recovering-from-a-rejected-fallback-credit-retry">
    Step down through simpler retries when the API rejects a credit token, without running server tools twice.
  </Card>
</CardGroup>
