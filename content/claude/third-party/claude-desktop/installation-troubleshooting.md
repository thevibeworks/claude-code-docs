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

# Troubleshoot installation and setup

> Fix configuration, download, and Windows policy problems in Claude Desktop on 3P, allow it in endpoint security software, or generate a diagnostic report.

If Claude Desktop on third-party (3P) doesn't work after you [install it](https://claude.com/docs/third-party/claude-desktop/installation.md), start with the screen or message that the app shows. If the app opens normally but chats, tasks, and Code sessions fail to start, check for a [failed download](#workspace-or-claude-cli-fails-to-download) and check your [endpoint security software](#endpoint-security-software).

## Generate a diagnostic report

If installation or setup fails, generate a diagnostic report before requesting support: on the affected machine, go to **Help → Troubleshooting → Generate Diagnostic Report**, click **Export to file**, choose where to save the `.zip` file, and send that file to your Anthropic representative. If Claude's window is empty, the same menu item opens the save dialog directly.

The report contains the configuration state, application logs, and environment details needed to investigate. Conversations aren't included, but log lines can quote text from a file, a message, or a tool's output, and can name items such as files, folders, chats, and tasks. The app masks details that match known patterns, such as email addresses and common access token formats. Review the files in the `.zip` file before you send it.

## The app shows the claude.ai sign-in screen

If a device with a profile or a local configuration shows the standard claude.ai sign-in screen instead of the home screen, the configuration was not read. Check for these common causes:

* `inferenceProvider` is missing or its name is misspelled, or its value in the local configuration file or in Windows policy under `HKCU` isn't one the app recognizes
* The configuration was applied while the app was running (fully quit and relaunch)
* The configuration was written to the local config file but you're checking the managed location (or vice versa)
* On macOS, the device has both a user profile and a [machine profile](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration) for the app. Copy the keys that you still need into the machine profile, then remove the user profile
* On Windows, the configuration is in `HKCU\SOFTWARE\Policies\Claude` but the app ignores it because [machine policy is also present](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration) under `HKLM\SOFTWARE\Policies\Claude`. A `REG_EXPAND_SZ` value there counts as machine policy even though the app can't read the value, so `reg query` shows the value while the app reports the managed configuration as invalid or absent

