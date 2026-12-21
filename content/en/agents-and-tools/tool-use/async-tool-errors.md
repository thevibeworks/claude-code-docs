---
title: Async tool errors
url: https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors
description: Find the fix and the cause of 400 errors that a Messages API request with async tools can return.
---

This page lists errors that the Messages API returns for a request that uses [async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools).

For a Claude Managed Agents session, see [Errors in sessions with async tools](https://platform.claude.com/docs/en/managed-agents/async-tools-errors).

## What the errors have in common

Keep these points in mind when you look up an error:

* Each error that has a heading on this page is a 400 `invalid_request_error`. The API returns it before it calls Claude.
* Each heading quotes part of the error’s message.
* Most messages start with the path of the block or field that caused the error. In this example, it’s the first block of the third message:

```text wrap
messages.2.content.0: a `tool_result` can set `status: "running"`, or follow an earlier result of the same call, only when the call's tool is a custom tool that the request defines.
```

On a [message thread](https://platform.claude.com/docs/en/build-with-claude/message-threads), a request that sends a result can also get a 404 error, `thread_not_found`. See [Async tools on a message thread](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#async-tools-on-a-message-thread).

[Batch processing](https://platform.claude.com/docs/en/build-with-claude/batch-processing) doesn’t support async tools. In a batch, a request with the wait tool or a `tool_result` block’s `status` field ends with an `errored` result instead of a 400 error. Send such a request outside a batch.

### Terms

For the words that this page uses, see [Terms](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#terms) in Async tools. A request uses async tools if it has the wait tool, a running result, or a late result.

### Turn async calls into ordinary calls

Some fixes on this page ask you to turn a conversation’s async calls into ordinary calls that each have one final result. If a fix names one call, apply the steps to that call alone. On a [message thread](https://platform.claude.com/docs/en/build-with-claude/message-threads), edit your own copy and [replay the conversation](https://platform.claude.com/docs/en/build-with-claude/message-threads#recover) in a new create request.

The following edits invalidate the prompt cache from the first edited message on. If you remove the wait tool, they invalidate it from the start. If responses have thinking blocks, the edits can also fail the prefix check: see [Preserved thinking](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#preserved-thinking) in Async tools with other features.

To turn the calls into ordinary calls, follow these steps:

1. End each running call. Wait for its final result or [end the call yourself](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#end-a-call-early).
2. In `messages`, replace each async call’s first result with one final result that contains the output that Claude should keep. Leave out text that says that the call is running.
3. Remove the call’s late results from `messages` and drop any `user` message that this leaves empty. If `messages` then end with a response from Claude, add a `user` message after it.
4. If the fix says so, remove the wait tool from `tools`. In that case, also remove any `tool_addition` or `tool_removal` block that refers to it. Earlier wait calls and their results can stay in `messages`.

## Tools, models, and parameters

### `a request with a running or late result needs an entry for the wait tool`

Add the wait tool to `tools`: see [Declare the wait tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#declare-the-wait-tool). If `tools` has a custom tool named `wait`, first rename that tool and its earlier calls in `messages`. It doesn’t count as the wait tool. On a message thread, a continue request can’t send `tools`, so [replay the conversation](https://platform.claude.com/docs/en/build-with-claude/message-threads#recover) in a new create request that declares the wait tool.

**Cause:** `messages` contain a running result or a late result, and `tools` has no entry for the wait tool.

### `must leave the wait tool available after its last message`

The fix depends on which [mid-conversation tool change](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#mid-conversation-tool-changes) took the wait tool away.

If a `tool_removal` block withdrew the wait tool, add the tool back with a `tool_addition` block as in this section’s example. On a message thread, send the block in the continue request that sends the result.

If a `tool_addition` block defined a custom tool named `wait`, which replaced the wait tool, the fix edits a `system` message. If you have already sent it, the edit [invalidates the prompt cache](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#combining-with-prompt-caching) from that point on. It can also fail the [prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks) for later thinking blocks. Follow these steps:

1. Give the custom tool another name in every block that defines it and rename its earlier calls in `messages`. If Claude never called that tool, you can remove the block instead. The error message names that fix. Until you rename the tool or remove the block, a later reference to `wait` doesn’t bring the wait tool back.
2. If a `tool_removal` block also withdrew the wait tool, add it back too.
3. On a message thread, [replay the conversation](https://platform.claude.com/docs/en/build-with-claude/message-threads#recover) in a new create request.

To add the wait tool back, put the block in a `system` message at the end of `messages` after the last `user` message:

```json
{
  "role": "system",
  "content": [
    {
      "type": "tool_addition",
      "tool": { "type": "tool_reference", "name": "wait" }
    }
  ]
}
```

The reference names the wait tool’s entry in `tools`, so keep that entry: a `tool_addition` block can’t define the wait tool. Without a thread, keep this message in `messages` on later requests too. [Limitations of mid-conversation system messages](https://platform.claude.com/docs/en/build-with-claude/mid-conversation-system-messages#limitations) lists where a `system` message can go.

**Cause:** The wait tool has to be available after the last message for as long as `messages` contain a running result or a late result. This applies even after every call has ended.

### `Tool names must be unique`

Give each custom tool its own name. The wait tool’s name is always `wait`, so rename a custom tool that has that name. If you rename a tool, rename its earlier calls in `messages` too.

**Cause:** Two tools in `tools` share a name, for example, the wait tool and a custom tool named `wait`.

### `does not support async tools`

Use a [model that supports async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#availability-feature-support).

To keep the model, [turn the async calls into ordinary calls](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#turn-async-calls-into-ordinary-calls) and remove the wait tool from `tools`.

**Cause:** The request uses async tools, and its model doesn’t support them.

### `not available for HIPAA-configured organizations`

[Turn the async calls into ordinary calls](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#turn-async-calls-into-ordinary-calls) and remove the wait tool from `tools`.

**Cause:** The request uses async tools, and its organization has HIPAA readiness enabled. Async tools aren’t available to such an organization.

### `uses async tools, which that model does not support`

For each model in the [`fallbacks` list](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback/server-side-fallback#name-your-own-fallback-models) that doesn’t support async tools, remove it or replace it with a [model that supports async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#availability-feature-support). If none is left, leave `fallbacks` out.

**Cause:** The request uses async tools, and one of its fallback models doesn’t support them.

### `cannot be used as an advisor in a request that uses async tools`

Set the [advisor tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool)’s `model` to an advisor model that [supports async tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#availability-feature-support) or remove the advisor tool from `tools`. If `messages` have thinking blocks, either change can fail the [prefix check](https://platform.claude.com/docs/en/build-with-claude/preserved-thinking/prefix-checks). Removing the tool also has conditions of its own. Read [Multi-turn conversations](https://platform.claude.com/docs/en/agents-and-tools/tool-use/advisor-tool#multi-turn-conversations) on the advisor tool page first.

**Cause:** The request uses async tools, and the advisor tool’s `model` doesn’t support them.

### `` `compaction` cannot be used with a running or late `tool_result` ``

Leave the `compaction` parameter out. How you can still shorten the conversation depends on whether `messages` contain a `compaction` block that [compaction on demand](https://platform.claude.com/docs/en/build-with-claude/compaction-on-demand) returned:

* **`messages` contain no such block:** Use [compaction at a token threshold](https://platform.claude.com/docs/en/build-with-claude/compaction-threshold). It’s a `context_management` edit, and it works with async tools.
* **`messages` contain such a block:** The API rejects compaction at a token threshold on such a request. To use the `compaction` parameter again, [turn the async calls into ordinary calls](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#turn-async-calls-into-ordinary-calls).

**Cause:** The request sets the `compaction` parameter, which belongs to compaction on demand, and `messages` contain a running result or a late result. This applies even after every call has ended.

## Results

### `only when the call's tool is a custom tool that the request defines`

The fix depends on the call’s tool:

* **The tool isn’t a custom tool, such as the wait tool or the bash tool:** In `messages`, replace the call’s results with one final result. As for any tool call, send it once the tool has finished. Such a tool’s calls [can’t be async](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#which-calls-can-be-async).
* **You removed the custom tool’s definition from the request:** Put the definition back. Keep it in every later request even after the call has ended. The running result needs the definition too, so dropping only a late result doesn’t help.

The path points to the call’s running result. It can be an old one even in a request that sends no new result.

**Cause:** A call that has a running result needs its tool defined as a custom tool for as long as that result is in `messages`.

To stop Claude from calling a custom tool, see [how to withdraw a tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#mid-conversation-tool-changes) in Async tools with other features.

### ``a `tool_result` for a call made by a program``

Send a final result in place of the running result. Code that Claude wrote made this call ([programmatic tool calling](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling)). The code waits about 4 minutes for the result: see [Container expiration during tool call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling#container-expiration-during-tool-call) on that page. What to send depends on the work:

* **It ends within that time:** Send one final result when the work is done.
* **It takes longer:** Send one final result within that time and say in it that the work continues. Claude can get the output from a later tool call, for example, a call to a tool that reports the work’s status.

**Cause:** The call’s result has `status: "running"`. A call that code makes [can’t be async](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#which-calls-can-be-async).

To avoid the error with a slow tool, set the tool’s [`allowed_callers` field](https://platform.claude.com/docs/en/agents-and-tools/tool-use/programmatic-tool-calling#the-allowed-callers-field) to `["direct"]` or leave the field out. Claude then calls the tool directly, and a direct call can be async.

### ``a `tool_result` that holds a `tool_reference` block``

The fix depends on which result has the [`tool_reference` blocks](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-search-tool#custom-tool-search-implementation):

* **A call’s first result:** Send one final result in its place once the tool has finished. Put only the `tool_reference` blocks in it. With other content beside them, the request returns the [`cannot be mixed with other content`](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#cannot-be-mixed-with-other-content) error.
* **A progress update:** Remove the `tool_reference` blocks. If the result has no other content, remove the result too. If that leaves the `user` message empty, don’t send the request. Send the call’s next result when it’s ready.
* **A late result that ends the call:** Remove the `tool_reference` blocks. If that leaves the result with no `content`, add short text to its `content` that says how the call ended.

In the last two cases, Claude might need the blocks. If so, [turn the call into an ordinary call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#turn-async-calls-into-ordinary-calls) instead and put only those blocks in its one final result. Other calls can stay async, and the wait tool stays in `tools`.

Claude doesn’t receive what you remove. [`was sent after the call ended`](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#was-sent-after-the-call-ended) says how Claude can still get the output.

**Cause:** A running result or a late result has a `tool_reference` block in its `content`. This applies even if it’s the only block. A call that returns `tool_reference` blocks accepts one result only.

### `cannot be mixed with other content`

Remove the other blocks from the result’s `content` so that it has only the [`tool_reference` blocks](https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-search-tool#custom-tool-search-implementation).

[`was sent after the call ended`](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#was-sent-after-the-call-ended) says how Claude can still get the output that you remove.

**Cause:** A tool result can’t have text, an image, or a document beside `tool_reference` blocks. For a running result or a late result, the request returns the [``a `tool_result` that holds a `tool_reference` block``](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#a-tool-result-that-holds-a-tool-reference-block) error instead.

To avoid the error, answer each call to a tool that can return `tool_reference` blocks with one final result once the tool has finished. Keep other blocks out of that result.

### `` `status` and `is_error` cannot be sent together ``

Keep `status` and remove `is_error` from the block. For a result that failed, set `status` to `"failed"`. [The values of `status`](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#the-values-of-status) says what each value means.

If an SDK helper sets `is_error` for you, build the `tool_result` block yourself without the helper.

**Cause:** One block has both fields. `is_error: false` counts.

### ``content cannot be empty if `is_error` is true``

Say what failed in `content`.

**Cause:** A result with `status: "failed"` or `is_error: true` has no `content`, or its `content` is empty.

### ``all content must be type `text` if `is_error` is true``

Send only text in the result’s `content`.

**Cause:** A result with `status: "failed"` or `is_error: true` has a block of another type in `content`, such as an image.

### `Input should be 'running', 'completed' or 'failed'`

Set `status` to one of those three values. [The values of `status`](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#the-values-of-status) says what each means.

**Cause:** The block’s `status` has another value.

### `` `tool_use` ids were found without `tool_result` blocks immediately after ``

In the message right after Claude’s response, answer every call of that response ahead of any other content. A wait call needs an answer too. See [Answer a wait call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#answer-a-wait-call).

**Cause:** A call in one of Claude’s responses has no result in the message right after it or has other content ahead of its result. It can be the wait call in the last response.

## Late results

Most of the [errors under Results](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#results) apply to a late result too.

### `each tool_use must have a single result`

Find the two results for one call that have no response from Claude between them in `messages`. The fix depends on the older of the two:

* **It’s the call’s first running result:** If the newer result is final, replace the two results with the newer one alone. If the newer one is running too, remove it instead and send its output after Claude’s next response.
* **It’s a progress update:** Replace the two results with one block that has the output of both and the `status` of the newer result.
* **It’s a final result:** Drop the newer one. A call accepts no more results after its final result.

[After a response that you leave out](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#after-a-response-that-you-leave-out) in Manage async tool calls has more detail.

**Cause:** Two results for one call have no response from Claude between them. Two progress updates in a row can cause this. So can a response that you left out because it was empty or because `max_tokens` cut it off.

### `was sent after the call ended`

Drop the result that came after the call’s final result.

Claude doesn’t receive the dropped output. If Claude still needs it, return it from a later tool call, for example, a call to a tool that reports the work’s status.

**Cause:** The call had a running result and then a final result, and this result followed the final one. A call accepts no more results after its final result.

### ``unexpected `tool_use_id` found in `tool_result` blocks``

Search the request’s `messages` for a `tool_use` block whose `id` is the result’s `tool_use_id`:

* **You find one:** The call’s first result was final, so the call was never async, and this is a second result for it. A result with no `status` is final even if its `content` says that the work has only started. Drop the late result. To send more than one result for a call, answer the call with a running result first.
* **You find none because the `tool_use_id` is wrong:** Correct it.
* **You find none because a message thread contains the call:** In the continue request’s first message, put the late result before any text.
* **You find none because the messages that contained the call are gone:** Put them back from your own copy. They have to include the call and its results. With no copy, drop every result of that call. Messages go missing, for example, when you trim the history or drop the messages before a `compaction` block. [Send a late result](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#send-a-late-result) says what to keep.

[`was sent after the call ended`](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tool-errors#was-sent-after-the-call-ended) says how Claude can still get the output of a result that you drop.

**Cause:** The result isn’t a call’s first result, and no async call in `messages` has its `tool_use_id`.

### `` `tool_result` blocks must come before other content ``

The fix depends on where the other content is:

* **In the same `user` message as the late result:** Move that message’s `tool_result` blocks ahead of it.
* **In its own `user` message right before the late result:** Move it after the results or drop it.

**Cause:** Other content, such as text or an image, comes before a late result. The API merges consecutive `user` messages, so content in the message before counts too.

## Next steps

<CardGroup cols={2}>
  <Card title="Claude API errors" icon="info" href="https://platform.claude.com/docs/en/api/errors">
    Look up an error that isn’t on this page and see which errors to retry.
  </Card>
</CardGroup>
