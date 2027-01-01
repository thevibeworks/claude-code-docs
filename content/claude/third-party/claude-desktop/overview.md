---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Overview

> Run Claude Desktop against your own cloud inference provider

Claude Desktop on third-party (3P) is a deployment mode of Claude Desktop that routes all model inference through a provider you configure: Google Cloud's Agent Platform, Amazon Bedrock, Microsoft Foundry, Claude Platform on AWS, Claude Models on Google Cloud (Anthropic managed), any compatible gateway you operate, or the Anthropic API directly.

You get the full Claude Desktop experience (the Claude and Code tabs, including file creation, multi-step research, and sub-agent coordination) with inference and billing handled by the provider you choose. [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) combines chats and longer tasks into one experience.

## Who it's for

Claude Desktop on 3P is designed for organizations whose security, regulatory, or contractual requirements prevent them from sending data through Anthropic's first-party products (claude.ai or the Claude API).

How far a deployment is separated from Anthropic depends on the provider you choose. On Google Cloud's Agent Platform and Amazon Bedrock, the cloud provider processes conversation data in the regions that your configuration allows. On Microsoft Foundry, Anthropic operates the Claude models, and residency depends on the Foundry deployment type. On the Claude API, Claude Platform on AWS, and Claude Models on Google Cloud (Anthropic managed), conversations are sent to Anthropic. Review [Data handling by provider](#data-handling-by-provider) and [Data residency and international deployment](#data-residency-and-international-deployment) before choosing a provider.

If your organization can use Anthropic's first-party products directly, [standard Claude Desktop](https://claude.com/docs/cowork/overview.md) on a Team or Enterprise plan is simpler to deploy and releases new features more quickly than Claude Desktop on 3P.

## Set up Claude Desktop on 3P

You install the Claude Desktop app and give it a configuration that points to your inference provider.

