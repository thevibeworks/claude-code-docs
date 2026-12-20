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

# Manage Cowork on Team and Enterprise plans (Legacy)

> Turn Cowork on or off where Chat and Cowork are separate options, choose where tasks run, and set approvals, browser access, and monitoring.

On a [Team or Enterprise plan](https://claude.com/pricing), owners decide who can use Cowork, where its tasks run, and which actions need approval. This page is for owners whose members still see **Chat** and **Cowork** as separate options.

> [!NOTE]
>
> If your organization has **Chat and Cowork unified** turned on, use the setup article for your plan instead:
>
> * [Set up and manage the new unified Claude experience for your Team organization](https://support.claude.com/en/articles/18342806)
> * [Set up and manage the new unified Claude experience for your Enterprise organization](https://support.claude.com/en/articles/17444462)

## Where Cowork runs

On Team and Enterprise plans, Cowork sessions can run in two places:

* **Sessions in the cloud**: Running Cowork in the cloud lets members run tasks on Anthropic's infrastructure instead of their own machines. This means work continues across desktop, web, and mobile and scheduled tasks run when the laptop closes and no device is online.
* **Local sessions**: Claude's work runs on the user's computer, with code in an isolated virtual machine.

Check [Use Cowork on web, desktop, and mobile](https://claude.com/docs/cowork/surfaces.md) for what members can use on each device.

## Turn Cowork on or off

Cowork is on by default. In organizations that have enabled HIPAA, Cowork is off by default.

1. Sign in to Claude as an Owner or Primary Owner.
2. Go to [**Organization settings > Cowork**](https://claude.ai/admin-settings/cowork).
3. Under **Cowork**, turn **Enable for your organization** on or off.

This setting applies to your whole organization. On Enterprise plans, you can use groups and custom roles to enable Cowork for specific teams. Check [Manage custom roles on Enterprise plans](https://support.claude.com/en/articles/13930452) for the steps.

### Turn cloud sessions on or off

Sessions that run remotely have their own switch, **Cowork in the cloud**, in [**Organization settings > Cowork**](https://claude.ai/admin-settings/cowork):

* **Team plans**: on by default. An owner can turn it off at any time.
* **Enterprise plans**: off by default. When an owner turns it on, it's on for every member with the User, Admin, Owner, or Primary Owner role. Members whose role is set to **Custom** get it only if one of their [custom roles](https://support.claude.com/en/articles/13930452) includes the Cowork in the cloud capability.

In organizations that have enabled HIPAA, check [Unified Claude Coverage for HIPAA customers](https://support.claude.com/en/articles/17318731) for whether Cowork in the cloud is available.

## Choose what members can do

### Browser use

In Cowork, Claude can open websites in a browser built into the desktop app or in members' own Chrome. You can enable one, both, or neither:

* **Built-in browser**: go to [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities). On Team plans, it's on by default. On Enterprise plans, it's on by default unless you've turned it off. In organizations that have enabled HIPAA, check [Unified Claude Coverage for HIPAA customers](https://support.claude.com/en/articles/17318731) for whether it's available.
* **Claude in Chrome**: go to [**Organization settings > Capabilities**](https://claude.ai/admin-settings/browser-extension) and find **Browser access**. If you don't see it, select **Claude in Chrome** in the settings menu instead. Members also need the extension installed. Check [Claude in Chrome admin controls](https://support.claude.com/en/articles/13065128) for how to deploy it.

Both run the same safety layers: a blocklist for high-risk sites and safety checks on most actions. Those automated checks can see the latest screenshot, and Anthropic can keep a copy of that screenshot in its record of the check. Browser traffic comes from the user's machine, where the desktop app runs. To site operators it looks like traffic from that device, even when the session is steered from web or mobile.

### Computer use

Computer use doesn't work in tasks started with the **Cowork** option. Check [Set up computer use for Team and Enterprise plans](https://support.claude.com/en/articles/18483812) for what it needs.

### Automatically approve mode

In this mode, Claude keeps working without stopping to ask about each step. Two settings in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities) control it:

* **Allow "Automatically approve" mode**: controls whether members can use the mode. It's on by default. When it's off, the mode doesn't appear in their selector. In organizations that have enabled HIPAA, check [Unified Claude Coverage for HIPAA customers](https://support.claude.com/en/articles/17318731).
* **Start new tasks in "Automatically approve" mode**: controls whether new chats and tasks can start in that mode. It's on unless you turn it off or the first setting is off. On Enterprise plans, new tasks outside the Cowork side panel in Chrome still start in **Manually approve**.

Turning off the second setting doesn't affect scheduled tasks or members who have already picked a mode. Members can switch within any session. Check [Get started with Cowork (Legacy)](https://claude.com/docs/cowork/get-started-legacy.md#choose-when-claude-asks-for-approval) for how the modes differ.

### Connector tool approvals

**Allow "Always allow" for connector tools**, in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities), controls whether members can skip per-task approval for connector tools that can make changes. This setting is off by default.

When the setting is off:

* The "Allow for all tasks" option appears grayed out in Cowork's approval dialog, even when your organization-wide tool policies allow these tools.
* Previously saved always-allow preferences for write tools aren't honored. Members approve these tools per task until the setting is turned on. This setting doesn't cover scheduled tasks, or tasks on a member's computer in Automatically approve mode.

Read-only tools are exempt only when the connector annotates them as read-only. Most custom connectors don't annotate their tools, so every tool on those connectors is gated.

On Enterprise plans, this setting works alongside custom role grants, and the most restrictive layer wins. Check [Manage custom roles on Enterprise plans](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans#h_979e558d00) for how the layers combine.

### Plugins

You can require plugins, install them by default, make them available, or hide them. Check [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md) for how to set each one.

### Projects

Projects let members keep related tasks together with their own files, links, instructions, and memory. They're available to everyone who has Cowork, with no separate admin controls.

For local sessions, project data is stored on the user's computer; for sessions in the cloud, projects are saved with the member's Claude account. Check [Organize your tasks with projects in Claude Cowork](https://support.claude.com/en/articles/14116274) for how members use them.

### Company branding

Owners can add company branding to the Cowork home screen in **Organization settings**.

## Security, compliance, and monitoring

Check [Unified Claude security best practices](https://trust.anthropic.com/resources?s=3puokpm2aa1nn24nbcp0l\&name=unified-claude-security-best-practices) for the most extensive guidance.

> [!NOTE]
>
> On a HIPAA-ready Enterprise plan, check [Unified Claude Coverage for HIPAA customers](https://support.claude.com/en/articles/17318731) for what your Business Associate Agreement (BAA) covers. Check [Set up Cowork (local mode) for a HIPAA-ready organization](https://claude.com/docs/cowork/hipaa-setup.md) to prepare members' computers.

### Compliance API

On Enterprise plans, Cowork sessions via Claude, Claude Desktop, and Claude Mobile are captured in the Compliance API. Learn more about [retrieving remote sessions in the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-sessions).

### Local conversation storage

For local sessions, Cowork stores conversation history on users' computers. This data is not subject to Anthropic's standard [data retention policies](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data), and admins cannot centrally manage or delete it. Claude Enterprise admins can retrieve this content through the Compliance API. Deletion endpoints for local sessions aren't available yet. In organizations that have enabled HIPAA and turned on the Compliance API, Anthropic captures Cowork sessions that run on members' computers, so that your organization can retrieve them through the Compliance API. The Compliance API returns sessions from the most recent 30 days. If your organization's retention period is shorter than 30 days, the Compliance API returns sessions from that period.

For sessions in the cloud, sessions and files are saved to the member's Claude account.

### OpenTelemetry

Owners can stream Cowork events to SIEM and observability tools through OpenTelemetry. This gives security teams visibility into tool calls, file access, human approval decisions, and more. It doesn't replace audit logging for compliance purposes. Check [Monitoring](https://claude.com/docs/cowork/monitoring.md) for setup and supported events.

### Endpoint detection and response

For local sessions, admins can run their organization's EDR sensor inside the VM on the user's computer, so activity in the VM reports to the console your security team already uses. This is in beta on macOS and Windows, and it doesn't cover sessions in the cloud. Learn more about [running your EDR sensor in Claude Cowork](https://support.claude.com/en/articles/17828685).

### Network access

Cowork respects your organization's current network egress permissions. Before enabling Cowork, review your network access settings in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities) under **Code execution**.

Network settings are applied when a new Cowork session is created. If you change the network access mode or add domains to the allowlist during an active conversation, those changes won't take effect in that session. Start a new conversation for the updated settings to apply.

Network egress permissions don't apply to web fetch, [web search](https://support.claude.com/en/articles/10684626), [artifacts](https://support.claude.com/en/articles/17153992-what-are-artifacts-and-how-do-i-use-them), or MCPs, including Claude in Chrome. Check [Answer when Claude asks to fetch a web page](https://claude.com/docs/cowork/guide/web-links.md) for which links Claude fetches without asking in tasks on a member's computer. You can turn off web search in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities). You can also turn off Claude in Chrome in **Organization settings**.

### Prompt injection risks

Cowork has unique risks due to its agentic nature and internet access. We've implemented safety measures including model training and content classifiers, but the risk of prompt injection attacks is non-zero.

Users should:

* Avoid granting access to files with sensitive information
* Monitor Claude for suspicious actions
* Limit browser and web access to trusted sources
* Report suspicious behavior immediately

Check [Use Cowork safely](https://claude.com/docs/cowork/safety.md) for guidance you can share with members.
