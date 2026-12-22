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

# Plugins in Claude Desktop

> Find, install, create, and remove plugins in Claude Desktop for Claude for Government, and understand what plugins add in this deployment.

> **Who this is for:** Anyone who uses Claude Desktop in Claude for Government and wants to find, install, or create plugins.

A plugin is a package that adds capabilities to Claude in a single step, such as skills, slash commands, sub-agents, and hooks. Plugins work in Cowork and in Code. Skills from your organization's plugins also work in Chat, on Claude Desktop 1.44121.4 or later. [What a Chat conversation can reach](https://claude.com/docs/third-party/claude-desktop/chat.md#what-a-chat-conversation-can-reach) says what else a plugin adds there.

<video controls preload="metadata" playsInline src="https://mintcdn.com/claude-ai/qa3PuVNCuNlJGkte/images/government/videos/user-04-connectors-plugins-and-skills-v6.mp4?fit=max&auto=format&n=qa3PuVNCuNlJGkte&q=85&s=b6163e27d485d34480ae88ecd4e15289" aria-label="Video walkthrough: Connectors, plugins, and skills from your agency" />

Video: Connectors, plugins, and skills from your agency (1 min 35 s). Narrated with an AI-generated voice, with on-screen captions.

[Transcript](https://claude.com/docs/government/desktop/video-walkthroughs.md#connectors-plugins-and-skills-from-your-agency)

## Find and install plugins

Claude for Government does not include a public plugin marketplace; your administrators add your organization's plugins. Go to **Plugins** in the sidebar. **Your plugins** lists the plugins you have installed, and the list below it has the plugins your administrators have made available to you. To see either list in full, select **Show all** next to it. To install a plugin, open it and click **Add**.

> [!NOTE]
>
> On Claude Desktop versions earlier than 19.9903.0, select **Discover** on that page to see your administrators' plugins. On versions earlier than 18.57950.0, the sidebar item is **Customize**, and your plugins are on its **Plugins** tab. On versions earlier than 18.35363.0, also select the **Organization** tab in **Discover**. On versions earlier than 2.2553.0, **Discover** is called **Browse**.

A plugin your administrators set to install automatically is already installed. A plugin they offer for you to choose stays available until you install it. If a plugin you expect is missing, ask your organization's owner.

If your administrators let you add your own plugins, go to **Plugins** and click **Add** to install a plugin from its `.zip` file or have Claude build one. A plugin you upload or create is added only on the device you are using. Claude Desktop shows a notice reminding you to install only plugins you trust, since uploaded plugins are not controlled by Anthropic.

If your administrators let you create skills but not add your own plugins, the upload and create options under **Add** [add skills](https://claude.com/docs/government/desktop/skills.md#create-and-manage-skills) only.

If your administrators let you add plugin marketplaces, which are catalogs of plugins from other sources, go to **Plugins** and select **Add > Add marketplace** to add one. Whether a marketplace you add can be downloaded depends on your agency's network and on the settings your administrators choose.

## Manage installed plugins

Go to **Plugins** and open an installed plugin to see what it provides, turn it on or off, or remove it. Plugins you remove stay removed on this device, including ones your administrators set to install automatically.

## What plugins add in Claude for Government

A plugin's hooks run on your machine at defined points during a session. The connectors your administrators provide appear under **Plugins > Connectors**. A plugin can also declare connectors of its own. Whether they connect depends on the settings your administrators choose.
