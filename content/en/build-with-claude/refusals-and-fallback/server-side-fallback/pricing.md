---
title: Server-side fallback pricing
url: https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/pricing
description: How each attempt of a request is billed, and where the response reports it.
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

## Rates

Server-side fallback has no extra charge. Each attempt is billed at the [model prices](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing) of the model that ran it.

| Attempt | Billed |
| ----- | ----- |
| Answered the request | Yes |
| Declined partway through its output | Yes, including output that a non-streaming response leaves out |
| Declined before any output | Only in the [billed categories](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/pricing#rates) |
| Skipped by [sticky routing](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/responses#sticky-routing) or couldn’t start | No |

## How usage is counted

`usage.iterations` is the record of each attempt. The top-level `usage` counts describe only the attempt that produced the returned message and never add tokens from different models. Here, `FALLBACK_MODEL_ID` stands for the model that answered.

```json Response
{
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
        "model": "FALLBACK_MODEL_ID",
        "input_tokens": 412,
        "output_tokens": 264,
        "cache_read_input_tokens": 0,
        "cache_creation_input_tokens": 0
      }
    ]
  }
}
```

* A declined attempt reports its tokens whether or not it’s billed. Read its category from `trigger.category` on the `fallback` block that follows it.
* In a stream, text that the first model wrote counts in its output tokens and again in the fallback model’s input tokens.
* The API applies [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit) for you. It shows as cache reads in place of cache writes on the fallback attempt’s entry, and it can be zero. A turn that sticky routing served gets none.
* An attempt that runs in fast mode follows [Fast mode pricing](https://platform.claude.com/docs/en/about-claude/pricing#fast-mode-pricing).

## Controlling spend

* **Keep `fallbacks` on later turns:** Sticky routing then skips the first model, so you don’t pay for an attempt that’s likely to be declined.
* **Name your models:** A list tells you in advance which prices can apply. You then keep that list current yourself.
* **Cap an attempt:** Set `max_tokens` or `output_config.effort` on an entry to limit what a fallback model writes.
* **Set the speed:** Set `speed` to `null` on an entry to run it at standard speed and prices.

## More on server-side fallback

<CardGroup cols={2}>
  <Card title="Server-side fallback" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback">
    Have the API retry a refused request on another model and return one response.
  </Card>

  <Card title="Server-side fallback troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/troubleshooting">
    Fixes for requests that didn’t fall back, responses from an unexpected model, and errors on the fallbacks field.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Server-side fallback requests" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/requests">
    The rules for the fallbacks field, how each attempt’s settings resolve, and how it works with other features.
  </Card>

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
