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

# How configuration keys apply in Code sessions

> Look up what each Claude Desktop on 3P configuration key does in Code sessions, and whether Claude Code managed settings can replace it

Claude Desktop passes its configuration keys to each [Code](https://claude.com/docs/third-party/claude-desktop/code.md) session either directly, as [always applied](#always-applied) keys, or as [managed policy](#applied-as-managed-policy). For each key's values and defaults, see the [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md).

## Always applied

These keys are passed directly to the Claude Code process as environment variables or launch options. They take effect on every Code session and, except where a row below says otherwise, cannot be overridden by user-level Claude Code settings or by a separately deployed `managed-settings.json`.

| Claude Desktop on 3P key | Effect in Code sessions |
| - | - |
| `inferenceProvider` and all provider credential keys (`inferenceGateway*`, `inferenceAnthropicApiKey`, `inferenceAnthropicAws*`, `inferenceAnthropicGoogleCloud*`, `inferenceVertex*`, `inferenceBedrock*`, `inferenceFoundry*`, `inferenceCredentialHelper*`) | Selects the inference backend and supplies credentials. Code sessions use the same provider and endpoint as tasks, and the same credentials unless [your organization's launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) starts them or an SSH session uses [an AWS or Google sign-in on the host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#sign-in-on-the-host-with-aws-or-google). |
| `inferenceModels` | Populates the model picker. The first entry is the default for new Code sessions. |
| `autoModeEnabled` | Controls **Auto mode**. A separately deployed Claude Code managed-settings file can also turn the mode off. See [Turn Auto mode on or off](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#turn-auto-mode-on-or-off). |
| `autoModeClassifierModel` | Sets the model for Claude Code's built-in safety check in **Auto mode**, until that check ends. Claude Code managed settings that set `CLAUDE_CODE_AUTO_MODE_MODEL` can take priority. See [Choose the Auto mode classifier model](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#choose-the-auto-mode-classifier-model). |
| `scheduledTasksEnabled` | When `false`, no scheduled task starts in either tab, and Code hides its list of scheduled tasks, except that tasks saved on the device stay listed until the user deletes them. Code sessions start without Claude Code's in-session scheduling tools, so the `/loop` command cannot schedule recurring work. |
| `disabledBuiltinTools` | Removes the listed tools from Code sessions, except a web tool that you [remove only outside Code](https://claude.com/docs/third-party/claude-desktop/web-tools.md#disabling-web-tools). A `Read(…)` rule applies to Claude's file tools, and [only in part to shell commands](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#file-path-rules-and-shell-commands). Tools your provider doesn't support, such as WebSearch on Amazon Bedrock, are removed automatically in addition to your list. To stop nested sessions, see [Nested sessions](https://claude.com/docs/third-party/claude-desktop/code.md#nested-sessions). |
| `builtinToolPolicy` | Tools set to `"ask"` require approval on each call in Code sessions. Argument-scoped rules such as `Bash(curl *)` are [applied as managed policy](#applied-as-managed-policy) instead. |
| [`disableBypassPermissionsMode`](https://claude.com/docs/third-party/claude-desktop/configuration#disablebypasspermissionsmode) | Removes bypass permissions mode. The app stops offering the mode and starts a session that requests it in a stricter permission mode instead, independent of Claude Code managed-settings precedence. The key requires Claude Desktop 1.46388.1 or later. A separately deployed Claude Code managed-settings file that sets `permissions.disableBypassPermissionsMode` to `"disable"` removes the mode as well. |
| `skipWebFetchPreflight` | Turns off Claude Code's Web Fetch [domain check](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch) against `api.anthropic.com`. A separately deployed Claude Code managed-settings file that sets `skipWebFetchPreflight` takes precedence. |
| `managedMcpServers` | Makes the same managed MCP servers available in Code sessions. The app handles the connection and authentication; the Code session sees only the resulting tool list. |
| `mcpToolTimeoutSec` | Applies your per-call MCP tool timeout to Code sessions as well, taking precedence over a user-set `MCP_TOOL_TIMEOUT`. |
| `organizationInstructions` | Appended to the Code session's system prompt after Claude Code's own. `CLAUDE.md` instructions still apply. |
| `otlpEndpoint`, `otlpProtocol`, `otlpHeaders`, `otlpResourceAttributes` | Routes Claude Code's OpenTelemetry metrics and logs to your collector. See [Export telemetry to your collector](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md). |
| `disableEssentialTelemetry`, `disableNonessentialTelemetry` | Disables Claude Code's crash reporting and usage telemetry to Anthropic, as in the Claude tab. `disableNonessentialTelemetry` also stops [automatic plugin updates](https://claude.com/docs/third-party/claude-desktop/extensions.md#automatic-plugin-updates-in-local-code-sessions) in local Code sessions, unless a user sets Claude Code's `FORCE_AUTOUPDATE_PLUGINS` variable. |
| `disableAutoUpdates` | Stops [automatic plugin updates](https://claude.com/docs/third-party/claude-desktop/extensions.md#automatic-plugin-updates-in-local-code-sessions) in local Code sessions, unless a user sets Claude Code's `FORCE_AUTOUPDATE_PLUGINS` variable. The embedded Claude Code engine never self-updates regardless of this key; its version is managed by the app's own updater. |
| `inferenceMaxTokensPerWindow`, `inferenceTokenWindowHours` | The token budget is shared across chats, tasks, and Code sessions, and enforced before each turn and while a turn runs. See [Token budget in Code sessions](#token-budget-in-code-sessions). |

### Saved approvals for MCP tools

[`mcpPersistentAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcppersistentalwaysallowenabled) also applies to Code sessions. When it's `false`, the approval prompt for an MCP tool offers **Allow for this session** in place of **Always allow**, and the approval isn't saved to Claude Code's settings files. Allow rules already in those files, and hooks, keep allowing the tool until someone removes them. Only for the [built-in Microsoft 365 connector's write tools](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#approvals-that-last-for-write-tools) does Claude Desktop then ignore the allow rules that users saved. A hook can still allow them.

[`mcpWriteToolsAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpwritetoolsalwaysallowenabled) doesn't apply to most tools in local Code sessions. In Claude Desktop 20.12914.0 or later, it applies there to the [built-in Microsoft 365 connector's write tools](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#approvals-that-last-for-write-tools). For scheduled tasks, see [Tool approvals on scheduled tasks](https://claude.com/docs/third-party/claude-desktop/configuration.md#tool-approvals-on-scheduled-tasks).

In Claude Desktop 20.10192.0 or later, when a user chooses **Always allow** in a Code session on an SSH host for a tool of one of your `managedMcpServers`, other than a built-in connector's write tool, Claude Desktop keeps the approval for later sessions on that host if the connection uses the device's OpenSSH client. Over the app's [built-in SSH client](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#choose-the-ssh-client), the approval lasts only for the session. Claude asks again if you change how the server's entry connects, such as its address. Users can remove these approvals in **Settings > Code**, under **Allowed connector tools for SSH**. If you set `mcpPersistentAlwaysAllowEnabled` or `mcpWriteToolsAlwaysAllowEnabled` to `false`, Claude Desktop neither keeps nor uses these approvals. In Claude Desktop 20.12914.0 or later, `mcpWriteToolsAlwaysAllowEnabled` no longer affects tools that the server marks as read-only. Setting `mcpPersistentAlwaysAllowEnabled` to `false` still ends the approvals for all tools.

### Token budget in Code sessions

These tokens also count toward the budget from [`inferenceMaxTokensPerWindow`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencemaxtokensperwindow):

* **Claude Desktop 5.1231.0 or later**: tokens from [subagents](https://code.claude.com/docs/en/sub-agents) and [conversation compaction](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md)
* **Claude Desktop 6.6395.0 or later**: tokens from Claude Code's [built-in safety check](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#choose-the-auto-mode-classifier-model) in **Auto mode**, and from responses that users stop partway

In Claude Desktop 20.12914.0 or later, when a user reaches the budget, Claude finishes its current answer and the steps in it, and stops before its next request to the model. Usage can therefore go over the budget. Claude stops at once in the user's other chats and sessions, in sessions over SSH or in WSL, while another message of the user's waits, and while Claude has work running in the background.

In Claude Desktop 20.10192.0 or later, a local Code session, or one on an SSH host, that the budget stopped can continue by itself when the next window starts. Claude Desktop sends the session a message that asks Claude to continue, even while nobody is at the device, and the session keeps its permission mode. The new tokens count toward the new window. Claude Desktop doesn't continue the session if the next window starts more than 24 hours later.

A user can prevent this by clearing **Auto-continue when limits reset** on the card that reports the limit. The choice applies to all of the user's Code sessions on the device, until the user selects the checkbox again. To have the checkbox start out cleared for everyone, set `autoContinueAtUsageLimit` to `false` in Claude Code managed settings on users' devices, as described in [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md).

## Applied as managed policy

These keys are translated into Claude Code [managed settings](https://code.claude.com/docs/en/settings#settings-files) and supplied to the session as policy. They take precedence over user and project settings, but a [separate Claude Code policy](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings), if you have deployed one, can replace them. For the MCP keys, also see [MCP servers that load in Code sessions](#mcp-servers-that-load-in-code-sessions).

| Claude Desktop on 3P key | Claude Code policy it produces |
| - | - |
| `allowedEgressHosts` | A network sandbox restricted to your hosts, `allowManagedDomainsOnly`, and `WebFetch` allow rules for the same hosts, which [don't block other hosts](https://claude.com/docs/third-party/claude-desktop/web-tools.md#how-the-egress-allowlist-applies-in-code-sessions). Entries that are [objects](https://claude.com/docs/third-party/claude-desktop/web-tools.md#open-public-pages-or-package-sites) can apply differently. See [Allowed network hosts](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#allowed-network-hosts). |
| `allowedWorkspaceFolders` | A filesystem sandbox for shell commands. The roots are also passed as `additionalDirectories` at launch, which is always applied independent of managed-settings precedence. See [Allowed workspace folders](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#allowed-workspace-folders). |
| `blockReadsOutsideWorkingDirectories` | Claude Code's `permissions.blockReadsOutsideWorkingDirectories` for Code sessions. See [Reads outside the working directories](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#reads-outside-the-working-directories). |
| `managedMcpServers` | `strictPluginOnlyCustomization` set to `["mcp"]`. Per-tool [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#tool-permissions-for-managed-mcp-servers) values on each server become `permissions.deny` (for `blocked`) or `permissions.ask` (for `ask`) rules against the corresponding `mcp__<server>__<tool>` names. In local Code sessions and Code sessions on an SSH host, `allow` doesn't pre-approve the tool. |
| [`strictPluginOnlyCustomization`](https://claude.com/docs/third-party/claude-desktop/configuration#strictpluginonlycustomization) | When the list holds `"mcp"`, `strictPluginOnlyCustomization` set to `["mcp"]`. Requires Claude Desktop 19.56994.0 or later. |
| `isLocalDevMcpEnabled` | When `false` and `allowedPluginMcpServers` is unset, an `allowedMcpServers` list that admits only remote servers, with `allowManagedMcpServersOnly`, whether or not `managedMcpServers` is set. |
| `allowedPluginMcpServers` | `strictPluginOnlyCustomization` set to `["mcp"]` together with an `allowedMcpServers` list holding your entries and `allowManagedMcpServersOnly`, whether or not `managedMcpServers` is set. |
| `deniedPluginMcpServers` | The app sets a `deniedMcpServers` list holding your entries, whether or not `allowedPluginMcpServers` is set. |
| `userPluginMarketplacesEnabled` | When `false`, a `strictKnownMarketplaces` allowlist. See [Controlling user extensions](https://claude.com/docs/third-party/claude-desktop/extensions.md#controlling-user-extensions) for what the key does. |
| `builtinToolPolicy`, argument-scoped rules such as `Bash(curl *)` | A `permissions.ask` rule for each rule set to `"ask"`. |

If you use the Enterprise Admin Console, also see [which of its Claude Code settings apply in Code sessions](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#add-claude-code-settings-as-json).

> [!WARNING]
>
> The network and filesystem sandboxes [don't run on every device](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#where-the-sandbox-runs). Even where they run, [hooks, local MCP servers, mods, and other processes run outside them](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#what-runs-outside-the-sandbox).

### MCP servers that load in Code sessions

A user can define MCP servers on Claude Code's side, in `~/.claude.json`, in a project's `.mcp.json`, or with `claude mcp add`. The policy from each key decides which servers load:

* **`managedMcpServers`**: the Code session doesn't load MCP servers that users define on Claude Code's side. Your managed servers, which the app connects and supplies to the session itself, and MCP servers bundled in plugins still load.
* **`isLocalDevMcpEnabled` set to `false`, with `allowedPluginMcpServers` unset**: the Code session refuses local (stdio) servers bundled in plugins from marketplaces, or in plugins users install themselves, and local servers that users define on Claude Code's side. Those plugins' remote servers still connect. Your managed servers and the servers from the organization plugins directory aren't subject to this limit, except that directory's `.mcpb` and `.dxt` files.
* **`isDesktopExtensionEnabled` set to `false`, or `isDesktopExtensionSignatureRequired` set to `true`**: in Claude Desktop 20.10192.0 or later, the Code session doesn't start the servers that plugins bundle as `.mcpb` or `.dxt` files. See [Restrict MCP servers](https://claude.com/docs/third-party/claude-desktop/extensions.md#restrict-mcp-servers).
* **`allowedPluginMcpServers`**: the Code session doesn't load MCP servers that users define on Claude Code's side. MCP servers bundled in plugins from marketplaces, or in plugins users install themselves, connect only when their URL matches an entry. No such plugin's local (stdio) server is admitted, and an empty list admits none. Your managed servers and the servers from the organization plugins directory still load. If `isLocalDevMcpEnabled` is also `false`, that directory's `.mcpb` and `.dxt` files don't start.
* **`deniedPluginMcpServers`**: when the key is unset or its list is empty, the app sets no `deniedMcpServers` list. When the value is not a list, or holds an entry that the app can't read, the app sets a list whose one entry is `*`, a pattern that matches every URL. See the [`deniedPluginMcpServers` reference](https://claude.com/docs/third-party/claude-desktop/configuration#deniedpluginmcpservers) for what the setting does and what an entry matches.

> [!NOTE]
>
> From January 6, 2027, at the earliest, Code sessions in a new version of Claude Desktop also load the MCP servers that users define on Claude Code's side, even when `managedMcpServers` lists a server. The servers that users define include local programs that a project's `.mcp.json` starts.
>
> To keep the servers that users define on Claude Code's side out of Code sessions, set [`strictPluginOnlyCustomization`](https://claude.com/docs/third-party/claude-desktop/configuration#strictpluginonlycustomization) to `["mcp"]` in your [managed configuration](https://claude.com/docs/third-party/claude-desktop/configuration-format.md). Your managed servers, MCP servers bundled in plugins, and servers that users add in the app still load.
>
> Add the key in this order:
>
> 1. Update all your devices to Claude Desktop 19.56994.0 or later, which reads the key.
> 2. Add the key before the version that loads the users' servers reaches your devices.
>
> On a device whose version doesn't read the key, the key [can turn off other settings](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize).
