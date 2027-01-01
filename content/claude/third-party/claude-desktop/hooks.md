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

# Deploy and restrict hooks

> Run a hook for every user of Claude Desktop on 3P, turn off the hooks that users add, and make hooks work on Windows devices without Git.

[Hooks](https://code.claude.com/docs/en/hooks) run at set points in a session, for example to log each prompt or block a tool call. As an administrator, you can [run a hook for every user](#run-a-hook-for-every-user) and [turn off users' own hooks](#turn-off-user-hooks).

## Run a hook for every user

Deliver the hook in Claude Code managed settings or in a plugin. Either way, it runs in tasks, chats, and local Code sessions. Use managed settings for a hook that users must not be able to turn off or change.

> [tab] Claude Code managed settings
>
> 1. Write the hooks under the [`hooks`](https://code.claude.com/docs/en/settings-reference#hooks) key of the Claude Code [managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings).
> 2. Put the hooks' scripts on the device, where users can't change them.
> 3. Follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md) to deploy the hooks to each device, because new managed settings can replace Claude Desktop's policy, including the sandbox.
> 4. If Code sessions get server-managed settings or a Claude apps gateway's `code` settings, add the hooks to those settings too, because the sessions follow those settings by default.
>
> A user's `disableAllHooks` setting doesn't stop these hooks.

> [tab] Plugin
>
> 1. Put the hook in a plugin's `hooks/` folder or manifest.
> 2. Add the plugin's marketplace to [`allowedPluginMarketplaces`](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces#configure-the-marketplace) with `installationPreference` set to [`"required"`](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces#marketplace-installation-preferences).
>
> Once Claude Desktop has fetched the marketplace, the hooks run in each session, from its first message at the latest. In a local Code session, a user can turn them off with [`disableAllHooks`](https://code.claude.com/docs/en/settings-reference#disableallhooks) in their own or a project's Claude Code settings.

Check your hook against these cases:

* **Shell commands in the Claude tab**: a hook whose `if` names a shell command, such as `Bash(git push *)`, doesn't run. Leave out `if`, keep `Bash` as the matcher, and have the hook's script check `tool_input.command`. The script sees the tool name `mcp__workspace__bash`.
* **Hooks that ask the user**: in Claude Desktop 20.10192.0 or later, when a `PreToolUse` hook returns `ask` for one of Claude's file tools in the Claude tab, the user gets an approval prompt with the hook's reason. Earlier versions refuse the step without asking the user. Claude Desktop still refuses the step when a scheduled task runs at its scheduled time.
* **SSH remote sessions**: Claude Code on the host doesn't read the device's managed settings. For a hook that has to run in every remote session, deploy Claude Code managed settings [on the host](https://code.claude.com/docs/en/managed-settings#where-each-mechanism-stores-the-policy) in the same way.
* **Blocked prompts**: a `UserPromptSubmit` hook that blocks a prompt stops that turn and shows the hook's reason to the user. A blocked first message still reaches your inference provider, because Claude Desktop sends each session's first message in a separate request to generate the session's title. That request has no tools and doesn't pass through hooks.
* **Early start**: a new session can start while the user types the first message. `SessionStart` hooks and MCP servers then run even if the user never sends the message, but Claude begins no turn before the user sends it. No configuration key turns the early start off.
  * Tasks can start early in Claude Desktop 19.56994.0 or later.
  * Code sessions can start early in Claude Desktop 19.28495.1 or later, in a folder on the device that the user already trusts. A Code session with the worktree option on, or through a [corporate launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md), still starts at the first message.
    * Code sessions over SSH and in WSL can also start early in Claude Desktop 20.3155.0 or later, in a folder that the user already trusts and, for SSH, on a host that Claude Desktop is connected to. The SSH host then gets your [inference credential](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host) even if the user never sends the message. In earlier versions, these sessions start at the first message.
* **Enterprise Admin Console**: in Claude Desktop 19.56994.0 or later, the console's Claude Code settings can [add hooks to local Code sessions, or turn off your plugins' hooks in them](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#add-claude-code-settings-as-json).

## Plugin hooks

A plugin's source decides where its hooks run:

| Plugin source | Tasks and chats | Code sessions |
| - | - | - |
| Your [marketplaces](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md) | Yes | Yes |
| The [`org-plugins/` directory](https://claude.com/docs/third-party/claude-desktop/organization-plugins) | Yes | No |
| Uploaded by the user | Yes | Yes |
| Installed by the user from another marketplace | If installed outside **Code** | If installed for Claude Code. In local Code sessions in Claude Desktop 20.12914.0 or later, also [most plugins installed outside **Code**](https://claude.com/docs/third-party/claude-desktop/extensions.md#user-extensions) |

Hooks in chats require Claude Desktop 1.52386.0 or later, and marketplace hooks in Code sessions require 1.32352.0 or later. In an SSH session, plugin hooks [run on the remote host, within limits](https://claude.com/docs/third-party/claude-desktop/ssh-plugins.md#plugin-hooks-on-the-remote-host).

Setting `disableAllHooks` in a device's Claude Code managed settings turns off plugin hooks and your managed hooks. To keep your own hooks, [turn off user hooks](#turn-off-user-hooks) instead.

> [!NOTE]
>
> For what a plugin's [mod](https://code.claude.com/docs/en/plugins/mods/overview) can do without the user's approval, and how to stop users' own mods from loading, see [Claude Code mods](https://claude.com/docs/third-party/claude-desktop/code-mods.md).

## Turn off user hooks

To stop users' own hooks, set [`allowManagedHooksOnly`](https://code.claude.com/docs/en/settings-reference#what-runs-under-allowmanagedhooksonly) to `true` in the Claude Code [managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) on each device. For SSH sessions, also deploy this section's example file on the host.

The setting also stops the hooks of the plugins that Claude Desktop delivers, including plugins from a `"required"` marketplace. Hooks under the managed settings' own `hooks` key keep running, and so do the hooks of a plugin that the same managed settings install and turn on.

**1. Write the managed settings**

This example turns off users' hooks and keeps one plugin's hooks:

```json managed-settings.json theme={null}
{
  "parentSettingsBehavior": "merge",
  "allowManagedHooksOnly": true,
  "extraKnownMarketplaces": {
    "acme-internal": {
      "source": { "source": "git", "url": "https://git.acme.example.com/claude-plugins.git" }
    }
  },
  "enabledPlugins": {
    "prompt-guard@acme-internal": true
  },
  "env": {
    "CLAUDE_CODE_SYNC_PLUGIN_INSTALL": "1"
  }
}
```

Replace `acme-internal` with the `name` in your marketplace's `marketplace.json`, and `prompt-guard` with the plugin's name in that file. Keep the plugin's files in the marketplace repository, under a [relative `source` path](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces#create-the-marketplace-repository). For other marketplace source types, and for the git credentials that a private repository needs, see [Require a marketplace and its plugins](https://code.claude.com/docs/en/plugins/org#require-a-marketplace-and-its-plugins).

* **Keep `parentSettingsBehavior` if these are the device's first Claude Code managed settings.** Without it, the settings can replace Claude Desktop's policy, including the sandbox.
* **Keep `extraKnownMarketplaces` even if the marketplace is already in `allowedPluginMarketplaces`.** Claude Code [ignores the copy that Claude Desktop delivers](https://code.claude.com/docs/en/plugins/loading#name-conflicts) of a plugin named in `enabledPlugins`, so without the entry the plugin doesn't load. Claude Code's own clone follows a branch or tag, not the commit that you pinned for Claude Desktop.
* **Keep `CLAUDE_CODE_SYNC_PLUGIN_INSTALL`.** Without it, a session can start without the plugin's hooks. With it, each new task and Chat conversation clones the marketplace before its first reply, so keep the repository small.
* **If [`userPluginMarketplacesEnabled`](https://claude.com/docs/third-party/claude-desktop/extensions#controlling-user-extensions) is `false`**, or the managed settings already have a `strictKnownMarketplaces` list, also add the same `source` object to [`strictKnownMarketplaces`](https://code.claude.com/docs/en/settings-reference#strictknownmarketplaces) in this file, or Claude Code refuses the marketplace. That list [replaces the one that Claude Desktop supplies](https://code.claude.com/docs/en/managed-settings#let-an-embedding-host-add-policy).

**2. Deploy the settings**

Follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md) on each device or host.

If Code sessions get server-managed settings or a Claude apps gateway's `code` settings, add the keys to those settings too, and leave their `parentSettingsBehavior` as it is. By default, those sessions ignore the device's file, so the file doesn't stop users' hooks in them. Those settings also apply to Claude Code outside Claude Desktop, such as in the terminal.

**3. Confirm that your hook runs**

Sign in to a device as a user who has never loaded the plugin. Send a first message in a new task and in a new Code session, and check that your hook ran each time.

> [!WARNING]
>
> If Claude Code can't clone the marketplace, the session continues without the plugin and its hooks, and nothing in the conversation says so. A git server that never answers delays the first message by about two minutes, or less if you set [`CLAUDE_CODE_SYNC_PLUGIN_INSTALL_TIMEOUT_MS`](https://code.claude.com/docs/en/env-vars). Put a hook that has to run even when the clone fails, or that users must not be able to change, under the managed settings' `hooks` key.

## Hooks on Windows devices without Git for Windows

Without Git for Windows, Claude Code runs a hook in PowerShell when the hook sets neither `shell` nor `args`. Hooks in tasks run the same way, on the device itself and not in the virtual machine.

A `PreToolUse` or `PermissionRequest` hook written for Bash can then block every tool call that it matches, with an error such as `blocking because Git Bash wasn't found`. Adding only `"shell": "powershell"` or `"onFailure": "continue"` to the hook doesn't fix it: the tool calls can stay blocked, or they go ahead without the hook's check.

If your Windows devices have hooks, in a plugin or in Claude Code [managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings), make one of these changes:

> [tab] Keep a Bash hook
>
> 1. Install Git for Windows in its default location (`C:\Program Files\Git`) on each device.
> 2. Remove `"shell": "powershell"` from the hook if it's set.
> 3. Quit and reopen Claude Desktop.
>
> A hook that fails or times out lets the tool call go ahead. To stop the tool call instead, add [`"onFailure": "block"`](https://code.claude.com/docs/en/hooks#block-the-action-when-a-hook-fails) to the hook.

> [tab] Run without a shell
>
> Write the hook in [exec form](https://code.claude.com/docs/en/hooks#exec-form-and-shell-form):
>
> 1. Set `command` to an executable's path with no extra quotes, as in `"command": "C:\\Program Files\\Guard\\guard.exe"`. A `.cmd`, `.bat`, or Bash script can't run this way.
> 2. Put the arguments in `args`, or set `"args": []` if there are none. Write the project folder as `${CLAUDE_PROJECT_DIR}`, braces included.
>
> A hook that fails or times out lets the tool call go ahead. To stop the tool call instead, add [`"onFailure": "block"`](https://code.claude.com/docs/en/hooks#block-the-action-when-a-hook-fails) to the hook.

> [tab] Keep a PowerShell hook
>
> 1. Set `"shell": "powershell"` and `"onFailure": "block"` on the hook.
>
> 2. Start the program with the call operator, as in `"command": "& \"C:\\path\\guard.exe\""`. Make the program the last thing that the command runs, and don't redirect its stderr.
>
> 3. In a `PreToolUse` hook, have the program exit with 0 to let the tool call go on and with 2 to block it. A `.ps1` script does so through its own `exit 0` or `exit 2`.
>
> > [!WARNING]
> >
> > A script whose last line runs a program ends with 0 even when that program exits with 2, so start the program from the command and not from inside a script. Don't end the command with `exit $LASTEXITCODE`. If the program can't start, `exit $LASTEXITCODE` exits with 0 and the tool call goes ahead, even with `"onFailure": "block"`.
