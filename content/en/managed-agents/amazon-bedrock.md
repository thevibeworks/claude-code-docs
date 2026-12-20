---
title: Claude Managed Agents for Amazon Bedrock
url: https://platform.claude.com/docs/en/managed-agents/amazon-bedrock
description: Set up the SDK to call Claude Managed Agents on Amazon Bedrock, and see what differs from the other guides.
---

[Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) is available in beta on Amazon Bedrock, where AWS operates and bills it. You send requests to Amazon Bedrock and sign them with your AWS credentials.

The other Claude Managed Agents guides describe the Claude API, so check [what differs on Amazon Bedrock](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#what-differs-from-the-other-guides) before you follow them.

The agent’s built-in tools, its [agent toolset](https://platform.claude.com/docs/en/managed-agents/tools), run in a sandbox in your own AWS account or on your own machine. You [choose the sandbox for each session](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#choose-the-sessions-sandbox).

Claude Managed Agents on Amazon Bedrock works with these AWS services:

* **Amazon Bedrock AgentCore Runtime** runs the built-in tools in your AWS account and gives each session its own container.
* **Amazon Bedrock AgentCore Gateway** gives agents their MCP tools. These tools include AWS’s Web Search Tool, which AWS describes on its [Add tools and skills](https://docs.aws.amazon.com/bedrock/latest/userguide/claude-managed-agents-bedrock-tools.html) page. The session’s IAM role and the gateway’s own authorization control access to the tools.
* **Amazon EventBridge Scheduler** can start sessions on a schedule.

## Before you begin

Follow [AWS’s guide to Claude Managed Agents](https://docs.aws.amazon.com/bedrock/latest/userguide/claude-managed-agents-bedrock.html), which has the integration details, to set up your AWS account, your IAM roles, and the sandbox.

## Set up the SDK

The SDK calls Claude Managed Agents through a different client from the one in [Claude in Amazon Bedrock (`bedrock-mantle`)](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock#making-your-first-request).

That page’s bearer tokens and model IDs don’t work with Claude Managed Agents.

Without an SDK, use the REST API reference that [AWS’s guide to Claude Managed Agents](https://docs.aws.amazon.com/bedrock/latest/userguide/claude-managed-agents-bedrock.html) links to.

<Steps>
  <Step title="Install the SDK">
    Install the [latest version of the SDK](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock#install-an-sdk) with the commands on the Claude in Amazon Bedrock page. The same packages include this client. If you already have the SDK, upgrade it with your package manager.
  </Step>

  <Step title="Set your credentials and region">
    Set up your environment as follows:

    * Use an IAM role’s credentials to sign requests.
    * Set `AWS_REGION` to a [region where Claude Managed Agents is available](https://platform.claude.com/docs/en/build-with-claude/claude-in-amazon-bedrock#claude-managed-agents-regions).
    * Unset `AWS_BEARER_TOKEN_BEDROCK` so that the client signs your requests with your AWS credentials.
  </Step>

  <Step title="Create the client">
    This client sends Claude Managed Agents requests to `https://bedrock.{region}.amazonaws.com/anthropic`. It finds your credentials through the default AWS credential chain.

    <CodeGroup exclude="shell">
      <CodeGroupItem language="cURL">
        Send your requests to this URL, and sign each one with your AWS credentials.
      </CodeGroupItem>

      <CodeGroupItem language="CLI">
        Set `ANTHROPIC_BEDROCK_REGION` to your region, because `AWS_REGION` doesn’t select Amazon Bedrock in the CLI. Then use the `beta:bedrock:*` commands in the [latest version of `ant`](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart#installation).
      </CodeGroupItem>

      ```python Python
      from anthropic import AnthropicBedrock

      client = AnthropicBedrock()
      ```

      ```typescript TypeScript
      import { AnthropicBedrock } from "@anthropic-ai/bedrock-sdk";

      const client = new AnthropicBedrock();
      ```

      ```csharp C#
      using Anthropic.Bedrock;

      AnthropicBedrockClient client = new(
          await AnthropicBedrockCredentialsHelper.FromEnv()
          ?? throw new InvalidOperationException("AWS credentials not configured.")
      );
      ```

      ```go Go
      import (
      	"context"

      	"github.com/anthropics/anthropic-sdk-go/v2"
      	"github.com/anthropics/anthropic-sdk-go/v2/bedrock"
      )

      func main() {
      	client := anthropic.NewClient(
      		bedrock.WithLoadDefaultConfig(context.Background()),
      	)
      	// ...
      }
      ```

      ```java Java
      import com.anthropic.bedrock.backends.BedrockBackend;
      import com.anthropic.client.AnthropicClient;
      import com.anthropic.client.okhttp.AnthropicOkHttpClient;

      void main() {
          AnthropicClient client = AnthropicOkHttpClient.builder()
              .backend(BedrockBackend.fromEnv())
              .build();
      }
      ```

      ```php PHP
      use Anthropic\Bedrock\Client;

      $client = Client::fromEnvironment();
      ```

      <CodeGroupItem>
        This client needs one more gem. To add it, run `bundle add aws-sdk-bedrockruntime`.

        ```ruby Ruby
        require "anthropic"

        client = Anthropic::BedrockClient.new
        ```
      </CodeGroupItem>

      <CodeGroupItem language="Rust">
        The Rust SDK’s Amazon Bedrock client doesn’t support Claude Managed Agents.
      </CodeGroupItem>
    </CodeGroup>
  </Step>
</Steps>

### If the client can’t get your role’s credentials

First, upgrade to the latest version of the SDK.

If that doesn’t help, use AWS CLI version 2 to load the credentials from your AWS profile into your shell. Replace `my-profile` with your profile’s name:

```bash
eval "$(aws configure export-credentials --profile my-profile --format env)"
```

In that shell, these credentials take priority over `AWS_PROFILE`. When they expire, run the command again and restart your program.

## Find agents, sessions, and memory stores

On Amazon Bedrock, the SDK supports three Claude Managed Agents resources. Use the names in this table, even where the other Claude Managed Agents guides show different ones:

| Resource | On the client |
| ----- | ----- |
| Agents | `client.beta.agents` (csharp: `client.Beta.Agents`; go: `client.Beta.Bedrock.Agents`; java: `client.beta().bedrock().agents()`; php: `$client->beta->agents`) |
| Sessions | `client.beta.sessions` (csharp: `client.Beta.Sessions`; go: `client.Beta.Bedrock.Sessions`; java: `client.beta().bedrock().sessions()`; php: `$client->beta->sessions`) |
| Memory stores | `client.beta.memory_stores` (typescript: `client.beta.memoryStores`; csharp: `client.Beta.MemoryStores`; go: `client.Beta.Bedrock.MemoryStores`; java: `client.beta().bedrock().memoryStores()`; php: `$client->beta->memoryStores`) |

These resources also have their own parameter types, such as `BedrockAgentCreateParams` (csharp: `Anthropic.Models.Beta.Bedrock.Agents.BedrockAgentCreateParams`; go: `anthropic.BetaBedrockAgentNewParams`; java: `com.anthropic.models.beta.bedrock.agents.BedrockAgentCreateParams`) for creating an agent. These types show the fields of each request.

## Set the agent’s model and role

When you create an agent, set its `model` (csharp, go: `Model`) to the [inference profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html) ID of a Claude model, such as `us.anthropic.claude-sonnet-5-5` in a US region. The ID’s prefix, such as `us.`, `eu.`, or `global.`, determines where the model runs. For the IDs that each region offers, see AWS’s [Supported Regions and models for inference profiles](https://docs.aws.amazon.com/bedrock/latest/userguide/inference-profiles-support.html).

Also set `execution_identity` (java, php: `executionIdentity`; csharp, go: `ExecutionIdentity`), which Amazon Bedrock requires. It names the IAM role that the agent’s sessions run as, unless a session names another role. In a coordinator’s session, subagents run as the session’s role, not their own agent’s.

The session’s role needs different permissions from the role that signs your requests. Claude Managed Agents has its own `bedrock:` IAM actions. [AWS’s guide to Claude Managed Agents](https://docs.aws.amazon.com/bedrock/latest/userguide/claude-managed-agents-bedrock.html) lists the permissions for both roles.

For the format of `execution_identity` (java, php: `executionIdentity`; csharp, go: `ExecutionIdentity`) and sample requests, see AWS’s [Run your first agent on Amazon Bedrock AgentCore Runtime](https://docs.aws.amazon.com/bedrock/latest/userguide/claude-managed-agents-bedrock-first-agent.html).

## Choose the session’s sandbox

When you create a session, set its `environment_id` (java: `environmentId`; php: `environmentID`; csharp, go: `EnvironmentID`) to the Amazon Resource Name (ARN) of the sandbox where its tools run:

* **In your AWS account:** Use the ARN of your AgentCore Runtime or one of its endpoints.
* **On your own machine:** Use your Amazon Bedrock project’s [self-hosted environment ARN](https://docs.aws.amazon.com/bedrock/latest/userguide/claude-managed-agents-bedrock-self-hosted.html).

## What differs from the other guides

These are the main differences, by guide:

| Guide | On Amazon Bedrock |
| ----- | ----- |
| [Define your agent](https://platform.claude.com/docs/en/managed-agents/agent-setup) | A new agent needs an [inference profile ID and an IAM role](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#set-the-agents-model-and-role). |
| [Start a session](https://platform.claude.com/docs/en/managed-agents/sessions) | There is no environments API. The environment ID is an [ARN that selects the sandbox](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#choose-the-sessions-sandbox). |
| [Tools](https://platform.claude.com/docs/en/managed-agents/tools) | Web search and web fetch are not available. Naming either one in the agent toolset’s `configs` (csharp, go: `Configs`), even to turn it off, returns a 400 error. |
| [MCP connector](https://platform.claude.com/docs/en/managed-agents/mcp-connector) | MCP servers are AgentCore Gateways, named by ARN instead of by URL. A gateway holds its tools’ credentials and [sets the tool names](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#use-the-gateways-tool-names). |
| [Permission policies](https://platform.claude.com/docs/en/managed-agents/permission-policies) | Toolsets have other [permission policy defaults](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#permission-policy-defaults). A call can run without approval, and your client must [handle calls that wait](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#handle-calls-that-wait). |
| [Skills](https://platform.claude.com/docs/en/managed-agents/skills) | There is no Skills API, and there are no prebuilt skills. Skills are folders in the sandbox or, with AgentCore Runtime, in Amazon S3. |
| [Adding files](https://platform.claude.com/docs/en/managed-agents/files) | There is no Files API. A new session names files and folders in the sandbox or, with AgentCore Runtime, in [Amazon S3 buckets](https://docs.aws.amazon.com/bedrock/latest/userguide/claude-managed-agents-bedrock-s3-folders-and-files.html). |
| [Using agent memory](https://platform.claude.com/docs/en/managed-agents/memory) | A store isn’t mounted as a directory. Add the memory toolset, `memory_toolset_20261030`, to the agent’s tools. Its [default permission policy](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#permission-policy-defaults) runs calls, including deletes, without approval. |
| [Multiagent orchestration](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration) | Only the `coordinator` multiagent type is available, not `multiagent_20261001` or advisors. |

These features are not available, so do the following instead:

| Feature | Instead |
| ----- | ----- |
| [Inference geo setting](https://platform.claude.com/docs/en/managed-agents/agent-setup#pin-the-inference-geo) | Choose the location with the [model ID’s prefix](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#set-the-agents-model-and-role). |
| [Scheduled deployments](https://platform.claude.com/docs/en/managed-agents/scheduled-deployments) | Start sessions with Amazon EventBridge Scheduler. |
| [Session budgets](https://platform.claude.com/docs/en/managed-agents/budgets) | Track each session’s `usage` (csharp, go: `Usage`) field in your application. |

These features are also not available:

* [Credential vaults](https://platform.claude.com/docs/en/managed-agents/vaults)
* [Dreams](https://platform.claude.com/docs/en/managed-agents/dreams)
* [Dynamic workflows](https://platform.claude.com/docs/en/managed-agents/workflow-runs)
* [Fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode)
* [GitHub repository resources](https://platform.claude.com/docs/en/managed-agents/github)
* [Session outcomes](https://platform.claude.com/docs/en/managed-agents/define-outcomes)
* [Webhook notifications](https://platform.claude.com/docs/en/managed-agents/webhooks)

For sample requests with gateways, skills, memory, and the `coordinator` type, see AWS’s [Add tools and skills](https://docs.aws.amazon.com/bedrock/latest/userguide/claude-managed-agents-bedrock-tools.html).

For more on where the API on Amazon Bedrock differs from the Anthropic-hosted service, and what to use instead, see AWS’s [Claude Managed Agents preview availability and limitations](https://docs.aws.amazon.com/bedrock/latest/userguide/claude-managed-agents-bedrock-limitations.html).

## Permission policy defaults

A toolset gets a default [permission policy](https://platform.claude.com/docs/en/managed-agents/permission-policies) when you don’t set one in its [`default_config` (java, php: `defaultConfig`; csharp, go: `DefaultConfig`) field](https://platform.claude.com/docs/en/managed-agents/permission-policies#set-a-policy-for-a-toolset):

| Toolset | Default policy | Effect |
| ----- | ----- | ----- |
| Agent toolset and MCP toolsets | [`auto`](https://platform.claude.com/docs/en/managed-agents/permission-policies#let-the-server-evaluate-each-call-with-auto) | A call can run without your approval, wait for it, or be denied. |
| Agent toolset and MCP toolsets, where `auto` isn’t available | `always_ask` | Each call waits for your approval. |
| Memory toolset | `always_allow` | The agent writes and deletes memories without your approval. |

Under `auto`, Claude Managed Agents can send extra model requests to evaluate a tool call. For how AWS charges for them, see the Charges section of [AWS’s guide to Claude Managed Agents](https://docs.aws.amazon.com/bedrock/latest/userguide/claude-managed-agents-bedrock.html).

An MCP toolset’s policy covers tools that its gateway adds later, so under `auto` they can run without your approval.

To see which policy a toolset got, read its `default_config.permission_policy` (java, php: `defaultConfig.permissionPolicy`; csharp, go: `DefaultConfig.PermissionPolicy`) in the response when you create or update the agent. The Amazon Bedrock console sets its own values, so read back the agents that you create there too.

Set a `permission_policy` (java, php: `permissionPolicy`; csharp, go: `PermissionPolicy`) on at least one custom tool. Otherwise, `agent.custom_tool_use` events have no [`evaluated_permission` (java, php: `evaluatedPermission`; csharp, go: `EvaluatedPermission`) field](https://platform.claude.com/docs/en/managed-agents/permission-policies#see-how-each-call-was-evaluated).

### Handle calls that wait

When a call waits, the session waits with no time limit until your client [responds to the confirmation request](https://platform.claude.com/docs/en/managed-agents/permission-policies#respond-to-confirmation-requests) or interrupts the session. Send each confirmation in its own request.

On AgentCore Runtime, a long wait can outlast the session’s container and the files in it.

On the Claude API, the agent toolset’s calls don’t wait by default, so a client written for it might lack this handling.

### Require approval

If a person must approve a toolset’s calls, set `{"type": "always_ask"}` in two places: the toolset’s `default_config.permission_policy` (java, php: `defaultConfig.permissionPolicy`; csharp, go: `DefaultConfig.PermissionPolicy`) and each [`configs` (csharp, go: `Configs`) entry](https://platform.claude.com/docs/en/managed-agents/permission-policies#override-an-individual-tool-policy) that names another policy. For a new agent, do this in the request that creates it. If a session overrides the agent’s tools, do this in the override too, because it replaces them.

<Warning>
  An update replaces the agent’s `tools` (csharp, go: `Tools`). In the first two steps, also send everything in it that you want to keep. If you leave out an entry that disables a tool, the tool can become enabled.
</Warning>

To change an existing agent, follow these steps:

1. Read the agent, then update it with `{"type": "always_ask"}` on the toolset and on each entry that shows another policy.

2. Read the agent back. If an entry shows another policy, update the agent with `{"type": "always_ask"}` on that entry.

3. If a coordinator lists this agent, update the coordinator to name the new version. Until then, the change doesn’t reach the coordinator’s new sessions. In that update, do the following:

   * Send its whole list of agents, because an update [replaces the agent list](https://platform.claude.com/docs/en/managed-agents/agent-setup#update-semantics).
   * Keep the `version` (csharp, go: `Version`) of each other entry, because an entry with no version moves to that agent’s latest version.

4. Check how you start new sessions. The update doesn’t reach those that name an older agent version or override the agent’s tools.

5. [Archive each existing session](https://platform.claude.com/docs/en/managed-agents/session-operations#archiving-a-session) of this agent or of a coordinator that lists it, and start a new one. The update doesn’t reach existing sessions.

An entry’s policy overrides its toolset’s. When you send a toolset, what you send determines each entry’s policy:

* **An entry with no policy** is saved with the toolset’s policy from that request.
* **An entry that you read and send back** keeps its policy, even if you change the toolset’s.
* **An entry that you leave out** is dropped, so its tool follows the toolset’s settings, including whether it’s enabled.

An entry for an MCP tool applies only if it has the [tool’s exact name](https://platform.claude.com/docs/en/managed-agents/amazon-bedrock#use-the-gateways-tool-names).

## Use the gateway’s tool names

A target is what you put behind the gateway, such as an AWS Lambda function or your own MCP server. The gateway names a target’s tools `<target>___<tool>`, with three underscores. For example, the `search_tickets` tool on a target named `tickets` is `tickets___search_tickets`.

<Warning>
  In an MCP toolset’s `configs` (csharp, go: `Configs`), a name that matches no tool raises no error. A tool that you meant to disable can stay enabled. Under `auto` or `always_allow`, a call that you meant to hold for approval can run without it.
</Warning>

In each entry, use the tool’s exact name from the [gateway’s tool list](https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/gateway-using-mcp-list.html). Otherwise, the tool follows the toolset’s `default_config` (java, php: `defaultConfig`; csharp, go: `DefaultConfig`), even though the entry shows when you read the agent back. Check the names again whenever the gateway’s targets or tools change.