> [!NOTE]
>
> With the Enterprise Admin Console, see [Troubleshoot setup](https://claude.com/docs/third-party/claude-desktop/admin-console.md#troubleshoot-setup).

## The app shows a configuration error

If the app shows a configuration error, it read the configuration but can't use it. For example, a required key for the chosen provider is missing or invalid, or a macOS configuration profile, Windows policy under `HKLM`, or the root-owned policy file on Linux sets [`inferenceProvider`](https://claude.com/docs/third-party/claude-desktop/configuration#inferenceprovider) to a value the app doesn't recognize.

Check **Help → Troubleshooting** or the application log:

* **macOS**: `~/Library/Logs/Claude-3p/main.log`
* **Windows**: `%LOCALAPPDATA%\Claude-3p\Logs\main.log`
* **Linux**: `~/.config/Claude-3p/logs/main.log`

## Workspace or Claude CLI fails to download

Claude Desktop downloads the VM workspace bundle and the Claude CLI binary (the agent helper described under [Endpoint security software](#endpoint-security-software)) from `downloads.claude.ai` whenever a device does not have the versions the app needs. A failed download has these signs:

* **Workspace**: when the download fails or the downloaded file does not pass verification, the app shows **Couldn't download Claude's workspace** or **Failed to start Claude's workspace**, with the download error under it, for example a message that begins "Claude's workspace download was not the expected file", "Claude's workspace download could not be unpacked on this computer", "Checksum mismatch", "Download failed", or "Request error".
* **Claude CLI binary, no earlier version on the device**: sessions in the Claude tab fail to start with **Couldn't download Claude Code** or **Couldn't install Claude Code**, or with "Host Claude Code binary not available. Check that the download completed."
* **Claude CLI binary, earlier version on the device**: sessions in the Claude tab still run on that version. The first sign of the failure can be a message in the [claude.ai import wizard](https://claude.com/docs/third-party/claude-desktop/import.md#troubleshoot-an-import-or-export). Don't remove that version. Conversations and tasks need it until the download succeeds. In Claude Desktop 19.28495.1 or later, they run on an earlier version only if it is Claude Code 2.1.308 or later, which a successful download in Claude Desktop 3.1623.4 or later puts on the device. With only an older version on the device, they fail to start as they do with none.

On a Linux device with the offline package, these messages can mean that a file in the package is damaged. See [Repair the offline package on Linux](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#repair-the-offline-package-on-linux).

### Retry the download

If an earlier attempt was only interrupted, another attempt is enough. To start another attempt, have the user do one of these for the download that failed:

* **Workspace**: start or open a task, or click **Retry** on the **Couldn't download Claude's workspace** message. If the Claude tab is on, the app also tries this download after a restart, unless [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) is `true`.
* **Claude CLI binary**: start a new conversation or task. The app also tries this download after a restart, unless [`isClaudeCodeForDesktopEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#isclaudecodefordesktopenabled) is `false`, which turns Code off. Claude Desktop 4.23118.0 or later also tries this download when the user clicks **Import** in the import wizard.

### Fix a download that keeps failing

When the same message returns on every attempt, the usual cause is a proxy, secure web gateway, or web filter between the device and `downloads.claude.ai`. Such equipment can block the app's requests, cut off the transfer partway (the workspace bundle is more than 1 GB), or return its own page in place of the file. Less often, security software on the device locks or quarantines the downloaded files.

To see whether the app reaches `downloads.claude.ai`, generate the [diagnostic report](#generate-a-diagnostic-report) on the device and open `reachability.txt` in the `.zip` file. The line for `downloads.claude.ai` starts with `✗` when the app's request failed and with `✓` when the app got any answer. A `✓` doesn't show that files arrive complete, because the answer can come from a proxy.

Make the change that fits your network:

* Allow Claude Desktop itself, not only browsers, to reach `downloads.claude.ai`, as listed under [Always required hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#always-required-hosts). The download follows the app's proxy settings, described under [Network proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md).
* If a proxy or secure web gateway inspects this traffic, make sure files from `downloads.claude.ai` reach the device complete and unchanged.
* On a network that cannot allow these downloads, deploy the [offline installer](https://claude.com/docs/third-party/claude-desktop/offline-installation.md), which includes both components. On a Windows device that already has the standard package, follow [Replace the standard package with the offline package on Windows](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#replace-the-standard-package-with-the-offline-package-on-windows). On a Linux device that already has the standard package, follow [Switch between the standard and offline packages on Linux](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#switch-between-the-standard-and-offline-packages-on-linux).

Once the device can download from `downloads.claude.ai`, have the user restart Claude Desktop and then [retry each download that failed](#retry-the-download). If the messages persist, generate a [diagnostic report](#generate-a-diagnostic-report) and send it to your Anthropic representative. It includes the errors the app logged for these downloads.

## Windows security policy blocks the workspace

On Windows, the app shows **A Windows security policy is blocking Claude's workspace** when a user-rights policy stops Claude's virtual machine from starting. On that device, tasks start, but the shell commands that Claude runs in them fail. [Advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis) in Chat, which uses the same virtual machine, fails too. The banner's **Copy details** button copies a description of the error that includes the code `0x80070569`. Standard (non-3P) installs show this banner too.

The virtual machine runs under an account in the built-in `NT VIRTUAL MACHINE\Virtual Machines` group (SID `S-1-5-83-0`), and that group needs the **Log on as a service** user right. A Group Policy that defines **Log on as a service** replaces the list of accounts on each device instead of adding to it. When the policy's list leaves this group out, or a policy lists the group under **Deny log on as a service**, the virtual machine can't start.

### Check the service logon right

Run these checks on an affected device, or before rollout on a device that your policy applies to:

* **Readiness check**: run the [readiness check](https://claude.com/docs/third-party/claude-desktop/installation.md#check-device-readiness) as an administrator on a device that has Virtual Machine Platform enabled. When the group lacks the right or is denied it, the **VM service logon right** line reads "SeServiceLogonRight not granted to S-1-5-83-0" or "SeDenyServiceLogonRight is set for S-1-5-83-0".
* **Policy that sets the right**: in an elevated Command Prompt, run `gpresult /scope computer /h gpresult.html`, then open `gpresult.html` from the current folder. On an Arm64 device, run `%windir%\SysWOW64\gpresult.exe /scope computer /h "%USERPROFILE%\gpresult.html"` instead, then open `gpresult.html` from the `%USERPROFILE%` folder. Microsoft's [gpresult reference](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/gpresult) says that on Arm64 versions of Windows, only the copy of `gpresult` in `SysWOW64` works with `/h`. Use the report to find which Group Policy Object sets **Log on as a service** for the device.

### Grant the service logon right

Group Policy overwrites a change made in a device's local security policy, so change the policy that sets the right:

* **Group Policy**: add `NT VIRTUAL MACHINE\Virtual Machines` to **Log on as a service** in every Group Policy Object that defines that right for these devices, and remove it from **Deny log on as a service** if a policy lists it there.

  Following Microsoft's [Starting or live migrating Hyper-V VMs fails](https://learn.microsoft.com/en-us/troubleshoot/windows-server/virtualization/starting-or-live-migrating-hyper-v-vms-fails), make the edit in the Group Policy Management console on a Windows computer that has Hyper-V enabled. The devices that run Claude Desktop don't need Hyper-V. In **Add User or Group**, type the group's name in full instead of searching for it. A computer that doesn't have Windows virtualization features enabled can't resolve that name.
* **Intune or another MDM**: add the group to the `UserRights/LogOnAsService` setting in Microsoft's [UserRights Policy CSP](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-userrights). In that setting, write the group as `*S-1-5-83-0`, its SID with a leading asterisk. Microsoft lists the setting for Windows 11, version 22H2 with KB5053657 and later, and for Windows 11, version 24H2 and later.

Then apply and check the change:

1. To apply a Group Policy change on a device, run `gpupdate /force` in a Command Prompt or restart the device.
2. When the changed policy has reached the device, run the [readiness check](https://claude.com/docs/third-party/claude-desktop/installation.md#check-device-readiness) again and confirm that the **VM service logon right** line reads "SeServiceLogonRight granted".
3. Have the user restart Claude Desktop and start a task.

If the banner still appears, generate a [diagnostic report](#generate-a-diagnostic-report) and send it to your Anthropic representative.

## Claude keeps crashing after a new version is installed

On macOS, Claude Desktop can show **Claude keeps crashing** after a new version is installed while the app is open. Have the user click **Restart Claude**, not **Reload**, and the app reopens on the new version. If the screen comes back after the restart, and only then, try the reinstall or the **Disable Hardware Acceleration** step that the screen suggests. To avoid the screen, see [Restart open apps after you install a new version](https://claude.com/docs/third-party/claude-desktop/updates.md#restart-open-apps-after-you-install-a-new-version).

## Endpoint security software

Claude Desktop runs chats, tasks, and Code sessions through an agent helper, a signed binary that it keeps under its user-data directory (or, with the Windows [offline installer](https://claude.com/docs/third-party/claude-desktop/offline-installation.md), inside the installed app package) and launches when a user works in the Claude or Code tab.

If your organization runs binary-authorization or EDR software (such as [Santa](https://santa.dev), CrowdStrike Falcon, or Microsoft Defender ASR) with path-based deny rules, the agent helper may be blocked from launching. The symptom is that Claude Desktop opens normally and reads the managed configuration, but chats, tasks, and Code sessions fail to start.

**Allowlist the helper by signing identity rather than path** so the rule survives version updates. The helper's path includes a `<build-id>` folder, a 12-character name that differs from one build of the helper to the next.

### Allow the agent helper on macOS

On macOS, the agent helper is at this path:

```
~/Library/Application Support/Claude-3p/claude-code/<version>/<build-id>/claude.app/Contents/MacOS/claude
```

The helper is Developer ID signed and notarized:

* Team ID: `Q6L2SF6YDW` (Anthropic PBC)
* Signing ID: `com.anthropic.claude-code`

For Santa, a `TEAMID` allow rule for `Q6L2SF6YDW` covers the helper across version updates. Standard (non-3P) installs use `~/Library/Application Support/Claude/` with the same subpath.

A Code session on the Mac can start the helper from a copy at a second path. This path stays the same when the helper updates, so macOS doesn't ask the user to approve screen capture again after each update:

```
~/Library/Application Support/Claude-3p/claude-code-fixed/<a or b>/claude.app/Contents/MacOS/claude
```

The copy has the same Team ID and Signing ID as the helper, so a rule by signing identity covers the copy too. If you allow the helper by path, allow the whole `claude-code-fixed` folder. If your security software blocks the copy, one Code session can fail to start, and Claude Desktop then starts the helper from the first path until the user restarts the app. If the copy is still blocked when Claude Desktop next checks it, Claude Desktop uses no copy for 90 days, even if you allow the folder in that time.

### Allow the agent helper on Windows

With the standard Windows installer, the agent helper is at this path:

```
%LOCALAPPDATA%\Claude-3p\claude-code\<version>\<build-id>\claude.exe
```

The helper is Authenticode-signed with publisher `Anthropic, PBC`.

For Defender ASR, a Microsoft Defender for Endpoint [certificate indicator](https://learn.microsoft.com/en-us/defender-endpoint/indicator-certificates) matches one certificate, not the publisher name. If you use certificate indicators, you need one for each of the following certificates and another whenever Anthropic renews its signing certificate:

* **Issued October 2026**: `60C2D9C51F09822FFF4F194DE9EEDB67451292D1`
* **Issued October 2025**: `0D7581D2C51C59DF686C3000C70BF543F9F6C6CB`

Export the certificates from the signatures on the Claude Desktop installer and the helper your devices run. Check each certificate's SHA-1 thumbprint against the list before you add it.

For AppLocker, allowlist by publisher rather than path. Publisher rules match the publisher name, and the listed certificates share the name `Anthropic, PBC`.

### Allow other helper programs on Windows

[SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-windows.md#allow-the-programs-in-application-control) use three more helper programs, `claude-ssh-askpass.exe`, `claude-ssh-broker.exe`, and `claude-ssh-proxy.exe`, in the installed app's `resources` folder. If your endpoint security software blocks one of them after a Claude Desktop update, have it trust the publisher `Anthropic, PBC`. If it matches certificates instead, export the certificate from the programs' signatures and check its SHA-1 thumbprint against the [listed certificates](#allow-the-agent-helper-on-windows). Don't match by path or file hash, because both change with each update.

In Claude Desktop 7.37095.0 or later, on Windows 10 version 21H2 or later and on Windows Server 2022, except with the Microsoft Store package, the app runs `claude-make-data-folder.exe` to create the [application-data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) for a user who has no data yet. `claude-make-data-folder.exe` is in the installed app's `resources` folder, and its publisher is `Anthropic, PBC`. If your endpoint security software blocks it, the app still opens and keeps that user's data inside the app package, under `%LOCALAPPDATA%\Packages\Claude_pzs8sxrjxfjjc\`. Allowing the program later doesn't move that data.
