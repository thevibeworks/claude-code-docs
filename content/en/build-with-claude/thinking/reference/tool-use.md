---
title: Thinking with tool use
url: https://platform.claude.com/docs/en/build-with-claude/thinking/reference/tool-use
description: How thinking works in a tool loop, with the blocks to send back, changes during a turn, tool choice, and where thinking appears.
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

## One assistant turn

A tool loop is one assistant turn, however many requests it takes. The turn ends when Claude gives its full response. A user message that holds tool results continues the turn.

```text One turn in two requests wrap
User:      What's the weather in Paris?
Assistant: [thinking] [tool_use: get_weather]
User:      [tool_result: 20°C, sunny]
Assistant: [thinking] [text: It's 20°C and sunny in Paris.]
```

Either `thinking` block can be missing, because Claude determines the need again for each request.

## Blocks to send back

When you return a tool result, send the assistant message whole, with every `thinking` and `redacted_thinking` block in its original order. Claude continues the same response, so it needs the reasoning that led to the call.

```json Request
{
  "messages": [
    { "role": "user", "content": "What's the weather in Paris?" },
    {
      "role": "assistant",
      "content": [
        {
          "type": "thinking",
          "thinking": "",
          "signature": "EqMBCkYICxIM..."
        },
        {
          "type": "tool_use",
          "id": "toolu_01CswdEQBMshySk6Y9DFKrfq",
          "name": "get_weather",
          "input": { "location": "Paris" }
        }
      ]
    },
    {
      "role": "user",
      "content": [
        {
          "type": "tool_result",
          "tool_use_id": "toolu_01CswdEQBMshySk6Y9DFKrfq",
          "content": "20°C, sunny"
        }
      ]
    }
  ]
}
```

| What your code does | Result |
| ----- | ----- |
| Sends the message unchanged | Claude continues from its reasoning. |
| Edits, reorders, or drops some blocks of a run | 400 error |
| Drops all the thinking blocks | Claude loses that reasoning, even when there’s no error. |
| Keeps `thinking` and drops `redacted_thinking` | The turn is incomplete and can return a 400 error. |

[Send thinking blocks back](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#send-thinking-blocks-back), in Thinking blocks, has the rules for other turns. For working code, follow [Build an agent that thinks across tool calls](https://platform.claude.com/docs/en/build-with-claude/thinking/examples/think-with-tools-across-turns). The [tool runner](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-runner) sends the blocks back for you.

## Changes during a turn

A turn runs with one thinking setting. Finish the turn, then change `thinking` for the next one.

If the setting changes between a tool call and its result, the API doesn’t return an error. It serves that request with thinking off and can strip thinking blocks that would leave the turn invalid. To confirm whether Claude thought, look for `thinking` blocks in the response. A change also makes cached messages miss.

## Tool choice

| `tool_choice` | Adaptive thinking | Extended thinking (deprecated) |
| ----- | ----- | ----- |
| `auto`, `none` | Works | Works |
| `any`, `tool` | Works, except on the models named after this table. The response starts with the call and has no thinking block. | 400 error |

Claude Fable 5.2, Claude Mythos 5.2, Claude Opus 5.6, Claude Sonnet 5.6, Claude Opus 5.5, Claude Sonnet 5.5, Claude Fable 5.1, and Claude Mythos 5.1 reject [forced tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#forcing-tool-use) on every request. To let Claude think before a call, use `auto` and say in the prompt when to call the tool. To guarantee the shape of the input or the answer, use [strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use) or [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs).

## Where thinking appears

| Thinking type | Before the first call | After a tool result |
| ----- | ----- | ----- |
| Adaptive | When the request calls for it | When the result calls for it, on every model that has adaptive thinking |
| Extended, deprecated | Always | Only with a beta. See [Interleaving by model](https://platform.claude.com/docs/en/build-with-claude/extended-thinking/reference#interleaving-by-model) in Extended thinking reference. |
| `"between_tools"` | No reasoning | No reasoning. Progress updates come back with text. |
| `"disabled"` | None | None |

* [Interleaved thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/interleaved) changes where thinking blocks appear. Claude can chain tool calls with or without it.
* Interleaved thinking covers client tools and [server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools). With server tools, one response can hold thinking blocks between its calls.
* Reasoning between tool calls always appears in thinking blocks on Claude Fable 5.2, Claude Mythos 5.2, Claude Opus 5.6, Claude Sonnet 5.6, Claude Opus 5.5, Claude Sonnet 5.5, Claude Fable 5.1, Claude Mythos 5.1, Claude Fable 5, Claude Mythos 5, Claude Mythos Preview, Claude Opus 5, Claude Opus 4.8, and Claude Opus 4.7.
* A remark from Claude before a call is a `text` block or, on some models, a [progress update](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates/reference) in a `thinking` block.
* The first request after user input typically has most of the reasoning. A request that only processes tool results can skip thinking at any effort level, including `xhigh` and `max`.

## Limits and cost in a loop

* `max_tokens` applies to each request, so it doesn’t bound the whole turn. A [task budget](https://platform.claude.com/docs/en/build-with-claude/task-budgets) gives Claude a target for the turn.
* Thinking from earlier requests of the turn stays in the context on every model and is billed as input.
* Thinking blocks are cached with the tool results that follow them. [Prompt caching](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/context-and-caching#prompt-caching), in Thinking context and caching, has the rules.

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
