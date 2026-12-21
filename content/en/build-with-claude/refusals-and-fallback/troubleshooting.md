---
title: Refusals and fallback troubleshooting
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/troubleshooting
description: Fixes for empty responses, repeated refusals, and refusals that no fallback retried.
featureMetadata:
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
    Claude API: stable
    Amazon Bedrock: stable
    Amazon Bedrock (bedrock-runtime): stable
    Claude Platform on AWS: stable
    Claude Models on Google Cloud (Anthropic managed): stable
    Claude Models on Google Cloud (Google managed): stable
    Microsoft Foundry: stable
---

## The response is empty, and no error was raised

Check `stop_reason` for `refusal` before you read `content`. A refusal is a 200 response, and one that comes before any output has an empty `content` array.

## A benign request was declined

Retry it on another model, with [server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback), [client-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/client-side-fallback), or your own code, as in [Retrying a refused request on another model](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-a-refused-request-on-another-model). Benign work in security, life sciences, machine learning, and math can fall under one of the [refusal categories](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories). If that blocks your organization’s work, [Security and life sciences work](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#security-and-life-sciences-work) links the programs to apply to. For math, see [Math research refusals](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#math-research-refusals).

## Every later turn of the conversation is declined

Remove the turn that was declined, rephrase it, or continue on the model that answered the retry. A conversation that still holds the declined turn keeps getting refusals from the same model. In a message thread, start another thread, as [Message threads](https://platform.claude.com/docs/en/build-with-claude/message-threads#after-a-refusal) describes.

## Requests are declined with `reasoning_extraction`

Remove instructions that ask Claude to put its reasoning in the response, then read [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) summaries instead. Check system prompts, Skills, tool descriptions, output schemas, and examples. [Reasoning extraction](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction) lists the wording that leads to this category.

## `category` and `explanation` are `null`

Branch on `stop_reason` and show a message of your own. A refusal that maps to no named category has `null` in both fields, and that doesn’t change on a retry.

## Fallback is set up, and a refusal still came back

Find the cause in the response, then retry on another model yourself if the category allows it. The likely causes, most common first:

* **Every model declined:** The response is the last model’s refusal, and `model` names it.
* **No fallback serves the category:** With server-side fallback set to `"default"`, some categories have no recommended model. On Claude Opus 5.6 and Claude Sonnet 5.6, server-side fallback never retries a `general_harms` or `reasoning_extraction` refusal, even when you name fallback models.
* **The fallback model couldn’t run:** `stop_details.recommended_model` names a model when it was rate limited or overloaded. [When no fallback runs](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#when-no-fallback-runs) lists the other cases.
* **The request skipped the fallback:** A retry handler, a background worker, or a subagent sent it without fallback. The client-side middleware handles only calls to the beta Messages methods.

## Batch results show no errors, and some have no answer

Check `stop_reason` on each succeeded result. A refused batch request has the result type `succeeded`. [Retrying refused batch requests](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-refused-batch-requests) shows how to collect and resend them.

## Debugging tips

* **Log the category:** Record `stop_details.category` (java, php: `stopDetails.category`; csharp, go: `StopDetails.Category`) and `model` for each refusal, to see which prompts and models produce them.
* **Read traces:** With [API tracing](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api), a request’s span has the refusal category and the model that served the request.
* **Ask for help:** If a reworded request is still declined, [contact support](https://support.claude.com/en/articles/9015913-how-to-get-support) and include the [request ID](https://platform.claude.com/docs/en/api/errors#request-id).

## More on refusals and fallback

<CardGroup cols={2}>
  <Card title="Refusals and fallback" icon="shield" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback">
    What a declined request looks like, and how to get an answer from another model.
  </Card>

  <Card title="Refusals and fallback pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/pricing">
    Which refusals are billed, and what a retry on another model adds.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Refusal responses" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/responses">
    The fields of a refusal, when it arrives, and how it shows in batches, threads, compaction, and Managed Agents.
  </Card>

  <Card title="Refusal categories" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories">
    What each value of the refusal category covers, which models return it, and how to handle it.
  </Card>

  <Card title="Fallback models" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fallback-models">
    Which models can take over a refused request, and what to change in the request when they do.
  </Card>

  <Card title="Fallback with fast mode" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/fast-mode">
    Which speed a fallback attempt runs at, and what to set for each way of falling back.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Retrying a refused request on another model" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/examples/retrying-a-refused-request-on-another-model">
    Detect a refusal in your own code, send the request to a second model, and keep the conversation there.
  </Card>
</CardGroup>
