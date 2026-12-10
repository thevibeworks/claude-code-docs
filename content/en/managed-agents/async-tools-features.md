---
title: Async tools with other session features
url: https://platform.claude.com/docs/en/managed-agents/async-tools-features
description: Check whether a Claude Managed Agents feature works with async tools, and which rules apply when it does.
featureMetadata:
  topic:
    title: Managed Agents
    url: https://platform.claude.com/docs/en/managed-agents/overview
  status: beta
  betaHeader: managed-agents-2026-04-01
---

This page lists how other Claude Managed Agents features work with [async tools](https://platform.claude.com/docs/en/managed-agents/async-tools). For what “open,” “stop,” and “waits on you” mean, see the [async tools terms](https://platform.claude.com/docs/en/managed-agents/async-tools#terms).

## Feature support

This table shows how each feature works in a session with async tools:

| Feature | With async tools |
| ----- | ----- |
| [Permission policies](https://platform.claude.com/docs/en/managed-agents/permission-policies) | Supported. See [what an approval holds back](https://platform.claude.com/docs/en/managed-agents/async-tools-safety#approvals-hold-one-call). |
| [Session budgets](https://platform.claude.com/docs/en/managed-agents/budgets) | Supported. See the [rules at the cap](https://platform.claude.com/docs/en/managed-agents/async-tools-features#session-budgets). |
| [Subagents and advisors](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration) | Supported. See the [rules for other threads](https://platform.claude.com/docs/en/managed-agents/async-tools-features#subagents-workflow-runs-and-advisors). |
| [Workflow runs](https://platform.claude.com/docs/en/managed-agents/workflow-runs) | Supported. See the [rules for other threads](https://platform.claude.com/docs/en/managed-agents/async-tools-features#subagents-workflow-runs-and-advisors). |
| [Defined outcomes](https://platform.claude.com/docs/en/managed-agents/define-outcomes) | Supported. See [when an evaluation starts](https://platform.claude.com/docs/en/managed-agents/async-tools-features#outcomes). |
| [MCP servers](https://platform.claude.com/docs/en/managed-agents/mcp-connector) | Supported. See the [time limits for calls](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#how-scripts-run). |
| [Self-hosted sandboxes](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes) | Supported. First, [update your worker](https://platform.claude.com/docs/en/managed-agents/async-tools-run#update-an-existing-client). |
| [Session webhooks](https://platform.claude.com/docs/en/managed-agents/webhooks) | Supported, but [a call might get no webhook](https://platform.claude.com/docs/en/managed-agents/async-tools-run#answer-tool-calls-as-they-arrive). |
| [Web fetch](https://platform.claude.com/docs/en/managed-agents/secure-deployment#restrict-web-search-and-web-fetch) | Supported. See the [rule for URLs in results](https://platform.claude.com/docs/en/managed-agents/async-tools-features#web-fetch). |
| [Scheduled deployments](https://platform.claude.com/docs/en/managed-agents/scheduled-deployments) | Supported. See [Run sessions with async tools](https://platform.claude.com/docs/en/managed-agents/scheduled-deployments#run-sessions-with-async-tools). |
| [OpenTelemetry spans](https://platform.claude.com/docs/en/api/opentelemetry/spans) | Supported. See [which spans appear](https://platform.claude.com/docs/en/managed-agents/async-tools-features#open-telemetry). |

## Session budgets

When the session reaches the cap of its [session budget](https://platform.claude.com/docs/en/managed-agents/budgets), these rules apply:

* New calls don’t run. A script gets an error for the first one that it makes.
* Open scripts and their open calls can continue, and they add to the list cost until they end. A call that you allow at the cap still runs.
* If a script makes another call after that error, the server ends the script once its open calls have results.
* If the server has paused scripts because the agent has a lot of unread output, it ends them once none of that thread’s calls runs or waits on you.
* To keep such scripts, raise or remove the budget before any of that thread’s open calls gets a result. For a call that waits on you, that means before you answer it.
* If the only calls that run on a thread are [MCP Tasks](https://platform.claude.com/docs/en/managed-agents/async-tools-features#mcp-tasks), the server cancels them and ends their scripts. It closes those scripts’ open calls, even calls that wait on you.

## Subagents, workflow runs, and advisors

The following rules apply when a session has more than one thread:

* A subagent’s call that waits on you reaches the primary thread’s stream immediately. A result that the server writes for that call appears on the subagent’s stream. If the server closes the call or you deny it, a copy of the error result also appears on the primary thread’s stream. The copy can come before the call’s event, so don’t start a call that already has a result. If the subagent’s thread is archived, its call might get no copy.
* A subagent can read a script’s output and then wait without replying to the primary thread. The server can remind it once to reply, which adds a model request.
* A subagent’s final reply to the primary thread waits until the subagent’s turn ends, but the subagent can send a message sooner.
* A [run’s thread](https://platform.claude.com/docs/en/managed-agents/workflow-runs#a-runs-threads) follows the rules for a subagent’s thread and two rules of its own. A [stop other than the budget](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#if-a-turn-stops-while-scripts-are-open) fails the thread, ends its scripts, and closes its open calls, even calls that wait on you. When the server accepts the thread’s result, it also ends the thread’s scripts and closes their calls. A result that you send for such a call can return 400 once the server has archived the thread. See [While a run is open](https://platform.claude.com/docs/en/managed-agents/workflow-runs#while-a-run-is-open).
* A thread stays `running` while it consults an [advisor model](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration#give-the-session-an-advisor), and a message can wait for the advice.
* Async tools don’t apply to an advisor’s thread or to the thread of an outcome evaluation.

## Outcomes

An outcome evaluation waits until the [turn ends](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#when-the-session-goes-idle), and so does a `user.define_outcome` that you send while the session is `running`. At `requires_action`, that event gets a 400 error.

## MCP Tasks

An MCP server can run a call as an **MCP Task**, which can last longer than the [usual time limit for an MCP tool](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#how-scripts-run). The agent can do other work in the meantime, and the script gets the result when the MCP Task ends.

The session must have async tools, and the MCP server must support the [MCP Tasks extension](https://modelcontextprotocol.io/extensions/tasks/overview) and protocol version `2026-07-28`. The MCP server determines which calls become MCP Tasks. To connect an MCP server, see [MCP connector](https://platform.claude.com/docs/en/managed-agents/mcp-connector) and [Authenticate with vaults](https://platform.claude.com/docs/en/managed-agents/vaults).

* **Events:** An MCP Task has the same events as any other MCP tool call. Its `agent.mcp_tool_result` event comes when the call ends.
* **Status:** The thread stays `running` while an MCP Task runs, so runtime accrues. For what happens at a session’s budget, see [Session budgets](https://platform.claude.com/docs/en/managed-agents/async-tools-features#session-budgets).
* **Progress:** The agent can’t see the progress of a running MCP Task, even if the MCP server reports it.
* **Time limit:** A call that becomes an MCP Task can stay open for up to 24 hours.
* **Reauthentication:** If the session requires reauthentication before the MCP Task ends, the session goes idle with an error, and the script doesn’t get the result. On [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#claude-managed-agents), that occurs 6 hours after the last user event, so send a `user.message` before then. That message doesn’t reauthenticate a subagent’s thread, so run long MCP Tasks on the primary thread. On first-party Claude Managed Agents, it can occur once a session is several days old, so start long MCP Tasks in a new session.

Anthropic’s server checks an MCP Task’s status until the MCP Task ends. In cases such as these, Anthropic’s server [closes the call with an error result](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#if-the-server-closes-a-call) instead. The work might still complete on the MCP server.

The table shows whether the MCP server gets a request to cancel the MCP Task:

| Case | Cancel request |
| ----- | ----- |
| Anthropic’s server ends the script, such as at an interrupt | Yes |
| The MCP Task asks for input, which a session can’t give | Yes |
| The call reaches its time limit | No |
| The MCP server rejects a status check, or status checks keep failing | No |

## Web fetch

A URL in a custom tool’s result might not count as a [URL that appeared in the session](https://platform.claude.com/docs/en/managed-agents/secure-deployment#restrict-web-search-and-web-fetch). If the agent must fetch the URL, check that it’s a URL that you expect, and then send it in a `user.message`.

## OpenTelemetry

A script has no [OpenTelemetry span](https://platform.claude.com/docs/en/api/opentelemetry/spans), and neither does a call that has no event. The span of a call that the API runs is a child of the turn span in which the call runs, and it can overlap model requests. A turn span covers one period of `running`, so a turn that goes idle at `requires_action` has more than one.
