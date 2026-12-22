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

# Get started with connectors

> Connect Claude to an app or service from the Connectors directory, turn the connector on in a conversation, and manage or disconnect it later.

A connector links Claude to an outside app or service, such as your calendar, your documents, or your issue tracker, so Claude can find information there and take actions for you.

This page is for anyone who wants to add a connector to their own Claude account, in claude.ai or the Claude desktop app. You connect one from Anthropic's directory, use it in a conversation, and learn where to turn it off or disconnect it afterward.

If you already know which connector you want, open the [Connectors directory](https://claude.ai/customize/connectors) and follow [Add a connector from the directory](#add-a-connector-from-the-directory).

> [!NOTE]
>
> * If the service you want isn't in the directory and you have its server URL, see [Add a connector that isn't in the directory](https://claude.com/docs/connectors/custom/add-unlisted.md#add-a-connector-by-url)
> * If you're building a connector, see [Build an MCP server for Claude](https://claude.com/docs/connectors/building/index.md)
> * If you're a Team or Enterprise Owner deciding which connectors your organization offers, see [Browse the directory](https://claude.com/docs/connectors/directory.md#browse-the-directory) to add them from organization settings and handle member requests

## Before you begin

To add a connector you need:

* A Claude account, signed in at claude.ai or in the Claude desktop app
* An account with the service you're connecting. That service is run by its provider, which may require its own account or paid plan. Some connectors let you sign up with your Claude account while you connect

On Team and Enterprise plans, an Owner adds a connector for the organization, and members then connect with their own account.

## Add a connector from the directory

The Connectors directory lists the connectors that Anthropic and other providers offer.

**1. Open the Connectors directory**

Go to the [Connectors directory](https://claude.ai/customize/connectors). In the desktop app, select **Customize** in the sidebar, then **Connectors**. If the sidebar shows **Plugins** instead, select **Plugins**.

**2. Find the connector**

If you see **Discover**, select it. Enter a service name in the search box, or look through the categories, then select a connector to open its page.

Each listing carries a Verified or Community label. [Connector verification](https://claude.com/docs/connectors/verification.md) explains what each one means.

**3. Start the connection**

Select **Connect to Claude** or **Add**, whichever the page shows. Some connectors first ask for details such as a server URL or the region your account is hosted in. Enter them and continue.

On a Team or Enterprise plan, what you see depends on whether the connector has been added for your organization:

* If it hasn't, you see **Request** or a note to ask an organization Owner instead of a connect button. [Request a connector on a Team plan](https://claude.com/docs/connectors/directory.md#request-a-connector-on-a-team-plan) covers what happens next
* If you're an Owner, the button reads **Connect for your team** and adds the connector for everyone in your organization. You then connect your own account with **Connect to Claude**. To try the connector without adding it for everyone, select the arrow next to **Connect for your team**, then **Connect just for me**

**4. Sign in to the service**

If Claude asks **How do you want to sign in?**, select **Continue with Claude** to sign up or sign back in with your Claude account. For any other login, select **Use a different login**.

Claude takes you to the service's sign-in page:

* On claude.ai, the page opens in the same browser tab
* In the desktop app, the page opens in your browser

Sign in, review the access Claude asks for, and approve it.

A connector that doesn't use sign-in connects as soon as you select the button, with no page to visit.

**5. Confirm the connection**

When sign-in finishes and you're back in Claude, the connector is in the list of [your connectors](https://claude.ai/customize/connectors/yours), with no **Connect** button.

## Use the connector in a conversation

A connected connector is available in your conversations on the web, desktop, and mobile. You choose in each conversation whether Claude can use it.

**1. Make sure the connector is on**

In a new or existing chat, select **+** in the message box and find the connector under **Connectors** or **Plugins**. The toggle next to it controls whether Claude can use the connector in this conversation. If it's off, turn it on.

**2. Ask for something the service holds**

Send a message that needs the service, such as "What's on my calendar tomorrow afternoon?" for a calendar connector or "Summarize the open issues assigned to me" for an issue tracker.

**3. Approve the tool call**

Claude can ask for your approval before it uses one of the connector's tools. Select **Allow once** to continue, or **Always allow** to skip the prompt for that tool from now on. You can change this later under the connector's [tool permissions](#manage-or-disconnect-a-connector).

To stop Claude from using a connector in a conversation, select **+** in the message box and turn off the connector's toggle. Outside a project, turning the toggle off also turns the connector off in your new chats until you turn it back on. The connector stays connected: Claude is still signed in to the service on your account, and you can turn the toggle back on later. To sign Claude out of the service entirely, [disconnect the connector](#manage-or-disconnect-a-connector).

## Choose when Claude loads connector tools

The more connectors you turn on, the more room in the chat their tools can take up. To set when you'd like Claude to load those tools, go to [**Settings > Capabilities**](https://claude.ai/settings/capabilities) on claude.ai or in the Claude desktop app, and select an option from the **Connectors in new chats** menu. You can leave **Connectors in new chats** on the default.

A connector gives Claude tools, which are the actions Claude can take in the service, such as searching your calendar. Choose the option that fits how you use your connectors:

* **Only when a chat needs them**: Claude searches for a tool when your request calls for it. This leaves more room in the chat for your messages and files, but Claude may take an extra step first
* **At the start of every chat**: In some chats, Claude can use a tool without searching for it first. In other chats, Claude still searches for a connector's tools. Loaded tools leave less room in the chat for your messages and files

To change the option in a chat you've already started, select **+** in the message box, find **Tool access** under **Connectors** or under **Plugins > Connectors**, and select an option. There, **Only when a chat needs them** is named **Load tools when needed**, and **At the start of every chat** is named **Tools already loaded**.

The option you select under **Tool access** applies to that chat. Outside a project, it also becomes your **Connectors in new chats** setting. In a project, it can too.

## Manage or disconnect a connector

Everything about a connector you've added is on its own page. Go to [your connectors](https://claude.ai/customize/connectors/yours) and select the connector. From that page you can:

* **Set tool permissions**: under **Tool permissions**, choose **Always allow**, **Needs approval**, **Always ask**, or **Blocked** for each group of tools or for a single tool. To have Claude ask even in **Auto** mode, select [**Always ask**](https://claude.com/docs/cowork/safety.md#have-claude-always-ask-before-using-a-connector-tool). Not every account has this option.
* **Disconnect**: select **Disconnect**, on the page or in its three-dot menu, to sign Claude out of the service. The connector's page then shows **Connect**, so you can sign in again later
* **Remove**: open the three-dot menu and select **Remove** to take the connector off your account. On Team and Enterprise plans, an Owner removes a connector for the organization from **Organization settings > Connectors**

If Claude loses access to the service later, the connector's row shows **Reconnect**. Select it and sign in again.

## Where connectors work

Connectors work across the Claude apps. Each app supports these kinds:

* **claude.ai on the web**: remote connectors, including MCP Apps that display interactive content in the conversation
* **Claude desktop app**: remote connectors, plus local connectors installed as desktop extensions
* **Claude mobile app**: remote connectors
* **Claude Code**: the connectors you add in claude.ai are available in Claude Code, in the terminal and in cloud sessions, when you sign in with your Claude account. See [Use MCP servers from claude.ai](https://code.claude.com/docs/en/mcp#use-mcp-servers-from-claude-ai)
* **Cowork**: connectors and plugins

Most connectors are remote services that you sign in to, as the steps on this page describe. A local connector is a desktop extension, packaged as an MCP Bundle (MCPB), that runs on your computer in the Claude desktop app. To add one, see [Install a local connector in the desktop app](https://claude.com/docs/connectors/custom/add-unlisted.md#install-a-local-connector-in-the-desktop-app).

## Next steps

* [Connectors directory](https://claude.com/docs/connectors/directory.md): how the directory is organized and how requests work on a Team plan
* [Add a connector that isn't in the directory](https://claude.com/docs/connectors/custom/add-unlisted.md): connect Claude to any remote MCP server by its URL, or install a desktop extension
* [Install and use plugins](https://claude.com/docs/plugins/overview.md#bundled-connectors): add a plugin that bundles connectors with the skills that use them
* [Connectors, skills, and plugins](https://claude.com/docs/extend/overview.md): decide which of the three fits what you want Claude to do
