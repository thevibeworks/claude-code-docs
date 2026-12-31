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

# Sandbox and file access in Code sessions

> Prepare devices for the sandbox that limits shell commands in Code sessions, and see what runs outside it and which files Claude can read

In [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions, Claude Desktop limits shell commands with two sandboxes. [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts) produces a network sandbox, and [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) produces a filesystem sandbox.

> [!NOTE]
>
> Claude Code managed settings can replace the sandbox and other policy values that Claude Desktop supplies. See [Interaction with Claude Code's own managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings).

## Where the sandbox runs

Check each kind of machine that runs Code sessions:

* **macOS**: the network and filesystem sandboxes apply
* **Linux devices and Linux [SSH hosts](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#managed-configuration-on-the-remote-host)**: the sandboxes need [the `bubblewrap` and `socat` packages](#prepare-linux-devices-and-ssh-hosts). Without them, commands run unsandboxed.
* **Windows devices**: Claude Code doesn't sandbox shell commands. For WSL, see [WSL sessions under `allowedWorkspaceFolders`](#wsl-sessions-under-allowedworkspacefolders).

Your configuration can also leave both sandboxes off:

* **`allowedEgressHosts` contains `*` and `allowedWorkspaceFolders` is unset**: Claude Desktop turns on neither sandbox
* **The local configuration file is the device's only configuration**: an unset `allowedEgressHosts`, or one in which every entry is [an object](https://claude.com/docs/third-party/claude-desktop/web-tools.md#open-public-pages-or-package-sites), can leave both sandboxes off. See [Unset allowlist in Code sessions](https://claude.com/docs/third-party/claude-desktop/web-tools.md#unset-allowlist-in-code-sessions).

On Windows, on Linux without the packages, and with the `*` configuration, [`blockReadsOutsideWorkingDirectories`](#reads-outside-the-working-directories) still confines Claude's file tools. The key hides no files from shell commands there, and [only some commands need approval](#reads-outside-the-working-directories).

> [!WARNING]
>
> Shell commands that run unsandboxed can reach hosts outside `allowedEgressHosts`, change files outside `allowedWorkspaceFolders`, and read files outside the working directories. To keep Code off devices where the sandbox can't run, [turn off Code](https://claude.com/docs/third-party/claude-desktop/code.md#turn-off-code) in the configuration you deploy to them.
>
> On SSH hosts, you can [refuse sessions](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#refuse-sessions-on-a-host-without-a-working-sandbox) where the sandbox from your policy can't start. For what a remote session shows when it runs without the sandbox, see [Sandbox status on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#sandbox-status-on-the-remote-host).

## Prepare Linux devices and SSH hosts

The sandbox needs Claude Code's [sandbox dependencies](https://code.claude.com/docs/en/sandbox-setup#set-up-linux-and-wsl2), the `bubblewrap` and `socat` packages. Once both are installed on the machine, every sandboxed shell command fails for a user for whom `bubblewrap` can't start.

**1. Install bubblewrap alone**

Install `bubblewrap` on the machine, and don't install `socat` yet.

**2. Sign in as a user who runs sessions**

Don't sign in as root, and don't switch to that user with `su` or `sudo`.

**3. Check that bubblewrap starts**

Run these commands in a terminal. The second command prints the exit status of the first.

```bash theme={null}
bwrap --unshare-user --unshare-net --dev-bind / / /bin/true
echo $?
```

Where your users' logins are mapped to different SELinux users, run the check as one login of each mapping.

**4. Install socat if every check passes**

Act on the exit status:

* **Every run exits with status 0**: install `socat`. On Ubuntu 24.04 and later, read [AppArmor on Ubuntu](#apparmor-on-ubuntu) first.
* **Any run exits with another status**: don't install `socat` on that machine. See [Causes that keep bubblewrap from starting](#causes-that-keep-bubblewrap-from-starting).

Without `socat`, shell commands run unsandboxed unless a setting requires the sandbox.

### Causes that keep bubblewrap from starting

You can remove the first two causes and then run the check again:

* **User namespaces aren't allowed**, for example where `user.max_user_namespaces` is `0`: you can allow them
* **AppArmor, on Ubuntu 24.04 and later**: see [AppArmor on Ubuntu](#apparmor-on-ubuntu)
* **SELinux**: even where user namespaces are allowed, SELinux can keep `bubblewrap` from starting for a login that is mapped to a confined SELinux user, such as `user_u` or `staff_u`. Where SELinux is the cause, don't install `socat`.

### AppArmor on Ubuntu

On Ubuntu 24.04 and later, AppArmor can block the sandbox even when `bubblewrap` and `socat` are installed, and shell commands then fail or run unsandboxed.

* **Ubuntu 24.04**: to allow the sandbox, see [Add an AppArmor profile for bubblewrap](https://code.claude.com/docs/en/sandbox-troubleshooting#add-an-apparmor-profile-for-bubblewrap)
* **Ubuntu 26.04**: if you add that profile, Ubuntu's own AppArmor profile for bubblewrap can replace it after any reboot or AppArmor reload, and shell commands then fail again

### WSL sessions under `allowedWorkspaceFolders`

In WSL, a Code session under `allowedWorkspaceFolders` has these requirements:

* **Folder**: the session starts only in or below a folder that an entry names inside the distribution. Such an entry starts with `/` or `~`, and `~` there means the distribution user's home.
* **Packages**: the session needs `bubblewrap` and `socat` in the distribution
* **Machine policy**: if a bootstrap server or the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) sent the list, machine policy (`HKLM`) must set [`disableWslSessions`](https://claude.com/docs/third-party/claude-desktop/configuration#disablewslsessions) to `false`, as on [a device with a profile or policy](https://claude.com/docs/third-party/claude-desktop/mdm.md#what-a-profile-or-policy-changes-on-a-device)

The entry for [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) says what the sandbox covers there. Before Claude Desktop 19.28495.1, Claude Desktop refuses every WSL session while `allowedWorkspaceFolders` is set.

## Sandbox warning in local Code sessions

In Claude Desktop 18.19841.1 and later, a local Code session shows a **Claude Code notice** when the sandbox is on but doesn't start on a macOS or Linux device. Shell commands then run without the sandbox's limits, and your [collector](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#sending-telemetry-to-your-own-collector) gets no event for it.

* **The notice ends with `Cause:`**: fix that cause on the device. For missing packages, follow [Prepare Linux devices and SSH hosts](#prepare-linux-devices-and-ssh-hosts).
* **The notice has no `Cause:`**: have the user start a new session. If the notice comes back, have them send you the error from the failed command above it.

A session without the notice can still run commands unsandboxed, for example on Windows. The notice also doesn't appear where every shell command fails because `bubblewrap` can't start. For SSH hosts, see [Sandbox status on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#sandbox-status-on-the-remote-host).

## What runs outside the sandbox

Even where the sandbox runs, these run outside it:

* [Hooks that run a command](https://code.claude.com/docs/en/hooks#hook-handler-fields)
* Local (stdio) MCP servers
* [Claude Code mods](https://claude.com/docs/third-party/claude-desktop/code-mods.md)
* [Other processes that Claude Code starts](https://code.claude.com/docs/en/sandbox-reference#what-runs-outside-the-sandbox)

> [!WARNING]
>
> All of these can reach hosts outside `allowedEgressHosts`, change files outside `allowedWorkspaceFolders`, and read files that `blockReadsOutsideWorkingDirectories` hides from shell commands.
>
> Where the sandbox runs, a command that matches [`sandbox.excludedCommands`](https://code.claude.com/docs/en/sandbox-setup#run-commands-outside-the-sandbox-with-excludedcommands) in the user's own Claude Code settings also runs [unsandboxed](#where-the-sandbox-runs), after Claude Code's regular permission flow.

If you [allow Code Mode where you require the sandbox](https://claude.com/docs/third-party/claude-desktop/code.md#allow-code-mode-where-you-require-the-sandbox), Claude's scripts also run outside the sandbox.

Claude Code's own inference, telemetry, and plugin update connections run outside the sandbox. If you turn on the [iOS Simulator](https://claude.com/docs/third-party/claude-desktop/code.md#ios-simulator), Claude's simulator tools do too.

![Diagram of a Code session where the sandbox runs. Shell commands run inside the sandbox, which limits the hosts they reach and the files they change. Outside the sandbox are hooks that run a command, local MCP servers, mods, other processes that Claude Code starts, excluded commands, and Claude Code's own connections.](https://mintcdn.com/claude-ai/a6BdppoXz6Wm4vdx/images/third-party/diagrams/code-sandbox-boundary.svg?fit=max\&auto=format\&n=a6BdppoXz6Wm4vdx\&q=85\&s=67fb364b98d6ac42e607cc1aa8a1152b)

Take these steps to limit which hooks, local MCP servers, and mods run:

* Follow [Turn off user hooks](https://claude.com/docs/third-party/claude-desktop/hooks.md#turn-off-user-hooks)
* Follow [Stop user-installed mods from loading](https://claude.com/docs/third-party/claude-desktop/code-mods.md#stop-user-installed-mods-from-loading)
* Set [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) to `false`

## Network and file limits

The limits on shell commands need a [running sandbox](#where-the-sandbox-runs), except where a section says otherwise.

### Allowed network hosts

The network sandbox is restricted to the hosts that you list in [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts). On a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway), and before Claude Desktop 19.28495.0, use the key's [earlier name](https://claude.com/docs/third-party/claude-desktop/configuration.md#earlier-names-of-six-keys), `coworkEgressAllowedHosts`, because an earlier version of Claude Desktop ignores the newer name. A shell command or [HTTP hook](https://code.claude.com/docs/en/hooks#http-hook-fields) that calls your inference provider, `api.anthropic.com`, or your OTLP collector needs that host in the list.

The key also produces `WebFetch` allow rules for the same hosts, except for entries that [open a host to Web Fetch alone](https://claude.com/docs/third-party/claude-desktop/web-tools.md#open-public-pages-or-package-sites). These rules [don't block other hosts](https://claude.com/docs/third-party/claude-desktop/web-tools.md#how-the-egress-allowlist-applies-in-code-sessions).

### Allowed workspace folders

The folders that you list in [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) are the allowed roots.

* **Session start**: the app refuses to start a Code session outside an allowed root
* **Shell commands**: commands can't create or change most files outside your allowed roots. Those commands can still read files outside the roots, except where [`blockReadsOutsideWorkingDirectories`](#reads-outside-the-working-directories) or a [`Read(…)` rule](#file-path-rules-and-shell-commands) hides them.
* **Claude's file tools**: the app keeps them inside the roots, apart from reads of [plugin files](#plugin-files-under-allowedworkspacefolders) and, in a local session, of Claude Code's own plan files. In **Plan** mode, Claude's file tools can also write those plan files.

### Reads outside the working directories

[`blockReadsOutsideWorkingDirectories`](https://claude.com/docs/third-party/claude-desktop/configuration#blockreadsoutsideworkingdirectories) limits reads outside the working directories, which are the session's folder plus your allowed roots, if any. A session can read content that steers Claude into the user's files, and the block guards against that. It doesn't guard against the user.

The key requires Claude Desktop 1.46388.1 or later. The block takes effect only in sessions that run Claude Code v2.1.257 or later. If the app cannot install its current Claude Code engine, and a session runs an engine older than v2.1.257 that is still on the device, that session runs without the block and the app logs a warning.

* **Claude's file tools**: they refuse to read outside the working directories in every permission mode. In a local session Claude also cannot read a file attached or `@`-mentioned from outside the working directories, so users should move such files into the session's folder or an allowed folder first.
* **Shell commands where the sandbox from `allowedWorkspaceFolders` or `allowedEgressHosts` is running**: the key also hides the user's home directory and similar locations, such as other users' home folders and mounted volumes. A sandboxed command can't read a hidden location, even after the user approves the command.
* **Shell commands without a running sandbox**: a shell command needs approval if Claude Code recognizes it as reading outside the working directories, or can't analyze its command line.
  * **In Auto mode with the [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md) as your provider**: in Claude Desktop 19.39161.0 or later, the safety classifier can approve the command without asking the user. The classifier can also do so in **Plan** mode. To have Claude Code ask the user, [turn off Auto mode](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#turn-auto-mode-on-or-off).
  * **Otherwise**: Claude Code asks the user first, even in bypass permissions mode.

> [!WARNING]
>
> Claude Code can't see what a running script or other program reads. Without a running sandbox, a command such as `python3 report.py` can read outside the working directories with no prompt when the session's permission mode or permission rules allow the command.
>
> An allowed root that is or contains the home directory, such as `~` or `/Users`, leaves the home directory readable, so list folders below it.

#### What sandboxed commands can still read

Under `blockReadsOutsideWorkingDirectories`, sandboxed shell commands can still read these locations:

* System locations such as `/usr`
* The session's plugin and attachment folders, which become read-only
* The user's git configuration files (`~/.gitconfig` and the `config`, `ignore`, and `attributes` files under `~/.config/git`), which can themselves hold credentials such as tokens in remote URLs

Other files under the home folder outside the working directories are hidden from those commands, including `~/.ssh`, stored git credentials, included git configuration files, signing keys, and the target of a symlinked git configuration file. Git operations that need those files therefore fail in the session until the user re-opens the paths in their own Claude Code settings.

#### What can weaken the block

In their own Claude Code settings, the user can re-open any path, up to their whole home folder, with `sandbox.filesystem.allowRead` (shell commands) or `permissions.additionalDirectories` (file tools and shell commands). A settings file tracked in a git repository can't re-open a path.

Two Claude Code policy keys can also [weaken the block](https://claude.com/docs/third-party/claude-desktop/code.md#merge-the-two-policies).

### File path rules and shell commands

A `Read(…)` rule in [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools) applies to Claude's file tools, and only in part to shell commands. Where [the sandbox that Claude Desktop turns on](#where-the-sandbox-runs) runs, it hides a folder that the rule lists by its full path, such as `Read(//srv/keys/**)`. Elsewhere, some commands read a denied file without a prompt.

> [!WARNING]
>
> Don't rely on a `Read(…)` rule, `blockReadsOutsideWorkingDirectories`, or [the sandbox](https://code.claude.com/docs/en/sandbox-reference#what-runs-outside-the-sandbox) alone, and keep files that must stay secret where the user's OS account can't read them.

## Plugin files under `allowedWorkspaceFolders`

A skill can tell Claude to read reference files from its plugin's install folder. When that folder is outside the folders that [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders) lists, Claude's Read, Grep, and Glob tools can still read it for these plugins:

* **Local session, [`disableSideloadFlags`](https://code.claude.com/docs/en/settings-reference#disablesideloadflags) unset or `false`**: plugins and skills that Claude Desktop delivers, plugins that users install from marketplaces, and plugins that the Claude Code managed settings on the device turn on
* **Local session, `disableSideloadFlags` set to `true`**: plugins that the Claude Code managed settings on the device set to `true` under [`enabledPlugins`](https://code.claude.com/docs/en/settings-reference#enabledplugins), and plugins that users install from marketplaces, other than marketplaces in [`allowedPluginMarketplaces`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmarketplaces) and marketplaces added from a local folder or file
* **Session over SSH**: plugins that Claude Desktop copies to the host

Claude's Write and Edit tools are still refused in these folders. For shell commands, see [Network and file limits](#network-and-file-limits).

For some plugins, these reads require a minimum version of Claude Desktop:

* **Turned on by a Claude Code managed-settings file**: 4.23118.0
* **Turned on by a macOS configuration profile for Claude Code or an `HKLM` registry policy**: 5.1231.0
* **Installed by a user from a marketplace, where `disableSideloadFlags` is `true`**: 7.37095.0

Keep plugin folders out of `allowedWorkspaceFolders`, which is for the folders that Claude works in. A plugin's folder holds hooks and commands that Claude Code runs.

### Allow reads of plugin files

Claude can report `Path is outside the workspace folders allowed by your administrator` in a local session when it tries to read a plugin's files under `~/.claude/plugins/cache`. If the Claude Code managed settings on the device set `disableSideloadFlags` to `true`, update the device to Claude Desktop 7.37095.0 or later. If Claude still reports the message, turn that plugin on for the device:

1. In the managed-settings file, profile, or `HKLM` registry policy that sets `disableSideloadFlags`, add the plugin under `enabledPlugins` as `plugin-name@marketplace-name`, set to `true`. The marketplace's name is the `name` in its `marketplace.json` file. Claude Code then installs the plugin and keeps it on for everyone who receives those settings. Review the plugin first, because its hooks then run for those users even where [`allowManagedHooksOnly`](https://code.claude.com/docs/en/settings-reference#what-runs-under-allowmanagedhooksonly) is `true`.
2. If those settings don't register the plugin's marketplace yet, add it under [`extraKnownMarketplaces`](https://code.claude.com/docs/en/settings-reference#extraknownmarketplaces). For an example of both keys, and for what to add if you restrict marketplaces, see [Turn off user hooks](https://claude.com/docs/third-party/claude-desktop/hooks.md#turn-off-user-hooks). The example also sets `allowManagedHooksOnly`, which stops users' own hooks; these steps don't need it.
3. After the settings reach a device, ask the user to restart Claude Desktop and start a new session. If the first session still shows the message, start another.

## Saved SSH and cloud logins

In Claude Desktop 18.57950.2 and later, sandboxed commands can't read saved SSH and cloud logins, such as `~/.ssh` (apart from `known_hosts`, `allowed_signers`, and public keys), `~/.aws`, and `~/.config/gcloud`, in these cases:

* **Claude Code's own settings turn on the sandbox**: those settings can be the user's, a repository's, or your Claude Code managed settings
* **Your Claude Code managed settings tighten the sandbox**: they set `sandbox.failIfUnavailable`, `sandbox.network.allowManagedDomainsOnly`, or `sandbox.filesystem.allowManagedReadPathsOnly` to `true`, or `sandbox.allowUnsandboxedCommands` to `false`

A command such as `git push` over SSH then fails with an error that doesn't name the sandbox, such as `Permission denied (publickey)`. Where only Claude Desktop's own policy turns on the sandbox, sandboxed commands can still read these logins, unless `blockReadsOutsideWorkingDirectories` hides them.

To keep access, change the [Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) where the session runs, on the device or on the SSH host. Set `parentSettingsBehavior` to `"merge"`, and add one of these:

* **The preset**: set `sandbox.credentials.preset` to `"none"`. The preset also opens Claude Code's own sign-in file, `~/.claude/.credentials.json`. While `blockReadsOutsideWorkingDirectories` is on, the preset opens nothing.
* **A list of paths**: in place of the preset, list the paths, such as `~/.ssh`, in `sandbox.filesystem.allowRead`

## Approval prompts for sandboxed commands

In **Manual** and **Accept edits** modes, many sandboxed shell commands ask the user first, because they go through Claude Code's regular permission flow. Claude Code's [`sandbox.autoAllowBashIfSandboxed`](https://code.claude.com/docs/en/settings-reference#sandbox-autoallowbashifsandboxed) setting is off by default. When it's `true`, most sandboxed commands run without asking.

While `blockReadsOutsideWorkingDirectories` is on and `sandbox.autoAllowBashIfSandboxed` is off, a sandboxed command that reads outside the working directories can ask for approval first, [even in bypass permissions mode](https://code.claude.com/docs/en/permission-modes#actions-no-mode-auto-approves).

Before you set `sandbox.autoAllowBashIfSandboxed` in Claude Code managed settings, read [Interaction with Claude Code's own managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings), because those settings can replace the sandbox that Claude Desktop supplies.
