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

# Deploy plugins from a directory

> Distribute organization plugins to Claude Desktop on 3P by copying them to the system-wide org-plugins directory on each device.

The organization plugins directory (`org-plugins/`) is a system-wide folder that Claude Desktop loads [plugins](https://claude.com/docs/plugins/overview.md) from. Use it when devices can't reach a git server or an HTTPS file host.

Plugins in this directory are available in the Claude tab. Code sessions don't load their skills, commands, sub-agents, or hooks, so use a marketplace for a plugin that must reach Code sessions.

> [!NOTE]
>
> For most deployments, use a [plugin marketplace](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md) instead.

## Deploy a plugin

1. Create the [directory](#plugin-directory-location) on each device, and let only administrators change it.
2. Copy each [plugin's folder](#plugin-structure) into the directory with your MDM or software-distribution tool.
3. Relaunch Claude Desktop. The plugin appears on the **Plugins** page for users to install, unless you [install it automatically](#install-a-plugin-automatically).

If a plugin or a server in its `.mcp.json` is missing, the **MCP servers** section of the [diagnostic report](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#generate-a-diagnostic-report) says why.

## Plugin directory location

Use the path for each device's platform:

| Platform | Path |
| - | - |
| macOS | `/Library/Application Support/Claude/org-plugins/` |
| Windows | `C:\Program Files\Claude\org-plugins\` |
| Linux (Claude Desktop 18.35363.0 or later) | `/etc/claude-desktop/org-plugins/` |

Claude Desktop treats this directory, when it exists, as a source that an admin provisioned, so only administrators should be able to create or modify it:

* **macOS**: make `root` the owner of the directory, everything in it, and the `Claude` folder above it. Give group and others no write access to any of them.
* **Windows**: Claude Desktop reads the directory from `Program Files` (not `ProgramData`) so that only administrators can create or modify it
* **Linux**: make `root` the owner of the directory, everything in it, and the `/etc/claude-desktop` folder above it. Give group and others read access but no write access: mode `755` for folders and for the programs and scripts that a plugin runs, and `644` for other files. To create the folders, run `sudo install -d -m 755 /etc/claude-desktop /etc/claude-desktop/org-plugins` in a terminal.

If a plugin's folder is a symlink, Claude Desktop follows it, so protect the link's target, its contents, and the folders that hold it in the same way. Inside a plugin, Claude Desktop skips symlinks that point outside the plugin.

## Plugin structure

Each subdirectory of `org-plugins/` is one plugin. The directory name is the plugin's canonical name.

```text theme={null}
org-plugins/
└── code-reviewer/
    ├── .claude-plugin/
    │   └── plugin.json
    ├── version.json
    ├── .mcp.json
    ├── agents/
    │   └── code-reviewer.md
    ├── commands/
    │   └── find-all-bugs.md
    └── skills/
        └── security-review/
            └── SKILL.md
```

* **`.claude-plugin/plugin.json`**: the manifest. Claude Desktop ignores a folder without one, unless a top-level `SKILL.md` declares `agents` or `mcpServers` in its frontmatter.
* **`version.json`**: the version that [triggers updates](#update-or-withdraw-a-plugin), such as `{"version": "1.2.3"}`
* **`.mcp.json`**: the plugin's [MCP servers](#mcp-servers-in-a-directory-plugin)
* **`agents/`, `commands/`, `skills/`, and `hooks/`**: sub-agents, slash commands, skills, and [hooks](https://claude.com/docs/third-party/claude-desktop/hooks.md), in the [Claude Code plugin format](https://code.claude.com/docs/en/plugins)

To distribute a single skill, place it under `skills/<name>/SKILL.md` in a plugin that has a `plugin.json`.

### MCP servers in a directory plugin

List the plugin's servers by name in `.mcp.json`:

```json .mcp.json theme={null}
{
  "mcpServers": {
    "internal-search": { "type": "http", "url": "https://mcp.example.corp", "oauth": true }
  }
}
```

* **Remote servers**: set `type`, not `transport`, to `http` or `sse`. An entry supports only `url`, `headers`, and `oauth`. Give the final address in `url`, because Claude Desktop [doesn't follow redirects to another address](https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers.md#troubleshoot-a-managed-server).
* **Local servers**: set `command`, with optional `args` and `env`. Give `command` as a program name on `PATH` or an absolute path, using `${CLAUDE_PLUGIN_ROOT}` for the plugin's directory under `org-plugins/`. A local entry that references `${user_config.<key>}` is skipped.
* **Tool permissions**: [set them in your managed configuration](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md#set-tool-permissions-for-a-plugin-server), because `.mcp.json` can't set a `toolPolicy`
* **Desktop extensions**: in Claude Desktop 20.10192.0 or later, a plugin can bundle a local server as a `.mcpb` or `.dxt` file. Put the file in the plugin's folder, and give its path from that folder in `plugin.json`, such as `"mcpServers": "./internal-search.mcpb"`. Claude Desktop doesn't start a file that requires a setting from the user, such as an API key, or a file that `plugin.json` names by its web address. Earlier versions don't start any such file from this directory.

Claude Desktop starts the plugin's local servers even when [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) is `false`, except the servers in `.mcpb` and `.dxt` files. To keep those files from starting, see [Restrict MCP servers](https://claude.com/docs/third-party/claude-desktop/extensions.md#restrict-mcp-servers).

A plugin's local MCP server runs as the user, so have the server keep its caches and logs outside this directory, such as in the user's home folder. A server in a `.mcpb` or `.dxt` file also loses what it saves in its own folder, because Claude Desktop unpacks the file again after each launch.

## Install a plugin automatically

To install a plugin automatically for every user, set `installationPreference` in the plugin's `.claude-plugin/plugin.json`:

```json theme={null}
{
  "name": "code-reviewer",
  "version": "1.0.0",
  "description": "Internal code review assistant",
  "installationPreference": "required"
}
```

* **`"available"` (default)**: users install the plugin themselves
* **`"auto_install"`**: the plugin installs automatically. If a user uninstalls it, it stays uninstalled.
* **`"required"`**: the plugin installs automatically, and **Uninstall** is hidden. If a user's copy is removed, it reinstalls at the next sync.

A change takes effect at the next sync, which happens at launch or when a session starts.

## Update or withdraw a plugin

To roll out a new version, update the plugin's files and change the `version` string in `version.json`. Users get the change at their next launch, even if the version is lower. Without `version.json`, Claude Desktop uses the folder's modification time.

To withdraw a plugin, remove its folder from `org-plugins/`. Claude Desktop 1.46388.1 or later unregisters each user's copy at the next sync. Earlier versions leave the copy installed.
