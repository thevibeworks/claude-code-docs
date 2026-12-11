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

# Plugin feature support across platforms

> Look up which plugin components and install paths work in claude.ai chat, Cowork, and Claude Code, and why a plugin behaves differently on each.

You can install the same plugin folder everywhere you use Claude, but chat, Cowork, and Claude Code each load a different subset of what the folder can contain. A surface skips a component it doesn't load, so a plugin can look complete in one place and partial in another.

This page is for anyone checking a component or behavior before relying on it, whether you're installing a plugin, building one, or submitting one to the directory.

> [!NOTE]
>
> * If you want to install and manage plugins, see [Plugins](https://claude.com/docs/plugins/overview.md)
> * If you're building a plugin, see [Plugin structure and testing](https://claude.com/docs/plugins/build.md)
> * If you run Claude Desktop on your own model provider, see its [Feature matrix](https://claude.com/docs/third-party/claude-desktop/feature-matrix.md) for feature availability
> * If you want to know where MCP Apps render, see [Add interactive UI with MCP Apps](https://claude.com/docs/connectors/building/mcp-apps/getting-started.md)

## Compare component support by app

The tables on this page use these column names:

* **Chat**: conversations in claude.ai on the web, in the Claude desktop app, and in the mobile apps
* **Cowork**: Cowork tasks in the desktop app
* **Claude Code**: the terminal, the IDE extensions, and the desktop app's Code tab

A component marked "Ignored" is skipped on that surface, and a component marked "Can't be installed" makes that surface refuse the whole plugin.

| Component | Chat | Cowork | Claude Code | Notes |
| :- | :- | :- | :- | :- |
| Skills (`skills/<name>/SKILL.md`) | Loads | Loads | Loads | [Create custom skills](https://claude.com/docs/skills/how-to.md) |
| Commands (`commands/*.md`) | Loads as a skill; Claude applies it when it fits | Loads; you run it by typing `/plugin-name:command` | Loads | |
| Agents (`agents/*.md`) | Ignored, except in a conversation with the [unified Claude experience](https://support.claude.com/en/articles/16761823-claude-cowork-and-chat-are-one-claude) | Loads | Loads | |
| Hooks (`hooks/hooks.json`) | Ignored, except in a conversation with the [unified Claude experience](https://support.claude.com/en/articles/16761823-claude-cowork-and-chat-are-one-claude) | Loads | Loads | [Hooks](https://code.claude.com/docs/en/plugins/components#hooks) in the Claude Code docs |
| Remote MCP server, `http` or `sse` with a fixed URL | Listed under **Connectors** on the plugin's page; works once you add or connect it there | Loads; connect it under **Connectors** on the plugin's page | Loads | [Bundle a connector with its skill](https://claude.com/docs/plugins/build.md#bundle-an-mcp-connector-with-its-skill) |
| Local MCP server, a command the app starts, including `.mcpb` bundles | Ignored | Loads when the Cowork session runs on your computer | Loads | On the web, the plugin's page marks it **Runs in each session** or lists it apart from the plugin's other connectors |
| MCP server that references `${user_config.*}` values | Ignored when the URL contains the reference | Ignored when a referenced option has no default; Cowork doesn't prompt for values | Loads; prompts you for the values | [User configuration](https://code.claude.com/docs/en/plugins/components#user-configuration) |
| Executables in a top-level `bin/` directory | Can't be installed | Can't be installed | Loads | |
| LSP servers, output styles, themes, `settings` | Ignored | Ignored | Loads | [Plugin components](https://code.claude.com/docs/en/plugins/components) |

When you submit a plugin to the directory, the portal shows you the surfaces it supports before you submit. The directory lists a [mod](https://code.claude.com/docs/en/plugins/mods/overview), which is code a plugin names under `modules` in `hooks/hooks.json`, for Claude Code.

## Compare installation, sync, and admin controls

Chat and Cowork read plugins from your claude.ai account, and Claude Code reads them from the machine it runs on.

| | Chat and Cowork | Claude Code | Notes |
| :- | :- | :- | :- |
| Where you add plugins | [The plugins page](https://claude.ai/customize/plugins) in claude.ai or the desktop app | `/plugin` in a session, or `claude plugin install` | [Plugins](https://claude.com/docs/plugins/overview.md), [Install plugins](https://code.claude.com/docs/en/plugins/install) |
| What an install is attached to | Your account, for the organization you're in | The machine, at user, project, or local scope | |
| Which way installs travel | A plugin you install on your account also appears in Claude Code as a synced plugin at the next session start | A plugin you install from the command line isn't added to your account | [Synced plugins](https://code.claude.com/docs/en/plugins/loading#synced-plugins) |
| Hosts for a marketplace you add yourself | GitHub and GitHub Enterprise repositories, and public GitLab and Bitbucket repositories | Any Git repository, GitHub shorthand, URL, or local path | Repositories your organization syncs to distribute plugins follow [different rules](https://claude.com/docs/plugins/org-sync.md#plugin-sources-that-organization-sync-accepts) |
| Marketplace and plugin limits | Up to 25 marketplaces that you add yourself, counted for your account in each organization. Each plugin can contain up to 5,000 files and 200 MB, and 200 MB is also the largest file that **Upload plugin** accepts. | No account limits apply; installs are per machine | |
| Install from a file | **Add > Upload plugin** with a zip of the folder | `claude --plugin-dir <path>` for one session | [Plugin structure and testing](https://claude.com/docs/plugins/build.md#test-the-plugin-on-each-surface) |
| Browse the directory | [The plugins page](https://claude.ai/customize/plugins): in chat on Free, Pro, Max, Ultra, Team, and Enterprise plans, and in Cowork on paid plans. On Team and Enterprise plans, an Owner can [remove the directory as a source](https://claude.com/docs/plugins/admin.md#manage-synced-marketplaces) for the organization. | `/plugin directory`, in Claude Code v2.1.287 and later. A plugin added from the directory on claude.ai also reaches Claude Code as a synced plugin. | [Publish to the directory](https://claude.com/docs/directory/publish.md) |
| Organization controls | An Owner sets each plugin to **Not available**, **Available to install**, **Installed by default**, or **Required** | In managed settings, an admin allowlists or blocks marketplaces and force-installs plugins | [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md), and the [Claude Code equivalent](https://code.claude.com/docs/en/plugins/org) |

## Related resources

* [Plugin structure and testing](https://claude.com/docs/plugins/build.md): lay out the plugin folder and write the manifest that all three surfaces load
* [Plugin components](https://code.claude.com/docs/en/plugins/components) in the Claude Code docs: look up every component type, including the Claude Code-only ones
* [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md): as an Owner, set each plugin's availability for members
