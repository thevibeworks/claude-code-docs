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

# Configure the SSH client on users' devices

> Choose or pin the SSH client that Claude Desktop uses for remote sessions, and see how it applies SSH configuration and host keys

Claude Desktop connects to the host of an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) through the device's OpenSSH client or the app's built-in SSH client.

> [!NOTE]
>
> For Windows devices, also see [Prepare Windows devices for SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md).

## Device requirements

Each device needs the OpenSSH client (`ssh` and `ssh-keygen`). To make the connection, the client must be OpenSSH 7.6 or later, and Windows devices need [a newer version](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#check-the-client-version).

Unless you [pin an installation](#pin-an-openssh-installation), Claude Desktop runs the first `ssh` on the user's `PATH`. On macOS and Linux, [it can also run `/usr/bin/ssh`](#when-claude-desktop-runs-the-system-ssh).

### Allow the sign-in helper

With Claude Desktop 4.16336.0 or later on macOS and Linux, `ssh` shows its prompts through a helper program in the app. If you use an application allowlist, let Claude Desktop and `ssh` start the helper:

* **macOS**: allow `Claude.app/Contents/Helpers/claude-ssh-askpass`.
* **Linux**: allow `claude-ssh-askpass` in the `resources` folder of the app's installation.

Without the helper, the app can't ask the user to trust a host key that isn't on record, and `ssh` refuses that host.

### Wrapper scripts for ssh

If you put a wrapper script first on the `PATH` or name one in `sshClientPath`, check the rule for your platform:

* **macOS and Linux**: with Claude Desktop 4.16336.0 or later, the script must leave `ssh`'s standard error untouched, or [sign-ins that need a prompt fail](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#claude%E2%80%99s-ssh-sign-in-helper-isn%E2%80%99t-working-on-this-computer).
* **Windows**: the program must be an `.exe` file. Claude Desktop doesn't run a `.bat`, `.cmd`, or `.ps1` wrapper.

## Choose the SSH client

On macOS and Linux, the device's OpenSSH client is the default, so authentication uses the Kerberos (GSSAPI), certificate, and `ssh_config` support of your own OpenSSH build. On Windows, [the default depends on the host](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#prepare-windows-devices-for-the-openssh-client).

To use one client for every host, set [`sshTransport`](https://claude.com/docs/third-party/claude-desktop/configuration#sshtransport) (Claude Desktop 1.52386.0 or later). A change applies to new connections, and connected sessions keep their client.

| Value | Client that makes the connection |
| - | - |
| Unset or `auto` | The platform's default |
| `system-openssh` | The device's OpenSSH client |
| `builtin` | The built-in client, which the app also calls the built-in library |
| Any other value, such as a misspelling | The built-in client |

With `builtin`, the app still runs the device's OpenSSH tools to evaluate the user's SSH configuration, look up host keys, and run the session's terminal.

The app also uses the built-in client in these cases, and in [further cases on Windows](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#when-windows-devices-use-the-built-in-client):

* **The device can't start the OpenSSH client**: if `sshTransport` is unset or `auto` and `sshClientPath` is unset, the built-in client makes every connection until Claude Desktop restarts.
* **Claude Desktop is installed from the Microsoft Store**: the built-in client connects unless `sshTransport` is `system-openssh`.

> [accordion] Use the OpenSSH client with the Microsoft Store app
>
> With `system-openssh`, the Microsoft Store app can't ask for a password, a one-time code, or a key passphrase. Use a sign-in method that needs no prompt, such as a key held by the SSH agent.
>
> The app also can't ask about a host key that isn't on record, so have users connect to each host once from a terminal before they add it in the app.

### Pin an OpenSSH installation

Set [`sshClientPath`](https://claude.com/docs/third-party/claude-desktop/configuration#sshclientpath) (Claude Desktop 1.46388.1 or later) to the absolute path of the `ssh` program. For Windows, first [check which clients you can name](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#check-the-client-version).

Set the key everywhere you manage settings. A bootstrap server or the Enterprise Admin Console that leaves the key out cancels the value from device management. From a bootstrap server, return each platform's path only to devices of that platform.

* **A program that can't be used**: if the pinned program is missing, or on macOS and Linux can't be run, SSH connections fail. Claude Desktop never runs another `ssh` program in its place. On Windows, if the program exists but can't be started, the built-in client can still make the connection.
* **Other OpenSSH tools**: Claude Desktop takes `ssh-keygen` and `ssh-add` from the pinned program's directory when they exist there. Otherwise, it takes `ssh-keygen` from the user's `PATH`, and `ssh-add` from the operating system's own OpenSSH or else the `PATH`.

> [accordion] When Claude Desktop runs the system ssh
>
> While `sshClientPath` is unset, Claude Desktop on macOS and Linux also runs `/usr/bin/ssh` in cases such as these:
>
> * **The first `ssh` on the `PATH` is a script**: the script makes the connection, and `/usr/bin/ssh` runs the commands, file transfers, and terminals on that connection.
> * **macOS denies the first `ssh` access to the local network**: this can happen to an `ssh` that isn't Apple's. Claude Desktop 2.9939.2 or later then connects with `/usr/bin/ssh`, and uses that program's authentication and `ssh_config` support. If the first `ssh` is a script, the script doesn't run for that connection.
> * **The device is a Mac**: `/usr/bin/ssh` reads the user's SSH configuration, without making a connection.

## SSH configuration on the device

Claude Desktop applies the host's entry in the user's `~/.ssh/config`:

* **OpenSSH client**: `ssh` reads the entry itself, so settings such as `ProxyJump`, certificate host keys, and GSSAPI authentication apply. The app still connects only to the resolved hostname that passed `sshHostAllowlist`. If an identity file has a passphrase, the app asks for it once the host's key is verified.
* **Built-in client**: the hostname, port, user, identity file, SSH agent, and `ProxyCommand` apply. The app skips an identity file that has a passphrase, so load that key into the SSH agent or use an unencrypted key.

For hosts behind a bastion, configure a `ProxyJump` or `ProxyCommand`. `ProxyJump` [works only with the OpenSSH client](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#host-needs-the-openssh-client).

### Host key checks with the OpenSSH client

Distribute your host keys or a host certificate authority to devices, so that each host's key is on record before users connect. OpenSSH's own host key checking applies:

* **A key that isn't on record**: where the app can show a prompt, it shows the fingerprint and asks the user whether to trust the key, unless the user's own SSH configuration accepts new keys without asking. The app records a trusted key in the user's `known_hosts` file.
* **A key that differs from the one on record**: the key is refused, whatever the entry's `StrictHostKeyChecking` says, unless another SSH setting that applies to the host turns that check off, such as `NoHostAuthenticationForLocalhost yes` for a host on a loopback address.

### Refuse unknown host keys

With the OpenSSH client, you can stop the app from asking users to trust a key that isn't on record:

1. Distribute the host keys in the client's system-wide `known_hosts` file, such as `/etc/ssh/ssh_known_hosts`, or distribute a host certificate authority.
2. Set `StrictHostKeyChecking yes`, for example under `Host *`, in the client's system-wide configuration file, such as `/etc/ssh/ssh_config`. That file also governs other uses of the client, such as `git` over SSH.

Where the setting applies, `ssh` refuses a host whose key it can't verify. The user sees a "Couldn't connect to" message, with [SSH host key verification failed](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#ssh-host-key-verification-failed) under **View details**.

A user can override the setting. `ssh` also accepts a key that the user adds to their own `known_hosts` file.

### Host key checks with the built-in client

Have users connect once from a terminal before they add a host in the app. The built-in client needs the host's key in the device's `~/.ssh/known_hosts` as a plain entry. It doesn't prompt to accept a new key, and doesn't evaluate `@cert-authority` entries.

* **Unchecked hosts**: a host connects with its key unchecked when its entry sets `StrictHostKeyChecking no`, sets `UserKnownHostsFile` to `none` or `/dev/null`, and sets no `RevokedHostKeys`. The app shows no password or one-time code prompt for that host, so users need a key or the SSH agent to sign in.
* **Hosts reached through a `ProxyCommand`**: these hosts get the same check as a host reached directly. Before Claude Desktop 2.9939.0, the built-in client skipped host key verification for them.

### Connection timeouts

A connection times out after 30 seconds by default. With the OpenSSH client, a route through a jump host or a `ProxyCommand` can get more time. If a route is always slow, or times out while the user types or approves a sign-in, set a `ConnectTimeout` in the host's entry that leaves enough time.

### SSH settings that stay off

With either client, the connection that carries the session leaves these settings off, whatever the host's entry in `~/.ssh/config` says:

* **Forwarding**: `ForwardAgent`, `ForwardX11`, `Tunnel`, `LocalForward`, `RemoteForward`, and `DynamicForward`.
* **Kerberos delegation**: `GSSAPIDelegateCredentials`. The host doesn't receive the user's Kerberos ticket over this connection, even where the entry says `GSSAPIDelegateCredentials yes`. A `ProxyJump` host is reached by a separate `ssh`, which applies the jump host's own entry.
* **Commands**: `RemoteCommand` and `LocalCommand`.

The session's terminal runs its own `ssh` when it can't use that connection, and whenever the built-in client makes the connection. In Claude Desktop 4.16336.0 or later, that `ssh` leaves all of these settings off too. In earlier versions, it applies the entry's forwarding, Kerberos delegation, and `LocalCommand` settings, so `ForwardAgent yes` forwards the user's SSH agent to the host.
