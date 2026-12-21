---
title: Thinking context and caching
url: https://platform.claude.com/docs/en/build-with-claude/thinking/reference/context-and-caching
description: Which earlier thinking blocks each model keeps, how thinking counts against the context window, and what invalidates the prompt cache.
featureMetadata:
  status: stable
  zdr:
    eligibility: eligible
    note: Restrictions apply to [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements).
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-mythos-5
    - claude-mythos-preview
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
    - claude-sonnet-5
    - claude-haiku-5-5
    - claude-haiku-4-5-20251001
    - claude-opus-4-8
    - claude-opus-4-7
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

## Blocks kept by model

When you send thinking blocks back, the model sets which ones stay in the context. You don’t need to remove any yourself.

| Default | Models |
| ----- | ----- |
| Keeps thinking from all earlier turns | Claude Fable 5.2, Claude Mythos 5.2, Claude Opus 5.6, Claude Sonnet 5.6, Claude Opus 5.5, Claude Sonnet 5.5, Claude Haiku 5.5, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Mythos 5, Claude Mythos Preview, Claude Opus 5, Claude Sonnet 5, Claude Opus 4.8, Claude Opus 4.7, Claude Opus 4.6, Claude Sonnet 4.6, Claude Opus 4.5 |
| Keeps only the turn in progress | Claude Haiku 4.5 and, on platforms that still serve them, Claude Sonnet 4.5, Claude Opus 4.1, Claude Opus 4, and Claude Sonnet 4 |

* To change the default in either direction, use [thinking block clearing](https://platform.claude.com/docs/en/build-with-claude/context-editing#thinking-block-clearing). Clearing covers progress updates too.
* Keeping blocks allows cache hits across a conversation and has no negative effect on model performance. It uses more of the context window.
* A model that keeps only the turn in progress strips earlier blocks once you send a user message that isn’t a tool result.
* With thinking off, blocks from earlier turns can still stay in the context and be billed as input.
* A block can also be dropped after a model switch or an edit to the history. [Preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking) has those rules.

## Context window

| Thinking from | Counts toward `max_tokens` | Uses the context window | Billed as |
| ----- | ----- | ----- | ----- |
| The current request | Yes | Yes | Output |
| Earlier requests of the turn in progress | No | Yes | Input |
| Earlier turns, on a model that keeps them | No | Yes | Input |
| Earlier turns, on a model that strips them | No | No | Not billed |

A kept block counts at the length of the full thinking, even when its `thinking` text is empty. For example, a first request on Claude Opus 5.5 had 64 input tokens and 505 output tokens, 163 of them hidden thinking. The follow-up request had 583 input tokens.

If input plus `max_tokens` is larger than the window, the API accepts the request. Generation that reaches the limit stops with a `stop_reason` of `model_context_window_exceeded`. [Context window overflow behavior](https://platform.claude.com/docs/en/build-with-claude/context-windows#context-window-overflow-behavior) lists each overflow case, and [token counting](https://platform.claude.com/docs/en/build-with-claude/token-counting) measures a conversation before you send it.

## Prompt caching

The thinking settings and the effort level are part of the prompt, so changing them changes what’s cached.

| Change between requests | Tools and system prompt | Messages |
| ----- | ----- | ----- |
| None, or a value set to its default | Kept | Kept |
| `display` | Kept | Kept |
| `thinking.type` or `budget_tokens` | Can miss, depending on the model | Miss |
| Top-level effort, on Claude Opus 5, Claude Sonnet 5, Claude Fable 5, Claude Mythos 5, and earlier models | Can miss | Can miss |
| Top-level effort, on other models | Kept | Can miss |
| [Per-message effort](https://platform.claude.com/docs/en/build-with-claude/effort-per-message), appended | Kept | Kept |
| Guidance added to the latest user message | Kept | Kept |
| A thinking block that’s dropped or cleared | Kept | Miss from that block on |

Plan as if any change to the thinking type, the budget, or the top-level effort invalidates the whole cache.

### How thinking blocks are cached

* A thinking block can’t have `cache_control`. It’s cached as part of the content before a later breakpoint.
* In a tool loop, the history is cached when you send the request that has the tool results, and that includes its thinking blocks.
* Cached thinking blocks count as input tokens when they’re read, even though you don’t see them again.
* Interleaved thinking puts blocks between tool calls, so a strip or a drop can invalidate more of the cache.
* Tasks with long thinking can outlast the 5-minute cache. The [1-hour cache duration](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#1-hour-cache-duration) keeps hits across them.

### On a model that strips earlier thinking

A user message that isn’t a tool result removes all the earlier thinking blocks, so the cache misses from the first of them. Suppose you send this request.

```text As sent wrap
User:      What's the weather in Paris?
Assistant: [thinking 1] [tool_use]
User:      [tool_result, cache breakpoint]
Assistant: [thinking 2] [text]
User:      [text, cache breakpoint]
```

The API processes it as if the blocks were never there.

```text As processed wrap
User:      What's the weather in Paris?
Assistant: [tool_use]
User:      [tool_result, cache breakpoint]
Assistant: [text]
User:      [text, cache breakpoint]
```

## More on thinking

<CardGroup cols={2}>
  <Card title="Thinking" icon="brain" href="https://platform.claude.com/docs/en/build-with-claude/thinking">
    Let Claude reason through a problem before it answers, and choose how much of that reasoning you see.
  </Card>

  <Card title="Pricing" icon="coins" href="https://platform.claude.com/docs/en/build-with-claude/thinking/pricing">
    How thinking tokens are billed, where the response reports them, and how to limit what thinking costs.
  </Card>

  <Card title="Troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting">
    Fix empty or missing thinking blocks, cut-off answers, lost cache hits, and errors about thinking blocks.
  </Card>

  <Card title="FAQ" icon="help" href="https://platform.claude.com/docs/en/build-with-claude/thinking/faq">
    Short answers about what thinking shows, what it costs, and what to store and send back.
  </Card>
</CardGroup>

## More reference

<CardGroup cols={2}>
  <Card title="Thinking configuration" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration">
    The `thinking` field, what each model does with each value, display defaults, and the limits that apply with thinking.
  </Card>

  <Card title="Thinking blocks" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks">
    The thinking and redacted thinking blocks in a response, their summaries and signatures, how they stream, and how to send them back.
  </Card>

  <Card title="Thinking with tool use" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/reference/tool-use">
    How thinking works in a tool loop, with the blocks to send back, changes during a turn, tool choice, and where thinking appears.
  </Card>
</CardGroup>

## Examples

<CardGroup cols={2}>
  <Card title="Streaming thinking summaries" icon="lightbulb" href="https://platform.claude.com/docs/en/build-with-claude/thinking/examples/streaming-thinking-summaries">
    Show a summary of Claude’s thinking as it arrives, and then the answer.
  </Card>

  <Card title="Build an agent that thinks across tool calls" icon="graduation-cap" href="https://platform.claude.com/docs/en/build-with-claude/thinking/examples/think-with-tools-across-turns">
    Build a small inventory agent that reasons between tool calls and keeps its reasoning from one turn to the next.
  </Card>
</CardGroup>
