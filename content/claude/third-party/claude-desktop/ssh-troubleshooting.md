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

# Troubleshoot SSH remote sessions

> Find the cause and the fix for an error in an SSH remote session, from connection and sign-in failures to setup on the host

When an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) fails, look up the title of the error card that the user sees, or the text under **View details** on that card. Earlier versions of Claude Desktop can word a message differently.

## Connection errors

Your allowlist, the host's key, and the device's [SSH client](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md) can each stop a connection.

### Your organization doesn't allow this SSH connection

The device's `sshHostAllowlist` is unset, empty, or has no entry for the host or one of its jump hosts. The card's details say which. The connection test and the "Couldn't connect to" card report this error as "Your organization's settings don't allow this connection".

* **To allow the host**: list the `HostName` that the device's `~/.ssh/config` resolves it to. An entry that lists only an alias doesn't allow the host.
* **To allow a jump host**: read the warning under [Jump hosts and the allowlist](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#jump-hosts-and-the-allowlist), then add the first name in the details.

  ```text theme={null}
  SSH host "bastion.corp.example.com" is not allowed by your organization's managed settings. It is a jump host on the way to "build01".
  ```

If the device isn't using the allowlist that you expect, check [which configuration source supplies it](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#interaction-with-claude-code-managed-settings-on-the-device) and whether the device [moved to an admin console organization](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#devices-that-move-to-an-admin-console-organization).

### SSH to this device isn't available

The host resolves to the device itself (`localhost`, `127.0.0.1`, or a tunnel or port forward that ends on the device) while `allowedWorkspaceFolders` restricts workspace folders. Connect to a different host, or use a local session unless `disableDesktopLocalSessions` turns those off.

### SSH host key verification failed

The host's key has changed, or it isn't in the device's `~/.ssh/known_hosts` and wasn't trusted in the app. Connect to the host from a terminal on the device to check and record the current key, then retry.

With the device's OpenSSH client, if `StrictHostKeyChecking yes` applies to the host, connecting from a terminal doesn't record its key. Instead, check the key and add it to the system-wide `known_hosts` file, or give the host a certificate from your host certificate authority (see [Refuse unknown host keys](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#refuse-unknown-host-keys)).

With the built-in client, the connection test reports "Host key changed or not trusted". That client also fails the check, even for a known key, when it can't run `ssh-keygen`. If the device blocks `ssh-keygen`, for example with an application control policy, allow it to run.

> [accordion] If ssh-keygen.exe is missing on a Windows device
>
> A missing `ssh-keygen.exe` can also appear as a card under [Host needs the OpenSSH client](#host-needs-the-openssh-client), with "Host key can't be checked" in the connection test.
>
> 1. If you set `sshClientPath`, look for `ssh-keygen.exe` beside the program that it names.
> 2. As the user who runs Claude Desktop, open a new Command Prompt or PowerShell window and run `where.exe ssh-keygen`.
> 3. If neither step finds the program, install Win32-OpenSSH 9.4 or later, and repeat step 2 to confirm that it is on the user's `PATH`.
> 4. Quit and reopen Claude Desktop.
>
> Until you can install Win32-OpenSSH, set `sshClientPath` for the affected devices to the absolute path of an `ssh.exe` that has `ssh-keygen.exe` beside it, such as the one in Git for Windows. Then quit and reopen Claude Desktop.
>
> * Name another client only on devices with one user, not on devices that several users share.
> * SSH connections fail on a device where the path doesn't exist.
> * With `sshTransport` set to `system-openssh`, that `ssh.exe` also carries the connection, and must meet the [conditions for the Git for Windows client](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#use-the-openssh-client-of-git-for-windows).
>
> On a device with no `sshClientPath`, no usable OpenSSH client, and no `ssh-keygen.exe` on the user's `PATH`, the app uses the built-in client whatever `sshTransport` says. Claude Desktop 6.6395.0 or later then runs the `ssh-keygen.exe` that Git for Windows installs in `Program Files\Git\usr\bin`, if there is one.

### Host needs the OpenSSH client

The built-in client made the connection, but the host needs [the device's OpenSSH client](https://claude.com/docs/third-party/claude-desktop/ssh-clients.md#choose-the-ssh-client). The card gives the cause, such as "Claude's built-in SSH can't connect through a jump host (ProxyJump)", `<host> needs a jump host, which Claude can't use here`, or `Claude can't check <host>'s key here`.

If the card's title names a step, follow it:

| Card title | Why the app used the built-in client |
| - | - |
| "Ask your admin to change sshTransport from builtin to system-openssh" | Your configuration sets [`sshTransport`](https://claude.com/docs/third-party/claude-desktop/configuration#sshtransport) to `builtin` |
| "Ask your admin to correct the sshTransport setting" | The app can't read the value, for example because of a misspelling |
| "Ask your IT team to install Microsoft OpenSSH 9.4 or newer, then quit and reopen Claude" | The app found no usable OpenSSH client |
| "Check your network or VPN and try again, or quit and reopen Claude" | The configuration from the Enterprise Admin Console or a bootstrap server hasn't loaded |
| "Quit and reopen Claude; if this comes back, ask your IT team to let Claude use the system OpenSSH client" | The device couldn't start the OpenSSH client earlier in this run of the app |

### Ask your IT team to fix the configured SSH program

Select **View details** for the program's path, then check for these causes:

* The program that `sshClientPath` names is missing, can't be run, or is too old.
* On Windows, that program doesn't meet the conditions for a [Git for Windows client](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#use-the-openssh-client-of-git-for-windows) or a [client installed per user](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#use-an-openssh-client-installed-per-user).
* On macOS or Linux, with no `sshClientPath` and `sshTransport` set to `system-openssh`, the device can't start its own `ssh`.
* On Windows or Linux, with the built-in client, the device blocks the `ssh-keygen` beside the program that `sshClientPath` names. Allow the program on the `ssh-keygen:` line of the details to run. The connection test reports this cause as "The SSH program your organization configured can't be used".

### This computer won't start Claude's SSH sign-in helper

The operating system blocked a helper program that shows the OpenSSH client's prompts. Sign-ins that need a password, a one-time code, or a key passphrase fail, and Claude Desktop can't reconnect by itself with a saved password. Allow the program, then have the user try again:

* **Windows**: [allow the helper programs in application control](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#allow-the-programs-in-application-control). With Claude Desktop 4.16336.0 or later and `sshTransport` unset or `auto`, the [built-in client connects instead](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#when-windows-devices-use-the-built-in-client) if the app itself can't start the helper.
* **macOS and Linux**: allow `claude-ssh-askpass` in the folder that **View details** names. For `spawn EACCES` on Linux, also check that the folder isn't mounted `noexec`.

### Claude's SSH sign-in helper isn't working on this computer

A helper program that shows the OpenSSH client's prompts is missing or doesn't work. Sign-ins that need a password, a one-time code, or a key passphrase fail, and Claude Desktop can't reconnect by itself with a saved password.

> [!WARNING]
>
> On Windows, don't uninstall or reset the MSIX package, and tell the user not to, even if the card says to reinstall. An uninstall or a reset can delete [data that is kept in the package](https://claude.com/docs/third-party/claude-desktop/data-storage.md#other-data-locations-on-windows). Update Claude Desktop or deploy a newer version instead. If no newer version is available, contact your Anthropic representative.

Select **View details** and match the `What failed:` line:

* **`it is missing`**: on macOS or Linux, reinstall Claude Desktop. On Windows, update it.
* **`its test run failed`, `its test run timed out`, `its test run sent no answer`, `its test run could not be started`, or (on Windows) `it failed while starting up`**: have the user try again, then quit and reopen Claude Desktop if the card returns. If neither helps, reinstall the app on macOS or Linux, or update it on Windows.
* **`ssh seems unable to start it, though Claude can`**: in your application control policy, allow `ssh` to start the helper (`claude-ssh-askpass` on macOS and Linux, or the program on the `Not working:` line on Windows). Have the user wait until then, because each try can send the host empty passwords, which can count toward an account lockout.
* **`it cannot reach Claude because ssh's stderr is redirected, for example by a wrapper script`**: change the program that `sshClientPath` names, or the first `ssh` on the user's `PATH`, so that it leaves standard error untouched.
* **`its token file could not be written`** (Windows): the app couldn't write a file under the user's `%TEMP%` folder. Have the user try again.

### This computer's ssh refuses a backslash or dollar sign in user names

On a macOS or Linux device, Claude Desktop couldn't pass a user name such as `DOMAIN\user` to the OpenSSH client. Select **View details** and match the last line:

* **`needs the Include line in this file to use a full path`**: in the file that the line names, write the `Include` path in full, starting with `/`.
* **`couldn't find which system ssh_config this ssh reads` or `couldn't write that file`**: have the user try again.
* **`the name is the jump host's`**, on the card "This computer's ssh refuses the jump host's user name": in the user's `~/.ssh/config`, move the name from `ProxyJump` to a `User` line in the jump host's own `Host` block.

## Credential and launcher errors

Claude Code on the host needs an inference credential that works there.

### SSH sessions can't use your model provider settings

The card's details name one of these causes:

* **The credential kind is refused**: switch to a kind that [works on a remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host). For an Amazon Bedrock named profile, check [its requirements](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#amazon-bedrock-with-a-named-profile).
* **The inference endpoint is on the device itself**: point the app at an endpoint that the host can reach.

If `claudeCodeProcessWrapperEnabled` is on and a Linux or macOS host names no launcher, the card for a refused credential kind is `Your organization's launcher isn't set up on <host>` instead.

### Couldn't start Claude Code: No AWS config found

The card `Couldn't start Claude Code on <host>`, with `No AWS config found` in its details, means that Claude Desktop sees neither a `config` nor a `credentials` file in the host's AWS folder.

[Add the named profile on the host](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#set-up-the-profile-on-each-host), or make the files readable for the user's account, then have the user try again. If a launcher should start Claude Code, check that the host names one.

### Couldn't start Claude Code: no sign-in on the host

In Claude Desktop 20.12914.0 or later, if the host has no [AWS or Google sign-in that fits](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#sign-in-on-the-host-with-aws-or-google), the card `Couldn't start Claude Code on <host>` names the command to run there, or where to put the Google credentials file. Have the user do that, and then select **Try again**.

### Claude Code couldn't sign in to your model provider

The card `Claude Code on <host> couldn't sign in to your model provider` (in earlier versions, `to AWS`) means that Claude Code got no working credentials from the AWS or Google sign-in on the host, or that the provider refused the request.

1. In a terminal on the host, check that the AWS profile or the Google credentials file exists and has permission for your provider.
2. Sign in to AWS or Google on the host again.
3. Have the user select **Try again**.

### This session needs your organization's launcher

A launcher started this session, or the session that it was made from. To continue the session, make sure that the host still names the launcher and that `claudeCodeProcessWrapperEnabled` is on.

Claude Desktop shows this card only if a new session can use [an AWS or Google sign-in on the host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#sign-in-on-the-host-with-aws-or-google). The user can select **New session**. The new session uses that sign-in, if the host has one.

In Claude Desktop 18.57950.1 or later, if the host's managed settings named the launcher that started the session and now name none, while `claudeCodeProcessWrapperEnabled` is on, the user sees the card `Continue without your organization’s launcher?` instead. If the user selects **Continue without launcher**, the session permanently moves to the AWS or Google sign-in on the host, outside any sandbox that the launcher set up.

## Setup on the host fails after SSH connects

If Claude Desktop can't place or start [the remote server or the engine](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#how-a-remote-session-works) on the host, select **View details** and match the code in square brackets or the start of the message. A cause with no card of its own appears under `Couldn't copy Claude Code to <host>` or `Couldn't install Claude Code on <host>`.

### SSH server and shell errors

* **`[SFTP_UNAVAILABLE]`**: enable `Subsystem sftp` in the host's `sshd_config`, or see [Hosts without SFTP](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#hosts-without-sftp).
* **`[SFTP_NOT_STARTED]`** (`SFTP doesn't start on <host>`): in a terminal on the device, run `sftp` with the same host to see what stops it. Then check the settings and files that the message names, or see [Hosts without SFTP](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#hosts-without-sftp).
* **`[SESSION_LIMIT]`** (`<host> allows too few SSH sessions per connection`): raise `MaxSessions` in the host's `sshd_config`, for example to OpenSSH's default of 10, and reload the SSH server. If the host must keep its limit, [use the device's OpenSSH client](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#hosts-that-allow-one-session-per-connection).
* **`[EXEC_NO_INPUT]`** (`Commands on <host> get no input`): have the user keep their shell startup files on the host, such as `~/.bashrc` or `~/.zshenv`, from asking questions in non-interactive shells. If none asks, have the host's administrator let SSH commands receive input.

  To test a host, run `echo hi | ssh user@build01.corp.example.com cat` in a terminal on the device, with your own user and host. It prints `hi` if commands get input.

### Install errors

* **`[ENOSPC]` or `[EDQUOT]`**: a disk or quota is full. If the message starts with `Couldn't prepare the deploy locally`, free space on the device. Otherwise, free [enough space](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#host-requirements) in the SSH user's home directory on the host.
* **`Unsupported remote platform`**: use a host with a [supported operating system and processor](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#host-requirements).
* **`[CLI_NOT_RUNNABLE]`** (`Claude Code didn't run on <host>`): one cause is a glibc older than 2.17. Run `ldd --version` on the host to check.
* **`[NO_INSTALL_RESULT]`**: the install step printed no result. One cause is a home directory mounted `noexec`.
* **`[SERVER_NOT_RUNNABLE]` or `[SETUP_DIR_NOEXEC]`** (`Ask <host>'s administrator to let Claude's server run`): have the host's administrator make sure that the SSH user can run programs from `~/.claude/remote`. Causes include a home directory mounted `noexec`, security software on the host (for the first code), and a restricted login shell (for the second).

### Download errors

These errors mean that the device couldn't download the remote server (`(server binary)` in the message) or the engine (`(cli archive)`). If your network blocks `downloads.claude.ai`, allow it. If you can't, and your SSH hosts run Linux on x64 or arm64, install Claude Desktop with the [offline installer](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#ssh-remote-sessions-with-the-offline-installer).

* **`[DOWNLOAD_BUSY]`** (`Try again in a few minutes`): if the error keeps coming back, check whether a proxy limits downloads from `downloads.claude.ai`.
* **`[DOWNLOAD_FAILED]`** (`Check your internet connection or ask your IT team to allow <address>`): check the device's connection. Do the same for `Couldn't prepare the deploy locally` with a network code such as `[ETIMEDOUT]`.
* **`[DOWNLOAD_BLOCKED]`** (`Check your proxy or firewall settings, or ask your IT team to allow <address>`): a proxy, a firewall, or the download server refused the download, for example with HTTP `403` or `407` or a certificate error.
* **`[DOWNLOAD_GOT_WEB_PAGE]`** (`Sign in to your network or ask your IT team to allow <address>`): a web page, such as the network's sign-in page or a proxy's block page, came back in place of the download.

## Errors with preinstalled programs

These errors appear on devices that have [`sshHostProgramsPreinstalled`](https://claude.com/docs/third-party/claude-desktop/ssh-hosts#preinstall-the-remote-server-and-claude-code-on-ssh-hosts) on.

### Ask your admin to set up Claude

The card `Ask your admin to set up Claude on <host>` says that the host lacks Claude Code or the SSH helper (the remote server), or `doesn’t have the version of Claude this app needs`.

1. Have the user select **View details**, then **Copy details**, and send you the text, which gives the missing versions. For Claude Code, it can give a range, and any version in the range works. If it names none, ask for `ssh.log` from the device's [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives), which names each missing file.
2. [Install the missing versions on the host](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#install-the-remote-server-and-claude-code-on-a-host).
3. Check that the SSH user can enter every parent folder.

### Ask your admin to check Claude's installation

The card `Ask your admin to check Claude’s installation on <host>` says `Claude is installed on this host but didn’t pass its startup check.`

Find the path and the reason in `ssh.log` in the device's [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives). Then, as the SSH user, run the commands under **Check the result** in the [install steps](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#install-the-remote-server-and-claude-code-on-a-host). Causes include the following:

* A file or a parent folder doesn't meet the [conditions for the installed files](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#conditions-for-the-installed-files).
* The SSH user can't run the file, the build is for another processor or C library, or an application allowlist on the host doesn't trust the file yet.
* Claude Code reports a version that differs from its file's name.

### Connect to a Linux host that your organization has set up

The card says `Your organization allows SSH sessions only on Linux hosts it has set up for Claude.` Have the user connect to a Linux host where you preinstalled the programs. If the host already runs Linux, change the SSH user's login shell from PowerShell to another shell.

## Errors when a session starts or runs

The host's sandbox, its settings file, and the user's MCP servers can each cause an error after SSH connects.

### A required sandbox isn't available

Claude Code exits as it starts, because it requires a sandbox that isn't available on the host. The card's details give the reason.

* **`dependencies are missing` on a Linux host**: [check the host first](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#user-namespaces), then install the [sandbox dependencies](https://code.claude.com/docs/en/sandbox-setup#set-up-linux-and-wsl2), and have the user send a message in the session.
* **A Windows host**: use a macOS or Linux host, because Claude Code reports no sandbox on Windows.

Don't follow the hint `Set sandbox.failIfUnavailable=false to allow unsandboxed execution` if the details show it, because that switches the requirement off.

The requirement comes from [`sshHostSandboxUnavailable`](https://claude.com/docs/third-party/claude-desktop/ssh-policy#refuse-sessions-on-a-host-without-a-working-sandbox) set to `refuse` in your configuration, or from `sandbox.failIfUnavailable`. That setting can be in Claude Code settings on the host, server-managed settings, a gateway's `code` settings, or a policy helper's output.

### Git commands fail with Read-only file system

Have the user start a new session at the top of the repository. On a Linux host where [your policy's sandbox runs](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#sandbox-status-on-the-remote-host), Git commands in a session opened in a subfolder fail with a message such as `Unable to create '<path>/.git/index.lock': Read-only file system`.

> [!NOTE]
>
> These cases are covered elsewhere:
>
> * **An `allowedWorkspaceFolders` entry with `mode` set to `ro`**: see [Read-only folders on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#read-only-folders-on-the-remote-host)
> * **A message with `unable to unlink old`**: see [Claude Code's sandbox troubleshooting](https://code.claude.com/docs/en/sandbox-troubleshooting#a-git-command-fails-with-unable-to-unlink-old)

### This message went without your MCP servers

With Claude Desktop 4.4212.0 or later and the device's OpenSSH client, the first message can wait up to ten seconds (`Setting up your MCP servers on <host>…`) for the local servers that the user added under **Settings > Developer**.

If the engine doesn't get them in time, the user sees `This message went without your MCP servers. If you need them, send it again once they're connected.` Have the user wait until Claude finishes responding before they resend it.

In Claude Desktop 20.10192.0 or later, the first message of a new session can also go out without a server that takes more than about five seconds to start. Claude can use that server's tools in a later message, once the server has connected. Where [tool search is off](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md#mcp-tool-search), and in earlier versions, the first message waits up to about 30 seconds for such a server.

### Claude Code fails to start because of the settings file on the host

The card `Couldn't start Claude Code on <host>` reads "Send the details to your IT team so they can fix the settings file on `<host>`." The remote server starts no new engines until `/etc/claude-desktop-ssh/settings.json` and the folders above it meet the conditions under [Set the time limit on the host](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#set-the-time-limit-on-the-host).

> [!WARNING]
>
> Don't run `chown` or `chmod` on the existing file, even where the details suggest it, because an account that has it open can still write to it.

Select **View details**, and go through these checks in order:

1. If only the file's contents are wrong, [write the file again](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#set-the-time-limit-on-the-host) with your own number, and stop here.
2. If the details name a file system, changing an owner or mode doesn't help. If they say that `/` or `/etc` is on that file system or shows uid 65534, or they name a 9p share, replacing the folder doesn't help either, so follow the details or [remove the file](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#set-the-time-limit-on-the-host), and stop here.
3. If the details mention the owner or mode of `/` or `/etc`, check whether an account other than root owned that folder or could write to it. If so, treat the host as compromised and stop this repair. Otherwise, fix the owner and mode of that folder alone, without `-R`. Leave every other folder that the details name as it is.
4. If the details mention any of the following, replace the whole `/etc/claude-desktop-ssh` folder, because another account may have been able to change what it holds:
   * An owner, a mode, a symbolic link, or a file system
   * That the file isn't a regular file
   * A file or folder outside `/etc/claude-desktop-ssh`, other than `/` and `/etc`

> [accordion] Replace the settings folder
>
> Read the [warning about lost turns](https://claude.com/docs/third-party/claude-desktop/ssh-disconnects.md#set-the-time-limit-on-the-host) first, because it applies to this repair too. Run the commands as root in a terminal on the host.
>
> 1. Make a new folder beside the old one, with your own number in place of 60:
>
>    ```bash theme={null}
>    case $(stat -f -c %t /etc) in ef53 | 58465342 | 9123683e | 2fc12fc1) ;; *) echo "these lines are not for this kind of /etc"; false ;; esac &&
>    mkdir -m 0755 /etc/claude-desktop-ssh.new &&
>    printf '%s\n' '{"unattendedLimitMinutes": 60}' > /etc/claude-desktop-ssh.new/settings.json &&
>    chmod 0644 /etc/claude-desktop-ssh.new/settings.json
>    ```
>
>    * If `mkdir` says that `/etc/claude-desktop-ssh.new` exists, rename that folder and run the commands again.
>    * If the commands print `these lines are not for this kind of /etc`, stop. On an overlay or a share, as in most running containers, `mv` can copy and delete the folder instead of renaming it. Rebuild the image, or remake that layer, so that root makes the folder and its files as at the first setup.
>
> 2. If you want no limit, run `rm -f /etc/claude-desktop-ssh.new/settings.json`.
>
> 3. If your administrators keep other files in the old folder, put them into `/etc/claude-desktop-ssh.new` now, from your own copies and not from the old folder.
>
> 4. Swap the folders. The old one is kept as `/etc/claude-desktop-ssh.old`:
>
>    ```bash theme={null}
>    test -d /etc/claude-desktop-ssh.new &&
>    mv -fT /etc/claude-desktop-ssh /etc/claude-desktop-ssh.old &&
>    mv -fT /etc/claude-desktop-ssh.new /etc/claude-desktop-ssh && echo swapped
>    ```
>
>    * If the commands print neither `swapped` nor an error, the new folder wasn't there. Repeat every step from step 1.
>    * If `mv` can't overwrite `/etc/claude-desktop-ssh.old`, rename that folder and run the three lines again.
>    * If `mv` says `Device or resource busy`, unmount what is mounted on the folder, take it out of `/etc/fstab`, and run the three lines again.
>    * If `mv` says that there is no `/etc/claude-desktop-ssh`, run the last line.
>
> 5. Restart any container or sandbox into which the folder is mounted.
>
> To remove the old folder, as root:
>
> 1. If `ls -ld /etc/claude-desktop-ssh.old` shows a link, run `rm /etc/claude-desktop-ssh.old`, with no slash at the end, and skip the remaining steps.
> 2. Close the folder to other accounts with `[ ! -L /etc/claude-desktop-ssh.old ] && chown root:root /etc/claude-desktop-ssh.old && chmod 0700 /etc/claude-desktop-ssh.old`.
> 3. Unmount whatever `grep ' /etc/claude-desktop-ssh\.old' /proc/self/mountinfo` lists. Otherwise, removing the folder empties those mounts.
> 4. Once you no longer need the folder, and after the host's next restart, run `rm -rf -- /etc/claude-desktop-ssh.old`.

## Resume is missing or fails on an SSH host

If `/resume` is missing from the slash menu, check the following:

* The device has the [Claude Desktop version that `/resume` requires](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock#resume-a-session-that-is-saved-on-the-host).
* The device [sends requests straight to Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#where-resuming-a-saved-session-is-available). If it doesn't, users can run `claude --resume` in a terminal on the host.
* On a version before 18.19841.0, the user is in a new session and hasn't sent a message yet.

### The list of saved sessions fails to load

* **`Your organization's settings don't allow resuming sessions from this host or folder.`** Check that `sshHostAllowlist` allows the host, that `allowedWorkspaceFolders` allows the folder, and that the credential kind [works on a remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host).
* **`Can't list this host's sessions.`** The host doesn't [hold the session to Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#where-resuming-a-saved-session-is-available). Check first whether its managed settings lack both `"parentSettingsBehavior": "merge"` and an `allowedProviders` list. For other causes, [check the log](#find-why-resume-refuses-a-host).
* **`Sessions on this host can't be listed.`** The device or the host doesn't [qualify](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#where-resuming-a-saved-session-is-available), for example because the host runs Windows. For other causes, [check the log](#find-why-resume-refuses-a-host).
* **`Couldn't load sessions from the host.`** The connection is down, or the host gave no usable answer. Have the user select **Try again**. If the message returns, [check the log](#find-why-resume-refuses-a-host), and check that any launcher [answers correctly and in time](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#resume-through-a-corporate-launcher).

### A saved session is missing from the list

If the list is empty (`No Claude Code sessions found in this folder on the host.`) or lacks a session, check for these causes:

* Claude Desktop already has the session for this host, in the sidebar or archived.
* The session was saved for another folder, even a subfolder. The list covers the real path of the folder that the user picked, and that folder's Claude Code worktrees.
* A program started the session, for example with `claude -p`.
* The folder has many newer session files, or the session's file is over 64 MiB, is too slow to check, or holds another provider's reply. The user can see `Only recent sessions that ran on Amazon Bedrock are listed.` Have them resume the session in a terminal on the host.

### The selected session fails to resume

A failure at the first message can appear on the card `Couldn't start Claude Code on <host>`. If the card is titled `Something went wrong`, have the user try again to see the reason.

* **`Couldn't resume that session.`** Check the [conditions for resuming](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#where-resuming-a-saved-session-is-available).

* **`This session can only continue on Amazon Bedrock.`** (`Claude Code wasn't started, because this session can only continue on Amazon Bedrock.`) Check that the device, the host, and the session file still meet the [conditions for resuming](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#where-resuming-a-saved-session-is-available).

* **`That session's file is missing or didn't pass a safety check.`** Check that the file exists under `~/.claude/projects` on the host, and check its [owner and mode](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#security-limits-of-a-resumed-session).

* **`The host says that another user owns or can change that session's file`**: check the file's owner and mode under `~/.claude/projects`. For example, `sudo claude` wrote the file as root, or its mode is `0664`.

* **`This session's file or folder on the host is missing or didn't pass a safety check.`** Check that the folder that the session ran in exists and that the SSH user can enter it. Then check that the file exists under `~/.claude/projects`, and check its owner and mode.

  At the first message, Claude Desktop checks the session's files again, and refuses one that records a deferred tool call. The details read `Claude Code wasn't started, because this session's file on the host couldn't be checked, can be changed by another user, or holds a command that would run by itself.`

* **`Claude Code on <host> had no working credentials`**: have the user sign in again on the host, for example to the company sign-in behind the launcher's credential, then select **Try again**.

* **`A check on the host didn't finish.`** (`Claude Code wasn't started, because a check on the host didn't finish.`) Have the user try again. If the message returns and you have a launcher, [check the launcher](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#resume-through-a-corporate-launcher).

* **`Resumed sessions need Amazon Bedrock's own address, which isn't set on the host.`** Before Claude Desktop 19.9903.0, the message starts `A resumed session can only use Amazon Bedrock's own address`. Apply the fix that matches, or have the user start a new session or resume this one in a terminal on the host:
  * If the launcher points requests at a proxy or gateway, have it send resumed sessions to Amazon Bedrock's own address.
  * If `AWS_ENDPOINT_URL`, `AWS_ENDPOINT_URL_BEDROCK`, or `AWS_ENDPOINT_URL_BEDROCK_RUNTIME` in the SSH user's environment on the host isn't an Amazon Bedrock endpoint, unset the variable.
  * Don't widen `allowedProviders` in the host's managed settings unless a new session fails too. In that case, add the provider in use to the list, and no provider other than `bedrock` and `mantle`.

### Find why resume refuses a host

For a Linux or macOS host, open `main.log` in the device's [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives), and find the newest line that contains `[SSH] Whether conversations on <host> may be resumed here:`. Before Claude Desktop 18.19841.0, look for `[SSH] Whether Claude Code on <host> goes to Amazon Bedrock and is held to it:`.

The line's last word gives the result:

| The line ends in | What it means |
| - | - |
| `bound` | The host qualifies |
| `other_provider` | Claude Code on the host, started through the launcher if there is one, names a provider other than Amazon Bedrock |
| `no_list_in_force` | No provider list is in force on the host: its managed settings lack both `"parentSettingsBehavior": "merge"` and an `allowedProviders` list, or a launcher doesn't pass on every option |
| `wider_list_in_force` | The `allowedProviders` list in the host's managed settings holds more than `bedrock` and `mantle` |
| `install_lacks_launcher`, `host_goes_by_launcher`, `launcher_file` | The host has a launcher that locates Claude Code itself |
| `install_lacks_bedrock` | The device isn't set up to send requests straight to Amazon Bedrock |
| `preinstalled` | The device has `sshHostProgramsPreinstalled` on |
| `credential_stays_here` | The credential kind doesn't [work on a remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host), and the host's managed settings name no launcher |
| `timed_out`, `silence` | The host or the launcher took too long to answer |
| `run_failed`, `not_json`, `too_much` | `claude auth status --json` exited with an error, or printed something other than its answer |
| `launcher_not_told` | The host's managed settings can't be read, the launcher that they name can't be used, or the host gave no answer about it |
| `lost`, `no_claude_code`, `launcher_file_not_told` | The connection dropped, or the host didn't say yet which Claude Code or launcher it has. Have the user try again |
