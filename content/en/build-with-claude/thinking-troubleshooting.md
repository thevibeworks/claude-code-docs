---
title: Troubleshooting thinking
url: https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting
description: "Diagnose and fix thinking failures: configuration 400 errors, empty or missing thinking blocks, max_tokens stops, and cache misses."
---

<Note>
  To learn how zero data retention (ZDR) applies to this feature, see [API and data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention).
</Note>

This page covers failures when configuring thinking or round-tripping thinking blocks (sending returned thinking blocks back in later requests). The first section maps each model to its supported thinking configurations and the ones it rejects. Each later section starts from a symptom you observe, so you can match an error message or unexpected response directly to its cause and fix. To learn how thinking works, see the [Thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) overview.

## Thinking support, defaults, and rejected configurations by model

Most thinking configuration errors are a mismatch between the `thinking.type` value in the request and what the model supports. On most models, thinking runs as `thinking: {type: "adaptive"}`, and many have it on by default. Some earlier models instead use [extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking), a legacy manual mode configured as `thinking: {type: "enabled", budget_tokens: N}`.

Extended thinking (`thinking.type: "enabled"` with `budget_tokens`) is deprecated on the Claude 4.6 models (requests using it still succeed). Claude 4.7 and later models do not support it and reject requests that use it, returning a 400 error. On Claude 4.5 and earlier models that support thinking, extended thinking is the only available thinking mode. Claude Mythos Preview supports both modes. Where both modes are available, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/thinking) instead.

