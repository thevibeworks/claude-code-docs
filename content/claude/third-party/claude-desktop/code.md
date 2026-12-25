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

# Code in Claude Desktop on 3P

> Set up Code in Claude Desktop on 3P, keep your policy in effect beside Claude Code managed settings, and look up how each key applies

Code in Claude Desktop on third-party (3P) is the embedded [Claude Code](https://code.claude.com/docs/en/overview) interface. It runs the same Claude Code engine as the standalone CLI, with a graphical session manager, and it inherits your Claude Desktop on 3P configuration automatically.

## Set up Code

Set each key where your devices [get their configuration](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device).

**1. Choose who gets Code**

Code is on by default. To keep it off some devices, [turn off Code](#turn-off-code) in the configuration that you deploy to them.

**2. Set the limits for sessions**

Choose the limits that you need:

* **Folders**: list the folders that Claude works in with [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/code-sandbox#allowed-workspace-folders), and limit reads with [`blockReadsOutsideWorkingDirectories`](https://claude.com/docs/third-party/claude-desktop/code-sandbox#reads-outside-the-working-directories)
* **Network**: list the hosts that shell commands can reach with [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/code-sandbox#allowed-network-hosts). On a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway), and before Claude Desktop 19.28495.0, use the key's [earlier name](https://claude.com/docs/third-party/claude-desktop/configuration.md#earlier-names-of-six-keys), `coworkEgressAllowedHosts`. The list doesn't block Web Fetch to other hosts. Before you skip the key, see [what an unset key does](https://claude.com/docs/third-party/claude-desktop/web-tools.md#unset-allowlist-in-code-sessions).
* **Tools**: remove tools with [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools), or require approval with [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy)
* **Hooks, local MCP servers, and mods**: these run outside the sandbox, so [limit which of them run](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#what-runs-outside-the-sandbox)
* **Permission modes**: [configure Auto mode](https://claude.com/docs/third-party/claude-desktop/auto-mode.md), and remove bypass permissions mode with [`disableBypassPermissionsMode`](https://claude.com/docs/third-party/claude-desktop/configuration#disablebypasspermissionsmode)

**3. Prepare devices for the sandbox**

The folder and network limits reach shell commands through a sandbox. Check [where the sandbox runs](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#where-the-sandbox-runs), because shell commands run unsandboxed on Windows devices, and on some other machines and configurations. On Linux devices and Linux SSH hosts, [check and install two packages](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#prepare-linux-devices-and-ssh-hosts).

**4. Keep your policy beside Claude Code managed settings**

If a session has [Claude Code's own managed settings](#interaction-with-claude-code%E2%80%99s-own-managed-settings), Claude Code by default ignores Claude Desktop's [managed policy](#how-configuration-reaches-a-code-session), such as the sandbox. To keep the policy, [merge the two policies](#merge-the-two-policies).

**5. Check that your policy applies**

Start a new Code session on a test device that runs Claude Desktop 5.1231.0 or later. If the session shows `Your organization's policy isn't fully applied on this computer`, follow [Policy status on the device](https://claude.com/docs/third-party/claude-desktop/code-policy-status.md). Even with no message, Claude Code can still leave out part of your policy.

## How configuration reaches a Code session

When the app starts a Code session, it translates your Claude Desktop on 3P [configuration keys](https://claude.com/docs/third-party/claude-desktop/configuration.md) into the equivalent Claude Code settings and passes them to the session. You configure one profile, and the Claude and Code tabs both honor it. Each key reaches Claude Code in one of these ways:

* **[Always applied](https://claude.com/docs/third-party/claude-desktop/code-keys.md#always-applied)**: Claude Desktop passes keys such as your inference provider and models directly to the Claude Code process
* **[Applied as managed policy](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy)**: Claude Desktop supplies keys such as the sandbox's folder and network limits as policy, which [Claude Code's own managed settings](#interaction-with-claude-code%E2%80%99s-own-managed-settings) can replace. The limits on shell commands also depend on [where the sandbox runs](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#where-the-sandbox-runs) and [what runs outside the sandbox](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#what-runs-outside-the-sandbox). The sandbox can hide [saved logins](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#saved-ssh-and-cloud-logins).

![Diagram of the common cases, on two paths, from your Claude Desktop configuration to a Code session. Always applied keys, such as the provider and models, go directly to the session. Managed policy keys, such as the sandbox limits, depend on Claude Code managed settings. With no such settings, the policy applies. With parentSettingsBehavior set to merge, the policy is layered under those settings. Otherwise, Claude Code ignores the policy by default.](https://mintcdn.com/claude-ai/a6BdppoXz6Wm4vdx/images/third-party/diagrams/code-configuration-paths.svg?fit=max\&auto=format\&n=a6BdppoXz6Wm4vdx\&q=85\&s=17d5840d4536142b60fbe0ad7de1a932)

Server-managed settings, a Claude apps gateway, and a `policyHelper` [work differently](#merge-the-two-policies) from these common cases, and [some always-applied keys](https://claude.com/docs/third-party/claude-desktop/code-keys.md#always-applied) have exceptions.

## Interaction with Claude Code's own managed settings

> [!NOTE]
>
> For `claudeCodeProcessWrapperEnabled`, see [Start Code sessions through a corporate launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md).

You can also configure Claude Code directly, in any of these ways:

* A [`managed-settings.json` file](https://code.claude.com/docs/en/settings#settings-files)
* An OS configuration profile for Claude Code
* A Windows registry policy under `HKLM\SOFTWARE\Policies\ClaudeCode`
* With the Claude API as the inference provider, [server-managed settings](https://code.claude.com/docs/en/server-managed-settings)

If a Code session has any of these, Claude Code treats it as the administrator policy. By default, Claude Code then ignores the [managed policy](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy) values that Claude Desktop supplies, except in a Code session that gets [`code` settings from a Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway-config#apply-code-settings-in-the-code-tab). The [Always applied](https://claude.com/docs/third-party/claude-desktop/code-keys.md#always-applied) keys are unaffected.

Without any of those four sources, Claude Desktop's policy applies automatically and you don't need to set `parentSettingsBehavior`. When a guide has you set a key in Claude Code managed settings, follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md).

### Merge the two policies

To have Claude Desktop's restrictions apply in addition to your Claude Code policy, set `parentSettingsBehavior` to `"merge"` in the Claude Code managed settings you deploy:

```json managed-settings.json theme={null}
{
  "parentSettingsBehavior": "merge"
}
```

With `"merge"`, Claude Desktop's policy values are layered under your Claude Code policy. For how Claude Code combines the two policies, see [Let an embedding host add policy](https://code.claude.com/docs/en/managed-settings#let-an-embedding-host-add-policy) in the Claude Code documentation. Requires Claude Code v2.1.133 or later, which Claude Desktop on 3P includes.

If `managedMcpServers` lists a server or `allowedPluginMcpServers` is set, `"merge"` also stops Code sessions from loading the MCP servers that users add to Claude Code. Before you deploy `"merge"`, check [which MCP servers load in Code sessions](https://claude.com/docs/third-party/claude-desktop/code-keys.md#mcp-servers-that-load-in-code-sessions).

Where you set `parentSettingsBehavior` differs for [server-managed settings](#server-managed-settings-with-the-claude-api) and for [a Claude apps gateway's `code` settings](#code-settings-from-a-claude-apps-gateway). For several sources on one device, or a `policyHelper`, whose output Claude Code never merges with Claude Desktop's values, see [Apply your policy on the device](https://claude.com/docs/third-party/claude-desktop/code-policy-status.md#apply-your-policy-on-the-device).

> [!WARNING]
>
> With `"merge"`, two Claude Code policy keys weaken [`blockReadsOutsideWorkingDirectories`](https://claude.com/docs/third-party/claude-desktop/code-sandbox#reads-outside-the-working-directories). Leave both out of your Claude Code policy if you rely on the block.
>
> * **`sandbox.filesystem.allowManagedReadPathsOnly`**: limits the block to Claude's file tools, so a shell command that Claude Code recognizes as reading outside the working directories [needs approval](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#reads-outside-the-working-directories) instead of failing
> * **`allowManagedPermissionRulesOnly`**: removes the session's read access to its plugin and attachment folders, so skills that read their own files stop working

To check the result, see [Policy status on the device](https://claude.com/docs/third-party/claude-desktop/code-policy-status.md).

### Server-managed settings with the Claude API

With the [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md) as the inference provider, Code sessions ask Anthropic for the server-managed settings of [the organization that owns the credential](https://code.claude.com/docs/en/server-managed-settings#platform-availability). This holds for an API key in your configuration, an API key from a credential helper, and **Sign in with Claude Console**.

If that organization has server-managed settings, set [`parentSettingsBehavior`](https://code.claude.com/docs/en/managed-settings#let-an-embedding-host-add-policy) to `"merge"` in them to keep Claude Desktop's [policy values](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy). While server-managed settings apply, Claude Code by default [ignores most keys](https://code.claude.com/docs/en/managed-settings#how-claude-code-combines-managed-sources) in Claude Code's file, OS profile, or `HKLM` registry policy on the device, and a `"merge"` set there has no effect.

### Code settings from a Claude apps gateway

In a session that gets [a Claude apps gateway's `code` settings](https://code.claude.com/docs/en/claude-apps-gateway-config#apply-code-settings-in-the-code-tab), those settings are the administrator policy, and `parentSettingsBehavior` defaults to `"merge"`. Set it in those `code` settings rather than rely on the default: `"merge"` to keep Claude Desktop's policy values, `"first-wins"` to drop them.

To keep Claude Desktop's policy values, also set `"merge"` in the Claude Code managed settings on each device, because a session that starts without the gateway's `code` settings follows the device's settings instead.

## Turn Code features on or off

Remote sessions over SSH and the iOS Simulator are off by default.

### Remote sessions over SSH

To let users run Code sessions on another machine, [set up SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md). They're off until you allow hosts, because a session can [send your inference credential to the host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host).

### iOS Simulator

Set [`iosSimulatorEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#iossimulatorenabled) to `true` to show the **iOS Simulator** pane in Code and to give Claude tools that build iOS apps, launch them in the simulator, and tap and type in them. The key is off by default. It works on Macs that run macOS 15 or later and have Xcode.

> [!WARNING]
>
> Claude's simulator tools run outside [the sandbox that Claude Desktop turns on](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md), so `allowedEgressHosts`, `allowedWorkspaceFolders`, and `blockReadsOutsideWorkingDirectories` don't limit them. A build runs the project's own scripts, and the simulator uses the Mac's network and can open files in the user's home folder.

### Mods

Users can load their own mods, code that runs outside the sandbox. See [what a mod can do without approval](https://claude.com/docs/third-party/claude-desktop/code-mods.md#what-a-mod-can-do-without-approval) and how to [stop user-installed mods from loading](https://claude.com/docs/third-party/claude-desktop/code-mods.md#stop-user-installed-mods-from-loading).

### Code Mode

[Code Mode](https://code.claude.com/docs/en/code-mode) is an experimental Claude Code feature in which Claude writes scripts that call its tools. It's off until a user turns it on in their own Claude Code `settings.json` file.

Users can turn it on where Claude Desktop connects directly to Amazon Bedrock, Amazon Bedrock Mantle, Google Cloud's Agent Platform, or Microsoft Foundry and isn't managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md). Code sessions on the device and on Linux and macOS [SSH hosts](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) can then run in Code Mode.

To keep Code Mode off, add `REPL` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools). On a device that gets its configuration from a bootstrap server or from a [managed source](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#where-claude-desktop-reads-configuration-on-a-device) such as an MDM profile, Code Mode also stays off while any of these is true:

* [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts) doesn't contain `*`, unless you [allow Code Mode where you require the sandbox](#allow-code-mode-where-you-require-the-sandbox)
* [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) is set
* `disabledBuiltinTools` removes a tool from Code sessions
* [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy) sets a tool or a rule to `"ask"`

Whichever of these settings you use, a session that already runs in Code Mode on an SSH host can stay in Code Mode until the user archives or deletes the session.

#### Allow Code Mode where you require the sandbox

In Claude Desktop 19.39161.0 or later, you can let users turn on Code Mode in sessions that use [the sandbox](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md). Code Mode still stays off under `allowedWorkspaceFolders` and the [limits on built-in tools](#code-mode).

> [!WARNING]
>
> Claude's scripts run outside the sandbox. If a web page or a file misleads Claude, a script can act with the user's full access and reach hosts outside `allowedEgressHosts`.

1. In Claude Desktop's configuration, set [`codeModeWithSandboxEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#codemodewithsandboxenabled) to `true`.
2. If [Claude Code managed settings](https://code.claude.com/docs/en/managed-settings) on the device or on an SSH host also require the sandbox, set `sandbox.allowCodeMode` to `true` in each file or profile that requires it.

### Nested sessions

To stop Claude from starting nested sessions (separate sessions for a task), add `mcp__ccd_session__start_session` and `mcp__ccd_session__hand_off_to_session` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools). Claude then can't start a nested session, even at a user's request or from inside one. Add the names where your devices get their configuration:

* **[In-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#set-up-a-device-without-mdm) or [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#start-from-an-existing-configuration-file)**: the tool picker doesn't list these names, so import your full configuration as JSON with the names added
* **MDM profile or bootstrap server**: add the names to your profile or to the server's response

## Turn off Code

To turn off Code, set [`isClaudeCodeForDesktopEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#isclaudecodefordesktopenabled) to `false` in your Claude Desktop on 3P configuration. Users can no longer open Code. The Claude tab is unaffected.

To give users only Code, set `desktopHome` to `off` and keep Code on. For what `desktopHome` does, see [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md).

Turning off Code doesn't delete Code sessions or their conversations on users' devices. The app still deletes them after a period without activity if you set [`codeSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/data-storage#automatic-deletion-of-idle-sessions).

## Next steps

* [Prepare Linux devices and SSH hosts](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#prepare-linux-devices-and-ssh-hosts) for the sandbox
* See how Claude reads [plugin files](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#plugin-files-under-allowedworkspacefolders), and how [file path rules](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#file-path-rules-and-shell-commands) apply to shell commands
* [Tune the Auto mode classifier](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#tune-the-auto-mode-classifier), or [set Auto mode rules in Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#set-auto-mode-rules-in-claude-code-managed-settings)
* [Choose the Auto mode classifier model](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#choose-the-auto-mode-classifier-model)
* [Run vetted connector tools without classifier review](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#run-vetted-connector-tools-without-classifier-review)
* [Start Code sessions through a corporate launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md), and check for [devices that skip it](https://claude.com/docs/third-party/claude-desktop/code-launcher.md#devices-that-skip-the-corporate-launcher)
* On macOS, [renew a launcher's gateway token](https://claude.com/docs/third-party/claude-desktop/code-launcher.md#renew-the-gateway-token-that-a-launcher-sets-on-macos), or use [a launcher with its own sandbox](https://claude.com/docs/third-party/claude-desktop/code-launcher.md#a-launcher-with-its-own-sandbox-on-macos)
