---
title: Thinking pricing
url: https://platform.claude.com/docs/en/build-with-claude/thinking/pricing
description: How thinking tokens are billed, where the response reports them, and how to limit what thinking costs.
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

## Rates

Thinking has no separate price. The tokens that Claude uses to think are billed as output tokens, whether or not the response shows them. Thinking blocks from earlier turns that stay in the context are billed as input tokens. Writing the summary of the thinking has no charge.

For each model’s token prices, see [Pricing](https://platform.claude.com/docs/en/about-claude/pricing#model-pricing).

## How usage is counted

`usage.output_tokens` is the number that’s billed for the response. It includes the full thinking, so it doesn’t match the text that you can see. `usage.output_tokens_details.thinking_tokens` is the part of that total that went to thinking.

```json Response
{
  "usage": {
    "input_tokens": 64,
    "output_tokens": 505,
    "output_tokens_details": {
      "thinking_tokens": 163
    }
  }
}
```

* **Display:** The bill is the same for every `display` value. Hiding the text doesn’t lower it.
* **Earlier turns:** A thinking block that stays in the context counts as input at the length of the full thinking, not of its summary. [Blocks kept by model](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/context-and-caching#blocks-kept-by-model), in Thinking context and caching, lists which models keep them.
* **Dropped blocks:** A block that the API strips or drops isn’t billed.
* **System prompt:** While thinking is active, the API adds a system prompt that supports it.
* **Streaming:** `output_tokens_details` arrives only in the final `message_delta` event.
* **Other model calls:** Both counts leave out compaction summaries, advisor calls, and attempts before a fallback. Those are entries in `usage.iterations`, which have no thinking count of their own. See [Count compaction usage](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand#understanding-usage), [Advisor tool usage and billing](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool#usage-and-billing), and [Server-side fallback pricing](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback/pricing).
* **Progress updates:** [Progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates) count toward `output_tokens` at their full length and aren’t part of `thinking_tokens`.

## Worked example

Suppose Claude Opus 5.5 gets a 2,000-token prompt, thinks for 3,000 tokens, and writes a 500-token answer. Its rates in USD are $4 per million input tokens and $20 per million output tokens.

| Part | Tokens | Billed as | Cost in USD |
| ----- | ----- | ----- | ----- |
| Prompt | 2,000 | Input | $0.008 |
| Thinking | 3,000 | Output | $0.06 |
| Answer | 500 | Output | $0.01 |

Thinking is the largest part of this bill. On the next turn, those 3,000 tokens come back as input, with the prompt and the answer.

## Controlling spend

* **Lower effort:** Claude thinks less often and for less time at a lower [effort](https://platform.claude.com/docs/en/build-with-claude/effort) level. Hard tasks can lose quality, so compare levels on your own prompts.
* **Cache the conversation:** [Prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching) bills earlier turns, thinking included, at the cache read rate. Keep the thinking settings the same so that the cache keeps matching.
* **Clear earlier thinking:** [Thinking block clearing](https://platform.claude.com/docs/en/build-with-claude/context-editing#thinking-block-clearing) removes blocks from earlier turns. Claude loses that reasoning, and the cache misses from the first cleared block.
* **Cap each request:** `max_tokens` is a hard limit on thinking and text together. A limit that’s too low cuts off the answer, and each request of a tool loop has its own.
* **Pace a whole task:** A [task budget](https://platform.claude.com/docs/en/build-with-claude/task-budgets) tells Claude how many tokens an agent loop has. It’s a target and not a cap.

## More on thinking

<CardGroup cols={2}>
  <Card title="Thinking" icon="brain" href="https://platform.claude.com/docs/en/build-with-claude/thinking">
    Let Claude reason through a problem before it answers, and choose how much of that reasoning you see.
  </Card>

  <Card title="Troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting">
    Fix empty or missing thinking blocks, cut-off answers, lost cache hits, and errors about thinking blocks.
  </Card>

  <Card title="FAQ" icon="help" href="https://platform.claude.com/docs/en/build-with-claude/thinking/faq">
    Short answers about what thinking shows, what it costs, and what to store and send back.
  </Card>
</CardGroup>

## Reference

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

  <Card title="Thinking context and caching" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/thinking/reference/context-and-caching">
    Which earlier thinking blocks each model keeps, how thinking counts against the context window, and what invalidates the prompt cache.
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
