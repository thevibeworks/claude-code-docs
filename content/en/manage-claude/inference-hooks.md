---
title: Inference hooks
url: https://platform.claude.com/docs/en/manage-claude/inference-hooks
description: Send governed prompts and tool calls, and, in beta, details of some uploaded files, to your organization's AI security server for an allow or deny verdict before Claude acts on them.
---

<Note>
  Inference hooks are available only to Claude Enterprise organizations. Configuring them requires the `organization:manage` permission in claude.ai, which only the Owner and Primary owner roles hold; see [Configure Inference hooks](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration).
</Note>

Inference hooks let a Claude Enterprise organization route governed prompts through an AI security server, an HTTPS service that the organization or its security vendor operates, before inference runs. In beta, the server can also check some uploaded files: their details and, if an Owner turns on **Send file content**, the whole file. When a user submits a prompt, Anthropic sends the conversation transcript to your AI security server and waits for an allow or deny verdict; a denied request never reaches the model. Security and compliance teams use Inference hooks to enforce data policies inline, and developers build the AI security server that evaluates each request.

Because the hook runs on Anthropic’s servers, after the request leaves the client and before the model runs, it applies to every governed request uniformly, across all Claude products in your organization, with nothing to install or deploy on user devices. [File checks](https://platform.claude.com/docs/en/manage-claude/inference-hooks-file-checks), which are in beta, run on Anthropic’s servers too, but they cover only some uploads on claude.ai.

There are three hook events. `prompt` fires once for each governed inference request, before inference starts. `tool_call` fires when Claude’s response contains tool calls, before any of them runs, in organizations that have **Validate tool calls** on. Both need **Check prompts and tool calls**, which is on by default; see [Choose what to check](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration#choose-what-to-check). `file` fires for a file that a file check covers, before the file is stored, in organizations that have **Check files** on.

***

## How Inference hooks work

1. A user submits a prompt on a governed surface.
2. Anthropic sends an HTTPS `POST` to your organization’s configured AI security server endpoint. The request body carries the conversation transcript, and each request is signed according to the [Standard Webhooks](https://www.standardwebhooks.com/) specification once your organization generates its signing secret, so your server can verify it came from Anthropic.
3. Your AI security server evaluates the content and responds with a verdict within the verdict timeout your organization configures (5 seconds by default).
4. On `allow`, inference proceeds normally. On `deny`, the request is rejected and the user sees a blocked-by-policy message assembled from two parts: the per-request reason your AI security server supplied in the verdict’s `deny_reason` field, followed by a standing message your administrators configure (for example, who to contact or where to request an exception). If your administrators haven’t configured one, a built-in default directs the user to contact them. Each denial is also recorded in your organization’s [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed).

The following diagram traces one example (a Cowork request where Claude also calls an O365 tool) to illustrate which parts of the flow are hooked. The hooked points are the diagram’s steps 1, 2, and 3, where the prompt arrives, Claude calls the tool, and the tool result returns. At each one, your AI security server returns a verdict before the flow continues. Step 2 is hooked only with **Validate tool calls** on, and its one verdict covers all the tool calls in a response.

<Frame>
  ![Flow diagram: the prompt, the tool call, and the tool result are each checked by the AI security server; the response is not](https://platform.claude.com/docs/images/inference-hooks-flow-2.svg)

  * Hooked flows, highlighted
  * Highlighted flows are checked by your security server before Claude Inference uses them.
  * Legend
    * Highlighted: hooked. Sent for validation to the AI server.
    * Grey: not hooked today.
  * Components
    * Application / Harness Cowork
    * Claude Inference
      * Anthropic-hosted
    * MCP connector
      * O365
  * Steps, in order
    * 1
      * Prompt
      * “Find my calendar for tomorrow”
      * Hooked: from Application / Harness to Claude Inference
    * 2 Tool call
      * “Check calendar”
      * New
      * Requires tool call setting
      * Hooked: from Claude Inference to MCP connector
    * 3
      * Tool result
      * “Return meetings”
      * Hooked: from MCP connector to Claude Inference
    * 4
      * Response
      * “Schedule for tomorrow”
      * Not hooked today: from Claude Inference to Application / Harness
</Frame>

A verdict is a small JSON object: `{"action": "allow"}` lets the request proceed, and a deny carries the user-facing reason. For the full verdict schema, see [Return a verdict](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint#return-a-verdict).

In prompt and tool call frames, your AI security server can see message text, tool calls and their results, and text extracted from attachments. These frames never hold system prompts, raw file bytes, or raw image bytes. A file frame holds a file’s metadata and sensitivity labels, and it holds the whole file only if an Owner turns on **Send file content**.

The Inference hooks system doesn’t keep its own copy of prompt or response content. It stores only your hook configuration and metadata about hook activity, such as verdicts, timestamps, and request identifiers. The Claude product you use stores prompts and responses under its own data retention rules, whether or not hooks are on. For example, a message that a hook blocks on claude.ai stays in the conversation.

File checks follow the same rule. A file check keeps no copy of the file or its file frame after the verdict, and the file check’s own records hold no file name, label, or content. An upload that the check refuses isn’t stored.

If your AI security server is unreachable, returns an error, or doesn’t respond within the timeout, your organization’s failure handling setting determines the outcome: block the request, or allow it to proceed without inspection. Sustained failures attributable to your server trip a circuit breaker. Anthropic then stops contacting your server and applies your failure handling setting to every request. The breaker can reset automatically when your server returns verdicts again; see [Circuit breaker](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration#circuit-breaker).

Enforcement can roll out at your pace, so nobody has to be blocked on day one: shadow mode observes verdicts on live traffic without acting on them, a rollout percentage inspects a chosen fraction of requests, and exclusions exempt only members who are set to **Custom roles** and are assigned a chosen role. See [Configure Inference hooks](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration).

For the full request and response schemas, signature verification, and operational details, see [Develop an Inference hooks integration](https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint).

***

## Continue a conversation after a denied request

Each request includes the whole conversation, so a denied message is sent again with every later message. If your AI security server evaluates the whole transcript, it denies those requests too. To continue, the user removes the denied content from what the app sends next, including any file Claude would read again.

The steps depend on the app:

* **claude.ai, including Claude Desktop and the mobile apps.** The user edits the denied message, or an earlier one, rather than sending a corrected copy as a new message. On the web and in Claude Desktop, the edit resends the message’s attachments unless the user removes them. A new chat also works.
* **Claude Code.** The user runs `/rewind` and selects the prompt that first brought the content in. If asked, they select **Restore conversation**, then edit or clear the prompt that returns to the input field. `/clear` starts over. See [Checkpointing](https://code.claude.com/docs/en/checkpointing).
* **Cowork.** The user edits the denied message if it is their latest one. The edit resends attached files, and **Restart from here** resends the whole message unchanged. If the content is in a file or an earlier message, the user selects **New task**.
* **Claude Tag.** In Slack, the user first edits the denied message, or deletes it if it is a reply. They then send `@Claude !restart` on its own where Claude was answering: in that thread, or at the channel’s top level. The new session rereads the messages still in Slack, so the edit or deletion comes first. See the [`!restart` command](https://claude.com/docs/claude-tag/users/commands#restart-a-stuck-or-wrong-context-session).

***

## Use cases

* **Data loss prevention (DLP).** Forward the transcript to your DLP scanner and deny prompts that carry regulated or classified material. This is the most common deployment.
* **Sensitivity label checks.** Allow or deny an uploaded file by its Microsoft Purview sensitivity labels (MIP labels), without turning on **Send file content**. See [Check Microsoft Purview sensitivity labels (MIP labels) without file content](https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration#check-labels-only).
* **Real-time transcript archival.** Archive each transcript as it arrives and always return `allow`, as a push-based alternative to polling the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api).
* **Prompt telemetry.** Measure how your organization uses Claude, at the moment of use.
* **Policy engines.** Enforce your own rules before inference: model allowlists, project-scoped restrictions, or working-hours controls.

***

## Current limitations

* Prompt frames can hold an attachment’s metadata and extracted text, with no raw file or image bytes. So, prompt checks don’t inspect image-only content, for example a screenshot of a document.
* File checks don’t cover every upload or every way that content reaches Claude; see [What a file check doesn’t cover](https://platform.claude.com/docs/en/manage-claude/inference-hooks-file-checks#what-a-file-check-doesnt-cover).
* The transcript might hold only the parts of a document that Claude reads as text.
* System prompts are never sent. Content that a user provides outside a message, such as saved preferences, project instructions, project documents, or selected code, might not be inspected.
* Verdicts are allow or deny. Rewriting or redacting a prompt is not supported.
* Claude Platform organizations (API access through the Platform) are out of scope.

***

## Availability

Inference hooks are available to Claude Enterprise organizations. Configuring them requires the `organization:manage` permission, which only the Owner and Primary owner roles hold.

One hook governs conversations across all Claude products in your Claude Enterprise organization, including, but not limited to, claude.ai, Cowork, Claude Code, Claude for Microsoft 365, Claude Tag, and Claude in Chrome, whether they run on the web, in the desktop or mobile apps, in the CLI, or in Slack. Inference hooks are not available on Amazon Bedrock or Google Cloud. File checks cover less than this; see [What a file check covers](https://platform.claude.com/docs/en/manage-claude/inference-hooks-file-checks#what-a-file-check-covers).

Governed requests are the inference requests behind the user’s conversation or session. System prompts and tool definitions are never included in what is sent. In voice mode, prompts and tool calls are sent to your endpoint too, though a small share of tool calls isn’t, so don’t rely on Inference hooks as your only control for voice. If your endpoint denies a request in voice mode, the voice call usually ends with a general error message, and your deny reason isn’t shown.

With **Validate tool calls** on, `tool_call` events might leave out calls to some of claude.ai’s own tools, such as tools that do the following:

* List, search for, or suggest connectors, plugins, or skills
* Suggest starting research or turning on web search
* Search for other tools
* Switch to a larger model
* End the chat
* Give Claude the user’s local time
* Read the user’s own past chats and saved memory

These calls and their results stay in the conversation, so the next `prompt` event from that conversation, if there is one, includes them.

Some features that Anthropic runs for your organization make model calls of their own. Your organization sees the results of those calls but not their transcripts. These calls aren’t governed requests and aren’t sent to your endpoint. They include the following:

* **Claude Approvals (beta).** [Claude Approvals](https://code.claude.com/docs/en/approvals) makes model calls to evaluate your GitHub pull requests, including runs of the [custom classifiers](https://code.claude.com/docs/en/approvals-classifiers) that your repositories define. The pull request content, classifier prompts, and tool calls in these calls aren’t sent to your endpoint.
* **Claude Security scans (beta).** [Claude Security](https://claude.com/product/claude-security) runs hosted scans on your connected repositories. A session a user opens to fix a finding, and the Claude Security plugin in Claude Code, are governed.
* **Code Review (research preview).** [Code Review](https://code.claude.com/docs/en/code-review) runs reviews on your GitHub pull requests. A review a user runs locally in Claude Code with `/code-review` is governed.
* **Smart reports.** Anthropic makes model calls to build your organization’s [smart reports](https://support.claude.com/en/articles/16893491-get-started-with-smart-reports). What a user types or uploads when creating a report is governed.

***

## Inference hooks versus the Compliance API

Both features serve security, legal, and compliance teams at Claude Enterprise organizations.

|  | Inference hooks | Compliance API |
| ----- | ----- | ----- |
| When it acts | Inline, before inference runs | After the fact |
| What it does | Allows or denies each governed request and covered file in real time | Retrieves activity, chats, files, projects, session transcripts, and users for audit and export |
| Direction | Anthropic calls your AI security server | You call Anthropic’s API |

Use Inference hooks to stop a request before it reaches the model, and the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) to audit what occurred afterward.

***

## In this section

<CardGroup>
  <Card href="https://platform.claude.com/docs/en/manage-claude/inference-hooks-configuration" title="Configure Inference hooks">
    Allow Inference hooks for your organization, set up and test your AI security server, choose what to check and how failures are handled, and enforce verdicts.
  </Card>

  <Card href="https://platform.claude.com/docs/en/manage-claude/inference-hooks-file-checks" title="File checks (beta)">
    Check files that members upload on claude.ai, and learn what a file check covers and what it doesn’t.
  </Card>

  <Card href="https://platform.claude.com/docs/en/manage-claude/inference-hooks-endpoint" title="Develop an Inference hooks integration">
    The request and verdict schemas, signature verification, operational semantics, and integration patterns for building the AI security server.
  </Card>
</CardGroup>
