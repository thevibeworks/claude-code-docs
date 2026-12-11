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

# Installation and setup

> Install Claude Desktop on 3P, check device readiness, and choose whether configuration reaches your devices through the Enterprise Admin Console, an MDM profile, or a bootstrap server

Claude Desktop on third-party (3P) is the standard Claude Desktop application plus a managed configuration that activates third-party inference mode. Setup is two pieces: install the regular Claude Desktop app, and deliver the configuration to it.

## System requirements

Cowork, the agent workspace at the center of Claude Desktop on 3P, has the following device requirements:

| Requirement | macOS | Windows | Linux (beta) |
| - | - | - | - |
| Operating system | macOS 14 (Sonoma) or later | Windows 10 build 19041 (version 2004) or later, including Windows 11 | Ubuntu 22.04 or later, or Debian 12 or later |
| CPU architecture | Apple silicon or Intel (x64) | x64 or Arm64 | x64 or Arm64 |
| Installer | `.dmg` | `.msix` | `.deb` |
| Memory | 8 GB minimum, 16 GB recommended | 8 GB minimum, 16 GB recommended | 8 GB minimum, 16 GB recommended |
| Recommended free disk space | 20 GB or more | 20 GB or more | 25 GB or more |

Cowork runs a virtual machine on the device, so leave room for it:

