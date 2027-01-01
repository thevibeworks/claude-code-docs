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

# MCP, plugins, skills, and hooks

> Choose how to provide connectors, plugins, skills, and hooks in Claude Desktop on 3P, control what users can add, and scan the skills and plugins that they add.

Claude Desktop on third-party (3P) supports [MCP connectors](https://claude.com/docs/connectors/getting-started.md), [skills](https://claude.com/docs/skills/overview.md), and [plugins](https://claude.com/docs/plugins/overview.md). As an administrator, you choose what your organization provides and [what users can add themselves](#controlling-user-extensions).

## Provide connectors and plugins

Find your goal in the first column:

| Your goal | Guide |
| - | - |
| Give users a connector | [Add a managed MCP server](https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers.md), [set up its sign-in](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md), and [allow MCP Apps](https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers.md#mcp-apps) |
| Distribute plugins and skills | [Set up a plugin marketplace](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md) in git or [over HTTPS](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md#host-the-marketplace-over-https-instead-of-git) |
| Maintain a marketplace | [Set credentials](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md#marketplace-credentials), [roll out updates](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md#roll-out-marketplace-updates), [move to a new source](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md#move-a-marketplace-to-a-new-source), or [troubleshoot](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md#troubleshoot-a-git-marketplace-that-fails-to-load) |
| Distribute plugins without a git server or file host | [Deploy plugins from a directory](https://claude.com/docs/third-party/claude-desktop/organization-plugins.md) on each device |
| Control the connectors inside plugins | [Manage remote MCP servers in plugins](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md) |
| Run your own hooks, or stop users' hooks | [Deploy and restrict hooks](https://claude.com/docs/third-party/claude-desktop/hooks.md) |

Managed MCP servers take precedence over your organization's plugins, and both take precedence over what users add.

## User extensions

Unless you [restrict them](#controlling-user-extensions), users can add these extensions in the app:

* **Plugins**: users install or upload plugins on the **Plugins** page. A plugin can bundle skills, hooks, slash commands, sub-agents, and [MCP servers](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md).
* **Skills**: users create or upload skills, or ask Claude to save one. In Claude Desktop 19.39161.1 or later, they do so with **Create a plugin** and **Upload plugin** in the **Plugins** page's **Add** menu, which has no separate items for skills.
* **Local MCP servers**: users go to **Settings > Developer**. If that page is missing, they go to **Settings > Desktop app**, click **Manage** next to **Extensions**, and scroll to **Local MCP servers**.

Users can't add remote MCP servers from the app's settings or install desktop extension files (`.mcpb`). A plugin that a user installs [can still include remote servers](#restrict-mcp-servers). A Code session can also load the servers that a user defines in Claude Code's own configuration (`~/.claude.json`, a project's `.mcp.json`, or `claude mcp add`).

User-added extensions are stored in the user's [local data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md) and apply only to that device.

> [accordion] How user-added plugins and skills load
>
> * **Confirmation**: in the app, each time a user installs, uploads, or turns on a plugin that your organization didn't provide, Claude Desktop asks whether to continue, because the plugin may run code on the device. It doesn't ask when a session starts, when a plugin updates, or about a plugin that is already on. In Claude Desktop 20.10192.0 or later, it also doesn't ask about a plugin that starts nothing on the device by itself, such as a plugin that holds only remote MCP servers and skills that don't pre-approve tools with `allowed-tools`. If Claude Desktop can't tell what a plugin starts, for example because it can't read the plugin's files first, Claude Desktop asks. In Claude Desktop 20.3155, it doesn't ask about an uploaded plugin that holds only text and nothing that can run code or give Claude a tool. Your organization's plugins install and turn on without the question. In Claude Desktop 20.10192.0 or later, there is one exception. If the page of a plugin from your marketplace says **Only adds instructions for Claude**, but the files that Claude Desktop then downloads can do more, such as run code, Claude Desktop asks before it installs the plugin.
> * **Uploaded plugins**: an uploaded plugin loads in tasks, chats, scheduled tasks, and Code sessions, except where your organization's plugin of the same name loads. If a plugin uploaded with an earlier version of Claude Desktop loads in only one tab, have the user upload it again. Claude Desktop 20.10192.0 or later leaves symbolic links out of the plugins and skills that users upload, so an upload has to contain the files themselves.
> * **Earlier versions**: in Claude Desktop 20.10192.0 or later, each save of a skill or an uploaded plugin keeps the version that it replaces on the device, so that the user can go back to it with **Roll back** on the **Files** tab of the skill or plugin. Claude Desktop keeps up to 20 earlier versions of each skill or plugin, and fewer if they take up more than 200 MB. When the user deletes the skill or plugin, Claude Desktop deletes its earlier versions too.
> * **Marketplaces**: a marketplace that a user adds stays in the part of the app where they added it: **Code** or the rest of Claude Desktop. Plugins that the user installs from it in **Code** load only in Code sessions. In Claude Desktop 20.12914.0 or later, most plugins that the user installs from it outside **Code** also load in local Code sessions, including plugins that the user installed before the update. Claude Desktop keeps all of these plugins out of Code sessions if Claude Code's managed settings on the device or from the Enterprise Admin Console set `strictKnownMarketplaces` or `blockedMarketplaces`. Claude Desktop checks both lists itself, so this works even for `strictKnownMarketplaces` in the console's JSON, which Claude Code [doesn't apply](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#settings-that-the-console-can%E2%80%99t-set).
> * **Skills**: Claude Desktop keeps its own record of the skills each user creates or uploads, and it removes a skill folder that the record doesn't list. To deliver skills to users, [put them in a plugin](#provide-connectors-and-plugins).

## Controlling user extensions

To restrict what users add, set any of these keys to `false` in your managed configuration. Each defaults to `true`.

* **[`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled)**: users can't add [local MCP servers](#restrict-mcp-servers) in Settings
* **[`skillCreationEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skillcreationenabled)**: users can't create or upload skills in the app, and Claude doesn't offer to create or update them. Existing skills keep working.
* **[`userPluginUploadsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginuploadsenabled)**: users can't upload plugins or create them with Claude. Your organization's plugins and earlier uploads stay in place. In Claude Desktop 19.39161.0 or later, users still see **Upload plugin** and **Create a plugin**, because they add skills with these menu items. To hide both items, also set `skillCreationEnabled` to `false`.
* **[`userPluginMarketplacesEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginmarketplacesenabled)**: users can't add or use [their own marketplaces](#restrict-plugin-marketplaces) in the app

Installed desktop extensions (`.mcpb`) don't load while [`isDesktopExtensionEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#isdesktopextensionenabled) is `false`, its default. For a complete example, see the [Locked down profile](https://claude.com/docs/third-party/claude-desktop/security-profiles.md#locked-down-profile).

### Restrict MCP servers

Setting `isLocalDevMcpEnabled` to `false` and leaving `isDesktopExtensionEnabled` at `false` restricts MCP servers to these:

* **Your servers**: the servers in `managedMcpServers`, and the servers of plugins in the [organization plugins directory](https://claude.com/docs/third-party/claude-desktop/organization-plugins.md), including local servers but not `.mcpb` or `.dxt` files
* **Remote servers that other installed plugins bundle**, whether the plugins come from your marketplaces or from users. To limit plugin-bundled servers to ones you name, set [`allowedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmcpservers) to a list of URL patterns. An empty list admits no plugin-bundled server
* **In Code sessions, remote servers that users define in Claude Code's own configuration**. For the keys that stop them, see [Applied as managed policy](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy)

Unless [Claude Code's own managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) take precedence over the app's restrictions, `isLocalDevMcpEnabled` set to `false` also stops the local MCP servers in marketplace plugins, also in ones that you require or install automatically, and in user-added plugins. The setting doesn't stop the [hooks](https://claude.com/docs/third-party/claude-desktop/hooks.md) of these plugins or, in Code sessions, their language servers, which also run programs on the device.

In Claude Desktop 20.10192.0 or later, any one of these settings keeps Claude Desktop from starting the servers that plugins bundle as `.mcpb` or `.dxt` files, in your organization's plugins too:

* **`isDesktopExtensionEnabled` set to `false`**: leaving the key unset doesn't stop plugins' files. In the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) and the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), the **Allow desktop extensions** switch looks off while the key is unset. To set the key to `false`, turn the switch on and off again, and save your changes.
* **[`isDesktopExtensionSignatureRequired`](https://claude.com/docs/third-party/claude-desktop/configuration#isdesktopextensionsignaturerequired) set to `true`**: this setting stops signed files in plugins too
* **`isLocalDevMcpEnabled` set to `false`**

Before Claude Desktop 20.10192.0, the two desktop extension keys don't stop a plugin's `.mcpb` or `.dxt` files. For devices on those versions, use [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) or [`allowedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmcpservers).

### Restrict plugin marketplaces

With `userPluginMarketplacesEnabled` set to `false`, Claude Desktop hides the marketplaces that your organization didn't [provision](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md), and neither installs nor loads their plugins. Installed plugins stay on the device and load again when you lift the setting. The organization plugins directory and uploaded plugins are unaffected.

* **Marketplaces registered from a terminal**: the app hides these too, including [Anthropic's official marketplace](https://code.claude.com/docs/en/plugins/anthropic-marketplaces). Provision that marketplace if users need it.
* **Code sessions**: in Claude Desktop 6.28899.2 or later, plugins in `.claude/skills` folders don't load, so their hooks and MCP servers don't run. Plain skills in those folders still load. The `/plugin-authoring` command is off.
* **Claude Code in a terminal**: the key doesn't apply, so set [marketplace restrictions in its managed settings](https://code.claude.com/docs/en/plugins/org#restrict-what-users-can-install). If you deploy Claude Code managed settings to the device, restrict marketplaces there too, because in Code sessions those settings can take precedence over the app's restrictions.

### Allow hosts for user-added marketplaces

To let users add a marketplace outside **Code**, on a device that runs Claude's virtual machine for tasks or for Chat's [advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis), add the marketplace's host, such as `github.com`, to [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts). Claude Desktop fetches that marketplace, and each plugin that the user installs or updates from it, inside the sandbox of Claude's virtual machine, where `allowedEgressHosts` applies. In Claude Desktop 20.12914.0 or later, it can also fetch a plugin when the user opens the plugin's page or checks for updates. On a device that can't run the virtual machine, users can add a marketplace only in **Code**.

Also add any other host that serves a plugin's files or npm packages, such as `registry.npmjs.org`. Before Claude Desktop 19.28495.1, users can add a marketplace outside **Code** only on a device that runs tasks in the virtual machine.

> [!WARNING]
>
> Claude's [web fetch and shell commands](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch) can also reach a host that you add for a marketplace or for a plugin's packages. When many organizations share that host, such as `registry.npmjs.org`, a command can send data to an account outside your organization.

> [accordion] Errors when a user adds a marketplace or plugin
>
> * **"Network access to “`<host>`” is blocked by egress settings."**: add the host that the message names to `allowedEgressHosts`
> * **"`<plugin-name>` is installed, but some packages that come with it couldn’t be installed."**: check that `allowedEgressHosts` allows the download hosts in the plugin's lockfile
> * **"This marketplace could not be accessed. Private repositories are only supported using the GitHub owner/repo format."**: the marketplace's host refused access. To give users the plugins of a private marketplace, add it to [`allowedPluginMarketplaces`](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces#configure-the-marketplace) with a [marketplace credential](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md#marketplace-credentials).

### Automatic plugin updates in local Code sessions

In Claude Desktop 7.37095.0 or later, Claude Code updates plugins in local Code sessions without asking or telling the user, if the plugin's marketplace has auto-update on. Claude Code doesn't update the marketplaces in `allowedPluginMarketplaces`, so a marketplace that you pinned stays at your pin.

To stop these updates, set one of the following keys. Each key also has another effect:

* **[`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) set to `true`** also stops Claude Desktop's own updates.
* **[`disableNonessentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialtelemetry) set to `true`** also stops product analytics and Claude Code's other nonessential requests to Anthropic. With a bootstrap server, this key is `true` by default. With the Enterprise Admin Console, turn on the **Block nonessential telemetry** switch on the **Telemetry & updates** page.
* **[`userPluginMarketplacesEnabled`](#controlling-user-extensions) set to `false`** also hides every marketplace that your organization didn't provision, and the app stops loading plugins from those marketplaces.

The [Restricted and Locked down profiles](https://claude.com/docs/third-party/claude-desktop/security-profiles.md) each set at least one of these keys. A key applies to Code sessions that start after it reaches the device, and a Code session that started earlier can still update plugins. A user can turn the updates back on by setting [`FORCE_AUTOUPDATE_PLUGINS`](https://code.claude.com/docs/en/env-vars) in their own Claude Code settings.

In Claude Desktop 20.12914.0 or later, a marketplace that a user adds outside **Code** has a **Sync automatically** switch. The switch is on by default in the window that adds a marketplace, and off for marketplaces that the user added before the update. While the switch is on, Claude Desktop updates the marketplace's plugins after each launch and then about once a day, without asking, and an update can bring new hooks and programs. Each of the three keys above also stops these updates. `DISABLE_AUTOUPDATER` doesn't stop them, and `FORCE_AUTOUPDATE_PLUGINS` doesn't turn them back on.

> [accordion] Stop plugin updates without the other effects
>
> Set `DISABLE_AUTOUPDATER` to `1` in the `env` block of [Claude Code's managed settings](https://code.claude.com/docs/en/settings#settings-files). Where a user also runs Claude Code in a terminal on the device, this setting stops Claude Code's own updates and plugin updates in the terminal too. A user's `FORCE_AUTOUPDATE_PLUGINS` also overrides `DISABLE_AUTOUPDATER`.
>
> New managed settings can replace Claude Desktop's policy, including the sandbox, so follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md).
>
> If your organization uses the Enterprise Admin Console and lets developers sign in from Claude Code, these managed settings make Claude Code in the terminal and in VS Code ignore your console settings on the device. In that case, use one of the Claude Desktop keys instead, or follow [Keep managed settings beside the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-managed-settings-beside-the-console).

> [accordion] What updates, and which hosts Claude Code contacts
>
> * **Marketplaces**: [auto-update is on by default](https://code.claude.com/docs/en/plugins/loading#which-marketplaces-and-plugins-auto-update) for most of Anthropic's marketplaces and for Anthropic's list of plugins, and off by default for other marketplaces. Claude Desktop doesn't add Anthropic's marketplaces on a third-party install, but Claude Code adds the official marketplace when a user first starts Claude Code in a terminal on the device. A user can turn on auto-update for a marketplace, and so can Claude Code's managed settings or the settings of a repository that the user trusts.
> * **What an update brings**: the new version's hooks and MCP servers run, at the latest, when the user's next Code session starts. Claude Code also installs missing plugins that the new version depends on. A marketplace can also have Claude Code uninstall a plugin that it stops listing, which deletes the plugin's saved options and data folder.
> * **Network**: Claude Code fetches each marketplace from the marketplace's own host, with the user's Git credentials. A marketplace can name another host for a plugin's files, and Claude Code then fetches the files from that host. Claude Code fetches Anthropic's official marketplace from `downloads.claude.ai`, or from GitHub if that request fails, and reads Anthropic's list of plugins from `api.anthropic.com`. Claude Code makes these requests outside the sandbox, so [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts) doesn't limit them.
> * **Sessions in which Claude Code makes no updates**: tasks, Chat conversations, all Code sessions when `inferenceGatewayAuthScheme` is `x-api-key`, Code sessions on an SSH host or in WSL before Claude Desktop 20.3155.0 (before 19.39161.0 with the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)), and Code sessions that [your organization's launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) starts, when the launcher passes on the environment variables that it receives. `FORCE_AUTOUPDATE_PLUGINS` turns the updates on in these Code sessions too. A plugin that a local Code session updated can still reach an SSH host, because Claude Desktop copies the device's enabled plugins to the host when an SSH session starts.
> * **SSH hosts and WSL**: in Claude Desktop 20.3155.0 or later, or 19.39161.0 or later with the Enterprise Admin Console, Claude Code also updates the plugins that are installed on a Linux or macOS SSH host, or in WSL, with their hooks, without asking the user. The three Claude Desktop keys that stop these updates in local Code sessions stop them there too, but `DISABLE_AUTOUPDATER` in a device's managed settings doesn't. To stop them on one host, set `DISABLE_AUTOUPDATER` to `1` in the `env` block of Claude Code's managed settings on the host. If these are the host's first managed settings, also set `parentSettingsBehavior` to `"merge"` in them, or they replace the [policy that Claude Desktop supplies](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#managed-configuration-on-the-remote-host).
> * **Restrictions that stop updates on SSH hosts and in WSL**: Claude Desktop doesn't turn on these updates under restrictions such as `allowedWorkspaceFolders`, `blockReadsOutsideWorkingDirectories`, `allowedPluginMcpServers`, or `isLocalDevMcpEnabled` set to `false`

## Skill scanning

Skill scanning checks the [skills](https://claude.com/docs/skills/overview.md) that users create or upload in the app. In Claude Desktop 20.10192.0 or later, it also checks the plugins that users upload. A scan looks for signs that a skill or plugin is malicious, such as hidden code execution, credential exposure, or data exfiltration. Scanning is off until you turn it on.

With scanning on, a scan starts each time a user creates, uploads, or edits a skill or a plugin in the app, or has Claude save one. The user can't use the new version until the scan finishes, and the app blocks a version that fails the scan. Until the new version passes the scan, the version that the user had before stays in use. Before Claude Desktop 20.12914.0, this applies only to plugins, and the earlier version of a skill goes out of use as soon as the user saves the new one.

### Turn on skill scanning

With scanning on, Claude Desktop refuses skills and uploaded plugins that are outside the [size and file type limits](#size-and-file-type-limits-for-skills). It also [changes some characters](#changes-to-skill-files-after-a-scan) in the skills and plugins that it accepts, which can break them.

> [tab] Enterprise Admin Console
>
> 1. In **Organization settings**, go to the **Capabilities** page under **Desktop 3P**.
> 2. Under **General restrictions**, turn on the **Skill and plugin security scanning** switch.
> 3. Click **Save changes**.
>
> A [group's permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) has the same switch, and its setting overrides the organization's setting for that group. Changes take effect at the app's next [configuration check](https://claude.com/docs/third-party/claude-desktop/admin-console.md#configuration-updates), without a relaunch.

> [tab] MDM or bootstrap server
>
> Set [`skillScanningEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skillscanningenabled) to `true` in the [MDM profile](https://claude.com/docs/third-party/claude-desktop/mdm.md) or the [bootstrap response](https://claude.com/docs/third-party/claude-desktop/bootstrap.md). A device that the console or a bootstrap server manages [ignores](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#which-settings-apply-on-a-device-with-a-managed-profile) the MDM profile's value for this setting. Changes take effect at the app's next configuration check, without a relaunch.

> [tab] In-app configuration
>
> Turn on the **Skill and plugin security scanning** switch under **Capabilities** in the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), then click **Apply Changes**. The change takes effect after the app relaunches. Before Claude Desktop 20.10192.0, the switch is named **Scan user-created skills**.

### How a scan works

The app sends the text of the files in the skill or plugin to a Claude model on your organization's own inference provider, using the same credential that the user's sessions use. Your organization pays its inference provider for scans. A scan's tokens count toward the user's [token limit](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemaxtokensperwindow). In Claude Desktop 20.12914.0 or later, while `skillScanningEnabled` is `true`, Claude also doesn't save a [memory note](https://claude.com/docs/third-party/claude-desktop/data-storage.md#memory) that a model couldn't check.

A scan ends in one of these results:

* **Pass**: the user can use the skill or plugin.
* **Caution**: the scan found something that could be unsafe but couldn't confirm that the skill or plugin is unsafe, or, in Claude Desktop 20.3155.0 or later, the skill or plugin contains certain [files that the scan can't open](#files-that-the-scan-can%E2%80%99t-open), such as programs. The user can use the skill or plugin.
* **Blocked**: the version that the user saved failed the scan, and the user can't use that version. The user can correct the skill or plugin and upload it again, which starts a new scan.
* **Not reviewed**: the scan didn't produce a result, and the user can't use the version that they saved. This happens, for example, when the provider returns an error or the user is over their token limit. Once the cause is fixed, the user can click **Retry** on the page of the skill or plugin. In Claude Desktop 20.12914.0 or later, Claude Desktop also repeats the scan by itself when the user opens the list of skills or plugins, after a wait that grows from 10 minutes to a day.

Neither a user nor an administrator can approve a blocked skill or plugin. Turning scanning off doesn't unblock it. But while scanning is off, a user who uploads a **Blocked** or **Not reviewed** skill or plugin again, or edits such a skill, can use it, because the app no longer scans it.

> [accordion] Which model runs a scan
>
> How well a scan detects a malicious skill or plugin depends on the model that runs it. From your [model list](https://claude.com/docs/third-party/claude-desktop/models.md#model-list-and-default-model), Claude Desktop prefers Opus, then Sonnet, then Haiku, then another model. A skill with a text file over 100 KB, or a skill or plugin with over 400 KB of text in total, is scanned by one of the [models that allow larger skills](#models-that-allow-larger-skills). In Claude Desktop 20.12914.0 or later, if your model list has no such model, the usual model scans the plugin in parts.
>
> If your model IDs don't contain "opus", "sonnet", or "haiku", set `anthropicFamilyTier` to one of those values on the `inferenceModels` entry that should run scans. `anthropicFamilyTier` also makes that model [stand in for its tier](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemodels) in tasks and Code sessions.

### Collect scan results

The Enterprise Admin Console doesn't show scan results. To collect them, set [`otlpEndpoint`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint). Claude Desktop then sends scan records to your own [OpenTelemetry collector](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md) as log records whose body is `custom3p_skill_scan_completed` for a skill. In Claude Desktop 20.10192.0 or later, the body is `custom3p_plugin_scan_completed` for a plugin. Claude Desktop sends no scan records while [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) is `off`.

A scan record identifies the user and includes the name of the skill or plugin, the result, and the model's summary when there is one. The summary can quote the skill or plugin, and Claude Desktop sends it even when [content capture](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#content-capture) is off. To keep the summary out of your backend, drop the `scan_summary` attribute in the collector.

### Size and file type limits for skills

While skill scanning is on, Claude Desktop doesn't save a skill that contains any of these:

* More than 1 MB of text, if your model list has a [model that allows larger skills](#models-that-allow-larger-skills) under a recognized ID
* A text file over 100 KB, or more than 400 KB of text, with any other model list
* A file of an unknown kind that isn't UTF-8 text
* A `.zip` file inside the upload. Before Claude Desktop 20.10192.0, also a `.so`, `.pyc`, `.pyo`, or `.node` file
* A version-control, build, or dependency folder, such as `.git`, `dist`, `node_modules`, or `.venv`

In Claude Desktop 20.10192.0 or later, the app also doesn't save an uploaded plugin that contains any of these:

* More than 3.2 MB of text. Before Claude Desktop 20.12914.0, the limit is 1 MB, or 400 KB if your model list has no [model that allows larger skills](#models-that-allow-larger-skills).
* A text file of about 1 MB or more, or of about 400 KB or more if your model list has no model that allows larger skills
* A file of an unknown kind that isn't UTF-8 text
* A `.zip` file inside the upload, or a `.git` folder
* A file that the scan doesn't read, if `plugin.json` names it as something that Claude Code loads, such as hooks

The limits don't apply to [files that a scan skips](#what-skill-scanning-doesn%E2%80%99t-cover), such as PNG and JPEG images and PDFs. The app tells the user why it refused a skill or plugin, and sends no scan record. Before Claude Desktop 18.35363.0, the limits are 100 KB and 400 KB for every model list.

> [accordion] Models that allow larger skills
>
> Claude Desktop prefers these models for a larger skill, in this order: Claude Opus 5.6, Claude Opus 5.5, Claude Sonnet 5.6, and Claude Sonnet 5.5. Before Claude Desktop 19.56994.0, only Claude Opus 5.5 and Claude Sonnet 5.5 allow larger skills.
>
> The 1 MB limit needs a model ID that providers use, such as `claude-opus-5-5` or `us.anthropic.claude-sonnet-5-5`. For another ID that routes to one of these models, such as a gateway alias or an Amazon Bedrock application inference profile ARN, set `behavesAs` on the `inferenceModels` entry for that ID. Use the matching value: `claude-opus-5-6`, `claude-opus-5-5`, `claude-sonnet-5-6`, or `claude-sonnet-5-5`. `behavesAs` also changes [how sessions on that ID behave](https://claude.com/docs/third-party/claude-desktop/models.md#map-an-unrecognized-model-id-to-a-claude-model). `anthropicFamilyTier` doesn't change the size limits.
>
> To check which limits apply on a device that has scanning on, go to **Help > Troubleshooting > Generate Diagnostic Report**, click **Export to file**, and open `skills.txt` in the saved `.zip` file. The line that starts with `Scan size limits in force:` gives both limits in bytes.

> [accordion] Cost and context window for larger skills
>
> * **Cost**: each save starts a new scan, and one scan of a 1 MB skill or plugin can use several hundred thousand input tokens. Claude Desktop 20.12914.0 or later scans a longer plugin in parts, with at least one request for each part.
> * **Context window**: a 1 MB skill or plugin can be longer than 200K tokens, so its scan relies on the model's 1M-token context window. If your provider or your gateway rejects requests of that length, the scan fails and the skill or plugin shows **Not reviewed**. **Retry** fails in the same way. Before Claude Desktop 20.10192.0, the user then can't go back to the earlier version of a skill that they edited.

> [accordion] Keep the smaller size limits
>
> To keep the 100 KB and 400 KB limits for skills, and to have plugins scanned in parts under 400 KB, for example because your provider rejects requests over 200K tokens, set `supports1m` to `false` on each Claude Opus 5.5 and Claude Sonnet 5.5 entry in [`inferenceModels`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencemodels). Before computers update to Claude Desktop 19.56994.0 or later, also set it on each Claude Opus 5.6 and Claude Sonnet 5.6 entry. Users' sessions and the model picker behave as if the entry didn't set `supports1m`.
>
> If you use [model discovery](https://claude.com/docs/third-party/claude-desktop/models.md#model-list-and-default-model), first list every model that you offer in `inferenceModels`. With a gateway, you can instead have the gateway return `supports_1m: false` for Claude Opus 5.5, Claude Sonnet 5.5, Claude Opus 5.6, and Claude Sonnet 5.6 in its [model list](https://claude.com/docs/third-party/claude-desktop/gateway.md#models).

### Changes to skill files after a scan

When a skill or plugin gets a **Pass** or **Caution** result, Claude Desktop changes some characters in its text files. For example, it converts Windows line endings to Unix line endings, replaces curly quotes and no-break spaces, and removes most invisible and control characters. The app doesn't tell the user or the administrator about the changes, and it doesn't keep a copy of the original files.

* **Why files change**: the model that runs a scan doesn't see some characters, but a program that runs the file acts on every character. Claude Desktop removes or replaces these characters before it sends the text to the model, and then saves the same text.
* **What stays the same**: file names and the [files that a scan skips](#what-skill-scanning-doesn%E2%80%99t-cover) don't change. A skill or plugin saved before you turned on scanning doesn't change until the user saves it again.

The changes can break a skill or plugin, such as one with a Windows batch file, a signed or hashed file, or a reference to a file name that contains a curly quote. You can't exempt a skill or plugin from these changes, and turning scanning off doesn't restore the original files. While scanning is off, a user can upload their own copy of the skill or plugin again, and Claude Desktop saves it unchanged.

To give users a skill that depends on these characters, [deliver it in a plugin](#provide-connectors-and-plugins) from your marketplace or your organization plugins directory. Claude Desktop doesn't scan these plugins or change their files, so review the skill's files yourself first.

### Files that the scan can't open

In Claude Desktop 20.3155.0 or later, Claude Desktop saves a skill that contains compiled programs, Word, Excel, or PowerPoint files, databases, or archives such as `.tar.gz`. From Claude Desktop 20.10192.0, this also applies to an uploaded plugin. The scan can't open these files, so the model that runs the scan sees at most their names. Nobody has checked what is in these files, and Claude can run a program among them in a session.

If the rest of the skill or plugin passes, the kind of file decides the result:

* **Programs, compiled libraries, archives, and Office files that can hold macros, such as `.docm`**: the skill or plugin gets the result **Caution**. In the scan record, the summary then begins with "The scan couldn’t open every file."
* **Other Office files, such as `.docx`, databases, and media files such as `.webp`**: in Claude Desktop 20.10192.0 or later, the skill or plugin gets the result **Pass**, unless the file doesn't begin as a file of its type does. Before that version, the skill gets the result **Caution**.

Before Claude Desktop 20.3155.0, Claude Desktop doesn't save a skill that contains any of these files.

### What skill scanning doesn't cover

The app doesn't scan these:

* Plugins from marketplaces and from your organization plugins directory, or the skills inside them. You can [stop users from adding their own marketplaces](#controlling-user-extensions). Before Claude Desktop 20.10192.0, the app doesn't scan uploaded plugins either.
* Skills and plugins that users saved before you turned on scanning. The app scans such a skill or plugin the next time the user saves it, but not when the user goes back to an earlier version with **Roll back**.
* Changes that someone makes directly to the files of a skill or plugin on disk.
* Files that the scan skips because of their file names, for example PNG and JPEG images, PDFs, and dependency lock files such as `package-lock.json`. In a skill, the scan doesn't look at what is in these files, so it doesn't read a script that is saved as `logo.png`. In a plugin, the scan reads an image or a PDF only if the file holds plain text.
* What is in the [files that the scan can't open](#files-that-the-scan-can%E2%80%99t-open), such as compiled programs and Office files.
* Skills that aren't saved in the app at all, for example [Claude Code skills](https://code.claude.com/docs/en/skills) in `.claude/skills` folders on the device. A [Code session](https://claude.com/docs/third-party/claude-desktop/code.md) in Claude Desktop loads those skills too.

A pass means that the scan found no sign that the skill or plugin is malicious. It isn't a guarantee that the skill or plugin is safe. A program can also read a file differently from the model.