The table lists each model’s thinking types, its default, and the `thinking.type` values it rejects with a 400 error. Every model except Claude Sonnet 5.5 also rejects `"between_tools"`. For what each accepted value does, see [Configuring thinking](https://platform.claude.com/docs/en/build-with-claude/thinking#configuring-thinking).

| Model | Thinking types | Default | Rejected with 400 |
| ----- | ----- | ----- | ----- |
| Claude Fable 5.2 | Adaptive only | Always on | `"enabled"`, `"disabled"` |
| Claude Mythos 5.2 | Adaptive only | Always on | `"enabled"`, `"disabled"` |
| Claude Fable 5.1 | Adaptive only | Always on | `"enabled"`, `"disabled"` |
| Claude Mythos 5.1 | Adaptive only | Always on | `"enabled"`, `"disabled"` |
| Claude Fable 5 | Adaptive only | Always on | `"enabled"`, `"disabled"` |
| Claude Mythos 5 | Adaptive only | Always on | `"enabled"`, `"disabled"` |
| Claude Mythos Preview | Adaptive, extended | Always on | `"disabled"` |
| Claude Opus 5.5 | Adaptive only | Always on | `"enabled"`, `"disabled"` |
| Claude Opus 5 | Adaptive only | On | `"enabled"`, `"disabled"`<sup>2</sup> |
| Claude Opus 4.8 | Adaptive only | Off | `"enabled"` |
| Claude Opus 4.7 | Adaptive only | Off | `"enabled"` |
| Claude Sonnet 5.5 | Adaptive, `between_tools`<sup>2</sup> | On | `"enabled"`, `"disabled"` |
| Claude Sonnet 5 | Adaptive only | On | `"enabled"` |
| Claude Haiku 5.5 | Adaptive only | On | `"enabled"`, `"disabled"`<sup>2</sup> |
| Claude Opus 4.6 | Adaptive, extended (deprecated)<sup>1</sup> | Off | None |
| Claude Sonnet 4.6 | Adaptive, extended (deprecated)<sup>1</sup> | Off | None |
| Claude Opus 4.5 | Extended only | Off | `"adaptive"` |
| Claude Haiku 4.5 | Extended only | Off | `"adaptive"` |
| Claude Sonnet 4.5 | Extended only | Off | `"adaptive"` |

*<sup>1</sup> `enabled` and `budget_tokens` still work on these models but are deprecated; use adaptive thinking instead.*\
*<sup>2</sup> The model accepts this value only at [effort](https://platform.claude.com/docs/en/build-with-claude/effort) `high` or below. While thinking is off, [a per-message effort change](https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting#error-effort-cannot-change) can return a 400 error.*

You can’t turn thinking off on models marked “Always on.” To turn it off on models marked “On,” send `thinking: {type: "disabled"}`. The exception is Claude Sonnet 5.5, which takes `thinking: {type: "between_tools"}` to turn off up-front thinking (the thinking before a response).

Claude Opus 4.1 supports extended thinking only. See [Model deprecations](https://platform.claude.com/docs/en/about-claude/model-deprecations) for its availability.

## A 400 error says `"thinking.type.enabled"` is not supported

The request fails with a 400 error whose message reads:

```text wrap
"thinking.type.enabled" is not supported for this model. Use "thinking.type.adaptive" and "output_config.effort" to control thinking behavior.
```

This occurs because the model you requested doesn’t support extended thinking (see the [per-model configuration table](https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting#rejected-configurations)).

Switch the request to `thinking: {type: "adaptive"}` and steer thinking depth with `effort` instead of `budget_tokens`. [Migrating to adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking#migrating-to-adaptive-thinking) walks through the conversion.

## A 400 error after sending `thinking: {type: "disabled"}`

The error message and the fix depend on the model.

**[Models with thinking always on](https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting#rejected-configurations)**, such as Claude Opus 5.5, return this message:

```text wrap
"thinking.type.disabled" is not supported for this model. Use "thinking.type.adaptive" and to minimize thinking, set "output_config.effort" to "low".
```

Omit the `thinking` (csharp, go: `Thinking`) field. To reduce cost or latency, lower the [effort](https://platform.claude.com/docs/en/build-with-claude/effort) level. If your goal is to hide the thinking text, these models already [omit it by default](https://platform.claude.com/docs/en/build-with-claude/thinking#controlling-thinking-display).

Claude Mythos Preview takes the same fix, but its message reads:

```text wrap
"thinking.type.disabled" is not supported for this model. Thinking defaults to adaptive mode when not specified; use "thinking.type.enabled" with "budget_tokens" for extended thinking.
```

**Claude Sonnet 5.5** returns this message at every effort level:

```text wrap
To turn thinking off on this model, send "thinking": {"type": "between_tools"} instead of {"type": "disabled"}. The model does not think before responding. The short updates it writes between tool calls come back as thinking blocks.
```

To turn off up-front thinking, send `thinking: {type: "between_tools"}` at effort `high` or below.

**Claude Opus 5 and Claude Haiku 5.5** return [a message about the effort level](https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting#error-effort-thinking-disabled) at `xhigh` or `max`. Lower the effort to `high` or below, or send `thinking: {type: "adaptive"}`.

## A 400 error says `"thinking.type.between_tools"` is not supported

The request fails with a 400 error whose message starts with:

```text wrap
"thinking.type.between_tools" is not supported for this model.
```

Omit the `thinking` (csharp, go: `Thinking`) field or send a [value that your model accepts](https://platform.claude.com/docs/en/build-with-claude/thinking#configuring-thinking). Only Claude Sonnet 5.5 accepts `"between_tools"`.

## A 400 error says an effort level is not supported when thinking is disabled

The request fails with a 400 error whose message names the effort level you sent:

```text wrap
output_config.effort 'xhigh' is not supported when thinking is disabled on this model. Use effort 'high' or below, or enable thinking.
```

Lower the [effort](https://platform.claude.com/docs/en/build-with-claude/effort) to `high` or below. That limit applies when you turn thinking off with `"disabled"` on Claude Opus 5 and Claude Haiku 5.5, or with `"between_tools"` on Claude Sonnet 5.5.

To run at `xhigh` or `max`, use adaptive thinking: omit the `thinking` (csharp, go: `Thinking`) field or send `thinking: {type: "adaptive"}`. That’s what the error means by “enable thinking.” Don’t send `"enabled"`, which these models reject.

## A 400 error says effort cannot change when thinking is disabled

A request that sets [per-message effort](https://platform.claude.com/docs/en/build-with-claude/effort-per-message) fails with a 400 error like this one:

```text wrap
messages.N: output_config.effort 'low' differs from the 'high' in effect before it; effort cannot change when thinking is disabled on this model. Use effort 'high', or enable thinking.
```

Remove the per-message effort at position `N` in `messages`, or set it to the level in effect. [Some models can’t change effort mid-conversation](https://platform.claude.com/docs/en/build-with-claude/effort-per-message#errors) while `thinking.type` is `"disabled"` or `"between_tools"`.

To vary effort for each turn, use adaptive thinking: omit the `thinking` (csharp, go: `Thinking`) field or send `thinking: {type: "adaptive"}`. That’s what the error means by “enable thinking.”

## A 400 error says adaptive thinking is not supported

The request fails with a 400 error whose message reads:

```text wrap
adaptive thinking is not supported on this model
```

This occurs because the model supports only extended thinking (see the [per-model configuration table](https://platform.claude.com/docs/en/build-with-claude/thinking-troubleshooting#rejected-configurations)).

Use `thinking: {type: "enabled", budget_tokens: N}` instead. See [Extended thinking](https://platform.claude.com/docs/en/build-with-claude/extended-thinking) for the configuration. To get adaptive thinking, [migrate to a more recent model](https://platform.claude.com/docs/en/about-claude/models/migration-guide).

## A 400 error says thinking blocks cannot be modified

A request that returns tool results fails with a 400 `invalid_request_error` whose message contains:

```text wrap
`thinking` or `redacted_thinking` blocks in the latest assistant message cannot be modified
```

In multi-turn and tool-use conversations, you send previous assistant messages back to the API, including their `thinking` and `redacted_thinking` blocks. The API verifies their signatures.

This error can mean that thinking blocks in the request don’t match what the API returned. The mismatch can be in any assistant turn, although the error message says “latest.”

Echo the assistant turn back verbatim, thinking blocks included. See [Preserving thinking blocks](https://platform.claude.com/docs/en/build-with-claude/thinking#preserving-thinking-blocks) for the rules, and the worked round trip in [Thinking in tool and multi-turn workflows](https://platform.claude.com/docs/en/build-with-claude/thinking-tool-workflows#two-turn-tool-use-round-trip) for correct code in every SDK.

## A 400 error says a thinking block signature is invalid

A request that replays thinking blocks to a [model with preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#outcomes) can fail with a 400 `invalid_request_error` whose message starts with:

```text wrap
messages.{i}.content.{j}: Invalid `signature` in `thinking` block. The block is bound to a different conversation. Remove the block, or set `thinking.block_binding.prefix_mismatch_behavior` to "drop_block".
```

The block failed the [prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#prefix-check): the `system` prompt, `tools`, or messages before it changed between requests. The error repeats as long as your stored history holds the change, even after you fix your code. To continue the conversation, do one of the following:

* **Have the API drop the invalid thinking.** On the retry and every later request, send the `thinking-binding-controls-2026-08-01` beta header and set `thinking.block_binding.prefix_mismatch_behavior` to `"drop_block"`. This requires `thinking: {type: "adaptive"}`, so use the next option to keep thinking off.
* **Remove the invalid thinking yourself.** Strip the block that the error names and every `thinking` and `redacted_thinking` block after it, and leave them out of later requests. With some histories, you need to [strip all thinking blocks](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation#remove-by-hand).

Then, fix the cause so that new conversations don’t hit the error. The rest of the error message can [name what changed](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/fix-bound-to-a-different-conversation#prefix-mismatch-error-details). Causes include the following:

* An edited, reordered, or removed turn
* A per-turn reminder that was injected and later removed
* A rebuilt `system` prompt or `tools` array
* Client-side compaction that kept recent turns and their thinking verbatim
* An [async tool call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools) running during [compaction at a token threshold](https://platform.claude.com/docs/en/build-with-claude/compaction-threshold) and later edited or removed (see [Preserved thinking](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#preserved-thinking) in Async tools with other features)

For such a call, the error comes from your edit or removal and not from the compaction. After a summary, Claude still receives both a call that was running at that point and its latest result. Leave the call and that result as they are in `messages`. Send the call’s later results in new blocks.

To avoid these changes, keep the history append-only. Pass earlier turns back exactly as sent and received, and add instructions with a [mid-conversation system message](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages) instead of editing `system` or `tools`. To trim the history, use server-side [context editing](https://platform.claude.com/docs/en/build-with-claude/context-editing) or [compaction at a token threshold](https://platform.claude.com/docs/en/build-with-claude/compaction-threshold), which never cause this error. If you use [on-demand compaction](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand), the turns you keep must meet the [conditions for kept thinking](https://platform.claude.com/docs/en/build-with-claude/compaction-thinking-blocks#conditions-for-kept-thinking-to-stay-valid).

Two similar problems aren’t prefix check failures:

* **A damaged signature:** If the error message stops after ``Invalid `signature` in `thinking` block``, the signature was truncated, altered, or sent back empty. Send the signature back exactly as received. The `"drop_block"` setting doesn’t clear this error.
* **A block that the model can’t read:** After a [model switch](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#switching-models), the API drops such a block without an error.

## The thinking field is empty in the response

The response contains `thinking` blocks, but their `thinking` field is an empty string and only the `signature` field is populated.

This is expected on Claude 4.7 and later models and Claude Mythos Preview, where [`display` defaults to `"omitted"`](https://platform.claude.com/docs/en/build-with-claude/thinking#controlling-thinking-display). To receive text, set `display` (ruby: `display_`; csharp, go: `Display`) in your thinking configuration to one of these values:

* `"summarized"` returns a summary of Claude’s reasoning.
* `"updates"` is in beta and returns only the [progress updates](https://platform.claude.com/docs/en/build-with-claude/thinking#progress-updates) that some models write between tool calls.

A block whose `thinking` (csharp, go: `Thinking`) field is empty is still complete: the signature holds the reasoning. When you [send the turn back](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/change-tools-or-instructions#append-assistant-turns-exactly-as-returned), include the block like any other.

## No thinking block appears on some turns

Some responses contain no `thinking` block at all, even though thinking is configured.

This is normal with adaptive thinking: Claude skips thinking when it determines that it can answer directly. For more thinking, raise the effort level or [steer with prompting](https://platform.claude.com/docs/en/build-with-claude/thinking-steering-and-cost#tuning-thinking-behavior).

On models that accept it, [forced tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#forcing-tool-use) (a tool choice of `any` or `tool`) also skips thinking. To let Claude think first, use `tool_choice: {"type": "auto"}` and say in the prompt when to use the tool.

## Tool calls or XML tags appear in the text output

A response occasionally writes a tool call into its text instead of emitting a `tool_use` block, or includes `<thinking>` or other internal XML tags in its visible text. A leaked tool call never runs, and in agentic loops the leaked text stays in the conversation history, so later turns are affected as well.

This occurs on Claude Opus 5 when thinking is disabled, most commonly on tool-heavy workloads such as search. System-prompt rules instructing the model not to think or not to reason increase the tag leakage.

Re-enable thinking (the default) and use lower `effort` levels to control token cost instead. If your integration must keep thinking disabled, apply the prompting mitigations in [Running with thinking disabled](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5#running-with-thinking-disabled).

## The response stops with `stop_reason: "max_tokens"`

The response ends with `stop_reason: "max_tokens"`, often with a truncated or missing text block.

This occurs because thinking tokens count toward `max_tokens`, so a long thinking pass can consume the budget before the text response completes.

Raise `max_tokens` to leave room for both thinking and text, or lower `effort` so Claude spends less on thinking; see [Cost control](https://platform.claude.com/docs/en/build-with-claude/thinking-steering-and-cost#cost-control) and [Thinking and the context window](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-and-the-context-window).

## Cache hits drop after changing thinking settings

`cache_read_input_tokens` falls to zero on requests that previously hit the cache.

This occurs because the thinking configuration and the effort level (or its default) are part of the cached prompt prefix, so changing any of them starts a new prefix. Switching thinking modes and changing `budget_tokens` invalidate message cache breakpoints, and changing the effort value can. They can invalidate tool and system-prompt breakpoints too, depending on where the model renders the configuration.

Keep the thinking configuration and effort level constant across requests that share a conversation; setting a parameter explicitly to its default is equivalent to omitting it and does not invalidate. See [Thinking and prompt caching](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-and-prompt-caching).

## Setting effort does not change thinking

You change `effort` but thinking frequency or depth stays the same.

This occurs because effort is the primary thinking lever only in adaptive mode. On extended-thinking-only models, thinking depth is set by `budget_tokens` instead.

Adjust `budget_tokens` on those models, or check which mode your model runs in; see [Thinking and effort](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-and-effort). On Claude Opus 4.5, the one extended-thinking-only model that supports effort, effort composes with the budget; see [Budget rules and tuning](https://platform.claude.com/docs/en/build-with-claude/extended-thinking#budget-rules-and-tuning).

## Next steps

<CardGroup cols={3}>
  <Card title="Thinking" icon="brain" href="https://platform.claude.com/docs/en/build-with-claude/thinking">
    The overview: what thinking is, how to configure it, and how it interacts with tools, caching, and streaming.
  </Card>

  <Card title="Errors" icon="book" href="https://platform.claude.com/docs/en/api/errors">
    The full error reference, including the thinking configuration 400s with their exact server messages.
  </Card>

  <Card title="Migrating to adaptive thinking" icon="arrow-right" href="https://platform.claude.com/docs/en/build-with-claude/extended-thinking#migrating-to-adaptive-thinking">
    Convert `budget_tokens` requests to adaptive thinking with effort.
  </Card>
</CardGroup>