* **Memory**: the virtual machine uses up to 4 GB while it runs. On a device with 8 GB or less, Cowork can start, but tasks can run slowly.
* **Disk space**: leave the space free on the drive that holds the [application-data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives). With less than about 16 GB free, the app can refuse to download the virtual machine. In Claude Desktop 19.9903.0 and later, [`coworkVmDiskSizeGB`](https://claude.com/docs/third-party/claude-desktop/configuration#coworkvmdisksizegb) sets the size of each user's disk for Cowork's working files, from 10 GB (the default) to 100 GB. If you raise the size, add the increase to the recommended free disk space.
* **Page file (Windows)**: make sure that memory and the page file together have at least 4 GB free when Cowork starts. The [readiness check](#check-device-readiness) warns when less is free. To free more, close other apps or increase the size of the page file.

On Windows, Cowork requires the `.msix` package: fleets provisioned with the legacy `.exe` installer get Claude Desktop without Cowork, and migrating them to `.msix` enables it. Cowork also requires working hardware virtualization and, on Windows, the Virtual Machine Platform optional feature. The [readiness check](#check-device-readiness) verifies both along with the macOS and Windows requirements above.

On Linux, Cowork also needs the packages and device access listed under [Cowork requirements](https://code.claude.com/docs/en/desktop-linux#cowork-requirements). The readiness check verifies these and the CPU architecture, but not the distribution or its version.

Check these on Windows devices before rollout:

* **Apps from outside the Microsoft Store**: make sure Windows policy allows trusted app packages to install from outside the Microsoft Store. If your security baseline configures **Allow all trusted apps to install** (the `ApplicationManagement/AllowAllTrustedApps` policy), set it to enabled. Windows Developer Mode isn't required. If provisioning the `.msix` package fails with error `0x80073CFF`, check this policy.
* **Log on as a service**: Cowork's virtual machine runs under an account in the built-in `NT VIRTUAL MACHINE\Virtual Machines` group, and that group needs the **Log on as a service** user right. If your organization assigns that right through Group Policy or MDM, see [Windows security policy blocks the Cowork workspace](#windows-security-policy-blocks-the-cowork-workspace).
* **Hooks**: a [hook](https://code.claude.com/docs/en/hooks) command written for Bash needs Git for Windows on the device. If your Windows devices have hooks in plugins or in Claude Code managed settings, see [Hooks on Windows devices without Git for Windows](https://claude.com/docs/third-party/claude-desktop/extensions.md#hooks-on-windows-devices-without-git-for-windows).
* **Virtual desktops**: on virtual desktop infrastructure, Windows itself runs in a virtual machine, so Cowork's virtual machine starts only where the hosting platform exposes nested virtualization to the virtual machine that runs Windows. Run the [readiness check](#check-device-readiness) on one desktop in each pool. On desktops that reset when users sign out, also [keep each user's Windows profile](https://claude.com/docs/third-party/claude-desktop/data-storage.md#virtual-desktops).

With [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) on, a message sent from the home screen starts a Cowork session on a device that can run Cowork. On a device that can't run Cowork's virtual machine, the message starts a Chat conversation.

## Check device readiness

Before installing Claude Desktop, you can confirm that a device supports Cowork by running the readiness check: a small standalone program that requires no installation or sign-in.

| Platform | Download |
| - | - |
| macOS | [Cowork readiness check for macOS](https://claude.ai/api/desktop/darwin/universal/cowork-readiness-check/latest/redirect) |
| Windows (Arm) | [Cowork readiness check for Windows arm64](https://claude.ai/api/desktop/win32/arm64/cowork-readiness-check/latest/redirect) |
| Windows (x64) | [Cowork readiness check for Windows x64](https://claude.ai/api/desktop/win32/x64/cowork-readiness-check/latest/redirect) |
| Linux (Arm) | [Cowork readiness check for Linux arm64](https://claude.ai/api/desktop/linux/arm64/cowork-readiness-check/latest/redirect) |
| Linux (x64) | [Cowork readiness check for Linux x64](https://claude.ai/api/desktop/linux/x64/cowork-readiness-check/latest/redirect) |

Open the downloaded program to run the check. A ready device reports **This computer is ready for Cowork**.

On Linux, run the downloaded file in your terminal, from the folder that holds it and without `sudo`: `chmod +x cowork-readiness-check && ./cowork-readiness-check`. A ready device prints `Result: SUPPORTED`. Until the [QEMU and UEFI firmware packages](https://code.claude.com/docs/en/desktop-linux#cowork-requirements) are installed, the check prints `Result: NOT SUPPORTED`. `apt install claude-desktop` installs them by default.

For fleet deployments, run the check on one device of each hardware model in your fleet before the broad rollout to identify unsupported models early.

## Install the app

Download the installer for your platform:

| Platform | Installer | Download | Notes |
| - | - | - | - |
| macOS | `.dmg` | [claude.com/download](https://claude.com/download) | Drag **Claude.app** to Applications |
| Windows (x64) | `.msix` | [Claude MSIX (x64)](https://claude.ai/api/desktop/win32/x64/msix/latest/redirect) | Supports per-machine provisioning for enterprise deployment |
| Windows (Arm) | `.msix` | [Claude MSIX (arm64)](https://claude.ai/api/desktop/win32/arm64/msix/latest/redirect) | Supports per-machine provisioning for enterprise deployment |
| Linux (beta) | `.deb` | [Claude Desktop on Linux](https://code.claude.com/docs/en/desktop-linux#install) | Install with `apt` from Anthropic's repository |

On claude.com/download, the Windows download of Claude Desktop is Claude Setup (`Claude Setup.exe`), an interactive installer for a single device. On Windows devices that you manage, deploy the `.msix` package or the [offline installer](#offline-installation), and tell users not to run Claude Setup. Without an administrator's approval, Claude Setup can offer the legacy `.exe` install, which doesn't include Cowork.

For fleet rollouts, distribute the installer through your standard software-distribution mechanism.

On Windows, installing the `.msix` package requires administrator rights. Provision the package for all users of each device:

* **Intune, with auto-update enabled**: deploy the package as a Win32 app with Anthropic's [install and detection scripts](https://downloads.claude.ai/releases/enterprise/intune/Claude-Intune-README.md), and set the app's **Install behavior** to **System**.
* **Intune, with auto-update disabled** ([`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates)): deploy the package as a line-of-business app in device context, assigned to a device group.
* **Other software-distribution tools**: from the system account or an elevated PowerShell session, run `Add-AppxProvisionedPackage -Online -PackagePath <path to .msix> -SkipLicense`.

Users, including standard users, get the app after they next sign in to Windows.

Provisioning leaves an existing legacy `.exe` install in place, and users who open it don't get Cowork. Remove it as each affected user, not from the system account or an elevated session:

1. Quit Claude Desktop.
2. In a Command Prompt, run `"%LOCALAPPDATA%\AnthropicClaude\Update.exe" --uninstall -s`.
3. After the command finishes, delete the `%LOCALAPPDATA%\AnthropicClaude` folder and the Start menu shortcut `%APPDATA%\Microsoft\Windows\Start Menu\Programs\Claude.lnk`.

## Choose a configuration delivery model

Configuration reaches devices in one of three ways:

| | [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) | [MDM profile](https://claude.com/docs/third-party/claude-desktop/mdm.md) | [Bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) |
| - | - | - | - |
| What you deploy to devices | Only the app, which downloads each user's configuration when they sign in with their work account | The full configuration, exported as a `.mobileconfig` or `.reg` profile, or as the [Linux configuration file](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#the-linux-configuration-file) | A minimal profile containing only the bootstrap keys (`bootstrapUrl`, optionally `bootstrapOidc` or request headers) |
| Where settings live | In the Enterprise Admin Console, which Anthropic hosts and your administrators edit in a browser | In the profile, identical for every device the profile targets | On an HTTPS endpoint you operate, which returns each user's configuration at sign-in |
| Per-user values | Permission policies per group of users | Separate profiles per device group | The server keys its response to the signed-in user |
| Changing settings | Save the change in the console. Running apps pick it up at their next check and, for most settings, ask the user to relaunch | Export and push an updated profile | Change your server's response; devices pick it up at the next fetch, with no profile push |

Choose the Enterprise Admin Console when you want to manage the configuration centrally without operating MDM profiles or a server, and your users can sign in to Claude Desktop with a Claude account tied to their work email. Anthropic stores your user list and the settings you save. Prompts still go only to your inference provider, and conversations stay on the device. For more of what Anthropic stores, see [Where your data goes](https://claude.com/docs/third-party/claude-desktop/admin-console.md#where-your-data-goes). Contact your Anthropic representative to have an organization provisioned.

Choose an MDM profile when one configuration, or a few group-scoped profiles, covers your fleet. A profile that points at your own cloud provider or gateway needs no sign-in to Anthropic. Most MDMs support role-based distribution, so per-group configuration doesn't require a bootstrap server.

Choose a bootstrap server when your organization doesn't use MDM, or when per-user credentials or frequently changing settings would make per-group profiles unwieldy. The tradeoff is that you operate the endpoint.

On a device that has more than one of these sources, see [Which configuration source applies on a device](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device) and [Devices with a managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console.md#devices-with-a-managed-profile).

On the MDM and bootstrap paths, deploy the configuration before the app so users open Claude for the first time and land directly in the third-party deployment. With the Enterprise Admin Console, save a configuration in the console first, and users then install the app and sign in.

## Single-machine setup

For evaluating before a fleet rollout, for pilots, or for organizations that don't use MDM, a single machine can be configured directly in the app.

1. Install Claude Desktop from [claude.com/download](https://claude.com/download). Don't install it on a device where your organization has already deployed Claude Desktop. On Windows, approve the administrator prompt, or have an administrator approve it. Without that approval, the install doesn't include Cowork.
2. Launch the app. **Do not sign in or create an Anthropic account.** From the macOS menu bar (or on Windows and Linux, the application menu ☰ in the top-left of the login screen), go to **Help → Troubleshooting → Enable Developer Mode**, then **Developer → Configure Third-Party Inference…** to open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md).
3. Enter the provider, endpoint, and credential values supplied by your administrator.
4. Click **Apply Changes**, then click **Save & Restart**. The app relaunches and the sign-in screen now offers the option to start in Claude Desktop on 3P using the configuration you entered.

The configuration is written to the application's local config file and applies only to that device and user account. It can be edited from the same window at any time. To return to standard Claude Desktop, choose the Anthropic sign-in option on the sign-in screen instead.

If your organization runs a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) but doesn't use MDM, your administrator can instead supply a small configuration file containing only the bootstrap keys. Load it with **Import configuration** in the same window; the bootstrap server supplies everything else after you sign in.

When the configuration works on a single machine, roll it out to the fleet with the [delivery model you chose](#choose-a-configuration-delivery-model); on the MDM path, you can export the tested configuration as the profile you deploy.

## Verifying the deployment

On any configured device, open Claude Desktop, go to **Help → Troubleshooting → Generate Diagnostic Report**, and click **Export to file**. In the saved `.zip` file, `managed-config.txt` shows where the configuration was read from and each key's configured or default value, with secret values redacted and anything that the app could not parse listed under `Parse errors`. `provider-status.txt` shows whether the provider settings are complete and valid, and `deployment-mode.txt` shows whether the app is running in third-party mode.

Also confirm that the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) (**Developer → Configure Third-Party Inference…**) opens read-only on a managed device. If your profile deliberately sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence), an editable window is expected.

Check for misspelled keys too:

* **macOS**: the app reads managed keys from the profile by name and silently ignores a misspelled key rather than reporting an error. A window that is still editable means no recognized key reached the app, even if your MDM shows the profile as delivered.
* **Windows**: even a misspelled value under `HKLM\SOFTWARE\Policies\Claude` counts as machine policy and locks the window, so compare each key's value in `managed-config.txt` with the value you set.
* **Linux**: a misspelled key appears under `Parse errors` in `managed-config.txt` as an unrecognized key. For what the app then does, see [Keys that an earlier version does not recognize](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize).

If the app shows the standard claude.ai sign-in screen instead of Cowork, the configuration was not read. Check for these common causes:

* `inferenceProvider` is missing or its name is misspelled, or its value in the local configuration file or in Windows policy under `HKCU` isn't one the app recognizes
* The configuration was applied while the app was running (fully quit and relaunch)
* The configuration was written to the local config file but you're checking the managed location (or vice versa)
* On macOS, the device has both a user profile and a [machine profile](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration) for the app. Copy the keys that you still need into the machine profile, then remove the user profile
* On Windows, the configuration is in `HKCU\SOFTWARE\Policies\Claude` but machine policy is also present: any `REG_SZ`, `REG_EXPAND_SZ`, or `REG_DWORD` value directly under `HKLM\SOFTWARE\Policies\Claude` causes the app to ignore user policy entirely. A `REG_EXPAND_SZ` value shows as present in `reg query` output while the app reports the managed configuration as invalid or absent, because the app counts the value as machine policy but cannot read its contents

If the app shows a configuration error instead, it read the configuration but can't use it. For example, a required key for the chosen provider is missing or invalid, or a macOS configuration profile, Windows policy under `HKLM`, or the root-owned policy file on Linux sets [`inferenceProvider`](https://claude.com/docs/third-party/claude-desktop/configuration#inferenceprovider) to a value the app doesn't recognize. Check **Help → Troubleshooting** or the application log at `~/Library/Logs/Claude-3p/main.log` (macOS) / `%LOCALAPPDATA%\Claude-3p\Logs\main.log` (Windows) / `~/.config/Claude-3p/logs/main.log` (Linux).

## Troubleshooting

If installation or setup fails, generate a diagnostic report before requesting support: on the affected machine, go to **Help → Troubleshooting → Generate Diagnostic Report**, click **Export to file**, choose where to save the `.zip` file, and send that file to your Anthropic representative.

The report contains the configuration state, application logs, and environment details needed to investigate. Conversations aren't included, but log lines can quote text from a file, a message, or a tool's output, and can name items such as files, folders, chats, and tasks. The app masks details that match known patterns, such as email addresses and common access token formats. Review the files in the `.zip` file before you send it.

### Cowork workspace or Claude CLI fails to download

Claude Desktop downloads the VM workspace bundle that Cowork uses and the Claude CLI binary (the agent helper described under [Endpoint security software](#endpoint-security-software)) from `downloads.claude.ai` whenever a device does not have the versions the app needs. A failed download has these signs:

* **Workspace**: when the download fails or the downloaded file does not pass verification, the app shows **Couldn't download Claude's workspace** or **Failed to start Claude's workspace**, with the download error under it, for example a message that begins "Claude's workspace download was not the expected file", "Claude's workspace download could not be unpacked on this computer", "Checksum mismatch", "Download failed", or "Request error".
* **Claude CLI binary, no earlier version on the device**: Chat conversations and Cowork tasks fail to start with **Couldn't download Claude Code** or **Couldn't install Claude Code**, or with "Host Claude Code binary not available. Check that the download completed."
* **Claude CLI binary, earlier version on the device**: Chat conversations and Cowork tasks still run on that version. The first sign of the failure can be a message in the [claude.ai import wizard](https://claude.com/docs/third-party/claude-desktop/import.md#troubleshoot-an-import-or-export). Don't remove that version. Conversations and tasks need it until the download succeeds.

If an earlier attempt was only interrupted, another attempt is enough. To start another attempt, have the user do one of these for the download that failed:

* **Workspace**: start or open a Cowork task, or click **Retry** on the **Couldn't download Claude's workspace** message. If Cowork is on, the app also tries this download after a restart, unless [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) is `true`.
* **Claude CLI binary**: start a new conversation or task. The app also tries this download after a restart, unless [`isClaudeCodeForDesktopEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#isclaudecodefordesktopenabled) is `false`, which turns Code off. Claude Desktop 4.23118.0 or later also tries this download when the user clicks **Import** in the import wizard.

When the same message returns on every attempt, the usual cause is a proxy, secure web gateway, or web filter between the device and `downloads.claude.ai`. Such equipment can block the app's requests, cut off the transfer partway (the workspace bundle is more than 1 GB), or return its own page in place of the file. Less often, security software on the device locks or quarantines the downloaded files.

To see whether the app reaches `downloads.claude.ai`, generate the [diagnostic report](#troubleshooting) on the device and open `reachability.txt` in the `.zip` file. The line for `downloads.claude.ai` starts with `✗` when the app's request failed and with `✓` when the app got any answer. That answer can come from a proxy. A `✓` doesn't show that files arrive complete.

Make the change that fits your network:

* Allow Claude Desktop itself, not only browsers, to reach `downloads.claude.ai`, as listed under [Required egress paths](https://claude.com/docs/third-party/claude-desktop/telemetry.md#required-egress-paths). The download follows the app's proxy settings, described under [Network proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md).
* If a proxy or secure web gateway inspects this traffic, make sure files from `downloads.claude.ai` reach the device complete and unchanged.
* On a network that cannot allow these downloads, deploy the [offline installer](#offline-installation), which includes both components. On a Windows device that already has the standard package, follow [Replace the standard package with the offline package on Windows](#replace-the-standard-package-with-the-offline-package-on-windows).

Once the device can download from `downloads.claude.ai`, have the user restart Claude Desktop and then start another attempt at each download that failed. If the messages persist, generate the diagnostic report described under [Troubleshooting](#troubleshooting) and send it to your Anthropic representative. It includes the errors the app logged for these downloads.

### Windows security policy blocks the Cowork workspace

On Windows, the app shows **A Windows security policy is blocking Claude's workspace** when a user-rights policy stops Cowork's virtual machine from starting. On that device, Cowork tasks start, but the shell commands that Claude runs in them fail. [Advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis) in Chat, which uses the same virtual machine, fails too. The banner's **Copy details** button copies a description of the error that includes the code `0x80070569`. Standard (non-3P) installs show this banner too.

The virtual machine runs under an account in the built-in `NT VIRTUAL MACHINE\Virtual Machines` group (SID `S-1-5-83-0`), and that group needs the **Log on as a service** user right. A Group Policy that defines **Log on as a service** replaces the list of accounts on each device instead of adding to it. When the policy's list leaves this group out, or a policy lists the group under **Deny log on as a service**, the virtual machine can't start.

Run these checks on an affected device, or before rollout on a device that your policy applies to:

* **Readiness check**: run the [readiness check](#check-device-readiness) as an administrator on a device that has Virtual Machine Platform enabled. When the group lacks the right or is denied it, the **VM service logon right** line reads "SeServiceLogonRight not granted to S-1-5-83-0" or "SeDenyServiceLogonRight is set for S-1-5-83-0".
* **Policy that sets the right**: in an elevated Command Prompt, run `gpresult /scope computer /h gpresult.html`, then open `gpresult.html` from the current folder. Use the report to find which Group Policy Object sets **Log on as a service** for the device.

Group Policy overwrites a change made in a device's local security policy, so change the policy that sets the right:

* **Group Policy**: add `NT VIRTUAL MACHINE\Virtual Machines` to **Log on as a service** in every Group Policy Object that defines that right for these devices, and remove it from **Deny log on as a service** if a policy lists it there. Following Microsoft's [Starting or live migrating Hyper-V VMs fails](https://learn.microsoft.com/en-us/troubleshoot/windows-server/virtualization/starting-or-live-migrating-hyper-v-vms-fails), make the edit in the Group Policy Management console on a Windows computer that has Hyper-V enabled. The devices that run Claude Desktop don't need Hyper-V. In **Add User or Group**, type the group's name in full instead of searching for it. A computer that doesn't have Windows virtualization features enabled can't resolve that name.
* **Intune or another MDM**: add the group to the `UserRights/LogOnAsService` setting in Microsoft's [UserRights Policy CSP](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-userrights). In that setting, write the group as `*S-1-5-83-0`, its SID with a leading asterisk. Microsoft lists the setting for Windows 11, version 22H2 with KB5053657 and later, and for Windows 11, version 24H2 and later.

To apply a Group Policy change on a device, run `gpupdate /force` in a Command Prompt or restart the device. When the changed policy has reached the device, run the [readiness check](#check-device-readiness) again and confirm that the **VM service logon right** line reads "SeServiceLogonRight granted". Then have the user restart Claude Desktop and start a Cowork task. If the banner still appears, generate the diagnostic report described under [Troubleshooting](#troubleshooting) and send it to your Anthropic representative.

### Claude keeps crashing after a new version is installed

On macOS, Claude Desktop can show **Claude keeps crashing** after a new version is installed while the app is open. Have the user click **Restart Claude**, not **Reload**, and the app reopens on the new version. If the screen comes back after the restart, and only then, try the reinstall or the **Disable Hardware Acceleration** step that the screen suggests. To avoid the screen, see [Restart open apps after you install a new version](#restart-open-apps-after-you-install-a-new-version).

## Endpoint security software

Claude Desktop runs Chat conversations, Cowork tasks, and Code sessions through an agent helper, a signed binary that it keeps under its user-data directory (or, with the Windows [offline installer](#offline-installation), inside the installed app package) and launches when a user works in Chat, Cowork, or Code. If your organization runs binary-authorization or EDR software (such as [Santa](https://santa.dev), CrowdStrike Falcon, or Microsoft Defender ASR) with path-based deny rules, the agent helper may be blocked from launching. The symptom is that Claude Desktop opens normally and reads the managed configuration, but Chat conversations, Cowork tasks, and Code sessions fail to start.

**Allowlist the helper by signing identity rather than path** so the rule survives version updates. The helper's path includes a `<build-id>` folder, a 12-character name that differs from one build of the helper to the next.

**macOS**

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

The copy has the same Team ID and Signing ID as the helper, so a rule by signing identity covers the copy too. If you allow the helper by path, allow the whole `claude-code-fixed` folder, because Claude Desktop first runs a new copy from a subfolder of it. If your security software blocks the copy, one Code session can fail to start, and Claude Desktop then starts the helper from the first path until the user restarts the app. If the copy is still blocked when Claude Desktop next checks it, Claude Desktop uses no copy for 90 days, even if you allow the folder in that time.

**Windows**

```
%LOCALAPPDATA%\Claude-3p\claude-code\<version>\<build-id>\claude.exe
```

The helper is Authenticode-signed with publisher `Anthropic, PBC`.

For Defender ASR, a Microsoft Defender for Endpoint [certificate indicator](https://learn.microsoft.com/en-us/defender-endpoint/indicator-certificates) matches one certificate, not the publisher name. If you use certificate indicators, you need one for each of the following certificates and another whenever Anthropic renews its signing certificate:

* **Issued October 2026**: `60C2D9C51F09822FFF4F194DE9EEDB67451292D1`
* **Issued October 2025**: `0D7581D2C51C59DF686C3000C70BF543F9F6C6CB`

Export the certificates from the signatures on the Claude Desktop installer and the helper your devices run. Check each certificate's SHA-1 thumbprint against the list before you add it.

For AppLocker, allowlist by publisher rather than path. Publisher rules match the publisher name, and the listed certificates share the name `Anthropic, PBC`.

[SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#prepare-windows-devices-for-the-openssh-client) use three more helper programs, `claude-ssh-askpass.exe`, `claude-ssh-broker.exe`, and `claude-ssh-proxy.exe`, in the installed app's `resources` folder. If your endpoint security software blocks one of them after a Claude Desktop update, have it trust the publisher `Anthropic, PBC`. If it matches certificates instead, export the certificate from the programs' signatures and check its SHA-1 thumbprint against the listed certificates. Don't match by path or file hash, because both change with each update.

In Claude Desktop 7.37095.0 or later, on Windows 10 version 21H2 or later and on Windows Server 2022, except with the Microsoft Store package, the app runs `claude-make-data-folder.exe` to create the [application-data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) for a user who has no data yet. `claude-make-data-folder.exe` is in the installed app's `resources` folder, and its publisher is `Anthropic, PBC`. If your endpoint security software blocks it, the app still opens and keeps that user's data inside the app package, under `%LOCALAPPDATA%\Packages\Claude_pzs8sxrjxfjjc\`. Allowing the program later doesn't move that data.

## Offline installation

Standard installs fetch two large runtime components from `downloads.claude.ai`: the VM workspace bundle that Cowork uses, and the Claude CLI binary. For networks that cannot reach `downloads.claude.ai`, Anthropic publishes an offline installer variant with both components built into the installer package and verified against checksums compiled into the application, so sessions can start without any connection to Anthropic. The offline installers are several gigabytes larger than the standard ones.

Each supported platform and architecture has a fixed download URL that serves the current offline installer:

| Platform | Format | Download URL |
| - | - | - |
| Windows (x64) | `.msix` | `https://claude.ai/api/desktop/win32/x64/offline/latest/redirect` |
| Windows (Arm) | `.msix` | `https://claude.ai/api/desktop/win32/arm64/offline/latest/redirect` |
| macOS (Apple silicon) | `.dmg` | `https://claude.ai/api/desktop/darwin/arm64/offline/latest/redirect` |
| macOS (Intel) | `.dmg` | `https://claude.ai/api/desktop/darwin/x64/offline/latest/redirect` |

Each URL responds with an HTTP redirect to a versioned installer file, so any HTTP client that follows redirects downloads the installer directly. New versions of Claude Desktop roll out to connected devices gradually; these URLs serve the newest version whose rollout has completed. The redirect's `Location` header contains the version number, so tooling can detect a new version by requesting the URL without following the redirect.

If the offline installer for the version the URL serves is not yet available, the download fails with HTTP 404 rather than falling back to an older installer; this can happen just after a new version appears in the `Location` header. Keep the installer you last downloaded and retry later.

Download the installer from a connected machine and bring it across your boundary with your usual software-distribution process.

Pair the offline installer with [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates). The app cannot reach the update feed from an air-gapped network, and you update the fleet by distributing each new offline installer through your MDM. Also set [`modelCatalogEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogenabled) to `false`, or point [`modelCatalogUrl`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogurl) at a mirror inside your network. Otherwise the app tries to fetch the signed model catalog from `downloads.claude.ai` at launch and every 5 to 15 minutes after that, and while those requests fail the model picker keeps the names and effort options that ship with the app. With updates and the catalog fetch handled this way, the only egress an air-gapped deployment needs is your inference provider; see [Telemetry and egress](https://claude.com/docs/third-party/claude-desktop/telemetry.md#required-egress-paths).

### Replace the standard package with the offline package on Windows

In an elevated Windows PowerShell session, list the installed and provisioned packages:

```powershell theme={null}
Get-AppxPackage -AllUsers -Name Claude
Get-AppxProvisionedPackage -Online | Where-Object DisplayName -eq 'Claude'
```

* **One installed package, provisioned, an older `Version` than your offline package**: remove nothing. Have each signed-in user select **☰ > File > Exit** in Claude Desktop. [Back up each user's data](#back-up-user-data-before-a-package-change). Then run `Add-AppxProvisionedPackage -Online -PackagePath <path to offline .msix> -SkipLicense`. Users get the new version after they next sign in to Windows.
* **One installed package, the same `Version`**: follow [Replace a package when the versions match](#replace-a-package-when-the-versions-match). `Add-AppxProvisionedPackage` alone fails with error `0x80073CFB` ("The provided package is already installed") and removes the standard package's provisioning. If the package is provisioned, Anthropic's [`Install-Claude.ps1`](https://downloads.claude.ai/releases/enterprise/intune/Claude-Intune-README.md) prints "Nothing to do.", exits with code 0, and leaves the standard package in place.
* **More than one installed package**: have each user sign out of Windows, sign in, start Claude Desktop, and select **☰ > File > Exit**. Then list the packages again.
* **Anything else, or still more than one**: remove nothing and contact your Anthropic representative.

#### Back up user data before a package change

As a precaution before you change the package, back up these folders, where they exist, for every user of the device. They can hold the user's [conversations and settings](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives). Before you copy, run `Get-Process -Name claude -ErrorAction SilentlyContinue` in an elevated Windows PowerShell session, and go on only when it lists nothing.

* `C:\Users\<user>\AppData\Local\Claude-3p`
* `C:\Users\<user>\AppData\Local\Packages\Claude_pzs8sxrjxfjjc\LocalCache`

For the backup:

* **Tool**: use a copy tool that supports paths longer than 260 characters, and check that it copied every file
* **Size**: each folder can be 10 GB or more
* **Profiles you can't reach**: a profile in a container that isn't attached, for example, isn't in the backup
* **Protection**: the backup holds full conversations and sign-ins. Encrypt it, restrict access to it, and delete it when you no longer need it.
* **Restore**: contact your Anthropic representative

#### Replace a package when the versions match

Copy the offline `.msix` to each device. Complete these steps on one device first.

> [!WARNING]
>
> Once you remove the standard package, no user has Claude Desktop until you provision the offline package. In that time, Windows can delete each user's `C:\Users\<user>\AppData\Local\Packages\Claude_pzs8sxrjxfjjc` folder, for example when the user signs in. Make sure nobody signs in to Windows, signs out, or restarts the device until provisioning succeeds.

**1. Check where each user's data is**

Do this on each device, before you remove its package. From the system account or an elevated session, look in every user's profile, including users who aren't signed in, for these folders:

* `C:\Users\<user>\AppData\Local\Packages\Claude_pzs8sxrjxfjjc\LocalCache\Local\Claude-3p`
* `C:\Users\<user>\AppData\Local\Packages\Claude_pzs8sxrjxfjjc\LocalCache\Roaming\Claude-3p`

Find the first case that fits the device:

* **At least one user has one of these folders, or the device's Windows build is below 22000 (for example, Windows 10)**: don't remove the package, and contact your Anthropic representative. The `Claude_pzs8sxrjxfjjc` folder can hold [conversations and settings](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) of Claude Desktop on 3P.
* **You can't look in a user's profile, for example because the user's profile container isn't attached or access is denied**: don't remove the package, and contact your Anthropic representative.
* **Any other device**: go on to the next step. The conversations and settings of Claude Desktop on 3P stay in `C:\Users\<user>\AppData\Local\Claude-3p`, outside the folder that Windows can delete. The `Claude_pzs8sxrjxfjjc` folder can hold data from Claude Desktop used outside 3P. The [backup](#back-up-user-data-before-a-package-change) in a later step covers its `LocalCache` folder.

**2. Quit Claude Desktop**

Have each signed-in user select **☰ > File > Exit**. The removal doesn't close an open app, and the provisioning then fails.

List the `claude` processes:

```powershell theme={null}
Get-Process -Name claude -ErrorAction SilentlyContinue
```

Go on only when it lists nothing.

**3. Back up each user's data**

Follow [Back up user data before a package change](#back-up-user-data-before-a-package-change).

**4. Remove the standard package**

Run `Get-Process -Name claude -ErrorAction SilentlyContinue` again, and go on only when it lists nothing.

From the system account, run [`Uninstall-Claude.ps1`](https://downloads.claude.ai/releases/enterprise/intune/Claude-Intune-README.md). Otherwise, run these commands with the `PackageFullName` that `Get-AppxPackage` listed:

```powershell theme={null}
Get-AppxProvisionedPackage -Online | Where-Object DisplayName -eq 'Claude' | Remove-AppxProvisionedPackage -Online
Remove-AppxPackage -Package <PackageFullName> -AllUsers
```

Run `Get-AppxPackage -AllUsers -Name Claude` again. If it still lists a package, don't provision, don't have users sign out, and contact your Anthropic representative.

**5. Provision the offline package**

Right after the removal, run `Install-Claude.ps1 -MsixPath <path to offline .msix>` from the system account, or this command from an elevated session:

```powershell theme={null}
Add-AppxProvisionedPackage -Online -PackagePath <path to offline .msix> -SkipLicense
```

If the command fails with error `0x80070005` ("Access is denied"), or the script prints "ERROR: Access is denied." and exits with code 1, have each signed-in user select **☰ > File > Exit**. Then run it again right away. If it fails again or with another error, don't restart or have users sign out, and contact your Anthropic representative.

**6. Check the result**

Users get the app after they next sign in to Windows. Have a user without administrator rights who has used Claude Desktop sign in and confirm that a conversation and a Cowork task start and that earlier conversations are listed. If they don't, contact your Anthropic representative.

### SSH remote sessions with the offline installer

With the offline installer, neither the device nor the host needs to reach `downloads.claude.ai` to set up a Linux host for an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md). The installed Claude Desktop package then includes copies of the two programs that Claude Desktop [puts on a host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#host-requirements), the remote server and the Claude Code engine. Claude Desktop uses those copies without a setting.

* **Linux hosts**: both programs are included for x64 and arm64, with glibc or musl. Claude Desktop uploads them over the SSH connection. Expect an upload for each user account on a host and each Claude Desktop version, of about 3 MB for the remote server and 100 MB for the engine.
* **macOS and Windows hosts**: neither program is included. If `downloads.claude.ai` is blocked, the session fails with a message that the installer doesn't include the programs, so connect to Linux hosts only.
* **Updates of both programs**: the Claude Desktop version determines the version of both programs. With [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) set, both programs change on your hosts only when you distribute a new installer. Claude Desktop also starts the engine with [`DISABLE_AUTOUPDATER`](https://code.claude.com/docs/en/env-vars) set to `1`, which turns off the engine's background updates.

The host still has to reach your inference endpoint and, if configured, your OTLP collector. See [Host requirements](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#host-requirements).

## Updates

By default, on macOS and Windows, Claude Desktop downloads updates from Anthropic's update server automatically. It then restarts itself to install the update after 10 minutes with no Claude window in use and no task running. It also waits while an export or import that someone started is still running. On macOS it reopens by itself; on Windows, it may stay closed until someone opens it. On Linux, new versions arrive [through apt](https://claude.com/docs/third-party/claude-desktop/telemetry.md#auto-updates), whatever the value of `disableAutoUpdates`.

If the update still isn't installed 72 hours after the download, the app restarts itself, waiting for 10 minutes of user inactivity before doing so. This enforcement is always on and offers no in-app prompt to defer the restart; the `autoUpdaterEnforcementHours` key tunes the 72-hour window rather than enabling it. The hours count only while the app is open and the computer is awake. With or without the key, the restart waits while Claude is working on a task or the update server gives no answer.

In 3P deployments you can:

* **Leave auto-update enabled** (recommended) so fixes reach users without IT intervention. Set `autoUpdaterEnforcementHours` to shorten the enforcement window (1 to 72 hours; values above 72 are rejected). Setting the key also makes the window strict: the restart fires as soon as the window elapses, without waiting for a pause in user activity. The key doesn't delay an update, which usually installs sooner. Setting the key also rules out the wait of up to 12 hours that an automatic update otherwise makes on a Low Data or metered network. To let an update install sooner on an idle device where a Claude window stays in front, set [`autoUpdaterIdleRestartHours`](https://claude.com/docs/third-party/claude-desktop/configuration#autoupdateridlerestarthours) to a number of hours below the enforcement window.
* **Switch to a slower release channel** by setting [`releaseChannel`](https://claude.com/docs/third-party/claude-desktop/configuration#releasechannel) to `staggered`. Devices on the default release channel, `stable`, take each release as it rolls out. Devices on `staggered` typically trail `stable` by 7-14 days. Usually once a week, Anthropic marks a tested release from `stable` as the new `staggered` release. Urgent fixes may be released sooner. Features and fixes, including security fixes, reach `staggered` devices later.
* **Disable auto-update** (`disableAutoUpdates`) and redistribute new builds through your MDM on your own cadence. This is required for [air-gapped environments](#offline-installation) but means your IT team owns the update pipeline. To move open apps to each version you install, see [Restart open apps after you install a new version](#restart-open-apps-after-you-install-a-new-version).

> [!WARNING]
>
> `stable` is the default. Moving a device from `staggered` to `stable` updates it to a newer release, and setting `staggered` again doesn't move it back to the older one. Removing `releaseChannel`, or setting it only where the device doesn't read it, does the same. A device on `staggered` that's ahead of the `staggered` release gets no updates until `staggered` passes its version.

Set `releaseChannel` in:

* **An MDM profile that sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence)**: put the key in that profile, even if the device also has a bootstrap server or the admin console
* **A [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md)**: return the key from the server, because [its response replaces the value in the profile that sets `bootstrapUrl`](https://claude.com/docs/third-party/claude-desktop/configuration-format#which-configuration-source-applies-on-a-device)
* **The [admin console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: open **Organization settings**, go to the **Telemetry & updates** page, and set the **Release channel**
* **Any other configuration, with no bootstrap server and no admin console**, such as an MDM profile that sets the inference provider: put the key with the rest of that configuration

`releaseChannel` has no effect on Linux or on installs from the Microsoft Store.

App versions from before `releaseChannel` existed may reject a Windows or Linux machine policy that names it, and then turn off local settings.

See [Telemetry and egress](https://claude.com/docs/third-party/claude-desktop/telemetry.md) for the network paths the updater uses.

### Update Claude Desktop on Macs with standard user accounts

On a Mac where you installed the `.pkg` of Claude Desktop 7.37095.0 or later, a user with a standard account gets automatic updates with no administrator prompt.

macOS asks a standard user for an administrator's name and password before an update installs in these cases:

* **Macs where the app came from an earlier `.pkg`, or is in `/Applications` from the `.dmg`**: deploy the `.pkg` of Claude Desktop 7.37095.0 or later with your MDM, without repackaging it, while Claude Desktop isn't running. The `.pkg` must be at least as new as the app on the Mac, because macOS leaves a newer app unchanged and still reports that the install succeeded. The [`.pkg` download link](https://claude.ai/api/desktop/darwin/universal/pkg/latest/redirect) serves the newest version whose rollout has completed. To see that version, send a `GET` request to the link without following the redirect, and read the version number in the `Location` header. Wait to deploy until that version is 7.37095.0 or later and at least as new as the app on the Mac.
* **Macs that several people use**: after an update installs for one standard user, macOS asks the Mac's other standard users before the next update installs. After an update installs for an administrator, or after an administrator enters their name and password at that prompt, macOS asks every standard user. To avoid the prompt on such a Mac, stop automatic updates and deploy each version yourself.
* **Macs with a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) or the [admin console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: until the app has downloaded the server's or console's configuration once for a user, macOS can ask that user. For example, macOS can ask before the user's first sign-in.

To stop automatic updates, set [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) to `true` where you would set [`releaseChannel`](#updates). In the admin console, turn on the **Block auto-updates** switch on the **Telemetry & updates** page.

### Restart open apps after you install a new version

When you install new versions with your own tools, an install can land while Claude Desktop is open. If you set [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates), the open app finds the newer version on the device and shows **Relaunch to update** in the sidebar. Clicking **Relaunch to update** moves the person to the newer version.

* **macOS**: install while Claude Desktop isn't running. Otherwise have people quit and reopen Claude Desktop, or click **Relaunch to update** where it shows, soon after the install. Until they do, new windows and some features may fail even while the open window still works.
* **Windows**: with `disableAutoUpdates` set, the app shows **Relaunch to update** for installs from the `.msix` package. Clicking it closes Claude Desktop, and Windows may then open the newer version. If Claude Desktop stays closed, open it again to get the newer version. Quitting and reopening Claude Desktop without the click can start the earlier version again, while signing out of Windows and back in moves the person to the newer version.

With `disableAutoUpdates` set, you can also have Claude Desktop restart itself when nobody clicks. Two keys control the restart:

* [`installedUpdateEnforcementEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#installedupdateenforcementenabled): set it to `true` to turn on the restart, which is off by default
* [`installedUpdateEnforcementHours`](https://claude.com/docs/third-party/claude-desktop/configuration#installedupdateenforcementhours): how long the app waits after it finds the newer version. With a number from 1 to 72, the app restarts when those hours end, even while someone is using the computer. With the key unset, the app waits 72 hours and then until the computer has been idle for 10 minutes.

The hours count only while the app is open and the computer is awake, and they start again from zero each time the app starts. The restart also waits while Claude is working on a task, except a task on an SSH host that the app expects to pick up again afterward.

On Windows, the restart covers installs from the `.msix` package. Claude Desktop closes and switches to the newest version on the device, and Windows may then open it. If the configuration that turns on the restart also reaches Windows devices, plan for the following:

* **Claude Desktop can stay closed**: if Windows doesn't open Claude Desktop, scheduled tasks and other background work stop until someone opens it.
* **Windows can refuse the switch**: Claude Desktop comes back on the version it had and shows **Relaunch to update** again. Claude Desktop doesn't try the switch again by itself until it next starts, such as after someone quits and reopens it, or until you install a newer version.
* **Other people use the same computer**: the switch can end the Cowork tasks of anyone else signed in to it, and the newest version on the device can be one that was installed for someone else.

Set the restart keys in the same place as `disableAutoUpdates`, such as the same MDM profile or configuration file. If an MDM profile that sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence) sets `installedUpdateEnforcementHours`, the device ignores `installedUpdateEnforcementEnabled` from every other source, such as a configuration file or a bootstrap server, so set `installedUpdateEnforcementEnabled` in that profile too.

> [!NOTE]
>
> Add the restart keys after your devices have a version that supports them. An earlier version can show people a configuration warning at every launch, or reject the managed configuration that holds the keys and ignore the device's own configuration too.
