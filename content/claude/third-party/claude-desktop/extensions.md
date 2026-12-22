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

> Choose how to provide connectors, plugins, skills, and hooks in Claude Desktop on 3P, control what users can add, and scan the skills that they create.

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
> * **Confirmation**: in the app, each time a user installs, uploads, or turns on a plugin that your organization didn't provide, Claude Desktop asks whether to continue, because the plugin may run code on the device. It doesn't ask when a session starts, when a plugin updates, or about a plugin that is already on. Your organization's plugins install and turn on without the question.
> * **Uploaded plugins**: an uploaded plugin loads in tasks, chats, scheduled tasks, and Code sessions, except where your organization's plugin of the same name loads. If a plugin uploaded with an earlier version of Claude Desktop loads in only one tab, have the user upload it again.
> * **Marketplaces**: a marketplace that a user adds, and the plugins they install from it, stay in the part of the app where they added it: **Code** or the rest of Claude Desktop
> * **Skills**: Claude Desktop keeps its own record of the skills each user creates or uploads, and it removes a skill folder that the record doesn't list. To deliver skills to users, [put them in a plugin](#provide-connectors-and-plugins).

## Controlling user extensions

To restrict what users add, set any of these keys to `false` in your managed configuration. Each defaults to `true`.

* **[`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled)**: users can't add [local MCP servers](#restrict-mcp-servers) in Settings
* **[`skillCreationEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skillcreationenabled)**: users can't create or upload skills in the app, and Claude doesn't offer to create or update them. Existing skills keep working.
* **[`userPluginUploadsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginuploadsenabled)**: users can't upload plugins or create them with Claude. Your organization's plugins and earlier uploads stay in place. In Claude Desktop 19.39161.0 or later, users still see **Upload plugin** and **Create a plugin**, because they add skills with these menu items. To hide both items, also set `skillCreationEnabled` to `false`.
* **[`userPluginMarketplacesEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginmarketplacesenabled)**: users can't add or use [their own marketplaces](#restrict-plugin-marketplaces) in the app

Installed desktop extensions (`.mcpb`) don't load while [`isDesktopExtensionEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#isdesktopextensionenabled) is `false`, its default. For a complete example, see the [Locked down profile](https://claude.com/docs/third-party/claude-desktop/configuration.md#recommended-security-profiles).

### Restrict MCP servers

Setting `isLocalDevMcpEnabled` to `false` and leaving `isDesktopExtensionEnabled` at `false` restricts MCP servers to these:

* **Your servers**: the servers in `managedMcpServers`, and the servers of plugins in the [organization plugins directory](https://claude.com/docs/third-party/claude-desktop/organization-plugins.md), local servers included
* **Remote servers that other installed plugins bundle**, whether the plugins come from your marketplaces or from users. To limit plugin-bundled servers to ones you name, set [`allowedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmcpservers) to a list of URL patterns. An empty list admits no plugin-bundled server
* **In Code sessions, remote servers that users define in Claude Code's own configuration**. For the keys that stop them, see [Applied as managed policy](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy)

Unless [Claude Code's own managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) take precedence over the app's restrictions, `isLocalDevMcpEnabled` set to `false` also stops the local MCP servers in marketplace plugins and user-added plugins.

A server that a plugin bundles as a `.mcpb` file can still start while `isDesktopExtensionEnabled` is `false`. To keep such a server from starting, see [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) and [`allowedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmcpservers). With [`isDesktopExtensionSignatureRequired`](https://claude.com/docs/third-party/claude-desktop/configuration#isdesktopextensionsignaturerequired) set to `true`, Claude Desktop refuses to install an unsigned desktop extension, but doesn't check whether a plugin's `.mcpb` file is signed.

### Restrict plugin marketplaces

With `userPluginMarketplacesEnabled` set to `false`, Claude Desktop hides the marketplaces that your organization didn't [provision](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md), and neither installs nor loads their plugins. Installed plugins stay on the device and load again when you lift the setting. The organization plugins directory and uploaded plugins are unaffected.

* **Marketplaces registered from a terminal**: the app hides these too, including [Anthropic's official marketplace](https://code.claude.com/docs/en/plugins/anthropic-marketplaces). Provision that marketplace if users need it.
* **Code sessions**: in Claude Desktop 6.28899.2 or later, plugins in `.claude/skills` folders don't load, so their hooks and MCP servers don't run. Plain skills in those folders still load. The `/plugin-authoring` command is off.
* **Claude Code in a terminal**: the key doesn't apply, so set [marketplace restrictions in its managed settings](https://code.claude.com/docs/en/plugins/org#restrict-what-users-can-install). If you deploy Claude Code managed settings to the device, restrict marketplaces there too, because in Code sessions those settings can take precedence over the app's restrictions.

### Allow hosts for user-added marketplaces

To let users add a marketplace outside **Code**, on a device that runs tasks or Chat's [advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis), add the marketplace's host, such as `github.com`, to [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts). Claude Desktop fetches that marketplace, and each plugin that the user installs or updates from it, inside the sandbox of Claude's virtual machine, where `allowedEgressHosts` applies.

Also add any other host that serves a plugin's files or npm packages, such as `registry.npmjs.org`. Before Claude Desktop 19.28495.1, users can add a marketplace outside **Code** only on a device that runs tasks.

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

The [Restricted and Locked down profiles](https://claude.com/docs/third-party/claude-desktop/configuration.md#recommended-security-profiles) each set at least one of these keys. A key applies to Code sessions that start after it reaches the device, and a Code session that started earlier can still update plugins. A user can turn the updates back on by setting [`FORCE_AUTOUPDATE_PLUGINS`](https://code.claude.com/docs/en/env-vars) in their own Claude Code settings.

> [accordion] Stop plugin updates without the other effects
>
> Set `DISABLE_AUTOUPDATER` to `1` in the `env` block of [Claude Code's managed settings](https://code.claude.com/docs/en/settings#settings-files). Where a user also runs Claude Code in a terminal on the device, this setting stops Claude Code's own updates and plugin updates in the terminal too. In the same managed settings, set `parentSettingsBehavior` to `"merge"`, because otherwise Claude Code [ignores the policy that Claude Desktop supplies](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings). A user's `FORCE_AUTOUPDATE_PLUGINS` also overrides `DISABLE_AUTOUPDATER`.
>
> If your organization uses the Enterprise Admin Console and lets developers sign in from Claude Code, these managed settings make Claude Code in the terminal and in VS Code ignore your console settings on the device. In that case, use one of the Claude Desktop keys instead, or follow [Keep managed settings beside the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-managed-settings-beside-the-console).

> [accordion] What updates, and which hosts Claude Code contacts
>
> * **Marketplaces**: [auto-update is on by default](https://code.claude.com/docs/en/plugins/loading#which-marketplaces-and-plugins-auto-update) for most of Anthropic's marketplaces and for Anthropic's list of plugins, and off by default for other marketplaces. Claude Desktop doesn't add Anthropic's marketplaces on a third-party install, but Claude Code adds the official marketplace when a user first starts Claude Code in a terminal on the device. A user can turn on auto-update for a marketplace, and so can Claude Code's managed settings or the settings of a repository that the user trusts.
> * **What an update brings**: the new version's hooks and MCP servers run, at the latest, when the user's next Code session starts. Claude Code also installs missing plugins that the new version depends on. A marketplace can also have Claude Code uninstall a plugin that it stops listing, which deletes the plugin's saved options and data folder.
> * **Network**: Claude Code fetches each marketplace from the marketplace's own host, with the user's Git credentials. A marketplace can name another host for a plugin's files, and Claude Code then fetches the files from that host. Claude Code fetches Anthropic's official marketplace from `downloads.claude.ai`, or from GitHub if that request fails, and reads Anthropic's list of plugins from `api.anthropic.com`. Claude Code makes these requests outside the sandbox, so [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts) doesn't limit them.
> * **Sessions without these updates**: tasks, Chat conversations, local Code sessions when `inferenceGatewayAuthScheme` is `x-api-key`, Code sessions on an SSH host or in WSL, and Code sessions that [your organization's launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) starts, when the launcher passes on the environment variables that it receives. `FORCE_AUTOUPDATE_PLUGINS` turns the updates on in these Code sessions too. A plugin that a local Code session updated can still reach an SSH host, because Claude Desktop copies the device's enabled plugins to the host when an SSH session starts.

## Skill scanning

Skill scanning checks the [skills](https://claude.com/docs/skills/overview.md) that users create or upload in the app. It looks for signs that a skill is malicious, such as hidden code execution, credential exposure, or data exfiltration. Scanning is off until you turn it on.

With scanning on, a scan starts each time a user creates, uploads, or edits a skill in the app. The user can't use the skill until the scan finishes, and the app blocks a skill that fails the scan.

### Turn on skill scanning

With scanning on, Claude Desktop refuses skills that are outside the [size and file type limits](#size-and-file-type-limits-for-skills). It also [changes some characters](#changes-to-skill-files-after-a-scan) in the skills that it accepts, which can break a skill.

> [tab] Enterprise Admin Console
>
> 1. In **Organization settings**, go to the **Capabilities** page under **Desktop 3P**.
> 2. Under **General restrictions**, turn on the **Scan user-created skills** switch. The switch appears only while **Allow user-created skills** is on.
> 3. Click **Save changes**.
>
> A [group's permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) has the same switch, and its setting overrides the organization's setting for that group. Changes take effect at the app's next [configuration check](https://claude.com/docs/third-party/claude-desktop/admin-console.md#configuration-updates), without a relaunch.

> [tab] MDM or bootstrap server
>
> Set [`skillScanningEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skillscanningenabled) to `true` in the [MDM profile](https://claude.com/docs/third-party/claude-desktop/mdm.md) or the [bootstrap response](https://claude.com/docs/third-party/claude-desktop/bootstrap.md). A device that the console or a bootstrap server manages [ignores](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#which-settings-apply-on-a-device-with-a-managed-profile) the MDM profile's value for this setting. Changes take effect at the app's next configuration check, without a relaunch.

> [tab] In-app configuration
>
> Turn on the **Scan user-created skills** switch under **Capabilities** in the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), then click **Apply Changes**. The change takes effect after the app relaunches.

### How a scan works

The app sends the text of the skill's files to a Claude model on your organization's own inference provider, using the same credential that the user's sessions use. Your organization pays its inference provider for scans. A scan's tokens count toward the user's [token limit](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemaxtokensperwindow).

A scan ends in one of these results:

* **Pass**: the user can use the skill.
* **Caution**: the scan found something that could be unsafe but couldn't confirm that the skill is unsafe. The user can use the skill.
* **Blocked**: the skill failed the scan, and the user can't use it. The user can correct the skill and upload it again, which starts a new scan.
* **Not reviewed**: the scan didn't produce a result, and the user can't use the skill. This happens, for example, when the provider returns an error or the user is over their token limit. Once the cause is fixed, the user can click **Retry** on the skill's page.

Neither a user nor an administrator can approve a blocked skill. Turning scanning off doesn't unblock it. But while scanning is off, a user who edits a **Blocked** or **Not reviewed** skill, or uploads it again, can use it, because the app no longer scans it.

> [accordion] Which model runs a scan
>
> How well a scan detects a malicious skill depends on the model that runs it. From your [model list](https://claude.com/docs/third-party/claude-desktop/models.md#model-list-and-default-model), Claude Desktop prefers Opus, then Sonnet, then Haiku, then another model. A skill with a text file over 100 KB, or over 400 KB of text in total, is scanned by Claude Opus 5.5, or by Claude Sonnet 5.5 if your list doesn't have Claude Opus 5.5. In Claude Desktop 19.56994.0 or later, a skill of that size is scanned by the first of these in your list: Claude Opus 5.6, Claude Opus 5.5, Claude Sonnet 5.6, Claude Sonnet 5.5.
>
> If your model IDs don't contain "opus", "sonnet", or "haiku", set `anthropicFamilyTier` to one of those values on the `inferenceModels` entry that should run scans. `anthropicFamilyTier` also makes that model [stand in for its tier](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemodels) in tasks and Code sessions.

### Collect scan results

The Enterprise Admin Console doesn't show scan results. To collect them, set [`otlpEndpoint`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint). Claude Desktop then sends scan records to your own [OpenTelemetry collector](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md) as log records whose body is `custom3p_skill_scan_completed`. It sends no scan records while [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) is `off`.

A scan record identifies the user and includes the skill's name, the result, and the model's summary of the skill when there is one. The summary can quote the skill, and Claude Desktop sends it even when [content capture](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#content-capture) is off. To keep the summary out of your backend, drop the `scan_summary` attribute in the collector.

### Size and file type limits for skills

While skill scanning is on, Claude Desktop doesn't save a skill that contains any of these:

* More than 1 MB of text, if your model list has Claude Opus 5.5 or Claude Sonnet 5.5 under a [recognized ID](#models-that-allow-larger-skills). In Claude Desktop 19.56994.0 or later, Claude Opus 5.6 and Claude Sonnet 5.6 count too
* A text file over 100 KB, or more than 400 KB of text, with any other model list
* A file that isn't UTF-8 text, such as a Word, Excel, or PowerPoint file
* A compiled program or an archive, such as an `.exe`, `.jar`, or `.tar` file
* A version-control, build, or dependency folder, such as `.git`, `dist`, `node_modules`, or `.venv`

The limits don't apply to [files that a scan skips](#what-skill-scanning-doesn%E2%80%99t-cover), such as PNG and JPEG images and PDFs. The app tells the user why it refused a skill, and sends no scan record. Before Claude Desktop 18.35363.0, the limits are 100 KB and 400 KB for every model list.

> [accordion] Models that allow larger skills
>
> The 1 MB limit needs a model ID that providers use, such as `claude-opus-5-5` or `us.anthropic.claude-sonnet-5-5`. For another ID that routes to either model, such as a gateway alias or an Amazon Bedrock application inference profile ARN, set `behavesAs` to `claude-opus-5-5` or `claude-sonnet-5-5` on the `inferenceModels` entry for that ID. In Claude Desktop 19.56994.0 or later, `claude-opus-5-6` and `claude-sonnet-5-6` work in the same way. `behavesAs` also changes [how sessions on that ID behave](https://claude.com/docs/third-party/claude-desktop/models.md#map-an-unrecognized-model-id-to-a-claude-model). `anthropicFamilyTier` doesn't change the size limits.
>
> To check which limits apply on a device that has scanning on, go to **Help > Troubleshooting > Generate Diagnostic Report**, click **Export to file**, and open `skills.txt` in the saved `.zip` file. The line that starts with `Scan size limits in force:` gives both limits in bytes.

> [accordion] Cost and context window for larger skills
>
> * **Cost**: each save starts a new scan, and one scan of a 1 MB skill can use several hundred thousand input tokens.
> * **Context window**: a 1 MB skill can be longer than 200K tokens, so its scan relies on the model's 1M-token context window. If your provider or your gateway rejects requests of that length, the scan fails and the skill shows **Not reviewed**. **Retry** fails in the same way. If the save was an edit, the user can't use the earlier version either, because the save replaced it.

> [accordion] Keep the smaller size limits
>
> To keep the 100 KB and 400 KB limits, for example because your provider rejects requests over 200K tokens, set `supports1m` to `false` on each Claude Opus 5.5 and Claude Sonnet 5.5 entry in [`inferenceModels`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencemodels). Before computers update to Claude Desktop 19.56994.0 or later, also set it on each Claude Opus 5.6 and Claude Sonnet 5.6 entry. Users' sessions and the model picker behave as if the entry didn't set `supports1m`.
>
> If you use [model discovery](https://claude.com/docs/third-party/claude-desktop/models.md#model-list-and-default-model), first list every model that you offer in `inferenceModels`. With a gateway, you can instead have the gateway return `supports_1m: false` for Claude Opus 5.5, Claude Sonnet 5.5, Claude Opus 5.6, and Claude Sonnet 5.6 in its [model list](https://claude.com/docs/third-party/claude-desktop/gateway.md#models).

### Changes to skill files after a scan

When a skill gets a **Pass** or **Caution** result, Claude Desktop changes some characters in the skill's text files. For example, it converts Windows line endings to Unix line endings, replaces curly quotes and no-break spaces, and removes most invisible and control characters. The app doesn't tell the user or the administrator about the changes, and it doesn't keep a copy of the original files.

* **Why files change**: the model that runs a scan doesn't see some characters, but a program that runs the file acts on every character. Claude Desktop removes or replaces these characters before it sends the text to the model, and then saves the same text.
* **What stays the same**: file names and the [files that a scan skips](#what-skill-scanning-doesn%E2%80%99t-cover) don't change. A skill saved before you turned on scanning doesn't change until the user saves it again.

The changes can break a skill, such as one with a Windows batch file, a signed or hashed file, or a reference to a file name that contains a curly quote. You can't exempt a skill from these changes, and turning scanning off doesn't restore the original files. While scanning is off, a user can upload their own copy of the skill again, and Claude Desktop saves it unchanged.

To give users a skill that depends on these characters, [deliver it in a plugin](#provide-connectors-and-plugins). Claude Desktop doesn't scan plugins or change their files, so review the skill's files yourself first.

### What skill scanning doesn't cover

The app doesn't scan these:

* Plugins, or the skills inside them. You can [stop users from adding their own plugins](#controlling-user-extensions).
* Skills that users saved before you turned on scanning. The app scans such a skill the next time the user saves it.
* Changes that someone makes directly to a skill's files on disk.
* Files inside a skill that the scan skips because of their file names, for example PNG and JPEG images, PDFs, and dependency lock files such as `package-lock.json`. The scan doesn't look at what is in these files, so it doesn't read a script that is saved as `logo.png`.
* Skills that aren't saved in the app at all, for example [Claude Code skills](https://code.claude.com/docs/en/skills) in `.claude/skills` folders on the device. A [Code session](https://claude.com/docs/third-party/claude-desktop/code.md) in Claude Desktop loads those skills too.

A pass means that the scan found no sign that the skill is malicious. It isn't a guarantee that the skill is safe. A program can also read a file differently from the model.
