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

# MCP servers, skills, and hooks in SSH remote sessions

> See whether an MCP server or hook runs on the device or the SSH host, give a host's users skills, and keep plugin hooks off a host

In an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md), the [Claude Code engine](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#how-a-remote-session-works) runs on the host. That changes where MCP servers and hooks run, and which of their files and secrets reach the host.

## Where MCP servers run in a remote session

An MCP server runs on the device or on the host, depending on how it was added.

| How the server was added | Where it runs or is reached from |
| - | - |
| As a [managed MCP server](https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers.md), or in a plugin in the [`org-plugins` directory](https://claude.com/docs/third-party/claude-desktop/organization-plugins) | Device |
| In any other plugin that Claude Desktop copies to the host | Host |
| By a user, as a local server under **Settings > Developer** | Host |
| In Claude Code's own configuration on the host, such as the SSH user's `~/.claude.json` or a project's `.mcp.json` | Host |

[`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled), `managedMcpServers`, `allowedPluginMcpServers`, and `deniedPluginMcpServers` decide which of these servers load, [as they do for a local Code session](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy).

For a server that a user adds under **Settings > Developer**, check the following:

* **Secrets**: a secret in an argument or in an `MCP_` variable reaches the host. Claude Desktop sends the server's command, its arguments, and only those of its environment variables whose names start with `MCP_` or are one of a few fixed logging and runtime names, such as `DEBUG` and `NODE_ENV`.
* **Paths**: on a Linux or macOS host, Claude Desktop leaves out a server whose command is a path under a macOS or Windows folder, such as `/Applications/` or `C:\`.

### Move a managed server to the host

A managed local (stdio) server runs on the device, so its tools read and write the device's files. If only Code sessions use the server and it has to work on the host's files, deliver it in a plugin from one of your [plugin marketplaces](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md) instead of in `managedMcpServers`.

The move has these requirements:

* The host has [SFTP](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#hosts-without-sftp), which Claude Desktop needs to copy the plugin.
* The server's command works on both the host and the device, where local Code sessions start it.
* `isLocalDevMcpEnabled` is `true` and `allowedPluginMcpServers` is unset. Otherwise, the session refuses a plugin's local servers.

Before you move a server, review what changes:

* **Secrets**: a secret in the plugin's `.mcp.json` file reaches every device that installs the plugin and every host where a user starts a remote session. A secret in the plugin's [`hooks` directory](#plugin-hooks-on-the-remote-host) can reach the same devices and hosts.
* **The last managed server**: if you remove your last server from `managedMcpServers`, Code sessions again load the MCP servers that users define in Claude Code's own configuration.
* **Tool policy**: `toolPolicy` doesn't move with the server. To keep it, see [Set tool permissions for a plugin server](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md#set-tool-permissions-for-a-plugin-server).
* **Users**: with `installationPreference` set to `"required"`, users can't turn off the plugin in the app, but they can in their own Claude Code settings.

> [accordion] If the server doesn't load on the host
>
> Any of these can keep the server out:
>
> * A [`managed-mcp.json`](https://code.claude.com/docs/en/managed-mcp) file on the host
> * `disableSideloadFlags`, `allowedMcpServers`, or `deniedMcpServers` in the host's Claude Code managed settings
> * A setup in which your organization starts Claude Code on the host itself
>
> Don't copy a managed server into Claude Code's own configuration on the host instead. The session never loads a server there that has a managed server's name, and shows no message about it.

## Skills for every user of a host

To give every user of a Linux host the same skills, put each skill at `/etc/claude-code/.claude/skills/<skill-name>/SKILL.md` on the host, not on devices. See [Deploy skills for all users](https://code.claude.com/docs/en/desktop#deploy-skills-for-all-users).

## Plugin hooks on the remote host

Claude Desktop copies a plugin's `hooks` directory to the host with the rest of the plugin, including for plugins that users add themselves. The plugin's [hooks](https://code.claude.com/docs/en/hooks), meaning those in that directory, then run on the host. Requires Claude Desktop 7.37095.0 or later, with macOS or Linux on both the device and the host.

Copying hooks is on by default for deployments on Amazon Bedrock, Amazon Bedrock Mantle, Claude Platform on AWS, Claude Models on Google Cloud (Anthropic managed), Google Cloud's Agent Platform, Microsoft Foundry, or an [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md). That includes a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) that serves Code sessions no `code` settings, for example because its policies use [`cli`](https://code.claude.com/docs/en/claude-apps-gateway-config#choose-cli-or-code).

> [!WARNING]
>
> Hooks run as the SSH user, outside the [sandbox](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#sandbox-status-on-the-remote-host), on each host that the user connects to, and nobody is asked first. As on a device, a hook can approve Claude's tool calls, so that the user isn't asked. Deny rules in the host's managed settings still hold for Claude's calls, but not for what a hook itself does.

### Keep plugin hooks off a host

To keep the hooks of copied plugins from running on your hosts, use [Claude Code managed settings](https://code.claude.com/docs/en/managed-settings#where-each-mechanism-stores-the-policy), deployed as a file or an OS policy. Don't count on the deployment, the plugin, or a launcher to keep hooks off. A Claude apps gateway's `cli` settings don't reach these sessions on a Claude Desktop that gets its configuration from the gateway.

Set one of these keys to `true`. For a host where no hook from any part of a copied plugin may run, set the key on the host.

| Key and where to set it | Effect on copied plugins | Effect on other hooks |
| - | - | - |
| [`allowManagedHooksOnly`](https://code.claude.com/docs/en/settings-reference#allowmanagedhooksonly) or [`disableAllHooks`](https://code.claude.com/docs/en/settings-reference#disableallhooks) on each device | Claude Desktop copies no `hooks` directory to any host | Plugins' and users' hooks also stop in [sessions in the Claude tab and local Code sessions](https://claude.com/docs/third-party/claude-desktop/hooks.md#turn-off-user-hooks). `allowManagedHooksOnly` exempts plugins that the managed settings themselves turn on |
| `allowManagedHooksOnly` or `disableAllHooks` on the host | Their hooks don't run. The plugins still load, with their MCP servers and skills | Hooks that users set up on the host, such as [alert hooks](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#alert-the-user-with-hooks-on-the-host), also stop, as do the hooks of plugins that they installed there |
| [`disableSideloadFlags`](https://code.claude.com/docs/en/settings-reference#disablesideloadflags) on the host | Sessions load no plugin from the device, and show `Managed settings on <host> block desktop skills and plugins.` Before Claude Desktop 19.9903.0, the message starts `Desktop skills and plugins are off in this session.` | Hooks that are set up on the host keep running |

Before you deploy a key, check the following:

* **Managed hooks**: `disableAllHooks` also stops the hooks in the managed settings of the device or host where you set it.
* **Your Claude Desktop policy**: in a [device's](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#add-a-key-to-claude-code-managed-settings) or a host's first Claude Code managed settings, also set `parentSettingsBehavior` to `"merge"`, or they replace the [policy that Claude Desktop supplies](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#managed-configuration-on-the-remote-host). Where managed settings exist already, add the key to them and leave `parentSettingsBehavior` as it is.
* **Running sessions**: a change to one of these keys on a device, or to `disableSideloadFlags` on a host, applies only to sessions that start after it. To stop the hooks of a session that is already running, [end its engine on the host](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#when-an-idle-engine-ends).

### When plugin hooks stay on the device

A plugin runs on the host without its hooks in cases such as these:

* The device gets its configuration from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md).
* The inference provider is the [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md), or Code sessions get [`code` (not `cli`) settings from a Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway-config#apply-code-settings-in-the-code-tab).
* The device's Claude Code managed settings keep Claude Code from running the plugin's hooks on the device, for example with `allowManagedHooksOnly` or a [`strictKnownMarketplaces`](https://code.claude.com/docs/en/settings-reference#strictknownmarketplaces) list that doesn't allow the plugin's marketplace. Before Claude Desktop 19.56994.0, keys such as `pluginConfigs`, `blockedMarketplaces`, and `disableSideloadFlags` also stop Claude Desktop from copying any plugin's hooks to an SSH host. From that release, Claude Desktop copies the hooks of a plugin if Claude Code runs those hooks on the device, even if one of these keys is set. If you rely on one of these keys to keep all plugin hooks off SSH hosts, [set `allowManagedHooksOnly` or `disableAllHooks`](#keep-plugin-hooks-off-a-host) before devices update.
* The plugin has a [mod](https://claude.com/docs/third-party/claude-desktop/code-mods.md#claude-code-mods). Claude Desktop leaves out the whole `hooks` directory, so the mod doesn't run on the host either.
* The plugin declares `userConfig` options or dependencies, or comes from a marketplace that the user added from a folder or file on the device.

The session then shows a message such as one of these, in some cases only the first time on a host:

* `A plugin from your organization runs without its hooks on <host>`, followed by the reason
* `A plugin from your organization has hooks that can’t be sent over SSH, so it runs without them on <host>.`

Don't take a missing message to mean that the hooks run. For example, the session shows none where `allowManagedHooksOnly` or `disableAllHooks` on the device stops plugin hooks in local sessions too.

A plugin isn't copied at all in cases such as these:

* The plugin's manifest declares hooks.
* Only the device's Claude Code managed settings install the plugin and turn it on.
* The session starts through a [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) on the host that locates Claude Code itself and that the host's managed settings don't name. With a launcher that those settings name, hooks are copied.

### Limits of plugin hooks on a host

A plugin's hooks aren't guaranteed to run on a host, and [some sessions start without them](#when-plugin-hooks-stay-on-the-device). Check these limits before you rely on hooks, or on your policy, in remote sessions:

* **A hook that can't start on the host**: by default, the action goes ahead. To stop it instead, see [Block the action when a hook fails](https://code.claude.com/docs/en/hooks#block-the-action-when-a-hook-fails). For a `PreToolUse` hook, the session shows this message, the first time only: `A hook of the "<plugin>" plugin gave no usable answer, so it didn't check this action.`
* **Policy that only devices have**: Claude Code on the host doesn't read the device's Claude Code managed settings. A [policy mod](https://code.claude.com/docs/en/plugins/mods/admin#enforce-a-policy-with-a-mod-of-your-own) that those settings install isn't copied, so copied hooks run without it. Install it through each host's managed settings too.
* **Policy on files and network**: `allowedWorkspaceFolders`, `blockReadsOutsideWorkingDirectories`, `allowedEgressHosts`, and permission rules don't apply to a command that a hook runs.
* **Marketplace lists on a host**: `strictKnownMarketplaces` and `blockedMarketplaces` in the host's managed settings don't stop a copied plugin's hooks. To stop them, set `disableSideloadFlags` there.
* **Environment variables**: hooks run with the host's environment. A variable that only the device sets, and that Claude Desktop doesn't send, is empty on the host. A hook that deletes or writes under the path in that variable can then delete or write other files.
* **A plugin that is turned off or removed on the device**: new sessions start without it, but running sessions can keep its hooks. To be sure that the hooks have stopped, [end the sessions' engines on the host](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#when-an-idle-engine-ends).
* **Files in the `hooks` directory**: files that a hook wrote there on the device, such as logs or state, are copied too, and whoever administers the host can read them. The copy stays on the host for at least 30 days after its last use, or permanently if no session starts there again.

  Have hooks write outside the plugin's directory, for example in [`${CLAUDE_PLUGIN_DATA}`](https://code.claude.com/docs/en/plugins/components#path-variables-and-persistent-data). Of the [settings that keep hooks off a host](#keep-plugin-hooks-off-a-host), count only on the device's settings to stop the copying.

## WorktreeCreate hooks on the remote host

When a user starts a remote session with **Worktree** turned on, Claude Desktop by default runs the host's [`WorktreeCreate` hook](https://code.claude.com/docs/en/hooks#worktreecreate), and the session works in the folder that the hook creates. If the hook fails, the session doesn't start. Requires Claude Desktop 18.57950.1 or later and a Linux host.

The hook runs as the SSH user, outside the [sandbox](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#sandbox-status-on-the-remote-host), so check the [hooks](https://code.claude.com/docs/en/hooks#configuration) on your hosts before devices update. To turn the hook off:

* **For every host**: add `EnterWorktree` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools) in Claude Desktop's configuration.
* **For one host**: set `disableAllHooks` in the host's Claude Code managed settings. If these are the host's first managed settings, also set `parentSettingsBehavior` to `"merge"`, or they replace the [policy that Claude Desktop supplies](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#managed-configuration-on-the-remote-host).

Claude Desktop doesn't run the hook in cases such as these:

* The hook comes from the project's `.claude/settings.json`.
* The device gets its configuration from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md).
* The inference provider is the [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md), or Code sessions get [`code` settings from a Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway-config#apply-code-settings-in-the-code-tab).

### WorktreeRemove hooks on the remote host

In Claude Desktop 19.28495.1 or later, when a user deletes a session that works in a folder the `WorktreeCreate` hook created, Claude Desktop also runs the host's `WorktreeRemove` hook, which can delete that folder. Claude Desktop doesn't run the `WorktreeRemove` hook if the folder is a Git worktree with uncommitted changes.

In Claude Desktop 19.39161.0 or later, on installs without the Enterprise Admin Console, a user can also run the `WorktreeRemove` hook for an archived session by clicking **Delete folder** and confirming.

If the folder isn't under Git, only the hook can protect unsaved work, so have the hook stop with an error when it finds unsaved work. Automatic deletion doesn't run the hook. The settings that turn off the `WorktreeCreate` hook also turn off the `WorktreeRemove` hook.

## Hooks in the header of a skill, command, or sub-agent

With Claude Desktop 19.9903.1 or later, in **Auto mode**, a hook in the header of a skill, slash command, or sub-agent (the `hooks` key of the file's frontmatter) doesn't approve a tool call. Such a hook can still deny or ask.

> [accordion] Keep an approval that you rely on
>
> 1. Check what the hook approves. After you move it, the hook runs in every session that loads it, not only after the skill or sub-agent starts.
> 2. If the hook also denies or asks, split it and move only the part that approves, because [some sessions](#when-plugin-hooks-stay-on-the-device) run a plugin without its `hooks` directory.
> 3. Move the hook to its plugin's `hooks` directory, within the [limits on plugin hooks](#plugin-hooks-on-the-remote-host), or to a [settings file on the host](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#alert-the-user-with-hooks-on-the-host). In a host's first Claude Code managed settings, also set `parentSettingsBehavior` to `"merge"`, or they replace the [policy that Claude Desktop supplies](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#managed-configuration-on-the-remote-host).
> 4. Take the moved hook out of the header. Once the skill has started, a copy that stays in the header runs in place of the plugin's copy, and its approval doesn't count.
