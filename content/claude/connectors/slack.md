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

# Slack integration

> Install the Claude app in your Slack workspace, and let Claude search Slack with the Slack connector

You can use Claude with Slack in two ways. [Claude Tag](https://claude.com/docs/claude-tag/overview.md), which an admin sets up once for your whole team, puts Claude inside your Slack workspace, and the Slack connector lets Claude in claude.ai search your workspace's channels, direct messages, and files for context. The connector is available on Team and Enterprise plans and requires the [Claude app in Slack](#install-the-claude-app-in-slack) to be installed first.

By the end of this page you have installed the app and, if your plan includes it, turned on the connector and asked Claude a question that draws on Slack.

The earlier per-user Claude in Slack app, where each person connected their own Claude account to chat with @Claude, is retired. In a workspace that no organization has connected to Claude Tag, people who mention or message @Claude get a reply that the workspace isn't set up for Claude Tag.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **Setting up Claude for your team in Slack**: see [Set up Claude Tag](https://claude.com/docs/claude-tag/admins/setup-overview). Claude Tag is available on [Team and Enterprise plans](https://claude.com/docs/claude-tag/overview.md#plans-that-include-claude-tag).
> * **Moving from the earlier per-user Claude in Slack app**: see [Migrate from the earlier Claude in Slack](https://claude.com/docs/claude-tag/admins/migrate-from-earlier.md).
> * **Using Claude on your own on a Pro, Max, or Ultra plan**: see [Projects in Claude Code](https://code.claude.com/docs/en/claude-projects).

## Install the Claude app in Slack

A Slack admin adds the app to the workspace.

**1. Find the app**

Open the Claude app's listing in the Slack App Marketplace.

**2. Add the app to Slack**

Select **Add to Slack**, then review and approve the app for your organization.

**3. Choose where to deploy**

Deploy the app org-wide or to specific workspaces.

To add the app to more workspaces later, open your Slack management workspace, go to **Integrations > Installed apps > Add to more workspaces**, and turn on each workspace that should have it.

To set up Claude to answer in the workspace, see [Set up Claude Tag](https://claude.com/docs/claude-tag/admins/setup-overview).

## Search Slack with the connector

The Slack connector is available on Team and Enterprise plans. With it turned on, Claude in claude.ai can search your workspace's channels, direct messages, and files to answer your questions. Install the [Claude app in Slack](#install-the-claude-app-in-slack) before you enable the connector.

### Enable the connector

An Owner enables the connector for the organization once, and then each member connects their own account.

**1. Enable the connector for your organization**

An Owner goes to [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors) in claude.ai and enables the Slack connector.

**2. Open your connectors**

Go to [**Customize > Connectors**](https://claude.ai/customize/connectors) in claude.ai. **Customize** is the page that holds your connectors, skills, and plugins.

**3. Connect Slack**

Find **Slack** and select **Connect**.

When the connection succeeds, the **Connect** button on the Slack connector changes to **Disconnect**.

### Try the connector

In a conversation, select **+** at the lower left of the message box, select **Connectors**, and turn on **Slack**. Then ask a question about something discussed in your workspace. For example, ask Claude:

* What did the team decide about the launch date in #product-planning last week?
* Find the thread about the vendor contract renewal and summarize it

Claude searches your workspace's channels, direct messages, and files and answers from what it finds.

## Manage your connections

You can check the app's connection from inside Slack, and disconnect either the app or the connector separately.

To view your connection status, select **Claude** in your Slack sidebar and open the **Home** tab, which shows your connection details.

To disconnect, use the surface that matches what you want to remove:

* **Claude app in Slack**: on the app's **Home** tab in Slack, select **Disconnect** to disconnect your Claude account
* **Slack connector**: go to [**Customize > Connectors**](https://claude.ai/customize/connectors), find **Slack**, and select **Disconnect**

> [!NOTE]
>
> Disconnecting removes your account connection and deletes past conversations within 30 days.

## Privacy and data

Conversations with Claude in Slack are kept apart from your claude.ai history:

* Conversations you start in Slack don't appear in your claude.ai chat history. Each platform keeps its own conversation history
* If you disconnect, your Slack conversations with Claude are deleted within 30 days
* Your workspace's Slack retention policies apply to the messages in Slack

## Next steps

* [Claude Tag](https://claude.com/docs/claude-tag/overview.md): the current product, which gives your team one Claude identity set up by an admin
* [Add a connector from the directory](https://claude.com/docs/connectors/getting-started.md#add-a-connector-from-the-directory): find a connector for another service in the directory and connect it
* [Connectors directory](https://claude.com/docs/connectors/directory.md): browse verified and community integrations
