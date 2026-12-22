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

# Policy and sandbox in SSH remote sessions

> See which managed settings apply on an SSH host, check that the host runs your sandbox and policy, and refuse hosts without a sandbox

In an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md), Claude Code runs on the host, so the host's operating system, packages, and settings affect how your policy applies.

## Managed configuration on the remote host

Most of the [policy that Claude Desktop applies to a local Code session](https://claude.com/docs/third-party/claude-desktop/code.md#how-configuration-propagates) applies on the remote host too. If the host has its own Claude Code managed settings, those [take precedence over that policy](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings), as they do for local sessions.

These settings reach the host:

* **Telemetry**: `disableEssentialTelemetry` and `disableNonessentialTelemetry`.
* **OpenTelemetry export**: `otlpEndpoint`, `otlpProtocol`, `otlpHeaders`, `otlpResourceAttributes`, and `otlpContentCapture`, unless the collector's address is `localhost` on the device. Remote sessions use the same `service.name` as local Code sessions. An `otlpHeadersHelper` runs on the device at session start, and the remote session keeps those headers for its lifetime.
* **Tools and permission modes**: `disabledBuiltinTools`, `builtinToolPolicy`, `autoModeEnabled`, and `disableBypassPermissionsMode`.
* **Files and folders**: [`allowedWorkspaceFolders`](#workspace-folders-on-the-remote-host) and [`blockReadsOutsideWorkingDirectories`](#reads-outside-working-directories-on-the-remote-host), both evaluated on the host.
* **Network access**: `allowedEgressHosts`, as Claude Code managed settings. The network and filesystem sandbox that this key and `allowedWorkspaceFolders` produce needs Claude Code's [sandbox dependencies](https://code.claude.com/docs/en/sandbox-setup#set-up-linux-and-wsl2) on the host. Without them, commands run unsandboxed, unless you [refuse such sessions](#refuse-sessions-on-a-host-without-a-working-sandbox).
* **MCP servers**: `managedMcpServers`, as the Claude Code managed setting that keeps the session from loading MCP servers that users define in Claude Code's own configuration on the host. The managed servers themselves are [reached from the device](https://claude.com/docs/third-party/claude-desktop/ssh-plugins.md#where-mcp-servers-run-in-a-remote-session).
* **Plugins**: Claude Desktop copies plugins from your [allowed marketplaces](https://claude.com/docs/third-party/claude-desktop/extensions.md) to the host. It copies their `hooks` directories too, within the [limits on plugin hooks](https://claude.com/docs/third-party/claude-desktop/ssh-plugins.md#plugin-hooks-on-the-remote-host). For a hook that has to run on every host, see [Run a hook for every user](https://claude.com/docs/third-party/claude-desktop/hooks.md#run-a-hook-for-every-user).

### Workspace folders on the remote host

In [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders), list the folders that users work in on the host. Claude Desktop refuses to start a session in a directory outside every entry. On the host, `~` is the SSH user's home, and `%VAR%` entries are ignored.

Don't list the SSH user's home or a folder that contains it, such as `/home`. The home holds SSH keys and shell startup files, which Claude can read in a listed folder. Setting `mode` to `ro` on `~` doesn't keep Claude from changing them.

> [accordion] Folders that users reach through a symbolic link
>
> Claude Desktop leaves out some listed links, such as a link inside another listed folder, and refuses to start a session in a folder that only such a link allows. Check where the link leads before you list it or its target:
>
> * **An SSH user's home, or a folder that contains one**: don't list the link or its target. List the folders that users work in inside their homes, such as `~/projects`. Write each path from `~`, not from the link.
> * **A hidden folder in an SSH user's home, such as `~/.ssh`, or a folder inside one**: don't list the link or its target. Have users work in a folder that isn't hidden and isn't their home, and list that folder.
> * **Any other folder that you want users to work in**: list that folder instead of the link.

### Read-only folders on the remote host

When you set `mode` to `ro` on an [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) entry, Claude Desktop gives Claude Code on a Linux or macOS host permission rules that deny edits under that path. Requires Claude Desktop 2.31226.0 or later. On earlier versions, the folder is allowed but not read-only.

> [!WARNING]
>
> Where a folder must not change, use the host's file permissions to keep the SSH user from writing to it. The rules are Claude Code's own checks on what Claude does. They don't apply to the SSH user, or to other programs that run under that account.

Where the rules apply, they cover the following:

* **Claude's file tools**: they refuse to create or change a file under the path, even in bypass permissions mode. A writable entry inside a read-only one is read-only for them too.
* **Shell commands that Claude runs with its Bash tool**: on a host where Claude Code's sandbox runs, it keeps them from writing under the path. It may not stop commands in a folder that is listed through a symbolic link, so list each read-only folder by its real path, and keep it outside writable entries.

  The sandbox doesn't cover commands listed in Claude Code's `sandbox.excludedCommands`, or a path that contains one of `* ? [ ] ( ) { } | +` or a double quote.

Programs such as these can still change the folder:

* Shell commands on a host where the sandbox doesn't run
* MCP servers on the host, hooks from Claude Code's configuration on the host, [mods](https://code.claude.com/docs/en/plugins/mods/overview) in plugins installed on the host, and the [hooks of copied plugins](https://claude.com/docs/third-party/claude-desktop/ssh-plugins.md#plugin-hooks-on-the-remote-host)
* The session's terminal, including commands that Claude runs there
* Claude Desktop and Claude Code, which can create git worktrees inside the folder

Check your hosts and entries for these cases:

* **A Windows host**: the session doesn't enforce `mode`.
* **An entry that is or contains the SSH user's `~/.claude` folder, such as `~`**: the session doesn't enforce `mode`, so list narrower folders.
* **A Linux or macOS host with its own Claude Code managed settings**: unless those set [`parentSettingsBehavior`](https://claude.com/docs/third-party/claude-desktop/code#interaction-with-claude-code%E2%80%99s-own-managed-settings) to `"merge"`, Claude Code ignores the rules and the sandbox settings that come with them. Where Claude Code ignores the rules, Claude Desktop 18.19841.0 or later applies `mode` to Claude's file tools only.

  Under `"merge"`, the host's own values still win where the two differ, so `sandbox.enabled` set to `false` there leaves shell commands unsandboxed.

### Reads outside working directories on the remote host

[`blockReadsOutsideWorkingDirectories`](https://claude.com/docs/third-party/claude-desktop/configuration#blockreadsoutsideworkingdirectories) needs the host's sandbox dependencies to hide files from shell commands. On a host without them, or a Windows host, the key still confines Claude's file tools. Shell commands on those hosts can read outside the working directories, and [only some commands need approval](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#reads-outside-the-working-directories).

Files that a user attaches stay readable, except on a Windows host, where this key keeps the session's plugin files and attachments outside the file tools' reach.

## Sandbox status on the remote host

Claude Desktop 2.26454.0 or later asks Claude Code on the host whether the [sandbox](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md) from your Claude Desktop policy is turned on and running. When the sandbox isn't confirmed, the session continues and shell commands can run outside the sandbox. You can [refuse sessions](#refuse-sessions-on-a-host-without-a-working-sandbox) on a host where the sandbox can't start, or [require it in the host's settings](#require-the-sandbox-where-managed-settings-apply).

Find the session's message, or the `reason` that [your collector receives](#sandbox-events-in-your-collector), for the cause and the fix.

| Message in the session | `reason` | Cause | Fix |
| - | - | - | - |
| Shell commands on `<host>` are running outside your organization's sandbox, which couldn't start | `cannot_start` | The sandbox is turned on but isn't running, for example because a Linux host lacks the dependencies | [Check the host first](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#user-namespaces). Then install the [dependencies](https://code.claude.com/docs/en/sandbox-setup#set-up-linux-and-wsl2) on it and start a new session |
| Your organization's sandbox isn't running on `<host>`. Claude Code has no sandbox for that operating system | `unsupported` | The host runs Windows, for example | Use a macOS or Linux host |
| Your organization's sandbox policy isn't fully applied on `<host>`, so shell commands there may go beyond its limits | `overridden` | Claude Code managed settings on the host replace your policy, even when they don't mention the sandbox, or they turn the sandbox off or loosen it. Under `refuse`, entries in `sandbox.excludedCommands` are also a cause | In the host's managed settings, set `parentSettingsBehavior` to `"merge"` and remove `sandbox` values that conflict with your policy. If a policy helper supplies those settings, add your policy's sandbox settings to what the helper returns instead. For excluded commands, see [What refuse leaves out](#what-refuse-leaves-out) |
| No message | `unknown` | Claude Code gives no answer that Claude Desktop can read | In a session on that host, ask Claude to run the two commands under [Check that sandboxing works](https://code.claude.com/docs/en/sandbox-setup#confirm-commands-run-inside-the-sandbox) |

With Claude Desktop 3.6556.1 or later, a session that shows the `overridden` message or the [policy message](#policy-status-on-the-remote-host) doesn't add the other until the first no longer applies. Your collector still receives the event of the check whose message is held back, and the **Sandbox** row of `/status` still shows the sandbox's state.

On a device that uses the local configuration file, these messages can name the sandbox `set in Setup` instead.

The status is Claude Code's own report, and Claude Desktop compares only part of it with your policy:

* **Folders**: Claude Desktop doesn't compare the folders that the sandbox allows with the folders in your policy.
* **Network hosts**: if the report lists the allowed network hosts and one from your policy is missing, Claude Desktop 3.6556.1 or later reports `overridden`. It doesn't check for network hosts that the remote host's own settings add.

### Check the sandbox in one session

Have the user open the session, wait until Claude has finished replying, and enter `/status` in the message box. Requires Claude Desktop 2.31226.0 or later. If your policy includes the sandbox, the **Sandbox** row of the **Session info** card shows one of these values:

| Value | Meaning or [`reason`](#sandbox-status-on-the-remote-host) |
| - | - |
| **On · Strict** | Claude Code reports the sandbox from your policy turned on and running |
| **Off · can't start** | `cannot_start` or `unsupported` |
| **Off** | `overridden`, and Claude Code reports no sandbox running |
| **On · not fully applied** | `overridden`, and Claude Code reports a sandbox that Claude Desktop can't match to your policy |
| **Couldn't check** | `unknown` |

If the row is missing, have the user send a message and enter `/status` again after Claude's reply.

### Sandbox from the host's managed settings

Where your policy has no sandbox, Claude Desktop 4.16336.0 or later reports a sandbox that the host's managed settings turn on but that isn't running. Your policy has no sandbox if `allowedEgressHosts` contains `*` and `allowedWorkspaceFolders` is unset. For an unset `allowedEgressHosts`, see [Unset allowlist in Code sessions](https://claude.com/docs/third-party/claude-desktop/web-tools.md#unset-allowlist-in-code-sessions).

After such a report, the session continues and shell commands run outside the sandbox. To keep Claude Code from starting instead, set [`sandbox.failIfUnavailable`](https://code.claude.com/docs/en/sandbox-admin-config#enforce-sandboxing-with-managed-settings) to `true` in the host's managed settings.

* **What Claude Desktop reports**: it reports only `cannot_start` and `unsupported`, with the [same messages](#sandbox-status-on-the-remote-host), `/status` value, and event as for your policy's sandbox. The **Sandbox** row appears only after a report. Check a fix in a new session.
* **A host that has the dependencies**: it can still report `cannot_start`, for example on Ubuntu 24.04 without an [AppArmor profile for bubblewrap](https://code.claude.com/docs/en/sandbox-troubleshooting#add-an-apparmor-profile-for-bubblewrap).
* **No report**: don't take it as proof that the sandbox runs. To confirm, have the user ask Claude to run the two commands under [Check that sandboxing works](https://code.claude.com/docs/en/sandbox-setup#confirm-commands-run-inside-the-sandbox).
* **A locally configured device**: Claude Desktop skips this check where neither device management, the Enterprise Admin Console, nor a bootstrap server delivers the configuration. A profile of only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence) doesn't count as delivering it.

## Refuse sessions on a host without a working sandbox

To stop Code sessions over SSH on a host where the [sandbox](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md) from your policy can't start, set [`sshHostSandboxUnavailable`](https://claude.com/docs/third-party/claude-desktop/configuration#sshhostsandboxunavailable) to `refuse` in Claude Desktop's configuration. With the key unset or set to `warn`, such sessions run with a [warning](#sandbox-status-on-the-remote-host), and shell commands can run outside the sandbox.

1. Update your devices first. The [configuration changelog](https://claude.com/docs/third-party/claude-desktop/configuration-changelog.md) gives the versions. Earlier versions of Claude Desktop run sessions as under `warn`, and on Windows and Linux a profile with the key [can turn off their other settings](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize).
2. If a Claude apps gateway delivers your configuration, update it too. An older gateway doesn't start with the key.
3. Set the key. Write `refuse` or `warn` in lower case, because any other value that isn't empty, such as `Warn`, counts as `refuse`.
   * **If a bootstrap server or the Enterprise Admin Console delivers your configuration**: set the key there, because Claude Desktop drops a device management profile's value.
   * **Otherwise**: add the key to a profile that holds your whole configuration, because a profile that sets it replaces the local configuration. A device's first profile also [changes other behaviors](https://claude.com/docs/third-party/claude-desktop/mdm.md#what-a-profile-or-policy-changes-on-a-device).

Expect Claude Desktop to ask users to restart it after the key changes, even users who don't use SSH.

### What refuse does on a host

Claude Code on the host checks the sandbox each time it starts for a session, and exits if the sandbox isn't available. The session shows the card [A required sandbox isn't available](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#a-required-sandbox-isn%E2%80%99t-available).

* **Windows hosts**: Claude Code reports no sandbox there, so sessions don't start, apart from the [cases where sessions still run](#where-sessions-still-run-under-refuse).
* **Sessions that are already running**: they continue until their next start. A resumed session, a scheduled run, and a side chat each count as a start.

### Where sessions still run under refuse

Check your policy, devices, and hosts for these cases:

* **Your configuration asks for no sandbox**: this is the case where [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts) contains `*` and [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) is unset. On a device whose only configuration is the local configuration file, [an unset `allowedEgressHosts` doesn't turn on the sandbox by itself](https://claude.com/docs/third-party/claude-desktop/web-tools#unset-allowlist-in-code-sessions) either. Both keys reach well beyond SSH, so read their entries before you change them.

* **The device [moves to an admin console organization](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#devices-that-move-to-an-admin-console-organization)**: `refuse` from the device's profile, or from the profile's bootstrap server, then doesn't apply.

* **Claude Code managed settings on the host replace your policy**: they do so unless `parentSettingsBehavior` there is `"merge"`, and settings from a policy helper do so either way. `refuse` then applies only if settings on the host turn a sandbox on.

* **Server-managed or gateway settings replace your policy**: they can do so on every host, even one that has no managed settings or whose managed settings set `"merge"`. For when each one replaces your policy, see [Server-managed settings with the Claude API](https://claude.com/docs/third-party/claude-desktop/code.md#server-managed-settings-with-the-claude-api) and [Code settings from a Claude apps gateway](https://claude.com/docs/third-party/claude-desktop/code.md#code-settings-from-a-claude-apps-gateway).

* **Managed settings loosen the sandbox**: even under `"merge"`, values in the host's managed settings, the server-managed settings, or a gateway's `code` settings take priority over your policy's values. Examples are `sandbox.enabled` or `sandbox.failIfUnavailable` set to `false`.

* **A launcher on the host locates Claude Code itself**: with [`claudeCodeProcessWrapperEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#claudecodeprocesswrapperenabled) on, a session through such a launcher gets no sandbox settings from your policy, whatever `parentSettingsBehavior` says.

  `refuse` does apply through a launcher that the host's managed settings name in `processWrapper`, where those settings set `"merge"`, no server-managed or gateway settings apply, and the launcher passes its arguments on.

* **The sandbox passes the check and fails later**: the session starts with no card, and each shell command that would run in the sandbox fails or is refused. Have the host's administrator repair the sandbox.

To find sessions that started under `refuse` and run without a confirmed sandbox, look for `refuse_set` on the [sandbox event in your collector](#sandbox-events-in-your-collector).

### Require the sandbox where managed settings apply

These changes to Claude Code's managed settings reach beyond SSH remote sessions, so check what else each one applies to:

* **Merge your policy**: where Claude Code's managed settings replace your policy, set [`parentSettingsBehavior`](https://claude.com/docs/third-party/claude-desktop/code#interaction-with-claude-code%E2%80%99s-own-managed-settings) to `"merge"` in them. `"merge"` applies to every application that starts Claude Code under those settings, Claude Desktop's local Code sessions included, and [lets that application's allow rules and sandbox allowlists apply](https://code.claude.com/docs/en/managed-settings#let-an-embedding-host-add-policy).

  If the same settings set `sandbox.failIfUnavailable` to `true`, the sessions for which your policy asks for a sandbox then [don't start on Windows](https://code.claude.com/docs/en/sandbox-admin-config#plan-for-native-windows), or on any machine where the sandbox can't start.

* **Require a sandbox in Claude Code's own policy**: follow [Deploy a Bash sandboxing policy](https://code.claude.com/docs/en/sandbox-admin-config#enforce-sandboxing-with-managed-settings) and [How Claude Code combines managed sources](https://code.claude.com/docs/en/managed-settings#how-claude-code-combines-managed-sources). This is the only way for a session through a launcher that locates Claude Code.

  That policy applies to every Claude Code that reads it, including Claude Code in a terminal. Settings that you create for it replace your Claude Desktop policy too, unless they set `"merge"`.

To keep Claude Code from starting on a host whose operating system has no sandbox or that lacks a dependency, set `sandbox.failIfUnavailable` to `true` and `parentSettingsBehavior` to `"merge"` in the host's Claude Code managed settings. The requirement then applies together with your policy, where no server-managed or gateway settings apply.

> [!WARNING]
>
> Where a sandbox starts that didn't run before, a `true` for [`sandbox.autoAllowBashIfSandboxed`](https://code.claude.com/docs/en/settings-reference#sandbox-autoallowbashifsandboxed) in a user's, a project's, or a local settings file on the host takes effect. Outside Auto mode, sandboxed Bash commands then run without a prompt, even past an ask rule for all of Bash.

### What refuse leaves out

Don't count on `refuse` to keep everything on the host inside the sandbox:

* **A refused host**: Claude Desktop still connects to it and installs Claude Code there, and MCP servers and `SessionStart` hooks can run before Claude Code exits.
* **Other programs**: MCP servers on the host, hooks, `!` commands, and the session's terminal (including commands that Claude runs there) run outside the sandbox.
* **The SSH account and repositories**: `refuse` doesn't protect against the SSH user, or against settings in that account or in a repository.
* **Excluded commands**: the sandbox doesn't cover commands listed in Claude Code's `sandbox.excludedCommands`. Under `refuse`, Claude Desktop shows the [`overridden`](#sandbox-status-on-the-remote-host) warning where Claude Code reports such commands, and the session continues.

  To clear the warning, remove the entries from the SSH user's `~/.claude/settings.json` on the host, and from the Claude Code managed settings that apply there. Setting `parentSettingsBehavior` to `"merge"` doesn't clear it.

## Policy status on the remote host

Claude Desktop 3.6556.1 or later asks Claude Code on the host which permission rules apply there. The check fails in either of these cases:

* Claude Code lists none of the deny and ask rules sent with your policy as managed policy.
* Claude Code reports that it left out your policy, and [a limit from your policy is missing](https://claude.com/docs/third-party/claude-desktop/code-policy-status.md#how-claude-desktop-reports-a-replaced-policy) from the managed settings that Claude Code applies instead.

After a failed check, [your collector can receive an event](#policy-events-in-your-collector). The session continues and shows this message, unless it already shows the sandbox's [`overridden` message](#sandbox-status-on-the-remote-host):

```text theme={null}
Your organization's policy isn't fully applied on <host>. Ask your admin or whoever manages that machine to check its Claude Code managed settings. Setting "parentSettingsBehavior": "merge" there usually fixes this, unless it's already set.
```

If Claude Code says which settings it applies, the message also names the missing limits.

On a device that uses the local configuration file, the message can start with `The policy set in Setup` instead.

To fix the host, set `parentSettingsBehavior` to `"merge"` in its Claude Code managed settings, which otherwise replace your policy. If a [`policyHelper`](https://code.claude.com/docs/en/settings-reference#policyhelper) supplies those settings, [add the missing limits to what the helper returns](https://claude.com/docs/third-party/claude-desktop/code-policy-status.md#apply-your-policy-on-the-device) instead. Once the check passes, a session that still shows the message adds "Your organization's policy applies on `<host>` again."

Settings that produce deny and ask rules include:

* [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy) entries other than `allow`
* Scoped [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools) entries such as `Bash(curl *)`
* [Read-only folders](#read-only-folders-on-the-remote-host)
* A managed MCP server's `toolPolicy` entries set to `blocked` or `ask`

### Limits of the policy check

The result is Claude Code's own report from the host, not proof, and a failed check blocks nothing. The absence of the message and its [collector event](#policy-events-in-your-collector) doesn't show that a host applies your policy:

* The check passes as soon as Claude Code lists one sent rule as managed policy, even if the host's own managed settings supply that rule or replace other parts of your policy.
* If your policy has no deny or ask rule, you get no message or event unless Claude Code itself reports that it left the policy out.
* If the host's Claude Code version doesn't report its permission rules, you get no message or event.
* After Claude Desktop restarts, a session doesn't show the message again until Claude Code has answered again.

## Monitor failed checks in your collector

With [`otlpEndpoint`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint) set, your collector receives events for failed sandbox and policy checks under the `service.name` value `claude-desktop`, unless [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) is `off`.

Both events carry `session_id`, Claude Desktop's ID for the session. Count distinct IDs, because a session can send an event more than once. The events don't name the host, so ask the user that the [user attribution](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#user-attribution) attributes identify.

### Sandbox events in your collector

A failed [sandbox check](#sandbox-status-on-the-remote-host) sends `desktop_ssh_sandbox_check_failed` with these attributes:

* **`reason`**: `cannot_start`, `unsupported`, `overridden`, or `unknown`
* **`sandbox_on`**: `false` when Claude Code reports no sandbox running, `true` when it reports one that Claude Desktop can't match to your policy, and absent when Claude Code doesn't say
* **`backend_kind`**: `ssh`
* **`refuse_set`**: `true` when Claude Desktop sent the [`refuse`](#refuse-sessions-on-a-host-without-a-working-sandbox) requirement with the session's start. It is absent otherwise, including for a session through a launcher that locates Claude Code and for a process that started before you set the key.

A sandbox that passes the check and fails later sends no event, and neither does a refused start, so a missing event is no proof that the sandbox runs.

### Policy events in your collector

A failed [policy check](#policy-status-on-the-remote-host) sends `desktop_ssh_policy_check_failed` with these attributes:

* **`reason`**: `rules` when Claude Code lists none of the sent rules as managed policy, or `claude_code` when Claude Code itself reports that it left out your policy
* **`backend_kind`**: `ssh`, or `wsl` for [a Code session in WSL](https://claude.com/docs/third-party/claude-desktop/code-policy-status.md#policy-status-on-the-device)

No event marks the recovery.
