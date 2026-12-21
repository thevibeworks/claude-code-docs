---
title: Thinking FAQ
url: https://platform.claude.com/docs/en/build-with-claude/thinking/faq
description: Short answers about what thinking shows, what it costs, and what to store and send back.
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

## Is the text in a thinking block what Claude actually thought?

No, it’s a summary. A different model writes it from Claude’s full thinking, and it keeps the key ideas. No `display` value returns the raw thinking. In the rare case that you need it, [contact Anthropic sales](mailto:sales@anthropic.com).

## Does hiding thinking make a response cheaper or faster?

Faster in a stream, but not cheaper. You pay for the full thinking with any `display` value. With `"omitted"`, the API sends no thinking text ahead of a streamed answer, so the answer can start sooner.

## Does Claude think on every request?

No. With [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive), Claude determines for each request whether to think. One conversation can have turns with thinking and turns without it. Claude Fable 5.2 thinks before almost every reply at `high` effort and higher.

## Does thinking make every answer better?

No. Thinking helps most when the answer depends on steps, as in math, coding, analysis, and agent work. A lookup or a short label gains little, and Claude thinks little about those. Thinking adds no facts that Claude lacks.

## Do I still need to ask Claude to think step by step?

No. Start without that instruction, because thinking already does the work. If answers are shallow, raise [effort](https://platform.claude.com/docs/en/build-with-claude/effort) first. Then, [steer thinking from the prompt](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive#steer-thinking-from-the-prompt).

## Do I have to store thinking blocks and send them back?

Yes, during a tool loop. In other turns, it’s recommended, because the models that keep earlier blocks use that reasoning. [Send thinking blocks back](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#send-thinking-blocks-back), in Thinking blocks, has the rules.

## Can I send thinking blocks to another model or platform?

Yes, send them unchanged. The API drops a block that the model can’t read and doesn’t bill it. [Switch models and back](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#switching-models) says which switches keep the reasoning.

## How is thinking different from effort?

Thinking is the work that Claude does before it answers. [Effort](https://platform.claude.com/docs/en/build-with-claude/effort) sets how many tokens Claude spends on the whole response, which includes how often and how deeply it thinks. `adaptive` is a thinking type, not an effort level.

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
