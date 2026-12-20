---
title: Manage async tool calls
url: https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls
description: Send progress updates, show Claude's text to the user, and end an async tool call early.
---

A build has been running for 10 minutes. The user asks how far it got, and then cancels it.

This page covers the tasks that come up while an [async tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools) call is running. For the words that it uses, see [Terms](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools#terms) in Async tools.

## Before you begin

You need a tool loop that makes tool calls async, as [Make tool calls async](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async) describes.

## Send progress updates

A [late result](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#send-a-late-result) can be a running result, which lets you send output while the work continues:

```json
{
  "type": "tool_result",
  "tool_use_id": "toolu_01",
  "content": "Job 12: 120 of 228 tests done so far. FAILED test_login",
  "status": "running"
}
```

In `content`, say that the work is still running. Apart from the job ID, send only the output that you haven’t sent. Each update costs a request and a response from Claude, so collect what arrives between requests and send it as one block.

If a running result already carried the last output, end the call with a final result that has short `content`, such as `Job 12 has finished.` The API accepts a `completed` result with no `content`, but Claude might call `wait` for more output.

## Show Claude’s text to the user

Claude’s text doesn’t always reach you as a `text` block. On some models, text that Claude writes before a tool call (including `wait`) can come back as a `thinking` block. At the default `thinking.display` on those models, the block is empty. For the models and the settings, see [Progress updates between tool calls](https://platform.claude.com/docs/en/build-with-claude/thinking#progress-updates) on the Thinking page. There, a progress update is Claude’s own note, not a result that you send.

Claude can report on one call and then use `wait` for another, so the report is text before a tool call. If your application has to show such a report, give Claude a tool that sends the user a message:

* In the system prompt, tell Claude to use it for such reports and to reply in ordinary text when no call is running.
* As with the [wait tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#declare-the-wait-tool), declare it in `tools` on the first request.

For a sample tool, see [Create a send-to-user tool](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5#create-a-send-to-user-tool) in Prompting Claude Fable 5. The sample tool there isn’t specific to that model. For Claude Opus 5.5 and Claude Sonnet 5.5, see User-facing progress updates in [Prompting Claude Opus 5.5](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-5#user-facing-progress-updates) or [Prompting Claude Sonnet 5.5](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-5#user-facing-progress-updates).

This tool and the text that [Answer a wait call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#answer-a-wait-call) recommends make it more likely that your application gets Claude’s reply or report. Claude can still write text and then call `wait`. The recommended text helps less on Claude Fable 5 than on the other models.

## End a call early

Your application can stop work on a conversation while a call is running. For example, it might stop when the user cancels or the process shuts down. The API never requires a call to end. But if you send the conversation again later, the call’s latest result still says `running`, and Claude might wait for a result that never arrives.

Unless you can still send the call’s real outcome, end the call:

1. Write a `failed` result. Start its `content` with what identifies the work, such as the job ID. Then, add any output that you haven’t sent. End with `This tool call was stopped before it finished. Its outcome is unknown.`
2. Add the result to `messages`. If no response from Claude follows the call’s last result in `messages`, [replace the last result](https://platform.claude.com/docs/en/agents-and-tools/tool-use/manage-async-tool-calls#after-a-response-that-you-leave-out) instead of adding a second one. If that result is a progress update, keep its output in the new result, or it’s lost.
3. If the last response in `messages` has a `tool_use` block with no result, such as a held wait call, answer it in the same message. As [Answer a wait call](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#answer-a-wait-call) recommends, answer a wait call with `A result arrived.`

A `failed` result only tells Claude that the call has ended. It doesn’t stop the work itself, so stop that in your own code.

If you’ve stopped work on the conversation, you don’t need to send a request for this. The result takes effect the next time you send the conversation. To end one call while the conversation continues, send the result in your next request. If the last response has a server tool call or an MCP connector call with no result, follow [With server tools in the request](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#with-server-tools-in-the-request).

## Special cases

### After a response that you leave out

You might leave a response out of `messages`. For example, [the response is empty](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#if-the-response-is-empty), or `max_tokens` cut it off in the middle of a tool call. The `user` message that you sent last is then still the end of `messages`, so a new result goes in that same message. A message can contain only one result for each call. So what you do with a call’s new result depends on what the message contains for that call:

| In the message | New result | What to do |
| ----- | ----- | ----- |
| Nothing for the call | Running or final | Add the new result to the message. |
| The call’s first running result | Final | Replace the block with the new result alone. Keep what identifies the work, such as the job ID, in the new result. |
| The call’s first running result | Running | Leave the block as it is and don’t send the new output yet. |
| A progress update | Running or final | Replace the block with one that has the output of both and the `status` of the new result. Otherwise, the update’s output is lost. |

The two kinds of block differ for these reasons:

* **A first running result:** Output doesn’t belong in a [first running result](https://platform.claude.com/docs/en/agents-and-tools/tool-use/make-tool-calls-async#answer-a-call-with-a-running-result). For a final result, the API accepts one block with the text of both. But in this block, text that says that the work is still running can lead Claude to call `wait` and not report the outcome.
* **A progress update:** Words such as “so far” can stay in the block because the API tells Claude a late result’s `status`.

If the message has the call’s first running result and the new result is also running, keep waiting and send the new output in the call’s final result. To send it sooner, send the request again and send the output as a late result after Claude’s response.

Leave the message’s other blocks as they are. Even beside a new result, a wait call’s answer stays too: it says how that wait ended.

For example, Claude answers the first running result of job 12 with an empty response, and then the job finishes. The last message becomes:

```json
{
  "role": "user",
  "content": [
    {
      "type": "tool_result",
      "tool_use_id": "toolu_01",
      "content": "Job 12: 227 passed, 1 failed: test_login"
    }
  ]
}
```

On a [message thread](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools-with-other-features#async-tools-on-a-message-thread), a later request can’t change an earlier message. Edit your own copy and [replay the conversation](https://platform.claude.com/docs/en/build-with-claude/message-threads#recover) in a new thread.
