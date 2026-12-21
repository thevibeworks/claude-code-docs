---
title: Client-side fallback troubleshooting
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback/troubleshooting
description: Fixes for refusals that the middleware didn't retry and for errors on the retry.
featureMetadata:
  status: beta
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
    - claude-haiku-5-5
  supportedPlatforms:
    Claude API: beta
    Amazon Bedrock: beta
    Amazon Bedrock (bedrock-runtime): beta
    Claude Platform on AWS: beta
    Claude Models on Google Cloud (Anthropic managed): beta
    Claude Models on Google Cloud (Google managed): beta
    Microsoft Foundry: beta
---

## The middleware never retries

Call the beta Messages method, such as `client.beta.messages.create`. Calls outside the beta namespace pass through untouched. An empty fallback list also turns the middleware off.

## A stream ended in a refusal, with fallback models left

Retry the request without streaming or handle the refusal yourself. In a stream, the middleware needs a credit token to continue, and some refusals have none. [Client-side fallback reference](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback/reference#streaming) lists the cases for each SDK.

## Every turn goes to the first model again

Pass the same state object with each request of the conversation. Without it, nothing records which model answered.

## The SDK says that `fallbacks` isn’t supported with the middleware

Remove `fallbacks` from the request or send it from a client with no middleware. The two do the same job, so the SDK raises an error before it sends the request.

## The retry fails with a 400 error

On the fallback entry, give the field that the error names another value, or `null` to remove it. The retry sends your original settings, and the fallback model might not accept them. `speed: "fast"` is a common cause, and [Fallback with fast mode](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fast-mode#client-side-fallback) has the fix. For `thread_fingerprint_mismatch`, follow [Message threads](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback/reference#message-threads) in Client-side fallback reference.

## An entry’s settings are ignored in a stream

Set the value on the request or turn off streaming for it. The TypeScript, C#, Java, and Ruby SDKs apply only `model` and `speed` from an entry in a stream.

## The SDK says that the state’s index is out of bounds

Use a separate state for each client. The state was shared with a middleware that has a longer list.

## Debugging tips

* **Read the response:** `model` and the `fallback` blocks show which models ran.
* **Read the usage:** To [check that the credit applied](https://platform.claude.com/docs/en/build-with-claude/fallback-credit#check-that-the-credit-applied), read `usage.fallback_credit` on a non-streaming response.
* **Log each attempt:** [SDK middleware](https://platform.claude.com/docs/en/cli-sdks-libraries/middleware) that’s registered after this one sees every request.

## More on client-side fallback

<CardGroup cols={2}>
  <Card title="Client-side fallback" icon="code" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback">
    Have the SDK retry a refused request on the models that you list.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Client-side fallback reference" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback/reference">
    The middleware’s names and options in each SDK, its retry rules, and how it differs by language.
  </Card>
</CardGroup>
