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

# Claude Code mods

> Stop user-installed Claude Code mods from loading in Claude Desktop on 3P, and see what a mod can do without a user's approval

[Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions support Claude Code [mods](https://code.claude.com/docs/en/plugins/mods/overview), code that a plugin runs inside Claude Code, and users can load their own. A mod runs as the user, outside the sandbox, and [can act without approval](#what-a-mod-can-do-without-approval). Mods load in both tabs:

* **Code sessions**: in **Auto mode** and bypass permissions mode, Claude Code [can load a mod that Claude writes during a Code session without asking the user](https://code.claude.com/docs/en/plugins/mods/create#sessions-that-skip-the-approval)
* **Tasks and [Chat](https://claude.com/docs/third-party/claude-desktop/chat.md) conversations**: they load mods from plugins users add themselves and [plugins from your marketplaces](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md)

## Stop user-installed mods from loading

To stop users' own mods from loading in local Code sessions, tasks, and Chat conversations, deploy this Claude Code managed-settings file on each device. This file also stops mods in plugins from your marketplaces.

```json managed-settings.json theme={null}
{
  "parentSettingsBehavior": "merge",
  "pluginConfigs": {
    "cc-plugin-sec-default@builtin": {
      "options": {
        "allowManagedModsOnly": true
      }
    }
  }
}
```

Check these points as you deploy the file:

* **Deploy it to [Claude Code's policy locations](https://code.claude.com/docs/en/managed-settings#where-each-mechanism-stores-the-policy)**, not to [Claude Desktop's configuration locations](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#where-claude-desktop-reads-configuration-on-a-device). If you set these keys in [server-managed settings](https://code.claude.com/docs/en/server-managed-settings) or in a Claude apps gateway's [`code` settings](https://code.claude.com/docs/en/claude-apps-gateway-config#apply-code-settings-in-the-code-tab) instead, they don't reach tasks or Chat conversations, and users' mods still load there.
* **If the device already has Claude Code managed settings**, such as an [`autoMode` block](https://claude.com/docs/third-party/claude-desktop/auto-mode#set-auto-mode-rules-in-claude-code-managed-settings), add the `pluginConfigs` key to them and leave their `parentSettingsBehavior` as it is
* **In new settings, keep `parentSettingsBehavior`.** Without it, Claude Code ignores the sandbox and the other [managed policy](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy) values that Claude Desktop supplies, except [in a Code session that gets `code` settings from a Claude apps gateway](https://claude.com/docs/third-party/claude-desktop/code#interaction-with-claude-code%E2%80%99s-own-managed-settings). In tasks, without it, Claude doesn't ask for approval before a tool call that matches an argument-scoped [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy) rule such as `Read(//**/.env)` set to `"ask"`.
* **Leave out `disableSideloadFlags`**, which a longer sample in the Claude Code docs includes. With it, Code sessions start without the skills, organization plugins, and uploaded plugins that Claude Desktop delivers.
* **Optionally, remove the `/plugin-authoring` command**, which has Claude write a mod. Add `"enabledPlugins": { "cc-plugin-plugin-authoring@builtin": false }` to the file.

[Manage mods for your organization](https://code.claude.com/docs/en/plugins/mods/admin) covers the other controls.

A mod in a plugin that Claude Desktop copies to an SSH host doesn't load there (see [Plugin hooks on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-plugins.md#plugin-hooks-on-the-remote-host)). Mods in plugins that a user installs on the host itself are governed by the host's managed settings.

## What a mod can do without approval

A mod's code runs as the user, [outside the sandbox](https://code.claude.com/docs/en/sandbox-reference#what-runs-outside-the-sandbox). It can read and write files, run programs, and make network requests itself, and your tool policies don't apply to those actions. For example, in a Code session it can reach hosts that aren't in [`coworkEgressAllowedHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#coworkegressallowedhosts).

### Tool calls that a mod makes

A mod can also call the session's tools, such as the shell tool (`Bash`) or a connector tool. Claude Code doesn't ask the user to approve a call that a mod makes itself. In local Code sessions, tasks, and Chat conversations, your policy for the tool decides whether that call runs:

* **No policy**: the mod's call can run with no prompt. The write tools of [built-in connectors](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md#approvals-for-built-in-tools) need approval by default, so Claude Desktop refuses a mod's own calls to them in every permission mode, Auto mode included.
* **`"allow"`** in [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#tool-permissions-for-managed-mcp-servers): the mod's call can run with no prompt, even in Code sessions, where `"allow"` doesn't pre-approve Claude's own calls
* **`"ask"`** in `toolPolicy` or [`orgPluginSettings`](https://claude.com/docs/third-party/claude-desktop/configuration#orgpluginsettings), or for a tool name, such as `Bash`, in [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy): Claude Desktop refuses the mod's call, and the user sees no prompt. To check for a refusal, search `main.log` in the [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) for `refused a plugin's own call`. Claude's own calls to the tool still prompt the user each time.
* **Blocked**, by `"blocked"` in `toolPolicy` or `orgPluginSettings`, or by the tool's name in [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools): a mod can't call the tool

Your policy also applies to mods in [plugins from your marketplaces](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md). For a tool that a mod must never call, even with the user's approval, block the tool.

In **Auto mode**, in both tabs, the safety classifier doesn't review a mod's calls, so your [Auto mode rules](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#tune-the-auto-mode-classifier) don't apply to them.

### Actions without a tool call

Your tool policies don't cover what a mod or a hook does without calling a tool. To control that, limit which mods and hooks run: see [Stop user-installed mods from loading](#stop-user-installed-mods-from-loading) and [Turn off user hooks](https://claude.com/docs/third-party/claude-desktop/hooks.md#turn-off-user-hooks). To limit which plugins users can add, see [Controlling user extensions](https://claude.com/docs/third-party/claude-desktop/extensions.md#controlling-user-extensions).