![Diagram of a deployment. The Enterprise Admin Console, an MDM profile, or a bootstrap server delivers your configuration to Claude Desktop on each user's device. Claude Desktop sends model requests to the inference provider that you choose.](https://mintcdn.com/claude-ai/OfGHVSmx8v2xN56x/images/third-party/diagrams/deployment-parts.svg?fit=max\&auto=format\&n=OfGHVSmx8v2xN56x\&q=85\&s=b496a93345c50a15306aebcfc60f508d)

> [!NOTE]
>
> To try Claude Desktop on 3P before a rollout, [set up a single machine](https://claude.com/docs/third-party/claude-desktop/installation.md#single-machine-setup).

**1. Check your devices**

Review the [system requirements](https://claude.com/docs/third-party/claude-desktop/installation.md#system-requirements), then [check device readiness](https://claude.com/docs/third-party/claude-desktop/installation.md#check-device-readiness).

**2. Prepare your inference provider**

Follow the guide for an [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md), [Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/bedrock.md), [Amazon Bedrock Mantle](https://claude.com/docs/third-party/claude-desktop/mantle.md), [Claude Platform on AWS](https://claude.com/docs/third-party/claude-desktop/claude-platform-on-aws.md), [Google Cloud's Agent Platform](https://claude.com/docs/third-party/claude-desktop/vertex.md), [Claude Models on Google Cloud (Anthropic managed)](https://claude.com/docs/third-party/claude-desktop/google-cloud-anthropic-managed.md), [Microsoft Foundry](https://claude.com/docs/third-party/claude-desktop/foundry.md), or the [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md).

**3. Allow network access**

Allow the [required hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md) through your firewall. If you plan to use the Enterprise Admin Console, also allow the [console's sign-in and configuration hosts](https://claude.com/docs/third-party/claude-desktop/admin-console.md#required-hosts). If your devices use a proxy, see [Network proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md).

**4. Deliver the configuration**

[Choose a delivery model](https://claude.com/docs/third-party/claude-desktop/installation.md#choose-a-configuration-delivery-model), then follow the guide for the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), [MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md), or a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md). If your provider is the Claude API, use MDM or a bootstrap server.

**5. Install the app**

[Install Claude Desktop](https://claude.com/docs/third-party/claude-desktop/installation.md#install-the-app) on users' devices, then [verify the deployment](https://claude.com/docs/third-party/claude-desktop/installation.md#verifying-the-deployment).

## Architecture

| Component | Standard Claude Desktop | Claude Desktop on 3P |
| - | - | - |
| Model inference | Anthropic API | Your configured provider endpoint (Google Cloud's Agent Platform, Amazon Bedrock, Microsoft Foundry, Claude Platform on AWS, Claude Models on Google Cloud (Anthropic managed), or gateway), or the Anthropic API |
| Web application | Loaded from claude.ai | Bundled inside the desktop app |
| User identity | Anthropic account | A random device identifier, plus an account where the deployment uses one (see [User identity and local data](https://claude.com/docs/third-party/claude-desktop/data-storage.md)) |
| Conversation storage | Anthropic backend | Local disk on the user's machine, and the remote host for [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) |
| Code execution sandbox | Local VM | Local VM (identical) |
| Configuration | Admin console at claude.ai | OS-native configuration (MDM-managed or per-user), a bootstrap server, or the claude.ai admin console |

### Security posture

* **Conversation content goes only to your configured endpoint.** The app sends prompts, responses, files, and tool outputs only to your configured inference endpoint and stores them only on the local machine. If you enable [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md), Claude Code runs those sessions on a remote host, which also receives that content, sends it to your endpoint, and stores it. What happens to that content at the endpoint depends on the provider, as described under [Data handling by provider](#data-handling-by-provider).
* **Sandboxed tool execution.** In tasks, shell commands run in a hardened VM, file access is scoped to your allowed folders, and web fetches are scoped to your egress allowlist. For Code sessions, see [Sandbox and file access in Code sessions](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md).
* **Auditable telemetry.** [Crash reports and product analytics](https://claude.com/docs/third-party/claude-desktop/telemetry.md#telemetry-categories) are scrubbed of conversation and user data before being sent to Anthropic, and can be fully disabled via configuration keys. Independently, you can export session activity to your own OpenTelemetry collector. The export is metadata only by default, with prompt and tool content available as an explicit opt-in. If you turn on [skill scanning](https://claude.com/docs/third-party/claude-desktop/extensions.md#skill-scanning), the export also carries records of scan results. A record's summary can quote the skill or plugin. In Claude Desktop 20.3155.0 or later, the export also carries [users' ratings of Claude's replies](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#what-the-export-carries), with the comments that the users type.
* **Centrally managed.** Configuration is delivered through your existing MDM (Jamf, Intune, Workspace ONE, Group Policy), a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), or the [admin console](https://claude.com/docs/third-party/claude-desktop/admin-console.md). End users can't edit a configuration that MDM delivers. End users can switch from that configuration to standard Claude Desktop by signing in to claude.ai. On Claude Desktop 2.37337.0 or later, a user who signs in to any organization that uses the admin console can move the device to that organization's configuration. To prevent both changes, restrict the device to Claude Desktop on 3P in the MDM profile, as described under [Restrict a device to one deployment mode](https://claude.com/docs/third-party/claude-desktop/mdm.md#restrict-a-device-to-one-deployment-mode).

For a detailed treatment of the threat model, sandbox boundaries, and data flows, request access to the [Claude Cowork Desktop Security Architecture Overview](https://trust.anthropic.com/resources?s=2a7bbzo1lyymvdt551q7kl\&name=claude-cowork-desktop-security-architecture-overview) on Anthropic's Trust Center. For architecture, telemetry, and controls information specific to Claude Desktop on 3P, see the [Claude Desktop Security Overview (Third-party platforms)](https://trust.anthropic.com/resources?s=0c8rx4s7mm5ierz8ppetfs\&name=claude-cowork-security-overview-\(third-party-platforms\)) on the Trust Center.

## Data handling by provider

Once conversation content reaches your inference endpoint, how it is handled depends on the provider you configured.

For Google Cloud's Agent Platform and Amazon Bedrock, data handling is governed by [Google Cloud](https://cloud.google.com/vertex-ai/generative-ai/docs/data-governance) and [Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/data-protection.html) respectively.

Microsoft Foundry offers Claude models in two hosting options, Hosted on Azure and Hosted on Anthropic, and you choose one when you configure the model deployment in Microsoft Foundry. Under both options, Anthropic operates the Claude models and handles conversation data as an independent processor for Microsoft. Your use of Claude through Microsoft Foundry is subject to Anthropic's data use terms.

* Deployments hosted on Azure run inference in an Anthropic-operated service on Azure infrastructure, not in your Azure tenant. For deployments hosted on Azure, Anthropic processes prompts and completions on Azure infrastructure and stores retained content there. Retained content includes content flagged by Anthropic's safety systems for Anthropic to review. Operational data that contains no prompts or completions is stored on Anthropic's systems outside Azure. Examples include safety classifier scores, identifiers, and usage and billing data.
* Deployments hosted on Anthropic send prompts and completions to Anthropic's own infrastructure for inference.

See [hosting options for Claude in Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options) for details.

On Claude Platform on AWS and Claude Models on Google Cloud (Anthropic managed), your users' conversations are sent to Anthropic and governed by Anthropic's [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms).

For the Anthropic API, Anthropic processes conversation data under your Anthropic agreement, as described on the [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md) page. For an [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md) you operate, data handling depends on the upstream provider your gateway routes each request to.

## Data residency and international deployment

**Google Cloud's Agent Platform and Amazon Bedrock:** Inference requests go directly from the user's machine to the regional endpoint you configure. Conversation data goes only to that endpoint, to local disk, and optionally to your configured OpenTelemetry collector. Residency is determined by:

1. The cloud region you select for inference and, on Amazon Bedrock, the [prefix of the inference profile](https://claude.com/docs/third-party/claude-desktop/bedrock.md#configuration-keys)
2. The physical location of the user's device, where conversations are persisted
3. The physical location of any [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) host, which sends that session's inference requests and stores its conversation

For multi-region organizations, deploy distinct MDM configuration profiles per geography so that each group of users sends inference requests to an endpoint in its own region. Google Cloud's Agent Platform and Amazon Bedrock each offer Claude models in the EU, UK, and Asia/Pacific regions; consult your provider's model-availability documentation for the current list.

**Microsoft Foundry:** Residency is set by the [hosting option and deployment type](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options) you select when you deploy the model in Microsoft Foundry. Deployments hosted on Azure offer two deployment types: Global Standard, which may run inference in any available region, and US Data Zone Standard, which keeps inference within the United States. Deployments hosted on Anthropic offer Global Standard only. Conversation history is stored on the user's device, and on the remote host for [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md).

**Claude Platform on AWS:** Your workspace's AWS region sets the address that Claude Desktop calls, not where inference runs. To keep inference in the United States on Claude 4.6 and later models, set the workspace's [default inference geography](https://platform.claude.com/docs/en/manage-claude/data-residency#workspace-level-restrictions) to `us` and allow only `us`. If you need AWS to be the sole data processor, use [Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/bedrock.md).

**Claude Models on Google Cloud (Anthropic managed):** Every workspace uses `global` as its [default inference geography](https://platform.claude.com/docs/en/manage-claude/data-residency#workspace-level-restrictions), and the setting is read-only. To select a region for inference, use [Google Cloud's Agent Platform](https://claude.com/docs/third-party/claude-desktop/vertex.md).

## Public sector and highly regulated environments

This section applies when using Google Cloud's Agent Platform or Amazon Bedrock.

Because inference runs in your cloud tenant, Claude Desktop on 3P operates inside whatever compliance boundary your provider and region give you.

The desktop application itself also connects to Anthropic-operated hosts. [Turn off connections to Anthropic](https://claude.com/docs/third-party/claude-desktop/telemetry.md#turn-off-connections-to-anthropic) lists each connection, what it carries, and how to turn it off. With all of them turned off, [some connections to Anthropic can remain](https://claude.com/docs/third-party/claude-desktop/telemetry.md#connections-to-anthropic-that-remain), for the standard installer's downloads, the Enterprise Admin Console, and optional features. Beyond that, the compliance posture of your deployment is determined by your inference provider.

## HIPAA

For Google Cloud's Agent Platform and Amazon Bedrock, Claude Desktop on 3P does not send user data, prompts, or completions to Anthropic, so Anthropic does not interact with PHI a user may upload to Claude Desktop on 3P. Claude Desktop on 3P transmits that data only to your cloud service provider and to any remote MCP servers you choose to configure. An exception applies on Google Cloud's Agent Platform: when your organization turns on [data sharing](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/google-managed#data-sharing) for a Claude model, data sharing gives Anthropic access to your users' prompts to that model and to the model's responses. Some models, such as Claude Opus 5.6, require data sharing unless your Google Cloud project is approved to use them with zero data retention. For a HIPAA-compliant solution, ensure you have a BAA in place with your cloud service provider and review any MCP servers for HIPAA compliance before connecting them to Claude Desktop on 3P.

Anthropic's API accessed through Microsoft Foundry (Hosted on Anthropic or Hosted on Azure) is an Eligible Service, as long as you have the HIPAA configuration enabled. Either option requires a BAA with Anthropic. See Anthropic's [Trust Center](https://trust.anthropic.com/resources?s=l1wrssd9hsbi4gak0tp5a6\&name=%5Banthropic%5D-hipaa-ready-offering-implementation-guide) for more detail on implementation.

Claude Code and Cowork through Microsoft Foundry aren't Eligible Services, even with the HIPAA configuration enabled, so keep PHI out of Code and Cowork sessions that use Microsoft Foundry. This includes messages sent from the home screen. [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) is on by default, and it starts a task, which is a Cowork session, for each of those messages.

Anthropic's BAA doesn't cover Claude Desktop on Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed), even with HIPAA readiness enabled. Keep PHI out of sessions that use these providers.

## Next steps

> [card] [Installation and setup](https://claude.com/docs/third-party/claude-desktop/installation.md)
>
> Roll out Claude Desktop on 3P to your organization, or configure a single machine for evaluation.

> [card] [Configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md)
>
> Every managed-configuration key and what it does.

> [card] [Extensions](https://claude.com/docs/third-party/claude-desktop/extensions.md)
>
> Deploy MCP servers, plugins, skills, and hooks across your fleet.

> [card] [Telemetry](https://claude.com/docs/third-party/claude-desktop/telemetry.md)
>
> What the app sends to Anthropic, how to turn it off, and where to find the firewall rules.
