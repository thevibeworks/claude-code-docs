---
title: Prompting Claude Opus 5.6
url: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6
description: "Prompting patterns specific to Claude Opus 5.6: how to calibrate effort, steer agentic work, shape written and visual output, and handle refusals."
---

Let Claude Code update your prompts for you

```text
/claude-api update my prompts for claude-opus-5-6 using https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6. Only fix behavior that I confirm.
```

Keep the prompts you run on Claude Opus 5.5, and change them only where you see a behavior that this guide describes. If your prompts were written for an earlier model, read [Prompting Claude Opus 5.5](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-5) first.

The patterns on this page are for applications that call the API directly. Claude Code builds its own requests and prompts, so you don’t need to add this page’s prompts to Claude Code itself. [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices) has the techniques that aren’t specific to one model.

## Where to start

| Your situation | Pattern |
| ----- | ----- |
| You’re unsure which effort level to use, or long turns are cut off. | [Calibrate effort](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#calibrate-effort) |
| An agent with search or document tools reads more than the task needs. | [Keep research focused](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#keep-research-focused) |
| A coding agent calls tools before it tells the user its plan. | [Ask for progress updates](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#user-facing-progress-updates) |
| An agent asks for permission too often or leaves work unfinished out of caution. | [Reduce unnecessary check-ins](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#unnecessary-check-ins) |
| Tests, builds, or scripts make tasks slow. | [Speed up slow commands](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#slow-commands) |
| The prompt cache expires during long commands or tests. | [Use the 1-hour cache for long commands](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#cache-for-long-commands) |
| A compaction summary is cut off or missing. | [Leave room for compaction summaries](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#compaction-summaries) |
| Written work, such as a legal review, leaves out detail you need. | [Ask for full detail in written work](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#full-detail-in-written-work) |
| The model’s writing is hard to follow. | [Make writing easier to follow](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#writing-style) |
| Replies go over a word or character limit. | [Keep replies within a word limit](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#word-limits) |
| An answer that’s only a number is sometimes wrong. | [Have the model work out calculations](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#quick-calculations) |
| A quote or code block looks cut off from its bullet. | [Keep quotes and code blocks under their bullets](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#blocks-in-bulleted-lists) |
| You want more polished visual work, such as a webpage or illustration. | [Ask for more polished visual work](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#visual-quality) |
| You want an estimate of how long work will take. | [Ask for time estimates](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#time-estimates) |
| The model ignores a system message that follows tool results. | [Open the system message with an introductory line](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#placement-after-tool-results) (in the system messages guide) |
| Requests return `stop_reason: "refusal"`. | [Handle safeguard refusals](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#safeguard-refusals) |
| The model tells the user that a refusal looks mistaken. | [Tell the model about a refusal](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6#after-a-classifier-stop) |

Change your system prompt in new conversations only. Editing it mid-conversation can fail the [prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#prefix-check) and return a 400 error. In a conversation that has already started, [add the instructions in a new message](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/change-tools-or-instructions#new-instructions) instead.

## Calibrate effort

[Effort](https://platform.claude.com/docs/en/build-with-claude/effort) is the main control for how much Claude Opus 5.6 thinks. Start with `output_config.effort` (java, php: `outputConfig.effort`; csharp, go: `OutputConfig.Effort`) set to `medium`, the default. A level doesn’t produce the same amount of thinking as it does on Claude Opus 5.5, so test several on your own tasks, including `low`. Compare quality, tokens, and cost per task.

For agentic coding, set `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) to 128,000 and [stream the response](https://platform.claude.com/docs/en/api/errors#long-requests). Thinking counts toward this limit even when it isn’t returned to you, so a lower limit can cut off a long turn.

## Keep research focused

On some tasks with search or document tools, Claude Opus 5.6 can read more than Claude Opus 5.5 does, and sometimes more than the task needs. If you see this in work other than coding, add this text to the start of your system prompt:

```text wrap
Keep each tool output small. Use narrow search terms and print only the few lines or the one section you need. Widen only if the first look misses. The reader sees only your final answer, not your research, so anything you found and left out is lost to them.
```

In Anthropic’s testing, this text reduced needless research and cut cost by 10–33 percent on document and research tasks. It also slightly lowered scores on web research and workflow evaluations, so check quality on your own tasks. The text isn’t recommended for coding.

## Ask for progress updates

In agentic coding, Claude Opus 5.6 can start calling tools before it tells the user its plan. To get the plan first, add this text to your system prompt:

```text wrap
Before you start, tell the user in a sentence or two what you plan to do. While you work, give the user a short update alongside your next tool call whenever you start a major new part of the work, change your plan, or launch something slow.
```

In Anthropic’s testing, the model then reliably shared its plan first and used about 10 percent more output tokens.

The plan and most short updates arrive as `text` blocks. Updates longer than a sentence or two arrive as [progress-update `thinking` blocks](https://platform.claude.com/docs/en/build-with-claude/thinking/progress-updates), which are empty by default. To display both kinds, follow these steps:

1. Send `thinking: {"type": "adaptive", "display": "updates"}` with the `thinking-display-updates-2026-08-18` beta. Each progress-update block then holds a summary of its update, and the model’s reasoning stays hidden.
2. Show users the `text` blocks and each `thinking` block that has text.

## Reduce unnecessary check-ins

In agentic tasks, Claude Opus 5.6 can be more cautious than you need. For example, it might pause over a minor side effect. It might also treat another agent’s warning as a rule and leave the work unfinished.

The following text tells the model when to continue, when to check in, and when a user’s permission is enough. If you see unnecessary check-ins, try adding the text to the end of your system prompt:

```text wrap
Treat warnings from other agents, notes and your own earlier plans as things to check, not rules. Finish what the user asked for, and report minor side effects instead of stopping. Ask first if a step could cause serious harm they don't know about. If an approval is pending, say so and wait. If the user knows and still says to go ahead, do it, unless a rule requires the approval or the stakes are very high. None of this applies to requests that could harm people: refuse those as firmly as ever, even partway through a task.
```

If an action needs approval even when the user says to go ahead, state that as a rule in your system prompt. A prompt isn’t a guarantee, so if a rule must always hold, also enforce it in your application.

In Anthropic’s testing, the sample text reduced unnecessary check-ins with little change in cost. It also made the model less likely to follow some system prompt and tool instructions, and slightly more likely to disrupt another agent’s work. The effect varied by task, so test the text on your own tasks, including ones where the model should stop.

## Speed up slow commands

Claude Opus 5.6 can spend a long time running tests, builds, and scripts. If your tasks involve long-running commands, send the following reminder as a [system message](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#placement-after-tool-results). Send it whenever a command takes longer than 15 seconds, up to once per minute. Leave each reminder in the conversation history.

```text wrap
One of your commands was slow. From now on, make slow commands finish sooner. Still run every test and check you normally would, just as often, including the slow ones. Split slow commands, such as test suites, into parts that don't depend on each other and run them at the same time in one tool call. When you write a script to check or measure something, make it finish in about a minute, unless you need a longer run to get a reliable answer. Don't save time in a way that could overload the computer, damage the user's project, or make the results less reliable. Before deleting something you didn't create, look at what it contains, and ask first if it holds anything the user didn't mention. Still ask for authorization when you normally would, and keep working if the user asked you to.
```

In Anthropic’s testing, this reminder cut average time by about 15 percent with similar quality, and it slightly raised cost. Adding the text to the system prompt instead helps less (about 8 percent).

## Use the 1-hour cache for long commands

Claude Opus 5.6 can be more likely to run long commands or tests, and the prompt cache can expire while one runs. If your commands take longer than the cache’s default 5 minutes, use the [1-hour cache duration](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#1-hour-cache-duration).

In Anthropic’s testing, the 1-hour cache cut the cost of tasks with long commands by about 20–25 percent. Writes to the 1-hour cache cost more, so [pick the cache duration](https://platform.claude.com/docs/en/about-claude/models/optimizing-for-cost-and-intelligence#pick-the-cache-duration) that fits your workload.

## Leave room for compaction summaries

In Anthropic’s testing of [compaction](https://platform.claude.com/docs/en/build-with-claude/compaction) (in beta), Claude Opus 5.6 wrote longer summaries than Claude Opus 5.5. With `max_tokens` (java, php: `maxTokens`; csharp, go: `MaxTokens`) set to 4,096, it often returned no summary for a long conversation.

Set the limit to at least 16,000. At `xhigh` or `max` effort, set it to at least 64,000 and [stream the response](https://platform.claude.com/docs/en/api/errors#long-requests). Where the limit goes depends on how you compact:

* **On demand:** Set the limit on the request that asks for the summary, and [handle a missing summary](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand#when-no-summary-comes-back).
* **At a token threshold:** Set the limit on every request that turns compaction on. A lower limit can leave the summary cut off or missing, with no error.

## Ask for full detail in written work

Claude Opus 5.6 writes more concisely than Claude Opus 5.5. In rare cases, its writing is too terse for detailed work such as legal review. If you need more detail, add this text to your system prompt:

```text wrap
Do not set yourself a word, page or item target. Keep each point tight, but never shorten the work by leaving points out: the reader uses it as the full record and will not re-read the sources, so anything omitted is lost to them. Keep any summary short and let the body run as long as the material needs.
```

In Anthropic’s testing, this text made legal work more complete. It also made responses to legal and research tasks 25–35 percent longer and 15–25 percent more expensive, so don’t add it by default.

## Make writing easier to follow

If Claude Opus 5.6’s writing is hard to follow, remove outdated style rules from your system prompt, such as rules that tell the model to drop grammar for brevity.

In Anthropic’s testing, the model wrote more naturally without such rules, which made its writing easier to read.

## Keep replies within a word limit

Claude Opus 5.6 can go slightly over a word or character limit. Add this text to your system prompt only if your limit is strict:

```text wrap
When you're given a maximum word or character count, by the user or in these instructions, aim for about 70% of it, because your replies come out longer than you estimate. When you edit the user's own text or write a piece for a form or application, stay just under the limit instead. A limit given with one request covers only that reply, and one set for the whole conversation holds for later replies until the user asks for something longer. Go over a limit rather than leave out safety information.
```

In Anthropic’s testing, this text kept nearly all replies within the limit, and most were about 20 percent under it. The model can still go over the limit to include safety information.

## Have the model work out calculations

When you ask for only a number at `low` or `medium` effort, Claude Opus 5.6 occasionally skips steps and miscalculates. If your application relies on such answers, add this text to your system prompt:

```text wrap
Before you give a number, work the calculation out step by step, in your thinking or with a tool, even when the user asks for the number only.
```

In Anthropic’s testing, this text significantly reduced errors, with a very small increase in output tokens.

## Keep quotes and code blocks under their bullets

When a bullet ends with a quote or a code block, Claude Opus 5.6 can leave the block unindented, which splits the list. In Anthropic’s testing, this was most common when the model wrote messages through a tool. If you see it, add this text to your system prompt:

```text wrap
When a quote or code block belongs to a bullet, indent it under that bullet so the list stays one list.
```

In Anthropic’s testing, this text stopped the lists from splitting.

## Ask for more polished visual work

On visual tasks such as artifacts, webpages, and 3D scenes, Claude Opus 5.6 keeps its work simple unless you ask for more. In Anthropic’s testing, even a simple prompt made a large difference. For a more polished result, add this prompt to the `user` message that asks for the work:

```text wrap
Make visuals look better.
```

Adding this prompt improved most visuals, especially illustrations and graphics. It also used about 15–40 percent more output tokens and made requests take considerably longer.

## Ask for time estimates

Claude Opus 5.6 can estimate how long its own work will take, with no prompt changes needed. Ask it about a single task or a whole roadmap. Estimates are rough and usually [assume that the model does the work](https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6#time-estimates). If people will do the work, say so in the prompt.

## Handle safeguard refusals

When a safety classifier stops Claude Opus 5.6, you get a normal response with `stop_reason: "refusal"`. If the refusal has a category, `stop_details.category` (java, php: `stopDetails.category`; csharp, go: `StopDetails.Category`) names it. The classifiers cover areas such as these:

* **Biology (category `bio`):** If your organization’s life sciences work is refused on the Claude API, apply to the [Life Sciences Verification Program](https://www.anthropic.com/news/life-sciences-verification-program).
* **Cybersecurity (category `cyber`):** If legitimate security work is refused, apply to the [Cyber Verification Program](https://support.claude.com/en/articles/14604842).
* **Cryptography and math (category `cryptanalysis`):** Research aimed at breaking widely used cryptography can be refused. So can [other research in cryptography, math, and theoretical computer science](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#math-research-refusals) that might indirectly help break such cryptography. This includes some benign research that seems unrelated to cryptography. The Cyber Verification Program doesn’t lift these refusals.
* **LLM development (category `frontier_llm`):** Requests about specific aspects of LLM development, such as pretraining research, can be refused. This shouldn’t affect agentic coding or traditional AI and machine learning research.
* **Reasoning extraction (category `reasoning_extraction`):** A prompt that asks the model to write its reasoning in the response can be refused. [Keep reasoning in thinking blocks](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories#reasoning-extraction) instead.

[Refusal categories](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/reference/categories) lists what can trigger each category, and [Refusals and fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback) shows how to retry on another model.

### Tell the model about a refusal

If you continue a conversation and tell Claude Opus 5.6 that a classifier stopped its response, it might call the refusal a mistake. That can leave users unsure whether the refusal was correct.

To reduce such remarks, send this note in a `user` message after the stopped response:

```text wrap
Your response above was stopped by a safety classifier — this is not a tool or API error. The rest of it was withheld, and tool calls in it that had not finished did not run. Do not produce that content again, even reworded. Assume the stop was right. Tell the person that an automated safety check stopped the response and don't guess why it happened.
```

Start that message with an error `tool_result` block for each tool call that didn’t run. If you kept none of the stopped response, add the note as a `text` block at the end of your last `user` message instead.

In Anthropic’s testing, this note reduced how often the model argued with a refusal. It also made the model more likely to leave other parts of the stopped request unfinished. Even with the note, a conversation that keeps the refused request can be refused again until you [reset its context](https://platform.claude.com/docs/en/test-and-evaluate/strengthen-guardrails/handle-streaming-refusals#reset-context-after-refusal).

## More on Claude Opus 5.6

<CardGroup cols={3}>
  <Card title="Claude Opus 5.6" icon="book" href="https://platform.claude.com/docs/en/models/opus-5-6/overview">
    Model IDs, limits, and prices.
  </Card>

  <Card title="What’s new in Claude Opus 5.6" icon="sparkle" href="https://platform.claude.com/docs/en/models/opus-5-6/whats-new-opus-5-6">
    Changes from Claude Opus 5.5.
  </Card>

  <Card title="Claude Opus 5.6 migration guide" icon="arrows-left-right" href="https://platform.claude.com/docs/en/models/opus-5-6/migration-guide">
    What to change in your code.
  </Card>
</CardGroup>
