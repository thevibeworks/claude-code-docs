---
title: Extended thinking troubleshooting
url: https://platform.claude.com/docs/en/build-with-claude/extended-thinking/troubleshooting
description: Fix errors about budget_tokens and "enabled", and thinking that's missing between tool calls.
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

## Claude doesn’t think after tool results

Send the `interleaved-thinking-2025-05-14` beta. [Interleaving by model](https://platform.claude.com/docs/en/build-with-claude/extended-thinking/reference#interleaving-by-model), in Extended thinking reference, lists the models where it works. Without the beta, Claude thinks once, at the start of the turn. Claude Opus 4.6 ignores the beta, so use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking/adaptive) there.

## A response has no thinking block, and there was no error

Send the assistant turn back whole, starting with its thinking block. When the turn in progress doesn’t start with one, the API serves the request with thinking off. This happens when code drops the block during a tool loop or when the request ends with a prefill.

## Changing effort doesn’t change the thinking

Change `budget_tokens`. With extended thinking, the budget sets the depth of thinking. On Claude Opus 4.5, effort shapes the whole response and works together with the budget.

## Cache hits drop to zero

Keep `budget_tokens` the same for the whole conversation. The value is part of the cached prompt, so a change makes cached messages miss.

## Errors

These errors are 400 `invalid_request_error` responses.

### Extended thinking not supported

```text wrap
"thinking.type.enabled" is not supported for this model. Use "thinking.type.adaptive" and "output_config.effort" to control thinking behavior.
```

The model has no extended thinking. Follow [Extended thinking migration](https://platform.claude.com/docs/en/build-with-claude/extended-thinking/migration).

### Budget not less than `max_tokens`

```text wrap
`max_tokens` must be greater than `thinking.budget_tokens`. Please consult our documentation at https://platform.claude.com/docs/en/build-with-claude/extended-thinking#max-tokens-and-context-window-size-with-extended-thinking
```

The budget is equal to or larger than `max_tokens`, and interleaving isn’t in effect. Raise `max_tokens` or lower the budget.

### Budget under the minimum

```text wrap
thinking.enabled.budget_tokens: Input should be greater than or equal to 1024
```

The budget is under the minimum. Set `budget_tokens` to 1,024 or more.

### Budget larger than the context window

```text wrap
`thinking.budget_tokens` should not exceed maximum possible tokens in the context window.
```

With the interleaved thinking beta, the budget is larger than the model’s context window. Lower the budget to the context window size or less.

### Forced tool use

```text wrap
Thinking may not be enabled when tool_choice forces tool use.
```

`tool_choice` is `any` or a named tool. Set `tool_choice` to `auto` or `none`.

## More on extended thinking

<CardGroup cols={2}>
  <Card title="Extended thinking" icon="clock" href="https://platform.claude.com/docs/en/build-with-claude/extended-thinking">
    A deprecated setting for earlier models. Set a fixed thinking budget with `budget_tokens` where adaptive thinking isn’t available.
  </Card>

  <Card title="Migration" icon="arrow-right" href="https://platform.claude.com/docs/en/build-with-claude/extended-thinking/migration">
    Move requests that set `budget_tokens` to adaptive thinking and effort.
  </Card>
</CardGroup>

## Reference

<CardGroup cols={2}>
  <Card title="Extended thinking reference" icon="file" href="https://platform.claude.com/docs/en/build-with-claude/extended-thinking/reference">
    Budget rules, model support, interleaving, turn structure, and caching for extended thinking.
  </Card>
</CardGroup>
