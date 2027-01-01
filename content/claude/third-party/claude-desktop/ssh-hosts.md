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

# Prepare hosts for SSH remote sessions

> Check that a host meets the requirements for SSH remote sessions, and preinstall the programs where home directories can't run them

For an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md), Claude Desktop runs a remote server and the [Claude Code engine](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#how-a-remote-session-works) on the host. Check each host before users connect to it.

## Host requirements

Each host needs the following:

* **Operating system**: Linux or macOS on x86\_64 or arm64, or Windows on x64 or arm64. Claude Code's [system requirements](https://code.claude.com/docs/en/setup#system-requirements) also apply.
* **C library on Linux**: glibc 2.17 or later, or [musl](https://code.claude.com/docs/en/setup#alpine-linux-and-musl-based-distributions). To check, run `ldd --version` on the host.
* **Shell**: a POSIX shell, or PowerShell on Windows.
* **Git**: `git` on the path, for git features.
* **Home directory**: about 1 GB of disk space that the SSH user can write to and run programs from. A `noexec` mount doesn't work unless you [preinstall the programs](#preinstall-the-remote-server-and-claude-code-on-ssh-hosts) on a Linux host.
* **Memory**: with Claude Desktop 18.57950.2 or later, a stack limit of at least 540 KB on Linux and macOS. For Linux, also see [Hosts with memory limits](#hosts-with-memory-limits).

On a macOS host that users reach through Remote Login, keep projects out of Desktop, Documents, and Downloads. macOS closes those folders to SSH sessions unless the host's administrator [gives all remote users full disk access](https://support.apple.com/guide/mac-help/mchlp1066).

With Claude Desktop 19.28495.1 or later and Claude Code 2.1.345 or later, on a Linux host or in WSL, Claude Code can write to its own `/proc/self/mem` as it starts, to clear the inference credential from its environment. Some endpoint security tools report that write. If a tool refuses the write, the session still starts.

### SSH server

Set up the host's SSH server as follows:

* **SFTP**: turn on the SFTP subsystem. If you can't on a Linux or macOS host, see [Hosts without SFTP](#hosts-without-sftp).
* **Sessions per connection**: if devices use the [built-in SSH client](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#choose-the-ssh-client), allow several sessions on one connection. If `sshd_config` sets `MaxSessions 1`, raise the limit, for example to OpenSSH's default of 10, or [use the OpenSSH client](#hosts-that-allow-one-session-per-connection).
* **Key exchange**: offer `ecdh-sha2-nistp521` on the host and on any jump host. To check, run `ssh -S none -o KexAlgorithms=ecdh-sha2-nistp521 <host>` in a terminal on a device, with the name of the host or the jump host, and with `-p <port>` if its port isn't 22. If you see `no matching key exchange method found`, add `ecdh-sha2-nistp521` to the server's `KexAlgorithms` setting and reload the SSH server. From January 4, 2027, Claude Desktop doesn't support servers that offer only `diffie-hellman-*` key exchanges, and can stop connecting to them.
* **Forwarding**: the server doesn't need to allow TCP, Unix socket, agent, or X11 forwarding. A `ProxyJump` host must allow TCP forwarding to the SSH port of the session's host.
* **Windows hosts**: use Microsoft's OpenSSH Server. With other SSH servers, the engine doesn't survive a dropped connection.

### Sandbox packages

If your policy has a [sandbox](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#sandbox-status-on-the-remote-host), or the host's managed settings [turn one on](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#sandbox-from-the-host%E2%80%99s-managed-settings), [install `bubblewrap` and `socat`](https://code.claude.com/docs/en/sandbox-setup#set-up-linux-and-wsl2) on Linux hosts. If either is missing, Claude Code's sandbox can't start, and shell commands run outside it unless a setting [requires the sandbox](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#a-required-sandbox-isn%E2%80%99t-available).

[Check the host](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#user-namespaces) before you install them. If the host doesn't allow user namespaces, or maps your users' logins to a confined SELinux user, installing both can make every sandboxed shell command fail.

### Network access

The host must reach your inference endpoint and, if configured, your OTLP collector. Unless you disabled telemetry, the engine on the host also reports to the [same Anthropic hosts](https://claude.com/docs/third-party/claude-desktop/telemetry.md) as a local Code session. Blocking those Anthropic hosts doesn't affect the session.

Allow `downloads.claude.ai` according to the installer that your devices use:

* **Regular installer**: devices must reach the address. The host downloads the Claude Code engine from it when it can. Otherwise, the device downloads the engine and uploads it to the host.
* **[Offline installer](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#ssh-remote-sessions-with-the-offline-installer)**: devices don't need the address for Linux x64 and arm64 hosts, but still need it for other hosts.

### Files on the host

Claude Desktop and the Claude Code engine write the following into the SSH user's home directory on the host.

| Path on the host | Contents |
| - | - |
| `~/.claude/remote/srv/<version>/` | The remote server |
| `~/.claude/remote/ccd-cli/` | The Claude Code engine |
| `~/.claude/remote/run/<id>/` | The server's socket, token, and log |
| `~/.claude/remote/plugins/<id>/` | Plugins synced from the device |
| `~/.claude/remote/session-folders/` | The remote server's record of the folders that sessions have worked in |
| `~/.claude/uploads/<session-id>/` | Files the user attached to a message. Not removed when the session ends |
| `~/.ccd/t/` | Claude Code's temporary files, such as pasted images and background task output, on a Linux or macOS host where Claude Code can't use its own folder in the host's temporary directory. A restart of the host doesn't clear this folder |
| `~/.cache/claude-cli-nodejs/` on a Linux host, `~/Library/Caches/claude-cli-nodejs/` on a macOS host, `%LOCALAPPDATA%\claude-cli-nodejs\Cache\` on a Windows host | Claude Code's MCP server logs |
| `~/.claude/` and `~/.claude.json` | Claude Code's own data, including session transcripts. See [Data storage](https://claude.com/docs/third-party/claude-desktop/data-storage.md) |

Claude Code and the programs that it starts, such as MCP servers, can write elsewhere in the home directory too.

## Hosts with restrictions

If a host logs or restricts SFTP, or restricts SSH sessions or memory, check what changes for remote sessions on that host.

### Hosts without SFTP

A remote session can start on a Linux or macOS host where SFTP is turned off or doesn't work. The session needs at least the following, or [setup fails](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#setup-on-the-host-fails-after-ssh-connects):

* **On the device**: Claude Desktop 3.1623.0 or later, connecting with [the OpenSSH client](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#choose-the-ssh-client). The built-in client needs SFTP.
* **On the host**: a POSIX shell with `sh` and the standard Unix tools, a Base64 decoder (`base64` or `openssl`), and a SHA-256 tool (`sha256sum`, `shasum`, or `openssl`).

These features are off without SFTP:

* Image and document previews
* File attachments
* The Changes pane
* Plugins that Claude Desktop copies from the device
* [File downloads](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#file-downloads-from-the-remote-host), except text files up to 1 MiB. The download option is missing, or fails with `Couldn't download <name>`

With Claude Desktop 4.23118.0 or later, some connections from Windows devices don't use the host's SFTP service for these features. On those connections, the features can keep working for up to seven days after SFTP is turned off or stops working, or longer on a connection that stays open.

> [accordion] Restore the features that need SFTP
>
> The user sees a notice such as "Image and document previews, file attachments, the Changes pane, and your computer's plugins are off." Match the notice's second sentence:
>
> * **"turn on SFTP"**: enable `Subsystem sftp` in the server's `sshd_config`, and reload the SSH server.
> * **"see why SFTP doesn't start"**: in a terminal on the device, run `sftp` with the same host to see what stops it, then fix that on the host.
> * **"let SFTP reach your home folder"**: set up the SSH server so that SFTP sees the home directory at the same path as the login shell does.
> * **"refused the second sign-in"**: the host refused the sign-in for file transfer, for example because the user entered the same one-time code twice. If this happens each time, use a sign-in method that needs no prompt, such as a key held by the SSH agent.
>
> Then have the user quit and reopen Claude Desktop and start a new session.

### Hosts that log or limit SFTP

To record which files a remote session reads or writes, audit file access on the host itself, for example with `auditd` on Linux. The host's SFTP log doesn't show every file, and options on the `Subsystem sftp` line in the host's `sshd_config`, such as `-R` for read-only access, don't limit all of a session's file access:

* **Claude Code**: Claude Code reads and edits files on the host directly.
* **Claude Desktop**: the app can list and read files on the host without the host's SFTP service.
* **Claude Desktop 4.23118.0 or later on Windows devices**: if the device connects with its OpenSSH client and the login asks for a one-time code or a PIN, the app can also transfer files, such as attachments, without the host's SFTP service.

If a Windows device connects with the app's [built-in SSH client](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#prepare-windows-devices-for-the-openssh-client) instead, those transfers go through the SFTP service. The built-in client supports [less of the user's SSH configuration](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#ssh-configuration-on-the-device).

### Hosts that allow one session per connection

If a host's `sshd_config` sets `MaxSessions 1`, devices can connect only with their OpenSSH client. macOS and Linux devices use that client by default, and need Claude Desktop 3.1623.0 or later. On Windows devices, [use the OpenSSH client for every host](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#prepare-windows-devices-for-the-openssh-client).

* **More sign-ins**: a device signs in at least twice each time it connects or reconnects. Expect at least one more sign-in for each terminal tab, and for each session in which the user runs commands that start with `!`.
* **One-time codes**: if the host asks for a one-time code, users get a prompt at each sign-in for a connection or a terminal tab. Commands that start with `!` fail on that host, so have users run commands in a terminal tab.
* **`no more sessions` in the SSH server's log**: this line appears when a macOS or Linux device detects the limit, and can recur. You don't need to act on it.

### Hosts with memory limits

With Claude Desktop 18.57950.2 or later, Claude Code may fail to start on a Linux host where `vm.overcommit_memory` is `2`, or at some `ulimit -d` values under 7 GB.

Where `vm.overcommit_memory` is `2`, Claude Desktop sets `BUN_JSC_structureHeapSizeInKB=524288` so that Claude Code reserves less memory. A [launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) on that host must pass the variable on. If the launcher runs its own copy of Claude Code or locates Claude Code itself, set the variable in the launcher before you update that copy.

## Preinstall the remote server and Claude Code on SSH hosts

By default, Claude Desktop runs the [remote server](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#how-a-remote-session-works) and Claude Code from each SSH user's home directory. Preinstall them if your hosts don't run programs from there, for example under a `noexec` mount or an application allowlist, or if your policy has root install programs.

With `sshHostProgramsPreinstalled` set to `true`, Claude Desktop uploads neither program and runs both from `/usr/libexec/claude-desktop-ssh`, a folder on the host that root owns. The key requires Claude Desktop 6.6395.0 or later (6.6395.1 or later on a Mac).

Plan for these effects before you turn the key on:

* **Refused hosts**: Claude Desktop refuses hosts that aren't Linux, and Linux hosts that have no version that it accepts. A remote server that already runs on a refused host keeps running, with the work under it, and a device with the key on can't connect to it.
* **Versions**: Claude Desktop 19.39161.1 or later also [accepts older copies](#install-new-versions-before-devices-update). Earlier versions need exactly one version of each program. Claude Desktop starts Claude Code with its background updates turned off.
* **Home directories**: the home directory must still be writable. It holds the remote server's [socket, token, and log](#files-on-the-host), uploaded files, and synced plugins with their programs. A `noexec` mount or an allowlist can stop the plugins' programs from running.
* **Saved sessions on Amazon Bedrock**: users can't [resume a session that is saved on the host](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#resume-a-session-that-is-saved-on-the-host) with `/resume`.
* **Other code on the host**: the key doesn't restrict other code that runs under the SSH user's account, so it isn't a security boundary against that account.

### Install the remote server and Claude Code on a host

Download the programs on a Linux machine that has `curl`, `gpg`, `zstd`, and `jq` and can reach `downloads.claude.ai`. The hosts don't need to reach that address.

**1. Find the two versions**

In the [Claude Desktop release notes](https://claude.com/docs/cowork/changelog.md), find the release that your devices will run. Note its `Bundled Claude Code version` and its `SSH helper version`, which is the remote server's version.

**2. Download both programs**

To choose the builds, run `uname -m` and `ldd --version` on a host. Then fill in the two versions, and run these commands in a terminal on the Linux machine, in an empty folder:

```bash theme={null}
HELPER="<SSH helper version>"
HELPER_BUILD=linux-amd64   # linux-arm64 where uname -m prints aarch64; glibc and musl hosts take the same build
CODE="<Claude Code version>"
CODE_BUILD=linux-x64       # linux-arm64 on aarch64; linux-x64-musl or linux-arm64-musl where ldd --version names musl
curl -fsSL -o helper-manifest.json "https://downloads.claude.ai/claude-ssh-releases/$HELPER/manifest.json"
curl -fsSL -o claude-ssh.zst "https://downloads.claude.ai/claude-ssh-releases/$HELPER/$HELPER_BUILD/claude-ssh.zst"
zstd -d claude-ssh.zst -o server
curl -fsSLO "https://downloads.claude.ai/claude-code-releases/$CODE/manifest.json"
curl -fsSLO "https://downloads.claude.ai/claude-code-releases/$CODE/manifest.json.sig"
curl -fsSL -o claude "https://downloads.claude.ai/claude-code-releases/$CODE/$CODE_BUILD/claude"
```

**3. Check the downloads**

[Verify Anthropic's signature](https://code.claude.com/docs/en/setup#verify-the-manifest-signature) on Claude Code's `manifest.json`. Then compare all three files with the manifests, in the same folder:

```bash theme={null}
jq -r --arg b "$HELPER_BUILD" '.platforms[$b] | "\(.checksum)  claude-ssh.zst\n\(.binarySha256)  server"' helper-manifest.json | sha256sum -c
jq -r --arg b "$CODE_BUILD" '.platforms[$b] | "\(.checksum)  claude"' manifest.json | sha256sum -c
sha256sum server claude
```

The commands print `claude-ssh.zst: OK`, `server: OK`, and `claude: OK`, then the checksums of `server` and `claude`. Keep those two checksums. The remote server's manifest isn't signed, so its checksums show only that your copies match what `downloads.claude.ai` served.

**4. Install the files**

Copy `server` and `claude` to a folder on the host that only root can write. As root in that folder, set `HELPER` and `CODE` to the same two versions, and run these commands:

```bash theme={null}
P=/usr/libexec/claude-desktop-ssh
install -d -m 0755 -o root -g root "$P" "$P/srv" "$P/srv/${HELPER:?}" "$P/ccd-cli"
install -m 0755 -o root -g root server "$P/srv/${HELPER:?}/server"
install -m 0755 -o root -g root claude "$P/ccd-cli/${CODE:?}"
```

If the host has an application allowlist, add both installed files to it.

**5. Check the result**

Sign in to the host as one of your SSH users, start `sh`, set `HELPER` and `CODE` again, and run these commands:

```bash theme={null}
P=/usr/libexec/claude-desktop-ssh
stat -c '%U:%G %a %n' / /usr /usr/libexec "$P" "$P/srv" "$P/srv/${HELPER:?}" "$P/srv/${HELPER:?}/server" "$P/ccd-cli" "$P/ccd-cli/${CODE:?}"
sha256sum "$P/srv/${HELPER:?}/server" "$P/ccd-cli/${CODE:?}"
```

Check the output. If a line differs from the following, run neither file. [Correct the file or folder](#correct-a-wrong-file-or-folder), and then start this step again.

* Every `stat` line starts with `root:root` and shows mode `755` or `555`. A stricter mode on `/`, `/usr`, or `/usr/libexec` is fine as long as SSH users can enter the folder.
* The two checksums equal the ones that you kept.

Once every line matches, run both programs in the same terminal:

```bash theme={null}
"${P:?}/srv/${HELPER:?}/server" --version
"${P:?}/ccd-cli/${CODE:?}" --version
```

Each command prints the version that you set in `HELPER` or `CODE`.

#### Conditions for the installed files

Check these conditions for `/usr/libexec/claude-desktop-ssh` yourself, because Claude Desktop doesn't find every fault. If one isn't met, users can get the card [Ask your admin to check Claude's installation](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#ask-your-admin-to-check-claude%E2%80%99s-installation).

* **Owner and mode**: root owns both files and every parent folder, and no group or other account can write to any of them. SSH users can enter the folders, and can read and run both files.
* **Kind of file**: both are regular files with no setuid bit, setgid bit, or file capabilities. Neither the folder nor anything inside it is a symbolic link.
* **Name**: the remote server sits in a folder named for its version, and the Claude Code file is named for its version.
* **File system**: the folder is on the machine's own disk or in the container's image, not on a network share. Where SSH logins start in a container, install the files in that container's image.

Keep both files exactly as you downloaded them, and turn off any packaging step that strips or rewrites programs.

On every host, let SSH users run `/bin/sh`, and `stat` and `readlink` from `/usr/bin` or `/bin`. That `stat` must accept the `-c` option, as the one in GNU coreutils does.

> [accordion] Correct a wrong file or folder
>
> To correct a wrong owner, mode, or checksum, work as root in a terminal on the host:
>
> * **A file**: delete the file and repeat **Install the files**. After `chown` or `chmod` alone, another account that opened the file for writing while the owner or mode was wrong can still change the file's contents.
> * **`/usr/libexec/claude-desktop-ssh` or a folder inside it**: note the versions that the folder holds, delete the folder, and install each of those versions again.
> * **A folder above `/usr/libexec/claude-desktop-ssh`**: if root doesn't own the folder, or another account can write to it, treat the host as compromised.
>
> After you replace a file or folder:
>
> 1. Repeat **Check the result**.
> 2. [List what still runs from the folder](#remove-old-versions).
> 3. As root, end each program whose line ends in `(deleted)`, for example with `kill`. This also ends the work that runs under that program. Leave the other programs running.

### Turn on sshHostProgramsPreinstalled

Deliver the key through device management, starting with one pilot device. Claude Desktop ignores the key in the local configuration, a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md)'s response, and the Enterprise Admin Console.

> [!WARNING]
>
> Turning the key on or off interrupts running work, and Claude Desktop can apply the key without a restart. Deliver the change when no work runs on the hosts, overnight runs included, and tell users first.
>
> The first time a device with the key on connects to a prepared host, Claude Desktop ends the remote server that it started from the home directory, and the work under that server. A turn in progress is cut off, and users can resume the conversation afterward.

**1. Prepare the device and its hosts**

Check that the device runs [a version that supports the key](#preinstall-the-remote-server-and-claude-code-on-ssh-hosts), because a version that doesn't recognize the key [can turn off other settings](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize). Then [decide whether to hold the device's updates](#install-new-versions-before-devices-update), and install the programs for its version on the hosts.

**2. Set the key**

Set `sshHostProgramsPreinstalled` to `true` in the [machine-level profile or policy](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration), together with your other Claude Desktop keys. A profile or policy that sets only this key leaves the local configuration in force, but [changes other behaviors on the device](https://claude.com/docs/third-party/claude-desktop/mdm.md#what-a-profile-or-policy-changes-on-a-device).

* **Windows devices**: write a `REG_DWORD` of `1`. Move any keys in user policy (`HKCU`) to machine policy (`HKLM`) first, because a value in machine policy makes Claude Desktop ignore user policy entirely.
* **Linux devices**: if the configuration file is a JSON export, [use the nested keys](#linux-devices-with-an-exported-file).
* **Hosts with a [corporate launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) in `processWrapper`**: these hosts need both programs too. Set `claudeCodeProcessWrapperEnabled` to `true` in the same profile or policy, and in your bootstrap response or the Enterprise Admin Console if you use one. Otherwise, new sessions can [start without the launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md#devices-that-skip-the-corporate-launcher).

**3. Confirm that the key is on**

Have the user quit and reopen Claude Desktop and connect to a host. With the key on, `ssh.log` in the device's [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) contains `two programs preinstalled on SSH hosts`.

Look for that line on each device, not only on the pilot device. If Claude Desktop can't read a device's policy, it can upload both programs to home directories as it does without the key.

> [accordion] Linux devices with an exported file
>
> If `/etc/claude-desktop/managed-settings.json` is a [JSON export](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#the-linux-configuration-file) from the in-app configuration window, it has a `$schemaVersion` key. Add each of these keys yourself at its nested place, inside the existing object if the file has one:
>
> * `codeSurface.sshHostProgramsPreinstalled`
> * `autoUpdate.disabled`, for `disableAutoUpdates`
> * `workspace.claudeCodeProcessWrapperEnabled`, for hosts with a launcher
>
> A key at the top level of an export makes Claude Desktop ignore every nested setting, the connection included.

> [accordion] Turn the key off
>
> Set the key to `false`, and have users quit and reopen Claude Desktop. Claude Desktop then puts both programs in home directories again, so it can't use hosts that don't run programs from there. If you held updates only for this key, release them.

### Install new versions before devices update

With Claude Desktop 19.39161.1 or later, you can leave device updates on if you [install each release's programs](#install-the-remote-server-and-claude-code-on-a-host) on every host soon after the release. Don't skip a release, because a few releases together can put a host's copy of Claude Code too far behind the device's own. Install the programs beside the old versions, because devices that haven't updated yet still need those.

Where a host lacks a device's own version of a program, Claude Desktop runs the newest older one that it accepts:

* **Claude Code**: a version whose last number is up to ten below the device's own, but nothing before 2.1.347. Claude Desktop 20.3155.0 through 20.12914.0 accept a wider range, 2.1.347 through 2.1.358. Plan for ten in later releases
* **The remote server**: one that shipped with a Claude Code version in that range

A host needs an accepted version of both programs. Without it, the device can't connect to the host or reach work that already runs on it.

> [!WARNING]
>
> Until you install the new programs, a host can lack fixes that your devices already have, security fixes included. A release with an urgent fix can stop accepting older copies, so install that release's programs at once.

#### Hold device updates

Hold updates if your hosts must run the same versions as your devices, or if devices run a version earlier than 19.39161.1. If a device updates before a host has programs that the new release accepts, the device can't connect to that host or reach work that already runs on it. You can't install a release's programs ahead of the release.

To hold updates, set [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) to `true` and [distribute new releases yourself](https://claude.com/docs/third-party/claude-desktop/updates.md#disable-auto-update). Claude Desktop then fetches no updates, security fixes included, until you distribute them.

* Put every other [app-behavior key](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence) that your devices use, such as a proxy key or `claudeCodeProcessWrapperEnabled`, in the same profile or policy.
* If you use a bootstrap server or the Enterprise Admin Console, set `disableAutoUpdates` there too.
* Have each user restart Claude Desktop once after the hold arrives, because an update that is already downloaded can still install. Prepare the hosts for the version that then runs.
* On Linux devices, also [hold updates from apt](https://claude.com/docs/third-party/claude-desktop/telemetry.md#auto-updates). For the Microsoft Store package, hold updates in the Store.

For each new release:

1. [Install and check its two programs](#install-the-remote-server-and-claude-code-on-a-host) on every host, beside the old versions.
2. Update one pilot device for each operating system, and have each pilot user start a session on each kind of host.
3. Update the other devices.

### Remove old versions

Keep old versions in `/usr/libexec/claude-desktop-ssh` until every device has updated and nothing runs from the old files. To list what still runs from the folder, run this command as root on the host:

```bash theme={null}
ls -l /proc/[0-9]*/exe 2>/dev/null | grep /usr/libexec/claude-desktop-ssh/
```

Claude Desktop doesn't remove the copies that it put in `~/.claude/remote/srv/` and `~/.claude/remote/ccd-cli/` before you turned on `sshHostProgramsPreinstalled`. To remove them, wait until every device that connects to the host has the key on and no work still runs from the copies. Then have each SSH user remove their own copies. Don't delete them as root.
