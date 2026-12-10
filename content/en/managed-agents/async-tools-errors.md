---
title: Errors in sessions with async tools
url: https://platform.claude.com/docs/en/managed-agents/async-tools-errors
description: Find the fix and the cause of errors that you can get in a session with async tools.
featureMetadata:
  topic:
    title: Managed Agents
    url: https://platform.claude.com/docs/en/managed-agents/overview
  status: beta
  betaHeader: managed-agents-2026-04-01
---

This page lists the errors that the API returns or reports for a session with [async tools](https://platform.claude.com/docs/en/managed-agents/async-tools). For what “open,” “stop,” and “waits on you” mean, see the [async tools terms](https://platform.claude.com/docs/en/managed-agents/async-tools#terms).

## While you create a session

Each of these errors has the status 400. The first two have the error code `async_tools_unsupported`, and their headings quote part of the message.

### `does not support async tools`

Choose a model that [supports async tools](https://platform.claude.com/docs/en/managed-agents/async-tools#availability-feature-support), or omit `async_tools` (java, php: `asyncTools`; csharp, go: `AsyncTools`).

**Cause:** The model that the message names doesn’t support async tools. The API checks the agent’s model after any [configuration overrides](https://platform.claude.com/docs/en/managed-agents/sessions#override-agent-configuration-for-a-session). It also checks the model of each [predefined agent](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration#predefined-and-inline-agents) that the agent lists, even one that the session never starts. It doesn’t check the advisor’s model.

### `is not available for this session`

Omit `async_tools` (java, php: `asyncTools`; csharp, go: `AsyncTools`), or contact support.

**Cause:** Anthropic doesn’t offer async tools to the caller or for the session’s configuration, or it has stopped offering them. If Anthropic stops offering async tools for new sessions, existing sessions keep them.

### The request sets the field to `null`

To create the session without async tools, omit the field or set it to `{"type": "disabled"}`. The response then has `{"type": "disabled"}`.

**Cause:** The API doesn’t accept `"async_tools": null`.

## While you send a message

The API can reject a `user.message` event in cases such as these:

| Cause | Status | Fix |
| ----- | ----- | ----- |
| The request also has a `user.interrupt` or `user.define_outcome` event while the session is at `requires_action`. | 400 | Send the interrupt in its own request. Answer the calls before you define an outcome. |
| The session reached its budget. | 400 | [Raise or remove the budget](https://platform.claude.com/docs/en/managed-agents/budgets#resume-a-session-at-its-budget). |
| The request uses a credential that Anthropic issued to the agent’s environment or limited to one session. | 403 or 400 | Send the message from your application instead. |
| The workspace doesn’t allow the session’s [inference geography](https://platform.claude.com/docs/en/manage-claude/data-residency). An answer to a call might get this error too. | 400 | Allow the geography again. You can still interrupt the agent. |

## While the session runs

These errors appear as events on the session’s stream.

### The session stays `running` after a `session.error` event

This is expected while scripts are open. To end them, [interrupt the agent](https://platform.claude.com/docs/en/managed-agents/async-tools-manage#interrupt-the-agent).

**Cause:** Many errors [stop the agent but leave its scripts open](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#if-a-turn-stops-while-scripts-are-open).

### `model_request_failed_error`

Other failed model requests have this type too. With async tools, also check these causes:

* **The Messages API refuses async tools for the thread’s model or for your organization:** Interrupt the agent to end its open scripts. Then, create a new session without async tools or, if the model is the cause, with a supported model.
* **The workspace doesn’t allow the session’s inference geography:** Allow the geography again, and then send a message. The error’s message doesn’t name the geography.

For what these errors do to open scripts, see [If an error ends the scripts](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#if-an-error-ends-the-scripts).

### A call has an error result that you didn’t send

Stop the call’s work in your own code if it must not continue.

**Cause:** The server [closed the call](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#if-the-server-closes-a-call), such as at an interrupt. A denied call also gets an error result, and so does a built-in or MCP call that fails.

## Next steps

<CardGroup cols={2}>
  <Card title="Claude API errors" icon="info" href="https://platform.claude.com/docs/en/api/errors">
    Look up errors that aren’t specific to async tools.
  </Card>
</CardGroup>
