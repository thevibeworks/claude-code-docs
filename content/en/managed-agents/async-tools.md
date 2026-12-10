---
title: Async tools in Claude Managed Agents
url: https://platform.claude.com/docs/en/managed-agents/async-tools
description: Let the agent keep working and respond to your messages while its tool calls run.
featureMetadata:
  topic:
    title: Managed Agents
    url: https://platform.claude.com/docs/en/managed-agents/overview
  status: beta
  betaHeader: managed-agents-2026-04-01
  zdr:
    eligibility: not-eligible
    note: Not eligible for ZDR, except for self-hosted Managed Agents under Legacy ZDR. Sessions are stateful resources; transcripts persist until you delete them.
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-mythos-5
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-5
    - claude-sonnet-5
    - claude-haiku-5-5
    - claude-opus-4-8
  supportedPlatforms:
    Claude API: beta
    Claude Platform on AWS: beta
    Claude Models on Google Cloud (Anthropic managed): beta
---

Suppose your agent starts a deploy that takes several minutes, and you want it to draft the release note in the meantime. By default, the agent can’t answer you or do anything else until the deploy ends.

With async tools, the agent can keep working and respond to your messages while its tool calls run. You turn async tools on for one session when you create it. If your agent’s tool calls are all short, a session without async tools is simpler. If you run your own tool loop, see [async tools on the Messages API](https://platform.claude.com/docs/en/agents-and-tools/tool-use/async-tools) instead.

Your client has to answer each tool call that waits on you when its event arrives. You might need to [update an existing client](https://platform.claude.com/docs/en/managed-agents/async-tools-run#update-an-existing-client). Read [Use async tools safely](https://platform.claude.com/docs/en/managed-agents/async-tools-safety) before you build. That matters most if a tool takes a risky step, such as a deploy or a payment.

## How async tools work

An ordinary tool call holds up the agent until the result arrives. With async tools, a script waits for the result instead, so the conversation goes on while the tool runs.

![The agent starts a script that calls a slow tool, and keeps answering your app until the script gives its output.](https://platform.claude.com/docs/images/async-tools-session.svg)

A sequence diagram. Your app gives the agent a task. The agent starts a script, and the script calls a slow tool that runs for minutes. Meanwhile, the conversation goes on: your app sends another message, and the agent replies. Then the tool returns its result to the script, the script gives its output to the agent, and the agent answers your app.

In a session with async tools, the agent can’t call its built-in, MCP, and custom tools directly. It writes short **scripts** that call them, and Anthropic’s servers run the scripts. A tool’s result goes to the script that made the call, and the agent reads the script’s output. Calls to all three kinds of tool can run while the agent continues.

The agent waits until a script gives output, a script ends, or a message arrives. It can then respond, start more scripts, or wait again. Each call keeps its [time limit](https://platform.claude.com/docs/en/managed-agents/async-tools-rules#how-scripts-run), except for calls that run as [MCP Tasks](https://platform.claude.com/docs/en/managed-agents/async-tools-features#mcp-tasks).

A call that runs emits the same types of events as in any other session, and no event shows a script or its output. The order changes, because events from the agent’s other work can come between a call and its result.

### Terms

The async tools pages use these terms for the state of the work:

* A call **waits on you** while it needs a confirmation or a result from your application or, in a [self-hosted sandbox](https://platform.claude.com/docs/en/managed-agents/self-hosted-sandboxes), from your worker.
* A call is **open** until it has a result.
* A script is **open** until the server ends it or until its code has completed and none of its calls is open.
* A **stop** halts the agent and usually leaves its scripts open. The budget, a refusal, and many errors cause a stop.

## Choose your path

* [Run a session with async tools](https://platform.claude.com/docs/en/managed-agents/async-tools-run): You want to turn async tools on and answer tool calls, in a new client or an existing one.
* [Build a client for async tools](https://platform.claude.com/docs/en/managed-agents/async-tools-tutorial): You want to learn by building one complete program.
* [Use async tools safely](https://platform.claude.com/docs/en/managed-agents/async-tools-safety): Your agent takes a risky step, or you rely on approvals.
* [Manage a session with async tools](https://platform.claude.com/docs/en/managed-agents/async-tools-manage): Your client works, and you want to send a message while calls run, end work early, or reconnect.
* [Async tools with other session features](https://platform.claude.com/docs/en/managed-agents/async-tools-features): You use another feature, such as subagents, outcomes, or scheduled deployments.
* [Script and thread rules for async tools](https://platform.claude.com/docs/en/managed-agents/async-tools-rules): You need an exact rule, such as a call’s time limit, when a thread goes idle, or what happens to scripts when the agent stops.
* [Errors in sessions with async tools](https://platform.claude.com/docs/en/managed-agents/async-tools-errors): A request failed, or the session reported an error.

## Availability

Async tools in Claude Managed Agents are in beta on select models.

### API support

#### [Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview)

* Availability: Available
* Usage: Set `async_tools` to `{"type": "enabled"}` when you create the session.

| Status | Cloud platforms | Models |
| ----- | ----- | ----- |
| Beta | Claude API, [Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed) | [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview), [Claude Mythos 5.2](https://platform.claude.com/docs/en/models/mythos-5-2/overview), [Claude Fable 5.1](https://platform.claude.com/docs/en/models/fable-5-1/overview), [Claude Mythos 5.1](https://platform.claude.com/docs/en/models/mythos-5-1/overview), [Claude Fable 5](https://platform.claude.com/docs/en/models/fable-5/overview), [Claude Mythos 5](https://platform.claude.com/docs/en/models/mythos-5/overview), [Claude Opus 5.5](https://platform.claude.com/docs/en/models/opus-5-5/overview), [Claude Opus 5](https://platform.claude.com/docs/en/models/opus-5/overview), [Claude Sonnet 5.5](https://platform.claude.com/docs/en/models/sonnet-5-5/overview), [Claude Sonnet 5](https://platform.claude.com/docs/en/models/sonnet-5/overview), [Claude Haiku 5.5](https://platform.claude.com/docs/en/models/haiku-5-5/overview), [Claude Opus 4.8](https://platform.claude.com/docs/en/models/opus-4-8/overview) |
| Beta | [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws) | [Claude Fable 5.2](https://platform.claude.com/docs/en/models/fable-5-2/overview), [Claude Fable 5.1](https://platform.claude.com/docs/en/models/fable-5-1/overview), [Claude Fable 5](https://platform.claude.com/docs/en/models/fable-5/overview), [Claude Opus 5.5](https://platform.claude.com/docs/en/models/opus-5-5/overview), [Claude Opus 5](https://platform.claude.com/docs/en/models/opus-5/overview), [Claude Sonnet 5.5](https://platform.claude.com/docs/en/models/sonnet-5-5/overview), [Claude Sonnet 5](https://platform.claude.com/docs/en/models/sonnet-5/overview), [Claude Haiku 5.5](https://platform.claude.com/docs/en/models/haiku-5-5/overview), [Claude Opus 4.8](https://platform.claude.com/docs/en/models/opus-4-8/overview) |

### Required beta headers

[Beta headers overview](https://platform.claude.com/docs/en/api/beta-headers)

Beta headers allow you to access experimental features and new model capabilities before they become part of the standard API.

* `managed-agents-2026-04-01`

### Data handling

[Data handling overview](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#feature-eligibility)

| Item | Zero data retention | HIPAA |
| ----- | ----- | ----- |
| Status | Not eligible | Not eligible |
| Details | Not eligible for ZDR, except for self-hosted Managed Agents under Legacy ZDR. Sessions are stateful resources; transcripts persist until you delete them. [Learn more](https://platform.claude.com/docs/en/managed-agents/self-hosted-data-and-access#how-long-data-is-kept) | Not eligible for HIPAA. Applies to all Managed Agents sub-features. |

Applicable endpoints:

* `/v1/agents`
* `/v1/sessions`
* `/v1/environments`
