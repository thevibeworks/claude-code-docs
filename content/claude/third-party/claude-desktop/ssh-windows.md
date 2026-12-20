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

# Prepare Windows devices for SSH remote sessions

> Set up Microsoft OpenSSH, Git for Windows, or a per-user OpenSSH client for SSH remote sessions from Windows devices

A Windows device connects to the host of an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) through an OpenSSH client or Claude Desktop's built-in SSH client. The [settings for the SSH client](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md) apply to Windows devices too.

## Prepare Windows devices for the OpenSSH client

With Claude Desktop 4.16336.0 or later, a Windows device uses its OpenSSH client for new hosts by default. Hosts that the device already connects to [stay on the built-in client](#when-windows-devices-use-the-built-in-client). Earlier versions default to the built-in client for every host.

1. Choose a client with [`sshTransport`](https://claude.com/docs/third-party/claude-desktop/configuration#sshtransport):
   * **OpenSSH for new hosts and new PCs**: leave the key unset.
   * **OpenSSH for every host**: set the key to `system-openssh`.
   * **The built-in client for every host**: set the key to `builtin`. If `sshClientPath` starts with `%LOCALAPPDATA%\`, remove `sshClientPath`, or SSH connections fail.
2. Unless you chose `builtin`, check the [OpenSSH client requirements](#openssh-client-requirements-on-windows) and decide whether to allow [saved passwords](#saved-passwords).
3. If you set `sshTransport`, [deliver the setting](#deliver-the-sshtransport-setting).

### Deliver the sshTransport setting

If you use a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) or the Enterprise Admin Console, set your `sshTransport` and `sshClientPath` values there, not only in the registry. An available bootstrap response or the console's configuration replaces both registry values, even if it leaves the keys out.

Values from the server or the console also reach the macOS and Linux devices that it serves. On those devices, `builtin` switches to the built-in client, and a Windows path in `sshClientPath` makes SSH connections fail.

* **Bootstrap server**: return values that are meant for Windows only to Windows devices. If a response leaves out one of these keys and the registry sets it, Claude Desktop 4.29.0 or later writes `the device profile sets` and the key's name to `ssh.log` in the [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives).
* **Enterprise Admin Console**: a client that isn't Microsoft's, or a path that starts with `%LOCALAPPDATA%\`, doesn't connect when it comes from the console. See [Devices that move to an admin console organization](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#devices-that-move-to-an-admin-console-organization).

An open app applies an `sshTransport` change in the registry at its next configuration check. From a bootstrap server or the console, an open app applies a new value only if it is `builtin`, once two configuration checks in a row return it. Other values apply, at the latest, once the app has been reopened and has downloaded the configuration.

To apply a change at once on a Windows device, have the user quit and reopen Claude Desktop, because a connected host keeps its client until the connection drops, which can take days. The reopened app can [fail to rejoin the engine](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#reconnect-to-a-running-session), and a turn that still runs on the host is then cut short.

Going back to `builtin` undoes nothing that was written while the OpenSSH client was in use. Saved passwords, new entries in the user's `known_hosts` file, and [tightened access lists on key files](#check-key-files) stay.

## OpenSSH client requirements on Windows

The device needs a usable OpenSSH client, and your security software has to let that client run.

### Check the client version

Unless you set [`sshClientPath`](https://claude.com/docs/third-party/claude-desktop/configuration#sshclientpath), a usable client is Microsoft OpenSSH (Win32-OpenSSH) 9.4 or later.

1. Signed in as the user, run `ssh -V` in a Command Prompt window. Look for a version that starts with `OpenSSH_for_Windows_` and is 9.4 or later.
2. If you see anything else, run `ssh.exe -V` in `%SystemRoot%\System32\OpenSSH`, and then in `%ProgramFiles%\OpenSSH`. Claude Desktop uses the first usable client on the `PATH`, then in those folders in that order.

If you set `sshClientPath`, check that program instead. With `sshTransport` set to `system-openssh`, the program can also be [a client that isn't Microsoft's](#use-the-openssh-client-of-git-for-windows).

### Install a usable client

If a device has no usable client, install one:

1. Add the **OpenSSH Client** optional feature in Windows and install pending Windows updates, or install [Microsoft's newer build](https://learn.microsoft.com/en-us/troubleshoot/windows-server/system-management-components/upgrade-in-box-openssh-to-latest-openssh-release).
2. Check the version again, then have the user quit and reopen Claude Desktop.
3. To [move the hosts that the device already uses](#move-a-host-to-the-openssh-client) to the new client, set `sshTransport` to `system-openssh`.

### Allow the programs in application control

Allow these programs in your application control policy:

* **The OpenSSH client**: allow the `ssh.exe` that the [version check](#check-the-client-version) found, and the `ssh-keygen.exe` beside it.
* **Claude Desktop's sign-in helpers**: allow `claude-ssh-askpass.exe`, `claude-ssh-broker.exe`, and `claude-ssh-proxy.exe` by their publisher, `Anthropic, PBC`, because their folder changes with each update. Let the rule match any product name and any file version.

If [Windows refuses to start the helpers](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#this-computer-won%E2%80%99t-start-claude%E2%80%99s-ssh-sign-in-helper), `ssh` can't show its prompts, and it refuses a host whose key isn't on record.

### Allow the programs in firewalls and endpoint security

Allow `ssh.exe` outbound wherever you allow Claude Desktop. If `ssh.exe` starts but can't reach the network, its connections fail or time out, and the built-in client doesn't take over. The error points to the network or the host, not to `ssh.exe`.

Until you can allow `ssh.exe`, [set `sshTransport`](#deliver-the-sshtransport-setting) to `builtin` for Windows devices only. The session's terminal stays blocked, because it runs `ssh.exe` with either client.

If your security software blocks a sign-in helper after a Claude Desktop update, see [Endpoint security software](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#endpoint-security-software).

### Check key files

`ssh` ignores a private key file that any account but the user, SYSTEM, or Administrators can read. After a sign-in fails because of such a file, Claude Desktop tightens the file's access list where it can, and connects again. `ssh.log` records the list before and after.

> [accordion] PuTTY key files (.ppk)
>
> `ssh` doesn't read `.ppk` files. If a connection's identity file in the app is a `.ppk` file, Claude Desktop 18.35363.0 or later gives `ssh` a copy in OpenSSH format, unless that file keeps the host [on the built-in client](#when-windows-devices-use-the-built-in-client).
>
> Claude Desktop keeps the copy in the `ssh\ppk-keys` folder of its [application-data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) for as long as a saved connection names the `.ppk` file. Only the user, SYSTEM, and Administrators can open the copy. If the key has a passphrase, the copy is encrypted with the same passphrase. Otherwise, the copy isn't encrypted.
>
> In these cases, Claude Desktop doesn't convert the key. Export it in OpenSSH format, and have the user select the exported file as the connection's identity file.
>
> * The key has no passphrase, and its file is on a network share, on a different drive from the application-data directory, or encrypted by Windows.
> * Only `~/.ssh/config` names the file.
> * The device runs a version of Claude Desktop before 18.35363.0.

### Check SSH configuration files

Connections fail if `ssh` rejects the user's `~/.ssh/config`. To test the file, run `ssh -G build01.corp.example.com` with your own host, as the user in a Command Prompt window. Use the client's full path if it isn't the first `ssh` on the `PATH`. If `ssh` accepts the file, it prints the host's settings.

## Sign-ins with the OpenSSH client on Windows

With the OpenSSH client, a Windows device signs in at least twice each time it connects or reconnects, and once more for each terminal. A Windows host needs at least one more sign-in each time.

* **Login limits**: the sign-ins stay open together, so leave room for them in any per-user login limit on the host.
* **Load balancers and round-robin DNS**: send all connections from one device to the same machine.
* **Prompts**: Claude Desktop repeats a typed password or key passphrase for the other sign-ins of that connection. A host that asks for a one-time code, a push approval, or a security key touch asks again at each sign-in.

### Saved passwords

When the session's host asks for the account password, the sign-in dialog has a **Remember password for `<host>`** checkbox.

To turn off saved passwords, set [`disableSshSavedPasswords`](https://code.claude.com/docs/en/desktop#managed-settings) to `true` before devices start to use the OpenSSH client. Follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#add-a-key-to-claude-code-managed-settings) to put the setting on the device. Neither the Enterprise Admin Console nor a bootstrap server can deliver the setting.

With the setting on, the dialog has no checkbox, and the app doesn't use saved passwords when it connects to a host. The setting doesn't delete those passwords.

> [accordion] Delete a saved password
>
> Have the user follow these steps:
>
> 1. In the [environment picker](https://code.claude.com/docs/en/desktop#start-a-session), hover over the connection and click its gear icon.
> 2. Click **Edit connection…** if it appears.
> 3. Next to **Password saved**, click **Forget**.
>
> Removing the connection in the app also deletes its saved password, unless another connection in the app has the same **SSH host** and **SSH port**.
>
> If **Forget** is hidden on a version before Claude Desktop 18.19841.0, have the user remove the connection instead, or update Claude Desktop if the connection comes from `sshConfigs`.

## When Windows devices use the built-in client

With `sshTransport` unset or `auto`, a host that the device has reached only with the built-in client stays on that client, unless the cause was [temporary](#other-cases-that-use-the-built-in-client). A device with no usable OpenSSH client and no `sshClientPath` uses the built-in client for every connection, whatever `sshTransport` says.

The built-in client's [host key check](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#host-key-checks-with-the-built-in-client) reads the user's `known_hosts` file alone, not the system-wide one or a `RevokedHostKeys` file. To use `ssh`'s own check, [move hosts to the OpenSSH client](#move-a-host-to-the-openssh-client).

> [accordion] Other cases that use the built-in client
>
> With `sshTransport` unset or `auto`, the app also uses the built-in client in these cases, and in those under [Choose the SSH client](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#choose-the-ssh-client):
>
> * The host's identity file in the app is a PuTTY `.ppk` file that the built-in client can read, such as a version 2 RSA key with no passphrase.
> * The host asks for a password or a one-time code while a user waits, and Windows doesn't let the app start its sign-in helper.
> * `sshClientPath` names a client that isn't Microsoft OpenSSH 9.4 or later, and doesn't [start with `%LOCALAPPDATA%\`](#use-an-openssh-client-installed-per-user). The app still runs that program to read the user's SSH configuration and to run the session's terminal.
>
> These cases are temporary, and don't keep a new host on the built-in client:
>
> * The configuration from the Enterprise Admin Console or a bootstrap server hasn't loaded yet at this launch. If your bootstrap response sets `system-openssh`, set it in the registry too, so that it applies in this case.
> * The app can't read its record of earlier connections.
> * Windows won't start `ssh.exe`, or the program in `sshClientPath` gives no answer.

> [accordion] Find which client connected
>
> Search `ssh.log` in the [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) for `master ready for` (the OpenSSH client) or `[SSH2Connection] Connected to` (the built-in client). If both appear for one connection, the later one counts.
>
> For the reason, search for `this connection attempt uses`. For example, that line ends with `host_kept` for a host already in use.

### Move a host to the OpenSSH client

On a device with a usable OpenSSH client, set `sshTransport` to `system-openssh`. After one connection succeeds with that setting, earlier use doesn't keep any host on the built-in client, even if you remove the setting. Users can't move a host by editing its saved connection, or by removing the connection and adding it again at the same address.

A host that is given a jump host also moves, at its first connection after the user quits and reopens Claude Desktop. Until then, the built-in client connects to the host without the jump host.

## Use the OpenSSH client of Git for Windows

With Claude Desktop 3.6556.1 or later, you can name an OpenSSH client that isn't Microsoft's, such as the `ssh.exe` of Git for Windows. Placing that client first on the `PATH` never lets it make the connection. Name another client only on devices with one user, not on devices that several users share.

1. Install the client before you deliver the settings. On a device that lacks the file, every SSH connection fails, and the built-in client doesn't take over.
2. In your application control policy, allow the client, the `ssh-keygen.exe` beside it, and the [sign-in helpers](#allow-the-programs-in-application-control).
3. In [machine policy](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration) (`HKLM\SOFTWARE\Policies\Claude`), set [`sshClientPath`](https://claude.com/docs/third-party/claude-desktop/configuration#sshclientpath) to the client's absolute path and [`sshTransport`](https://claude.com/docs/third-party/claude-desktop/configuration#sshtransport) to `system-openssh`.
4. If you use a bootstrap server, [return both settings](#deliver-the-sshtransport-setting) to Windows devices. A response that leaves out `sshClientPath` cancels your choice of client.

The client makes the connection only if both settings are in place and all of these conditions hold:

* **Folder**: the client is an `.exe` file under Program Files or Program Files (x86). With Claude Desktop 4.4212.0 or later, the path must still resolve to one of those folders with every link and junction followed. For `AppData\Local`, see [Use an OpenSSH client installed per user](#use-an-openssh-client-installed-per-user).
* **Version**: the client is OpenSSH 8.5 or later and accepts the options that Claude Desktop passes, as a current Git for Windows does. To see the version, run the client with `-V` in a Command Prompt window, for example `"C:\Program Files\Git\usr\bin\ssh.exe" -V`.
* **Source of both settings**: both values come from machine policy, or from the bootstrap server that machine policy names. Values from a user's own configuration file or from `HKCU` don't count. Neither do values from an admin console organization that a user's own sign-in points the device to.

### SSH files and prompts with a named client

With a client that isn't Microsoft's, plan for these differences:

* **SSH files**: the client uses the `.ssh` folder of the user's Windows profile. Git Bash can use another folder, so a key or `known_hosts` entry that works in Git Bash can be missing for Claude Desktop. For system-wide settings, the client reads `etc\ssh` under Git's folder, not `%ProgramData%\ssh`.
* **Prompts**: Claude Desktop asks for a password, a one-time code, or a key passphrase only on a direct connection. A connection is direct if the SSH configuration gives the host no jump host, `ProxyCommand`, `KnownHostsCommand`, `PKCS11Provider`, or `SecurityKeyProvider`, and has no `Match exec` line. Prompts also need a working `ssh-keygen.exe` beside the client.

When Claude Desktop can't ask, only an SSH key that needs nothing typed signs in. A sign-in that needs a prompt fails with the card "Ask your IT team about your organization's SSH program", and `ssh.log` names the cause.

### Find why a named client fails

If `sshTransport` is `system-openssh` and a [condition](#use-the-openssh-client-of-git-for-windows) doesn't hold, connections fail with the card [Ask your IT team to fix the configured SSH program](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#ask-your-it-team-to-fix-the-configured-ssh-program). Select **View details** and read the `Claude needs:` line. If that line is missing or names only Microsoft's OpenSSH, read `ssh.log` in the [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives).

With `system-openssh` and a named client, the built-in client tries the connection only if the named file exists but Windows won't start it, or it gives no answer when Claude Desktop tests it.

## Use an OpenSSH client installed per user

With Claude Desktop 4.4212.0 or later, you can name an OpenSSH client under each user's `AppData\Local` folder, such as a per-user copy of Git for Windows. Use a per-user client only on devices with one user, not on devices that several users share.

> [!WARNING]
>
> Install the client under Program Files where your packaging allows it. Under `AppData\Local`, the user, and any program that runs as the user, can replace the client and the files that it loads. On these devices, the user can get around `sshClientPath` and `sshHostAllowlist`. A replaced client also sees SSH passwords and key passphrases, saved passwords included, and everything that the session sends and receives.

1. Install the client, and update Claude Desktop. Versions before 4.4212.0 reject a per-user path, and every SSH connection on the device fails.
2. In your application control policy, allow the client and the `ssh-keygen.exe` beside it.
3. In machine policy (`HKLM\SOFTWARE\Policies\Claude`), set [`sshTransport`](https://claude.com/docs/third-party/claude-desktop/configuration#sshtransport) to `system-openssh`. Set [`sshClientPath`](https://claude.com/docs/third-party/claude-desktop/configuration#sshclientpath) to a path that starts with `%LOCALAPPDATA%\`, such as `%LOCALAPPDATA%\Programs\Git\usr\bin\ssh.exe`. Write it as `REG_SZ`, not `REG_EXPAND_SZ`.
4. Read the path back from the registry, and check that your tool didn't expand the variable.
5. If you use a bootstrap server, [return both settings](#deliver-the-sshtransport-setting) to Windows devices only. In JSON, write each backslash twice.

The client makes the connection only if it meets the **Version** and **Source of both settings** [conditions for Git for Windows](#use-the-openssh-client-of-git-for-windows), and all of these conditions too:

* **Value in machine policy**: machine policy holds the unexpanded path as a `REG_SZ` value. Claude Desktop accepts the value from a bootstrap response only if machine policy has the same value, character for character. It rejects a value from an [admin console organization](https://claude.com/docs/third-party/claude-desktop/admin-console.md), even if machine policy has the same value.
* **Real location**: with every link and junction followed, the path resolves to a file in `AppData\Local` under the signed-in user's profile folder. Claude Desktop checks where the client is, not who can write to its folder, so make sure that no other user can.
* **No administrator rights**: Claude Desktop runs without administrator rights.

The differences in [SSH files and prompts](#ssh-files-and-prompts-with-a-named-client) apply to a per-user client too.

After you change or remove the path, have users quit and reopen Claude Desktop, because a running app can keep using the old client. If the client's folder name contains a version number, change the path in machine policy and the bootstrap response together at each upgrade.

### Find why a per-user client fails

If a [condition](#use-an-openssh-client-installed-per-user) doesn't hold, or `sshTransport` is unset, `auto`, or `builtin`, connections fail with the card [Ask your IT team to fix the configured SSH program](https://claude.com/docs/third-party/claude-desktop/ssh-troubleshooting.md#ask-your-it-team-to-fix-the-configured-ssh-program). Select **View details** and read the `Claude needs:` line. If the card has no such line, read the `ssh:` line:

* **The line shows `%LOCALAPPDATA%`**: Claude Desktop rejected the value. For the cause, find the last line with `sshClientPath begins with` in `ssh.log` in the [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives).
* **The line shows a path without the variable**: the user has no `.exe` file at that path.

A path in another account's folder, such as `C:\Windows\System32\config\systemprofile`, means that the tool that wrote the value expanded the variable.

> [accordion] Administrator rights, moved profiles, and blocked clients
>
> * **Administrator rights**: Claude Desktop has these rights when it is started as administrator, under the built-in Administrator account, and for an administrator on a device with User Account Control turned off. It can also have them when a service, a scheduled task, or an SSH session starts it.
> * **Moved or mounted profiles**: Claude Desktop looks in `AppData\Local` under the user's profile folder, even if `LOCALAPPDATA` points elsewhere. It refuses a profile folder that is a UNC path. If you use profile containers, test one device first.
> * **A blocked client**: if application control blocks the client, the built-in client tries the connection, and `ssh.log` says that the program gave no answer. If the `ssh-keygen.exe` beside the client is blocked too, the connection fails.
