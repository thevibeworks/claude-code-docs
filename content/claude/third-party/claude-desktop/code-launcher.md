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

# Start Code sessions through a corporate launcher

> Have Claude Desktop on 3P start Code sessions through your organization's launcher, on devices and SSH hosts, and fix sessions that don't start

If your organization starts Claude Code through a [corporate launcher](https://code.claude.com/docs/en/corporate-launcher), [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions in Claude Desktop can go through it too. Sessions on a Windows device itself, in WSL, and on a Windows host over SSH start without a launcher.

## Set up the launcher

**1. Turn on the launcher in Claude Desktop**

In Claude Desktop's configuration, set [`claudeCodeProcessWrapperEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#claudecodeprocesswrapperenabled) to `true`. Without it, Claude Desktop starts Claude Code directly.

If the device's managed profile sets `bootstrapUrl`, also return `claudeCodeProcessWrapperEnabled` from your [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), because a response that leaves out that key turns the launcher off. You can also [keep users from turning the launcher off](#keep-users-from-turning-the-launcher-off).

**2. Name the launcher in Claude Code managed settings**

In Claude Code's managed settings, name the launcher with `processWrapper`, or with `CLAUDE_CODE_PROCESS_WRAPPER` in the `env` block. Name the launcher where the session runs:

* **On a macOS or Linux device**: in that device's Claude Code managed settings, not in server-managed settings or the user's own settings
* **On a macOS or Linux host over SSH**, from any device, Windows included: in the host's Claude Code `managed-settings.json` file or `managed-settings.d` folder, not in a configuration profile

New managed settings can replace Claude Desktop's policy, including the sandbox, so follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md).

**3. Have the launcher supply what Claude Code needs**

Code sessions still use the provider and endpoint in Claude Desktop's configuration, but Claude Desktop passes no inference credential and no [`inferenceCustomHeaders`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencecustomheaders) to Claude Code when the launcher starts it. Have the launcher do the following:

* **Set a credential** in Claude Code's environment, such as `ANTHROPIC_AUTH_TOKEN` for a gateway or the variable that your provider's credential uses
* **Pass on the `ANTHROPIC_BASE_URL`** that it receives, or set your gateway's address in its place
* **Pass on the other environment variables** that it receives. Without those variables, Claude Code doesn't receive some [Always applied](https://claude.com/docs/third-party/claude-desktop/code-keys.md#always-applied) keys, and some Claude Code features that those variables turn off stay on.
* **Run the Claude Code engine at the path that Claude Desktop passes**, as the [launcher contract](https://code.claude.com/docs/en/corporate-launcher#the-launcher-contract) says, and not another copy of Claude Code
* **On an SSH host**, pass [the version check](#the-version-check-on-an-ssh-host)

**4. Check the credential in a Code session**

Start a Code session and send a message. With no credential, the session still starts, and each reply fails with a message that Claude Code has no working credentials.

The Claude tab, the connection test, and session titles don't go through the launcher. They use the credential in Claude Desktop's configuration, so a passing connection test doesn't show that the launcher supplies one.

## Devices that skip the corporate launcher

An SSH host's managed settings alone can't make Claude Desktop's sessions use the launcher. Any device where `claudeCodeProcessWrapperEnabled` is `false` or missing, managed by you or not, doesn't use a launcher that the host's settings name.

* **The inference credential in that device's configuration is a [kind that is refused on a remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host)**: Claude Desktop refuses the SSH session at the start
* **The credential is any other kind**: Claude Desktop starts the Claude Code engine on the host directly, with that credential or with [the user's AWS or Google sign-in on the host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#sign-in-on-the-host-with-aws-or-google)

### Keep users from turning the launcher off

Set `claudeCodeProcessWrapperEnabled` in the device's [managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#devices-with-a-managed-profile), which users can't change. Put the key in the same profile as the other app-behavior keys that you use. If the profile sets any key that isn't an [app-behavior key](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence), also [keep the device on its managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console-sign-in.md#keep-a-device-on-its-managed-profile).

## The version check on an SSH host

Claude Desktop's [remote server](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#how-a-remote-session-works) on the host runs the launcher with the Claude Code engine's path and `--version`. It does so, with a time limit, when Claude Desktop places the engine on the host or checks the one that is there.

Have the launcher run that path with `--version` and exit with Claude Code's status. Claude Desktop passes this run none of the variables that it sets for a session, such as `ANTHROPIC_BASE_URL`, so the launcher must not fail this run because they are missing.

If the run doesn't end with status 0 within the limit, the session doesn't start. If the run failed before the limit, Claude Desktop shows the card `Your organization's launcher on <host> didn't start Claude Code during setup`.

## A launcher that runs its own copy of Claude Code

Where a launcher on an SSH host has to run its own copy of Claude Code, such as one built into a container image, Claude Desktop accepts the version that it passed and up to 30 patch releases after it. Claude Desktop doesn't accept a pre-release build or a release that needs a newer Claude Desktop.

These versions of Claude Desktop also accept earlier releases of Claude Code:

* **20.3155.0 to 20.12914.0**: up to 13 patch releases earlier. These versions pass 2.1.358, so they accept 2.1.345 to 2.1.388. A later version of Claude Desktop can go back to 10.
* **From 19.28495.1 and before 20.3155.0**: up to 10 patch releases earlier, but none before 2.1.341. For example, a version that passes 2.1.355 accepts 2.1.345 to 2.1.385.

Claude Desktop still accepts only the version that it passed in these cases:

* A launcher on the device itself
* A device where [`sshHostProgramsPreinstalled`](https://claude.com/docs/third-party/claude-desktop/configuration#sshhostprogramspreinstalled) is `true`
* A device that gets its configuration from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)
* A device that runs a Claude Desktop version before 18.35363.0

Where the launcher runs its own copy, do the following:

* **Update the launcher's copy before devices update.** Each Claude Desktop update can raise the version that it passes. Under each release, the [Claude Desktop release notes](https://claude.com/docs/cowork/changelog.md) give the `Bundled Claude Code version`.
* **Have the launcher pass on every option and every environment variable that it receives.** Before Claude Desktop sends the first message to a release other than the one it passed, it checks that Claude Code received the `--settings` and `--managed-settings` options and that Claude Code's usage analytics are off.

If one of these checks fails, Claude Desktop stops the process and shows the card `Your organization's launcher started a different Claude Code version`, and the card's details say which check failed.

## Renew the gateway token that a launcher sets on macOS

Requires Claude Desktop 18.35363.0 or later.

When the gateway token that the launcher set expires, replies fail until the user selects **Try again**. Claude Code can renew the token itself if the gateway's address uses HTTPS:

1. In the launcher, export `CLAUDE_CODE_LAUNCHER_RUNS_API_KEY_HELPER=1`.
2. In the device's Claude Code managed settings, set [`apiKeyHelper`](https://code.claude.com/docs/en/settings-reference#apikeyhelper) to the full path of a command that prints a fresh token and nothing else, and never prompts.
3. Set permissions so that only root can change the command's file, the settings file, and the folders that hold them.

## A launcher with its own sandbox on macOS

If your launcher starts Claude Code inside your own sandbox, such as a `sandbox-exec` profile, also complete each of these tasks.

### Turn off the Claude Code sandbox

If your launcher starts Claude Code inside your own sandbox, set [`"sandbox": { "enabled": false }`](https://code.claude.com/docs/en/settings-reference#sandbox-enabled) in the device's Claude Code managed settings. Without the setting, shell commands can fail with `sandbox_apply: Operation not permitted`.

> [!WARNING]
>
> With `sandbox.enabled` set to `false`, only your sandbox confines shell commands. The setting applies to every Claude Code session on the device, so a session that starts without the launcher has no sandbox.

### Pass certificates as files

In a launcher with its own sandbox, export these variables where they apply:

* **`CLAUDE_CODE_CLIENT_CERT` and `CLAUDE_CODE_CLIENT_KEY`**: if your gateway asks for a [client certificate](https://code.claude.com/docs/en/network-config#mtls-authentication)
* **`NODE_EXTRA_CA_CERTS`**: if your gateway's certificate authority is your organization's own

### Allow what Claude Code needs

In your launcher's sandbox, allow at least the following, on top of Apple's `bsd.sb` profile and `process-fork`:

* **Run and read**: the engine that Claude Desktop passes to the launcher (a path under `~/Library/Application Support/Claude-3p/claude-code/`), `/bin/sh`, `/bin/bash` (`/bin/sh` runs it), `/usr/bin/plutil`, the user's login shell, your `apiKeyHelper` command, and the programs that users' commands need, such as `git`, each by its resolved path
* **Read**: the certificate files, `/etc/hosts`, `/Library/Application Support/ClaudeCode/`, `~/Library/Application Support/Claude-3p/local-agent-mode-sessions/`, `com.anthropic.claudecode.plist` under `/Library/Managed Preferences/`, `~/Library/Caches/claude-hostloop-plugins/`, and the owner and permissions of `/`, `/Library`, `/Library/Application Support`, and `/Library/Managed Preferences`
* **Write**: the project folder, `~/.claude`, `~/.claude.json` with its `.lock` and `.tmp.*` files, `$TMPDIR`, `/private/tmp/claude-<uid>/`, and `/private/tmp/claude-*-cwd`
* **Connect**: your gateway, and `/private/var/run/mDNSResponder` to look up its name

### Protect Claude Desktop's temporary files

Claude Desktop and macOS's developer tools also use files in the user's temporary folder, outside your sandbox. To keep Claude's commands from changing those files, add this rule to a `sandbox-exec` profile, after the rules that allow writes:

```text theme={null}
(deny file-write* (regex #"^/private/var/folders/[^/]+/[^/]+/T/(\.?com\.anthropic\.|android-setup\.|ccd-|claude-|dxt-|hlsp-|mcpb-|xcrun_db)"))
```

### Plan for what commands can reach

A launcher's `sandbox-exec` profile gives the commands that Claude runs the same access as Claude Code:

* **The certificate files**: commands can read them, so use a client certificate for that device or user alone
* **The user's Claude Code settings**: commands can change them, in `~/.claude` and `~/.claude.json`
* **The user's temporary folder**: commands can change the files that other programs keep there
* **The repository's Git configuration**: keep commands from writing `.git/config` and `.git/hooks`, and from moving `.git`, as [Claude Code's own sandbox does](https://code.claude.com/docs/en/sandbox-environments#what-the-runtime-blocks-on-its-own), which denies other paths there too. Match these by pattern, not by one full path. Commands that run `git init`, `git clone`, `git remote add`, or `git worktree add` then fail
* **The repository's Claude Code settings**: a command can add a worktree hook there, and Claude Desktop runs that hook outside your sandbox unless you set `allowManagedHooksOnly` to `true` in Claude Code's managed settings

### Turn off tools that run outside your sandbox

Claude Desktop itself runs some of Claude's tools, outside the launcher and your sandbox. These are among them:

* **The development server for the Browser pane, and the Terminal pane's tools**: add `mcp__Claude_Browser__preview_start` and `mcp__terminal` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools)
* **The pull request tools, and the tools that act on the Mac, such as showing a file in Finder**: add `mcp__ccd_pr` and `mcp__ccd_host` to `disabledBuiltinTools`
* **Worktree hooks of a repository or a user's plugin**: set `allowManagedHooksOnly` in Claude Code's managed settings. See [Turn off user hooks](https://claude.com/docs/third-party/claude-desktop/hooks.md#turn-off-user-hooks) for what else it stops
* **Users' local MCP servers**: set [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) to `false`, which also stops local servers inside your sandbox

## Troubleshoot the launcher

A session doesn't start if Claude Desktop can't use the launcher you named. Check these causes, among others:

* **The launcher file or value**: the file is missing or isn't executable, or the value doesn't follow Claude Code's [launcher value format](https://code.claude.com/docs/en/corporate-launcher#format-of-the-launcher-value)
* **The version that the launcher runs**: if the launcher runs a version that Claude Desktop doesn't accept, Claude Desktop shows a card, such as one of these:

  * **A version that starts**: Claude Desktop stops that process and shows the card `Your organization's launcher started a different Claude Code version`. The card's details name the version or versions that Claude Desktop accepts.
  * **A much older version**: that version can exit at once because it doesn't know an option that Claude Desktop passes. Claude Desktop then shows the card `Your organization's launcher didn't start Claude Code`.

  Sending another message brings the same card. Over SSH, the card's title also names the host.
* **The checks on an SSH host**: see [The version check on an SSH host](#the-version-check-on-an-ssh-host) and [A launcher that runs its own copy of Claude Code](#a-launcher-that-runs-its-own-copy-of-claude-code)
