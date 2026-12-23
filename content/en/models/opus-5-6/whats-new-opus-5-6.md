---
title: What's new in Claude Opus 5.6
url: https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6
description: "What changes from Claude Opus 5.5 to Claude Opus 5.6: breaking changes, behavior differences, new capabilities, feature support, and refusals."
---

Let Claude check what would break

```text
/claude-api list what breaks moving to claude-opus-5-6. Don’t edit code.
```

Claude Opus 5.6 is built for long-running agentic coding and knowledge work. It accepts the same thinking, effort, and tool choice settings as Claude Opus 5.5.

These changes can break code written for Claude Opus 5.5:

* [30-day data retention is required, except for eligible organizations](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#data-retention)
* [Editing earlier turns returns an error by default](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#editing-earlier-turns)
* [Structured outputs have a new stop reason for rare schema mismatches](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#schema-checks)
* [Most nonstandard schema keywords return an error](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#schema-keywords)
* [Computer use on Amazon Bedrock requires the toolset](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#computer-use-toolset)
* [Some MCP server names return an error](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#mcp-server-names)
* [Fast mode requests can return an error](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#fast-mode)
* [Extended batch output isn’t available](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#extended-batch-output)

To update your code, follow the [Claude Opus 5.6 migration guide](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide). If you use a cloud platform, first check your [platform’s model ID and setup](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#use-the-claude-opus-5-6-model-id).

## Breaking changes

### 30-day data retention is required, except for eligible organizations

Claude Opus 5.6 requires 30-day data retention unless your organization is eligible to use it with zero data retention (ZDR). On the Claude API, a request that doesn’t meet this requirement returns a 400 error. On Claude Models on Google Cloud (Google managed), such a request returns a 403 error until you [turn on data sharing](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed#data-sharing). Claude Opus 5.5 has no such requirement.

If you use [Legacy ZDR](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope) or a cloud platform, [check whether you need to turn on retention](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#data-retention) before you switch.

### Editing earlier turns returns an error by default

When you send a thinking block back, the API checks that the system prompt, tools, and messages before it haven’t changed. On Claude Opus 5.6, a Messages API request that fails this check returns a [“bound to a different conversation” 400 error](https://platform.claude.com/docs/en/api/errors#thinking-block-conversation-mismatch) by default. Leaving an empty thinking block out of the history can fail the check, and so can a change in an MCP server’s tool list.

The same request might succeed on Claude Opus 5.5, so [check whether your code edits earlier turns](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#keep-earlier-turns-unchanged) before you switch. If another fix on this page changes your system prompt or tools, apply it in new conversations.

### Structured outputs have a new stop reason for rare schema mismatches

A response that doesn’t match your schema can have the stop reason `schema_enforcement_failed`, which Claude Opus 5.5 doesn’t return. Amazon Bedrock returns an error instead. This applies to [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) and [strict tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/strict-tool-use). To learn more, see [Troubleshooting structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/troubleshooting#schema-enforcement-failed).

Before you parse JSON or run a strict tool call, [check the stop reason and handle failures](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#schema-checks).

### Most nonstandard schema keywords return an error

With structured outputs or strict tool use, Claude Opus 5.6 returns a 400 error for most keywords that aren’t part of JSON Schema. [Remove or replace nonstandard keywords](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#schema-keywords) such as `nullable`, even if Claude Opus 5.5 accepts them.

### Computer use on Amazon Bedrock requires the toolset

Claude Opus 5.6 returns a 400 error for the `computer_20251124` tool, which Claude Opus 5.5 accepts on Amazon Bedrock. If you use that tool, [move to the `computer_toolset_20260801` toolset](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#computer-use-on-amazon-bedrock) and update your agent loop.

### Some MCP server names return an error

With the [MCP connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector), Claude Opus 5.6 returns a 400 error for some server names that Claude Opus 5.5 accepts. For example, `localhost:8080` fails because it contains a colon. Short names made of ASCII letters, digits, hyphens, and underscores need no change. Test any other name, and [rename the server if the API rejects it](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#mcp-server-names).

### Fast mode requests can return an error

If fast mode isn’t available for your Claude Opus 5.6 request, setting `speed: "fast"` returns an error. Check the [availability of fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode#feature-availability) before you switch, and [update requests that ask for it](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#fast-mode).

### Extended batch output isn’t available

On Claude Opus 5.5, the `output-300k-2026-03-24` beta header [raises the output limit for batch requests](https://platform.claude.com/docs/en/build-with-claude/batch-processing#extended-output-beta). The header has no effect on Claude Opus 5.6, so a request with `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) over the standard limit returns an error. If you send the header, [keep batch output within the standard limit](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#batch-output).

## Behavior differences

These differences can affect your application even when the API returns no error:

* **Effort:** Claude Opus 5.6 and Claude Opus 5.5 have the same five [effort levels](https://platform.claude.com/docs/en/build-with-claude/effort#effort-levels), but a level doesn’t mean the same amount of thinking on each. Start at `medium`, the default on both, and [test several levels on your own tasks](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#calibrate-effort).
* **Thinking summaries:** With `display: "summarized"`, Claude Opus 5.5 streams each summary during the reasoning. Claude Opus 5.6 returns each summary after the reasoning ends, and the rest of the response still streams. If you stream, update your client to [show progress and avoid timeouts](https://platform.claude.com/docs/en/build-with-claude/thinking/reference/blocks#summaries-that-dont-stream) during the wait. While the model thinks, the API sends an empty `thinking_delta` event about once a second. If your client has an idle timeout, reset it on any event.
* **Model switches:** Claude Opus 5.5’s thinking blocks carry over to [several other models](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#which-model-switches-keep-reasoning). Claude Opus 5.6’s blocks don’t carry over, so the API drops them from requests to other models. [Keep sending the full history](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#switching-models) so that Claude Opus 5.6 can read its blocks if you switch back.
* **Accounts:** Claude Opus 5.5’s thinking blocks aren’t tied to an account. Claude Opus 5.6’s blocks work only in the [account that produced them](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking#accounts-by-platform) or a linked one, and the API drops them elsewhere. If you use several accounts (organizations, on the Claude API), [continue each conversation where it started](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#replay-thinking-blocks-through-the-producing-account).
* **Compaction:** Claude Opus 5.6 writes longer summaries than Claude Opus 5.5 for [compaction](https://platform.claude.com/docs/en/build-with-claude/compaction), which is in beta. With a low `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`), a summary can be cut off or missing, so [leave room for the summary](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#compaction-max-tokens).
* **Context editing:** This beta feature can [clear old tool results](https://platform.claude.com/docs/en/build-with-claude/context-editing) from a conversation. Claude Opus 5.5 gets a warning first. Claude Opus 5.6 doesn’t, so [check that your agent saves the results it needs](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#context-editing-warning) in time.
* **Tool calls:** Claude Opus 5.6 calls server and client tools in the same response more often than Claude Opus 5.5. If you use both kinds, [check your tool loop](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#recommended-changes-from-claude-opus-5-5).

The model’s working style also differs. You can adjust it with a prompt in new conversations, which avoids [editing earlier turns](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#editing-earlier-turns):

* **Research:** With search or document tools, Claude Opus 5.6 might read more than Claude Opus 5.5, and sometimes more than the task needs. If the extra reading raises your costs, [keep its research focused](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#keep-research-focused).
* **Writing:** Claude Opus 5.6 writes more concisely than Claude Opus 5.5. In rare cases, it’s too terse for detailed work such as legal review. For that work, [ask for full detail](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#full-detail-in-written-work).
* **Plans:** In agentic coding, Claude Opus 5.6 might start calling tools before it says what it plans to do. If your users need the plan first, [ask for progress updates](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#user-facing-progress-updates).

### The API adds the model’s speed to the system prompt

The API adds a short note to the system prompt that tells Claude Opus 5.6 its approximate writing speed. The model uses this speed to make rough time estimates. For a task that you give it, the estimate usually assumes that the model does the work. Its plans might also leave out timelines and waiting periods, such as for a rollout. If you need a timeline, ask for one and say who will do the work.

The model gets the note even if you send no system prompt, and no request parameter turns it off. You aren’t billed for the note’s text, but it counts toward the context window and any [task budget](https://platform.claude.com/docs/en/build-with-claude/task-budgets). The model might mention its speed or repeat the note.

## New capabilities

Claude Opus 5.6 can build 3D scenes, simulations, and animated explainers by writing code. It can also reason about how physical parts fit and work together.

## Feature support

Claude Opus 5.6 reads thinking blocks from Claude Sonnet 5.6, Claude Fable 5.2, and Claude Mythos 5.2. Claude Opus 5.5 can’t read those blocks. A conversation that moves to Claude Opus 5.6 from one of these models or from Claude Opus 5.5 [keeps its reasoning](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#switching-models).

Claude Opus 5.6 has higher [schema complexity limits](https://platform.claude.com/docs/en/build-with-claude/structured-outputs/schema-rules#explicit-limits). A request can have 256 strict tools, compared with 20 on Claude Opus 5.5.

With `display: "titles"`, Claude Opus 5.6 can stream short titles that say what it’s working on, so your interface can show progress. These [thinking titles](https://platform.claude.com/docs/en/build-with-claude/thinking/titles) take the place of the thinking summary and are in beta on Claude 4 and later models.

## Refusals and fallback

When a safety classifier declines a request, you get a normal response with `stop_reason: "refusal"`. The response can also name a [refusal category](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories). Expect these differences from Claude Opus 5.5:

* **Biology:** Claude Opus 5.6 might decline some biology requests that Claude Opus 5.5 answers. These refusals have the `"bio"` category, which beneficial life sciences work can also trigger. If they block your organization’s work on the Claude API, apply to the [Life Sciences Verification Program](https://www.anthropic.com/news/life-sciences-verification-program).
* **LLM development:** The `"frontier_llm"` refusal category covers requests that might involve work that could speed up frontier AI development. Within this category, Claude Opus 5.6 declines more requests than Claude Opus 5.5 does about [specific aspects of LLM development](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#safeguard-refusals), such as pretraining research.
* **Cryptography and math research:** Both models can refuse research aimed at breaking widely used cryptography. Claude Opus 5.6 is more likely than Claude Opus 5.5 to refuse research that might indirectly help break such cryptography. That research spans [cryptography, math, and theoretical computer science](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#math-research-refusals), including some benign work that seems unrelated. All these refusals have the `"cryptanalysis"` category.
* **Disputed refusals:** If your application tells Claude Opus 5.6 about a refusal and continues, the model might say that the refusal looks mistaken. To reduce such remarks, [describe the refusal with the suggested wording](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#after-a-classifier-stop).

[Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback) can retry a refused request on Claude Opus 5.5, in addition to Claude Opus 5 and Claude Opus 4.8. The feature is in beta on [the platforms that support it](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback#feature-availability).

With `fallbacks: "default"`, [the refusal’s category determines the model](https://platform.claude.com/docs/en/models/opus-5-6/migration-guide#fallback-models), and some categories have none. If you name your own fallback models, you can add `claude-opus-5-5` to the list. If you write the retry yourself, [fallback credit](https://platform.claude.com/docs/en/build-with-claude/fallback-credit), which is in beta, applies to all three models. Server-side fallback never retries a `"general_harms"` or `"reasoning_extraction"` refusal.

## More on Claude Opus 5.6

<CardGroup cols={3}>
  <Card title="Claude Opus 5.6" icon="book" href="https://platform.claude.com/docs/en/models/opus-5-6/overview">
    Model IDs, limits, and prices.
  </Card>

  <Card title="Prompting Claude Opus 5.6" icon="lightbulb" href="https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6">
    What to change in your prompts.
  </Card>

  <Card title="Claude Opus 5.6 migration guide" icon="arrows-left-right" href="https://platform.claude.com/docs/en/models/opus-5-6/migration-guide">
    What to change in your code.
  </Card>
</CardGroup>
