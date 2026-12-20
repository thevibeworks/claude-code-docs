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

# Use interactive connectors

> Work in a connector's own app inside a Claude conversation: find interactive connectors, know what asks for approval, and turn their tools off.

An interactive connector lets you work in a connected service, such as a task tracker or analytics tool, without leaving your conversation with Claude. When you ask for something the connector can show, Claude displays an app from that service in the conversation, and you can click, filter, or edit in it. Some of what you select in the app takes effect in the service immediately, so know [what asks for your approval](#approvals-in-an-interactive-connector) before you start.

For example, ask Claude about a project, and your task tracker's connector displays the project board, where you can check off tasks as you work. To see a different project, ask Claude for it.

You can use interactive connectors in [claude.ai](https://claude.ai) on the web, in the [Claude desktop app](https://claude.com/download), and in Claude for [iOS](https://apps.apple.com/us/app/claude-by-anthropic/id6473753684) and [Android](https://play.google.com/store/apps/details?id=com.anthropic.claude). Each developer builds their own app, so what you see and what you can do vary from one connector to the next.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **Adding your first connector**: see [Get started with connectors](https://claude.com/docs/connectors/getting-started.md)
> * **Building an app for your own connector**: see [Get started with MCP Apps](https://claude.com/docs/connectors/building/mcp-apps/getting-started.md)
> * **Charts and diagrams that Claude makes itself**: see [Custom visuals in chat and Cowork](https://support.claude.com/en/articles/13979539-custom-visuals-in-chat-and-cowork)

## Find an interactive connector

To see only interactive connectors, look for **In-chat UI** in the Connectors directory:

* **claude.ai and the desktop app**: open the directory's [In-chat UI list](https://claude.ai/directory/in-chat-ui)
* **Claude for iOS and Android**: select **+** in the message box, select **Connectors**, then select **+** at the top of the page to open the directory. If a menu opens, select **Browse connectors**. In the directory, open the sort and filter menu and select **In-chat UI**. A connector's row can also show an **Interactive** label.

To connect one in claude.ai or the desktop app, follow [Add a connector from the directory](https://claude.com/docs/connectors/getting-started.md#add-a-connector-from-the-directory). The app comes with the connector, so there's nothing else to turn on.

## Use an interactive connector in a conversation

The steps are the same in each app. In Claude for iOS and Android, **+** opens a menu where you select **Connectors** to see your connectors.

**1. Make sure the connector is on**

In the message box, select **+** and find the connector under **Connectors** or **Plugins**. If its toggle is off, turn it on.

**2. Ask for something the connector can show**

For example, ask "Show my open tasks" for a task tracker. If more than one of your connectors could answer, name the service you want in your message, or turn the others off in the **+** menu.

**3. Approve the tool if Claude asks**

Select **Allow once**, or **Always allow** so that Claude doesn't ask about that tool next time.

**4. Work in the app**

Depending on the connector, you can filter a list, check off a task, or send a message you drafted.

If the app doesn't appear, check that the connector is on in the **+** menu, then ask again and name the service in your message. For more to try, see [The interface isn't appearing](https://support.claude.com/en/articles/13454812-use-interactive-connectors-in-claude#h_99978507e0) in the Help Center.

To see something else, ask Claude. It can add a new copy of the app to the conversation. The earlier copy stays where it was and can be out of date, so work in the newest one.

If an app has a full-screen button, use it to give a document or a dashboard more room. The message box stays on screen, so you can keep asking Claude while you work.

## Approvals in an interactive connector

An action in the connected service can start with Claude or with the app:

* **Claude uses one of the connector's tools**: [your settings decide when Claude asks](#when-claude-asks-before-using-a-tool)
* **The app uses a tool**: an app can use its own connector's tools without a prompt, such as when you select something in it, within the access you allowed when you connected the connector. The change can happen in the service immediately. Check what a button does before you select it, as you would on the service's own site.
* **The app sends Claude a message**: Claude acts on it only with your agreement. You agree by allowing the message or by sending it yourself from the message box. If you select **Always allow** for an app's messages, Claude can act on later ones without asking. To make Claude ask again, change this under the connector's [tool permissions](https://claude.com/docs/connectors/getting-started.md#manage-or-disconnect-a-connector).

### When Claude asks before using a tool

Check these settings to know whether Claude asks you first:

* **The tool's permission**: each tool has a setting, such as **Always allow**, **Needs approval**, or **Blocked**. Claude skips the question for a tool you've set to **Always allow**. A tool starts at **Needs approval**, unless its connector comes with that tool already allowed. To change it, go to the connector's [tool permissions](https://claude.com/docs/connectors/getting-started.md#manage-or-disconnect-a-connector).
* **Permission mode in the message box**: if your message box has this setting, you choose **Manual** or **Auto**, and your choice applies to the whole conversation. In **Manual**, Claude asks before it uses a **Needs approval** tool. In **Auto**, Claude can use that tool without asking, unless an automated check flags the action as risky. New conversations can start in **Auto**, so check the mode before you start. Find the setting in the message box:
  * **claude.ai and the desktop app**: select the button that shows the current mode, **Manual** or **Auto**, to open the **Permission mode** menu
  * **Claude for iOS and Android**: select **+**. The **Permission** row shows the current mode. Select the row, then select **Manually approve** for **Manual** or **Automatically approve** for **Auto**.
* **Your organization's setting**: on [Team and Enterprise plans](https://claude.com/pricing), Claude may still ask before using a tool that can make changes, even at **Always allow** or in **Auto**, unless an admin allows it.

To approve each use of a tool yourself, leave the tool at **Needs approval** and select **Manual**. For more on **Manual** and **Auto**, see [Choose how much Claude checks with you](https://support.claude.com/en/articles/16761823-claude-cowork-and-chat-are-one-claude#h_31a2a65ab3) in the Help Center.

## Turn interactive tools off

If you don't want a connector's app in your conversations, block the tool that opens it. Claude then can't use that tool at all, so a request that used to bring up the app, such as "Show my open tasks", may get no answer. The connector's other tools keep working.

### Block interactive tools for yourself

In claude.ai on the web and in the desktop app, follow these steps:

**1. Open the connector**

Go to [your connectors](https://claude.ai/customize/connectors/yours) and select the connector.

**2. Find the interactive tools**

Under **Tool permissions**, find **Interactive tools**.

**3. Block the tools**

Select **Blocked** for the whole group or for a single tool.

In Claude for iOS and Android, select **+** in the message box, select **Connectors**, and select the connector to see its tools. Each tool has the same **Blocked** choice. The mobile apps list the tools without an **Interactive tools** group, so note the tools' names on the web first.

To use the tool again, select **Needs approval** or **Always allow** in the same place.

### Block interactive tools for your organization

On [Team and Enterprise plans](https://claude.com/pricing), an Owner can block a tool for everyone in the organization. First, note which tools to block: open the connector in [your connectors](https://claude.ai/customize/connectors/yours) and look under **Interactive tools**. Then follow these steps:

**1. Open the connector in organization settings**

Go to [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors) and select the connector.

**2. Find the tool permissions**

Find **Tool permission restrictions** or **Tool permissions**. If you see tabs, look under **Tools** or **Configuration**. If no tools are listed, connect the connector with your own account first.

**3. Restrict each interactive tool**

Select **Blocked** for each interactive tool.

The restriction applies to everyone in your organization who uses the connector, and individual users can't override it. For what else an Owner can restrict, see [Restrict actions within connected services](https://support.claude.com/en/articles/11176164-use-connectors-to-extend-claude-s-capabilities#h_9fa8289074) in the Help Center.

## How much to trust an app

An app is provided by the connector's developer, who is responsible for the content shown, so trust an app only as far as you trust that developer. To see how closely Anthropic has reviewed a connector, check its label against [Connector verification](https://claude.com/docs/connectors/verification.md). Claude can also mark a connector **Unverified** while its app is open. That mark goes with the [Custom](https://claude.com/docs/connectors/verification.md#custom) label: the connector was added by its address, not from the directory, and Anthropic hasn't reviewed it.

Claude also limits what any app can do:

* **Where the app runs**: in a sandboxed frame
* **What the app can contact**: a connector has to declare in advance which external domains its app needs
* **What the app can do in the service**: what you allowed when you connected the connector
* **Camera and microphone**: on iOS, an app can use them only after you allow it. On Android, an app can't use them.

## Next steps

* [Get started with connectors](https://claude.com/docs/connectors/getting-started.md): add, turn off, or disconnect a connector
* [Connector verification](https://claude.com/docs/connectors/verification.md): what the Verified, Community, and Custom labels mean
* [Connectors directory](https://claude.com/docs/connectors/directory.md): how the directory is organized
