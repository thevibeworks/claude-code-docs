---
title: Async tools with other features
url: https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features
description: Check whether a Messages API feature works with async tools, and which rules apply when it does.
---

This page lists how other Messages API features work with [async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools).

## Feature support

For the words that this page uses, see [Terms](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#terms) in Async tools.

This table shows which other features work with async tools and how:

| Feature | With async tools |
| ----- | ----- |
| [Prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching) | Supported: see [what affects the cache](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#prompt-caching). |
| [Preserved thinking](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking) | Supported: see [which edits fail the prefix check](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#preserved-thinking). |
| [Forcing tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools#forcing-tool-use) | Supported where the model and the thinking setting allow forced tool use. A forced choice [can pick the wait tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#declare-the-wait-tool). |
| [Structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs) | Supported: see [how to tell when the work has finished](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#structured-outputs). |
| [Token counting](https://platform.claude.com/docs/en/build-with-claude/token-counting) | Supported, by the same rules as a Messages request. A count includes the wait tool, the text that the API adds to results, and any call that Claude still receives after a compaction summary. |
| [Context editing](https://platform.claude.com/docs/en/build-with-claude/context-editing) | Supported. `clear_tool_uses_20250919` leaves every async call and all its results in place even after the call has ended. That [affects the cache](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#prompt-caching). |
| [Compaction on demand](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand) | Not available. With a running result or a late result in `messages`, a request that sets `compaction` returns a 400 error, even after every call has ended. |
| [Compaction at a token threshold](https://platform.claude.com/docs/en/build-with-claude/compaction-threshold) | Supported. The `compact_20260112` edit isn’t the `compaction` parameter. See [which messages to keep](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#compaction-at-a-token-threshold). |
| [Message threads](https://platform.claude.com/docs/en/build-with-claude/message-threads) | Supported with limits: see [Async tools on a message thread](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#async-tools-on-a-message-thread). |
| [Mid-conversation tool changes](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#mid-conversation-tool-changes) | Supported: see [what applies to a tool that you add or withdraw](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#mid-conversation-tool-changes). |
| [Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#server-side-fallback) | Supported with limits: see [Fallback models](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#fallback-models). |
| [Server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools), the [MCP connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector), and [programmatic tool calling](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling) | Supported with limits. Their calls [can’t be async](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#which-calls-can-be-async). For what to send beside them, see [With server tools in the request](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#with-server-tools-in-the-request). |
| [Advisor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool) | Supported. The advisor’s `model` must [support async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#availability-feature-support) if the request has the wait tool, a running result, or a late result. Otherwise, the request returns a 400 error. |
| [Inference hooks](https://platform.claude.com/docs/en/manage-claude/inference-hooks) | Available only to Claude Enterprise organizations: see [Current limitations](https://platform.claude.com/docs/en/manage-claude/inference-hooks#current-limitations). For what an AI security server receives, see [What the transcript contains](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#what-the-transcript-contains). |
| [Batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing) | Not available. In a batch, a request with the wait tool or `status` ends with an `errored` result. |
| [Tool runner (SDK)](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-runner) | Not available. Call the Messages API directly as in [Build an async tool loop](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-loop). |

## Prompt caching

A late result goes at the end of `messages`, so it usually changes nothing that is already cached. These things affect the cache:

* **An empty or missing response.** After an empty response or [a response that you leave out](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#after-a-response-that-you-leave-out), a late result can invalidate the cache from the previous result on.
* **A response that ends at a `compaction` block.** A late result right after such a response can invalidate the cache from the call’s latest result before the block on.
* **Adding the wait tool.** It changes `tools`, which invalidates the cache. Declare it on the first request.
* **Tool result clearing.** An async call’s results can keep the prompt over an `input_tokens` trigger (the default). Each new ordinary result can then make `clear_tool_uses_20250919` clear an older one, which invalidates the cache each time. Set `clear_at_least` to clear in larger batches.
* **A long wait.** A wait that outlasts the cache’s lifetime loses the cache.

To keep the cache during a long wait, send the previous request again with `max_tokens: 0` before the cache expires. The previous request is the one that Claude answered with the wait call. [Pre-warming the cache](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#pre-warming-the-cache) lists the requests that can’t use `max_tokens: 0`.

## Preserved thinking

Running results and late results are new content at the end of the conversation, so they pass the [prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks). Some edits can fail it, such as these:

* Adding the wait tool entry or editing it
* Editing a result that comes before a response with a thinking block
* After a [compaction summary](https://platform.claude.com/docs/en/build-with-claude/compaction-threshold), dropping or editing a call that was still running at that point or the call’s latest result before it

The [outcome of a failed prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks#outcomes) depends on the model.

## Structured outputs

With [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs), Claude can end its turn while a call is running, so a JSON response isn’t always the final answer. Give your schema a field that says whether the work has finished, or check your own running calls before you treat the response as final.

## Compaction at a token threshold

Normally, you can drop the messages that come before a `compaction` block. With async tools, if a call was still running at the block, keep them so that the call can still accept results. Keep them even after the call ends. [When an async tool call is still running](https://platform.claude.com/docs/en/build-with-claude/compaction-threshold#when-an-async-tool-call-is-still-running) in Compaction at a token threshold has the rules, including when you can drop the messages again.

## Async tools on a message thread

A message thread is short-lived (see [How long a thread lasts](https://platform.claude.com/docs/en/build-with-claude/message-threads#lifetime)), so a call that runs for minutes can outlive the thread, and the request with its late result then returns a 404 error. If that would happen to most of your late results, send the conversation without `thread`.

A thread starts with a create request, and each later request is a continue request. Follow these rules:

* **Declare the wait tool on the create request.** A continue request can’t send `tools`. If you didn’t declare it, replay the conversation in a new create request that does. That changes `tools`, so on some models you [leave out `thinking` blocks](https://platform.claude.com/docs/en/build-with-claude/message-threads#what-to-send).
* **Put a late result first.** Send a running result or a late result on a continue request like any other new message. A late result goes in the request’s first message. In that message, it goes before any text. Elsewhere in `messages`, it can cause a 404 error or the [`unexpected tool_use_id` error](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#unexpected-tool-use-id-found-in-tool-result-blocks).
* **Plan for a 404 error.** A continue request that sends a result can return a 404 error with the code `thread_not_found`. Plan for it each time you send a late result. It can happen even on a thread that you have just used. Some threads don’t accept late results at all, and only this error tells you so.
* **Replay to recover.** [Replay the conversation](https://platform.claude.com/docs/en/build-with-claude/message-threads#recover) from your own copy in a new create request that includes the result. A create request accepts every result that a request without `thread` accepts. The new thread can expire too, and on some threads each request with a later result returns the error again.

Expect the error for these results:

* A running result or a late result for a tool that a `tool_addition` block defined
* A late result on a thread that starts at a `compaction` block
* A running result or a late result after a response with an [unfinished server tool call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#with-server-tools-in-the-request), MCP connector call, or run of Claude’s code
* A late result after a response that ended the turn on a thread whose `tools` has a server tool

If a call is still running at a `compaction` block, send the conversation without `thread`: see [On a message thread](https://platform.claude.com/docs/en/build-with-claude/compaction-threshold#on-a-message-thread) in Compaction at a token threshold.

## Mid-conversation tool changes

With [mid-conversation tool changes](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#mid-conversation-tool-changes), a custom tool that a `tool_addition` block defines can have async calls. A call still accepts late results after a `tool_removal` block withdraws its tool.

In a request with a running result or a late result, the wait tool must be available after the last message. Otherwise, the request returns a [400 error](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#must-leave-the-wait-tool-available-after-its-last-message).

To stop Claude from calling a custom tool, keep its definition and withdraw the tool with a `tool_removal` block. [Mid-conversation tool changes](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#mid-conversation-tool-changes) are in beta. On a model without them, answer further calls to the tool with a `failed` result that says the tool is no longer available.

## Fallback models

These rules apply to a request with the wait tool, a running result, or a late result:

* Each model that you list in `fallbacks` must [support async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#availability-feature-support), or the request returns a 400 error.
* With `fallbacks: "default"`, the API skips fallback models that don’t support them. If that leaves no fallback model for the refusal’s category, the refusal stands.
* A model that you [fall back to on the client side](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#client-side-fallback) must support them too.

## With server tools in the request

A response can have a `server_tool_use` or `mcp_tool_use` block with no result: no later block in the response has its `id` as `tool_use_id`. The API runs that call when you send the next request. What you send depends on the response’s `stop_reason`:

* **`pause_turn`:** Send the response back with no `user` message after it (see [`pause_turn`](https://platform.claude.com/docs/en/build-with-claude/handling-stop-reasons#pause-turn) in Stop reasons and fallback). Send a late result after the next response that isn’t paused. The API accepts one with the paused response, but Claude might treat it as text in the other tool’s output, tell the user, and wait.
* **`tool_use`:** As usual, answer the response’s `tool_use` blocks in one `user` message. A first result can be a running result, and late results of earlier calls can go in the same message. Don’t [hold a wait call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#answer-a-wait-call).
* **Another value, such as `max_tokens`:** Leave the response out of `messages`. See [After a response that you leave out](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#after-a-response-that-you-leave-out).

With programmatic tool calling, a `tool_use` block whose [`caller` field](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling#the-caller-field-in-responses) names code execution is a call that Claude’s code made. It can’t be async, so answer it with a final result. A late result of another call can go in the same message.

While a server tool call, an MCP connector call, or a run of Claude’s code is unfinished, the `user` message can contain only `tool_result` blocks. Keep the user’s text until a response leaves none of them unfinished. See [When a server tool is still waiting](https://platform.claude.com/docs/en/build-with-claude/handling-stop-reasons#when-a-server-tool-is-still-waiting) in Stop reasons and fallback.
