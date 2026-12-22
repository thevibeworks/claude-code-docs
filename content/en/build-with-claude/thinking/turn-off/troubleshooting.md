---
title: Turn off thinking troubleshooting
url: https://platform.claude.com/docs/en/build-with-claude/thinking/turn-off/troubleshooting
description: Fix errors about "disabled" and "between_tools", and output problems when thinking is off.
featureMetadata:
  status: stable
  zdr:
    eligibility: eligible
    note: Restrictions apply to [Covered Models](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#model-specific-data-retention-requirements).
  supportedModels:
    - claude-opus-5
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
    Claude API:
      availability: stable
      note: Claude Sonnet 5.5 takes `between_tools`, at `high` effort or lower. Claude Haiku 5.5 and Claude Opus 5 take `disabled`, at `high` effort or lower.
    Amazon Bedrock:
      availability: stable
      note: Claude Sonnet 5.5 takes `between_tools`, at `high` effort or lower. Claude Haiku 5.5 and Claude Opus 5 take `disabled`, at `high` effort or lower.
    Amazon Bedrock (bedrock-runtime):
      availability: stable
      note: Claude Sonnet 5.5 takes `between_tools`, at `high` effort or lower. Claude Haiku 5.5 and Claude Opus 5 take `disabled`, at `high` effort or lower.
    Claude Platform on AWS:
      availability: stable
      note: Claude Sonnet 5.5 takes `between_tools`, at `high` effort or lower. Claude Haiku 5.5 and Claude Opus 5 take `disabled`, at `high` effort or lower.
    Claude Models on Google Cloud (Anthropic managed):
      availability: stable
      note: Claude Sonnet 5.5 takes `between_tools`, at `high` effort or lower. Claude Haiku 5.5 and Claude Opus 5 take `disabled`, at `high` effort or lower.
    Claude Models on Google Cloud (Google managed):
      availability: stable
      note: Claude Sonnet 5.5 takes `between_tools`, at `high` effort or lower. Claude Haiku 5.5 and Claude Opus 5 take `disabled`, at `high` effort or lower.
    Microsoft Foundry:
      availability: stable
      note: Claude Sonnet 5.5 takes `between_tools`, at `high` effort or lower. Claude Haiku 5.5 and Claude Opus 5 take `disabled`, at `high` effort or lower.
---

## Tool calls or XML tags show in the text

Use adaptive thinking at a lower [effort](https://platform.claude.com/docs/en/build-with-claude/effort) level. With thinking off, Claude Opus 5 can write a tool call into its text or include `<thinking>` and other internal tags. A tool call in text never runs, and it stays in the history for later turns.

If thinking has to stay off, remove any instruction that tells the model not to think, because such instructions make the tags more likely. The same holds for `"between_tools"` on Claude Sonnet 5.5. [Prompting Claude Opus 5](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5#running-with-thinking-disabled) and [Prompting Claude Sonnet 5.5](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-5#running-without-up-front-thinking) have more fixes.

## Claude skips a tool call when the output is JSON

Use adaptive thinking for requests that combine JSON output with your own tools. With thinking off, Claude Haiku 5.5 can skip a call that it needs.

## Thinking blocks still come back

Send the blocks back unchanged with the rest of the turn. With `"between_tools"`, the notes that Claude writes between tool calls are [progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates), which arrive as `thinking` blocks with summary text.

## Errors

In these messages, “thinking is disabled” covers `"between_tools"` too. “Enable thinking” means adaptive thinking: leave out `thinking` or send `{"type": "adaptive"}`.

These errors are 400 `invalid_request_error` responses.

### Model always thinks

```text wrap
"thinking.type.disabled" is not supported for this model. Use "thinking.type.adaptive" and to minimize thinking, set "output_config.effort" to "low".
```

The model always thinks. It returns the same message for `"between_tools"`, with that name in it. Leave out `thinking` and lower effort, or use a [model that can turn off thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/turn-off#feature-availability).

### Model takes `between_tools`

```text wrap
To turn thinking off on this model, send "thinking": {"type": "between_tools"} instead of {"type": "disabled"}. The model does not think before responding. The short updates it writes between tool calls come back as thinking blocks.
```

Claude Sonnet 5.5 takes `"between_tools"` in place of `"disabled"`. Send `{"type": "between_tools"}` at `high` effort or lower.

### `between_tools` not supported

```text wrap
"thinking.type.between_tools" is not supported for this model.
```

Only Claude Sonnet 5.5 accepts `"between_tools"`. Send a value that the model accepts. [Thinking types by model](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/configuration#thinking-types-by-model), in Thinking configuration, lists them.

On Claude Sonnet 5.6, the message goes on as in [Model always thinks](https://platform.claude.com/docs/en/build-with-claude/thinking/turn-off/troubleshooting#model-always-thinks). If you’re moving to that model, plan for these changes:

* **Thinking is always on:** To limit the cost and latency that it can add, [start at `low` effort](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#turn-off-up-front-thinking).
* **Longer progress updates are hidden by default:** Updates longer than a sentence or two come back as empty `thinking` blocks unless you [set the display value to show them](https://platform.claude.com/docs/en/models/sonnet-5-6/migration-guide#show-thinking-text).

### Effort too high

```text wrap
output_config.effort '{level}' is not supported when thinking is disabled on this model. Use effort 'high' or below, or enable thinking.
```

The request has `xhigh` or `max` effort with thinking off, on Claude Opus 5, Claude Sonnet 5.5, or Claude Haiku 5.5. Lower effort to `high` or use adaptive thinking.

### Effort changed during the conversation

```text wrap
messages.{i}: output_config.effort '{level}' differs from the '{current}' in effect before it; effort cannot change when thinking is disabled on this model. Use effort '{current}', or enable thinking.
```

A [per-message effort](https://platform.claude.com/docs/en/build-with-claude/effort-per-message) change sets another level while thinking is off. Remove that change or use adaptive thinking.

### Extra field

```text wrap
thinking.{type}.{field}: Extra inputs are not permitted
```

The request sends `display`, `budget_tokens`, or `block_binding` with `"disabled"` or `"between_tools"`. Send `type` alone.

### Claude Mythos Preview always thinks

```text wrap
"thinking.type.disabled" is not supported for this model. Thinking defaults to adaptive mode when not specified; use "thinking.type.enabled" with "budget_tokens" for extended thinking.
```

Claude Mythos Preview always thinks. Leave out `thinking` and lower effort.

## More on turning off thinking

<CardGroup cols={2}>
  <Card title="Turn off thinking" icon="sliders" href="https://platform.claude.com/docs/en/build-with-claude/thinking/turn-off">
    Get an answer with no up-front thinking, on the models that allow it.
  </Card>
</CardGroup>
