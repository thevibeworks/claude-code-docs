---
title: Fallback credit troubleshooting
url: https://platform.claude.com/docs/en/build-with-claude/fallback-credit/troubleshooting
description: Fixes for a missing token, a credit that didn't apply, and each error that a retry can return.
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

## The refusal has no token

Retry without one. If the field is missing, send the `fallback-credit-2026-07-01` beta on the first request. If it’s `null`, the refusal has nothing to credit, most often because the request read nothing from the cache. [When a refusal has a token](https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption#when-a-refusal-has-a-token) lists the conditions.

## The retry succeeded, and the cache was still billed as a write

Read `usage.fallback_credit.status`. With `not_applied`, `reason` names the check that failed, and a corrected retry can often still redeem within 5 minutes. With `redeemed`, only the part that the first model read from its cache is credited.

## The bodies match, and the API says that they don’t

Send the same betas on both requests. A beta on only one of them can fail the match with the same message as a body difference. Also, check that your code didn’t remove thinking blocks.

## Both forms of the retry are rejected

Discard the token. It can’t be redeemed when server tools ran and the request also set an output format or forced a tool. A retry without it runs and bills those tools again, so show the cost or the error to your caller.

## Errors

Every token error starts with `fallback_credit_token:`. A 400 error without that prefix is the fallback model’s own validation.

Unless an entry says otherwise, these are 400 `invalid_request_error` responses.

### Request doesn’t match

```text wrap
fallback_credit_token: request body (including render-shaping fields such as tool_choice/thinking) does not match the original refused request
```

* You added the partial response, and it doesn’t match or isn’t accepted. Resend the request without the assistant message, still with the token.
* A field, a message, or a beta differs from the refused request. Restore it or retry without the token.

### Token expired

```text wrap
fallback_credit_token: has expired; retry without it
```

More than 5 minutes have passed. Retry without the token.

### Model isn’t permitted

```text wrap
fallback_credit_token: is not valid for model `{model}`
```

The retry’s model isn’t a permitted fallback model for this refusal. Use one of the [permitted fallback models](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models#permitted-fallback-models) or drop the token.

### Response must be continued

```text wrap
fallback_credit_token: this token must be redeemed by continuing the partial response (append the assistant content from the refusal)
```

Server tools ran before the refusal. [Continue a partial response](https://platform.claude.com/docs/en/build-with-claude/fallback-credit#continue-a-partial-response).

### Output format rules out continuing

```text wrap
fallback_credit_token: the appended-assistant retry form is not available for requests with output_format set; resend the original request body (without the appended assistant message) to redeem this token.
```

The request set `output_config.format`. Resend it without the assistant message.

### Forced tool choice rules out continuing

```text wrap
fallback_credit_token: the appended-assistant retry form is not available for requests with a forced tool_choice; resend the original request body (without the appended assistant message) to redeem this token.
```

The request’s `tool_choice` is `any` or `tool`. Resend it without the assistant message.

### Fields must be left out

```text wrap
fallback_credit_token: {fields} must be omitted from the retry to redeem the token
```

The fallback model doesn’t accept settings that the refused request used. Remove the listed fields and resend with the same token.

### Combined with `fallbacks`

```text wrap
fallback_credit_token: cannot be combined with `fallbacks`
```

The retry sets `fallbacks`. Remove `fallbacks`.

### Token is malformed

```text wrap
fallback_credit_token: invalid or malformed
```

The token was changed or cut off. Send it exactly as received or retry without it.

### Wrong workspace

```text wrap
fallback_credit_token: does not belong to this workspace
```

The retry came from another workspace. Send it from the workspace that got the refusal.

### Wrong organization

```text wrap
fallback_credit_token: does not belong to this organization
```

The retry came from another organization. On Amazon Bedrock and Claude Models on Google Cloud (Google managed), the message ends with `this account`. Send it with the same credentials as the refused request.

### Wrong platform

```text wrap
fallback_credit_token: was issued on a different platform
```

The token came from another platform. Retry on that platform or drop the token.

### Already redeemed

```text wrap
fallback_credit_token: has already been redeemed; retry without it
```

A token from a message thread works once. Retry without the token.

### Restricted sandbox

```text wrap
fallback_credit_token: cannot be redeemed from a sandbox with restricted network access; retry without it
```

Code in a sandbox with limited networking sent the retry. Retry without the token.

### Object form needs the beta

```text wrap
fallback_credit_token: Input should be a valid string
```

The token is an object, and the request lacks `fallback-credit-2026-07-01`. Send that beta or send the token as a string.

### Redemption is unavailable

This is a 529 `overloaded_error` response.

```text wrap
fallback_credit_token: redemption temporarily unavailable
```

The token can’t be checked at the moment. Send the same request with the same token within the 5 minutes. The SDK retries this status for you.

## Debugging tips

* **Compare the requests:** Log both bodies and both `anthropic-beta` headers. Key order and whitespace don’t matter.
* **Get the reason:** Send the token with `mode: "best_effort"` in a test and read `reason` in the response. That request is billed.
* **Ask for help:** Send support the [request IDs](https://platform.claude.com/docs/en/api/errors#request-id) of the refusal and the retry.

## More on fallback credit

<CardGroup cols={2}>
  <Card title="Fallback credit" icon="scales" href="https://platform.claude.com/docs/en/build-with-claude/fallback-credit">
    Retry a refused request on another model without paying to cache the conversation twice.
  </Card>

  <Card title="Fallback credit pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/fallback-credit/pricing">
    What the credit takes off a retry’s bill, and where the response shows it.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Fallback credit redemption" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/fallback-credit/redemption">
    When a refusal has a credit token, what a retry must match, and how each mode and platform handles it.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Recovering from a rejected fallback credit retry" icon="scales" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/recovering-from-a-rejected-fallback-credit-retry">
    Step down through simpler retries when the API rejects a credit token, without running server tools twice.
  </Card>
</CardGroup>
