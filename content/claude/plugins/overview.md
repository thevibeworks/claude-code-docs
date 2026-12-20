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

# Plugins

> Add plugins to Claude: what a plugin adds, where to find and install one, and where it's available across chat, Cowork, and Claude Code.

A plugin packages [skills](https://claude.com/docs/skills/overview.md), [MCP connectors](https://claude.com/docs/connectors/getting-started.md), and [commands and agents](#compare-what-each-plugin-component-adds) so you can add them to Claude as one unit. You add plugins from [**Plugins**](https://claude.ai/customize/plugins) in claude.ai or the Claude desktop app, or from **Customize > Plugins** if your sidebar shows **Customize**. Each plugin is saved to your account, so it's also available in Cowork and Claude Code without installing it again.

This page is for people using plugins in claude.ai, the Claude desktop app, and Cowork.

> [!NOTE]
>
> * If you want to build a plugin or submit one to the directory, see [Plugin structure and testing](https://claude.com/docs/plugins/build.md) and [Publish to the directory](https://claude.com/docs/directory/publish.md)
> * If you install and manage plugins from the Claude Code command line, see [Install plugins](https://code.claude.com/docs/en/plugins/install) in the Claude Code docs
> * If you have a `.mcpb` file to install into the Claude desktop app, see [Install a local connector in the desktop app](https://claude.com/docs/connectors/custom/add-unlisted.md#install-a-local-connector-in-the-desktop-app)

To get started, [find and add a plugin](#find-and-add-a-plugin), then see [how to use it in each app](#use-a-plugin) and [where it becomes available on your account](#find-the-plugin-in-each-app).

## Install a plugin

Every way of adding a plugin to your account starts from [the plugins page](https://claude.ai/customize/plugins) in claude.ai. In the desktop app, if the sidebar shows **Plugins**, select it. If it shows **Customize**, select [**Customize**](https://claude.ai/customize), then **Plugins**. The plugins you've added are listed in [your plugins](https://claude.ai/customize/plugins/yours).

### Before you add a plugin

A plugin's skills and commands are instructions Claude follows, and its connectors reach outside services with the account you connect. Some parts of a plugin also run code:

* **Agents and hooks**: can run commands on your computer when Claude Code runs there, and in Cowork sessions on your computer. Chat skips agents and hooks, except in a conversation with the [unified Claude experience](https://support.claude.com/en/articles/16761823-claude-cowork-and-chat-are-one-claude), which combines chat and Cowork
* **A local connector**: runs a program on a machine, such as your computer or one in the cloud, rather than reaching a service over the internet. The plugin's page marks it **Runs in each session** or lists it apart from the plugin's other connectors
* **A mod**: code that runs inside Claude Code and can change what it does and shows. See [Decide whether to trust a mod](https://code.claude.com/docs/en/plugins/mods/overview#decide-whether-to-trust-a-mod)

Anthropic checks plugins listed in the directory: every version gets automated validation and a security scan, as [Prepare for review](https://claude.com/docs/directory/publish.md#prepare-for-review) describes. Those checks don't cover a plugin you add from a marketplace URL or upload yourself, so add those only from sources you trust.

On [Team and Enterprise plans](https://claude.com/pricing), an Owner controls which sources members see and whether they can add their own, as [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md) covers.

### Find and add a plugin

On [the plugins page](https://claude.ai/customize/plugins), you can add a plugin that's listed there, add a marketplace of plugins with **Add > Add marketplace**, or upload a plugin with **Add > Upload plugin**:

* **A plugin listed on the page**: the plugins available to you come from Anthropic's default marketplaces, the directory, and any your organization provides. Select one to read what it contains, then select **Add**. The directory's plugins appear on Free, Pro, Max, Ultra, Team, and Enterprise plans. On Team and Enterprise plans, an Owner chooses which Anthropic sources the organization includes, so you see the directory only if your organization keeps it
* **Add > Add marketplace**: add a [plugin marketplace](https://code.claude.com/docs/en/plugins/create-marketplace), a Git repository that contains plugins, so its plugins appear alongside the others. Enter a repository URL such as `https://github.com/your-org/your-plugins` or the `owner/repo` shorthand for GitHub. For a marketplace you add yourself, GitHub and GitHub Enterprise repositories work, and so do public GitLab and Bitbucket repositories. To add a private GitHub repository, connect your GitHub account when the dialog asks and give the Claude GitHub App access to the repository. If access is missing, the dialog says so and shows **Connect GitHub** or **Install the Claude GitHub App**. Plugins your organization distributes from its own repositories come through [organization settings](https://claude.com/docs/plugins/admin.md#add-your-own-plugins) instead
* **Add > Upload plugin**: upload a plugin you have as a folder on your computer, as a `.zip` or `.plugin` file. Zip either the plugin folder itself or its contents; both work as long as the archive holds one `.claude-plugin/plugin.json`

[Plugin feature support across platforms](https://claude.com/docs/plugins/platform-support.md#compare-installation-sync-and-admin-controls) lists the size and count limits.

### Upload a plugin file

If you have a plugin as a file, such as one that someone sent you, you can upload it. Choose only plugins from [sources you trust](#before-you-add-a-plugin), then follow these steps:

1. Open [the plugins page](https://claude.ai/customize/plugins). You can also get there in one of these ways, depending on what you see in Claude:
   * Select **Plugins** in the sidebar.
   * Go to **Settings > Plugins**, scroll to the bottom, and select **Find and add more plugins**. If you have no plugins yet, select the **Plugins** link there instead.
   * If your sidebar shows **Customize**, select it, then **Plugins**.
2. Select **Add** (or **New**), then **Upload plugin**. On Team and Enterprise plans, if the menu doesn't show **Upload plugin**, ask an Owner whether members can add their own plugins.
3. Choose your `.zip` or `.plugin` file, then select **Upload**. The plugin then appears in your list of plugins.

### Find the plugin in each app

After you install a plugin, it's recorded on your account for the organization you're in, and you can use its components wherever you use that account:

* **Chat on the web, desktop, and mobile**: its skills, commands, and connectors are available in your conversations
* **Cowork**: its skills, commands, agents, and connectors load into your tasks the next time you start one
* **Claude Code**: it downloads as a synced plugin the next time you start a session signed in to the same account. Run `/reload-plugins` in that session to load it, or start Claude Code again. Plugins you install from the Claude Code command line aren't added to your claude.ai account

### Bundled connectors

On Free, Pro, Max, and Ultra plans, Claude may connect a plugin's connector when you add the plugin, or ask you to sign in to it. On Team and Enterprise plans, an Owner adds a plugin's connectors for the organization. To see the connectors a plugin includes, open the plugin from [your plugins](https://claude.ai/customize/plugins/yours) and look under **Connectors**. A connector can show states such as these:

* **Connected**: the connector is already connected on your account, so there's nothing more to do
* **Not connected** or **Not added**: you haven't connected the connector, or it isn't on your account yet. Add or connect it from the plugin's page. On Team and Enterprise plans, an Owner adds the connector for the organization. If you can't add it yourself, ask an Owner to add it, then connect it with your own account

The plugin's skills load whether or not you connect anything. A skill that uses a connector's service can't reach that service until the connector shows **Connected**. To disconnect one and keep the plugin, see [Manage installed plugins](#manage-installed-plugins).

The service a connector reaches is run by its provider, which may require its own account or paid plan.

A bundled local connector runs a program on a machine, such as your computer or one in the cloud, rather than reaching a service over the internet. It works in Claude Code and in a Cowork session that runs on your computer in the desktop app, not in chat. On the plugin's page, it's marked **Runs in each session** or listed apart from the plugin's other connectors.

### Plugins your organization installs or requires

On Team and Enterprise plans, your organization can install a plugin for you as installed by default or as required:

* **Installed by default**: the plugin is already in [your plugins](https://claude.ai/customize/plugins/yours) without you adding it, and you can turn it off
* **Required**: the plugin is installed and always on, and you can't turn it off or remove it

[Manage plugins for your organization](https://claude.com/docs/plugins/admin.md) covers those controls.

## Use a plugin

After you add a plugin, you use its skills and commands from the message box. To see the skills, commands, connectors, and agents a plugin contains, open it from [your plugins](https://claude.ai/customize/plugins/yours). Its page lists them by kind.

You can run a plugin's skill or command in chat, Cowork, and Claude Code:

* **Chat in claude.ai or the desktop app**: describe the task, and Claude loads the plugin's skill when the task matches it. To pick one yourself:

  1. Type `/` in the message box. The menu lists your skills with the name of the plugin each one came from.
  2. Type the plugin's name, or `plugin-name:skill-name`, to narrow the list.
  3. Select the skill.

  A plugin's commands appear in the same menu as skills.
* **Cowork**: type `/plugin-name:command` to run a command, or describe the task and let Claude load the matching skill. Cowork also runs the plugin's agents
* **Claude Code**: type `/plugin-name:skill-name`. [Install and manage plugins](https://code.claude.com/docs/en/plugins/install) in the Claude Code docs covers the command line

If a skill or command uses one of the plugin's connectors, connect it first, as [Bundled connectors](#bundled-connectors) describes.

After you add a plugin, try it on a real task. If it doesn't help, remove it, as [Manage installed plugins](#manage-installed-plugins) describes.

## Compare what each plugin component adds

A plugin can contain skills, commands, MCP connectors, and agents. Chat, Cowork, and Claude Code each load the components they support and skip the others, so one plugin can do more in Cowork than in a chat conversation.

| Component | What it adds for you | Where it works |
| :- | :- | :- |
| Skills | Instructions Claude follows when a task matches, such as your team's process for a weekly report | Chat, Cowork, Claude Code |
| Commands | Named actions. In Cowork and Claude Code you run one by typing `/plugin-name:command`. In chat a command loads as a skill. | Chat, Cowork, Claude Code |
| MCP connectors | Access to an external tool or data source. You add or connect each one under **Connectors** on the plugin's page. | Chat, Cowork, Claude Code |
| Agents | Specialists Claude can delegate part of a task to | Cowork, Claude Code. Chat skips them except in a conversation with the [unified Claude experience](https://support.claude.com/en/articles/16761823-claude-cowork-and-chat-are-one-claude). |

[Plugin feature support across platforms](https://claude.com/docs/plugins/platform-support.md) lists every component by app.

## Manage installed plugins

After you install a plugin, you can turn it off, remove it, disconnect its connectors, or update it from [your plugins](https://claude.ai/customize/plugins/yours). You can also open that list from **Settings > Plugins**, or from **Customize > Plugins** if your sidebar shows **Customize**. Plugins that other people share with you are listed there too.

* **Turn off a plugin**: open the plugin and turn off its toggle. If its page has no toggle, turn the plugin off from its menu. On a page with no toggle, a plugin you added yourself from a marketplace or the directory can't be turned off from its menu. Remove it instead, and [add it again](#find-and-add-a-plugin) when you want it back. To turn a plugin back on, open it and turn it on again
* **Remove a plugin**: remove it from your account from its menu:
  1. Open the plugin.
  2. Open its menu.
  3. Select **Remove**.
* **Ask Claude to change a plugin**: open the plugin and its menu, and select **Edit with Claude** if the menu shows it. A conversation opens with a prompt about changing that plugin. **Edit with Claude** doesn't appear for plugins from your organization's own marketplaces
* **Remove a marketplace**: removing a marketplace you added also uninstalls the plugins you installed from it. You can't remove a marketplace whose menu says **Managed by your administrator**. To remove one of the others, follow these steps:
  1. Go to [the plugins page](https://claude.ai/customize/plugins) and select **Add**, then **Manage marketplaces**.
  2. Open the menu beside the marketplace and select **Remove**.
  3. In the **Remove marketplace?** dialog, which lists any plugins that go with the marketplace, select **Remove**. To get the marketplace back, [add it again](#find-and-add-a-plugin), then add the plugins you want.
* **Disconnect a bundled connector**: find it under **Connectors** on the plugin's page and disconnect it. The plugin stays installed
* **Use a plugin someone shared with you**: a plugin that another member of your organization shares with you appears in your list of plugins. If it's turned off, open it and turn it on. [What the people you share with get](https://claude.com/docs/plugins/share.md#what-the-people-you-share-with-get) covers which shares stay off until you turn them on and which can arrive turned on. The plugin stays in your list for as long as that person shares it. To share one of your own, see [Share a plugin with specific people](https://claude.com/docs/plugins/share.md#share-a-plugin-with-specific-people)
* **Get updates**: plugins from a marketplace or the directory update from their source. After a new version syncs from the source, you get it on your account automatically, with nothing to accept. If an update to one of the [Claude Science plugins](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md#what-each-plugin-covers) adds a website, you still get the update, but the new site may not work until it's [allowed](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md#allow-a-new-site-from-a-plugin-update). Claude Code's own marketplaces have a separate auto-update setting. To pull the latest from a marketplace you added, select **Check for updates**. For a marketplace you added yourself from github.com, you can also turn on **Sync automatically**. Marketplaces your organization syncs have their own setting, which [Sync your organization's plugins from a repository](https://claude.com/docs/plugins/org-sync.md) covers

If a plugin you added doesn't appear where you expect it, [Install plugins in Cowork](https://claude.com/docs/cowork/guide/plugins.md) covers how the desktop app loads and updates plugins, and [Synced plugins](https://code.claude.com/docs/en/plugins/loading#synced-plugins) covers Claude Code.

## Track plugin usage in your organization

On Team and Enterprise plans, a plugin's page shows how much your organization uses it:

* **Adoption**: the number of people in your organization who used the plugin in the last 30 days. The count updates daily, and usage from older versions of Claude Code and the desktop app may not be counted
* **Activity**: the number of runs in the last 30 days
* **You**: the number of runs by you in the last 90 days. This one appears when you open the plugin from your own list

Where a plugin's page has a **Skills** tab, that tab also shows runs in the last 30 days for each skill.

Plugins you made and plugins shared with you show the organization figures differently:

* **A plugin you made**: its page shows the figures for its published copy when that copy is live in your organization
* **A plugin someone shared with you**: its page doesn't show them

[Publish a plugin to your organization](https://claude.com/docs/plugins/share.md#publish-a-plugin-to-your-organization) covers publishing.

## Create your own plugin

You can make a plugin of your own from **Add** on [the plugins page](https://claude.ai/customize/plugins).

* **Create with Claude**: start a conversation where Claude builds the plugin with you
* **Create a plugin**: open an editor and write its files directly

[Create a plugin with Claude](https://claude.com/docs/plugins/create-with-claude.md) covers both, and [Plugin structure and testing](https://claude.com/docs/plugins/build.md) covers building one as a folder for other people to install. On Team and Enterprise plans, you can then [share the plugin with specific people](https://claude.com/docs/plugins/share.md#share-a-plugin-with-specific-people) or [publish it to your organization](https://claude.com/docs/plugins/share.md#publish-a-plugin-to-your-organization).

You can also submit a plugin you build to Anthropic's directory, where, once it's published, people on Free, Pro, Max, Ultra, Team, and Enterprise plans can find and add it. [Build your first plugin](https://claude.com/docs/plugins/quickstart.md) builds and tests an example plugin, and [Publish to the directory](https://claude.com/docs/directory/publish.md) covers who can submit and what review involves.

## Next steps

* [Plugin feature support across platforms](https://claude.com/docs/plugins/platform-support.md): check which of a plugin's components work in chat, Cowork, the desktop app, and Claude Code
* [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md): make plugins available, installed by default, or required for members
* [Install plugins](https://code.claude.com/docs/en/plugins/install) in the Claude Code docs: install and manage plugins from the command line, including the ones synced from your account
* [Publish to the directory](https://claude.com/docs/directory/publish.md): submit a plugin to the directory, where Anthropic checks it before it's listed
