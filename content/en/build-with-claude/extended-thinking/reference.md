---
title: Extended thinking reference
url: https://platform.claude.com/docs/en/build-with-claude/extended-thinking/reference
description: Budget rules, model support, interleaving, turn structure, and caching for extended thinking.
featureMetadata:
  supportedModels:
    - claude-mythos-preview
    - claude-haiku-4-5-20251001
    - claude-opus-4-6
    - claude-sonnet-4-6
    - claude-opus-4-5-20251101
  supportedPlatforms:
    Claude API: stable
    Amazon Bedrock: stable
    Amazon Bedrock (bedrock-runtime): stable
    Claude Platform on AWS: stable
    Claude Models on Google Cloud (Anthropic managed): stable
    Claude Models on Google Cloud (Google managed): stable
    Microsoft Foundry: stable
---

Extended thinking is deprecated. Its blocks, display, streaming, and billing follow the same rules as adaptive thinking, in [Thinking blocks](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks).

## Request fields

(See `thinking_config_enabled` on `messages` in [the API reference](https://platform.claude.com/docs/en/api/messages#thinking_config_enabled).)

## Budget limits

| Limit | Value | At the limit |
| ----- | ----- | ----- |
| Minimum `budget_tokens` | 1,024 tokens | A smaller value returns a 400 error. |
| Maximum | Less than `max_tokens` | An equal or larger value returns a 400 error. |
| Maximum with interleaving | The model’s context window | A larger value returns a 400 error. |
| Budget used up | The value that you set | Not enforced. Use can fall short of it or go over, and `max_tokens` is the hard limit. |

With interleaving, the budget covers all the thinking blocks of one assistant turn, so it can be larger than `max_tokens`.

## Models

| Model | Extended thinking | Adaptive thinking | Effort |
| ----- | ----- | ----- | ----- |
| Claude Mythos Preview | Yes | Yes | Yes |
| Claude Opus 4.6 | Yes, deprecated | Yes | Yes |
| Claude Sonnet 4.6 | Yes, deprecated | Yes | Yes |
| Claude Opus 4.5 | Yes | No | Yes, together with the budget |
| Claude Haiku 4.5 | Yes | No | No |

All other models in [Thinking types by model](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#thinking-types-by-model), in Thinking configuration, return a 400 error for `"enabled"`. Claude Sonnet 4.5, Claude Opus 4.1, Claude Opus 4, and Claude Sonnet 4 have only extended thinking on platforms that still serve them. [Model deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations) has their status.

## Interleaving by model

With extended thinking, Claude thinks between tool calls only with the `interleaved-thinking-2025-05-14` beta.

| Model | With the beta |
| ----- | ----- |
| Claude Opus 4.5, Claude Haiku 4.5 | Interleaves |
| Claude Sonnet 4.5, Claude Opus 4.1, Claude Opus 4, Claude Sonnet 4 | Interleaves |
| Claude Sonnet 4.6 | Interleaves. This use is deprecated, so use adaptive thinking. |
| Claude Opus 4.6 | No effect. Only adaptive thinking interleaves. |
| Models that reject `"enabled"` | No effect. Adaptive thinking interleaves with no beta. |

The Claude API, Amazon Bedrock (`bedrock-mantle`), Claude Platform on AWS, Claude Models on Google Cloud (Anthropic managed), and Claude Models on Google Cloud (Google managed) accept the beta on any model, and ignore it where it has no effect. On Amazon Bedrock (`bedrock-runtime`), send it in the `anthropic_beta` array of the request body.

## Turn structure

* Claude thinks at the start of each assistant turn that you don’t prefill.
* The final assistant turn of the request has to start with a thinking block. If it doesn’t, the API serves the request with thinking off.
* The rules in [Thinking with tool use](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/tool-use) apply too.

## Other request fields

| Field | With extended thinking |
| ----- | ----- |
| `tool_choice` | Only `auto` and `none` |
| `max_tokens: 0` | 400 error, so [cache pre-warming](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#pre-warming-the-cache) isn’t possible |
| `temperature`, `top_p`, `top_k` | Limited while thinking is on. See [Sampling parameters](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#sampling-parameters) in Thinking configuration. |
| A prefilled response | Served with thinking off, on models that accept prefill |

## Prompt caching

A change to `budget_tokens` makes cached messages miss and can make cached tools and system prompts miss too. These counts come from a conversation on Claude Sonnet 4.6 with a breakpoint in the first message:

| Request | Budget | Written to the cache | Read from the cache |
| ----- | ----- | ----- | ----- |
| 1 | 4,000 | 1,370 | 0 |
| 2 | 4,000 | 0 | 1,370 |
| 3 | 8,000 | 1,370 | 0 |

## More on extended thinking

<CardGroup cols={2}>
  <Card title="Extended thinking" icon="clock" href="https://platform.claude.com/docs/en/build-with-claude/extended-thinking">
    A deprecated setting for earlier models. Set a fixed thinking budget with `budget_tokens` where adaptive thinking isn’t available.
  </Card>

  <Card title="Migration" icon="arrow-right" href="https://platform.claude.com/docs/en/build-with-claude/extended-thinking/migration">
    Move requests that set `budget_tokens` to adaptive thinking and effort.
  </Card>

  <Card title="Troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/extended-thinking/troubleshooting">
    Fix errors about `budget_tokens` and `"enabled"`, and thinking that’s missing between tool calls.
  </Card>
</CardGroup>
