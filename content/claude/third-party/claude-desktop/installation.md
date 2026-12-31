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

> Check that your devices can run Claude Desktop on 3P, choose how to deliver the configuration, install the app, and verify the deployment.

Claude Desktop on third-party (3P) is the standard Claude Desktop application plus a managed configuration that activates third-party inference mode. To roll it out, [check your devices](#system-requirements), [choose how to deliver the configuration](#choose-a-configuration-delivery-model), [install the app](#install-the-app), and [verify the deployment](#verifying-the-deployment). To try it first, [set up a single machine](#single-machine-setup).

## System requirements

In a [task](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#what-users-see-with-unified-claude), Claude works with files and tools on the user's device. To run tasks with all their tools, Claude Desktop on 3P needs a device that meets these requirements:

| Requirement | macOS | Windows | Linux (beta) |
| - | - | - | - |
| Operating system | macOS 14 (Sonoma) or later | Windows 10 build 19041 (version 2004) or later, including Windows 11 | Ubuntu 22.04 or later, or Debian 12 or later |
| CPU architecture | Apple silicon or Intel (x64) | x64 or Arm64 | x64 or Arm64 |
| Installer | `.dmg` or `.pkg` | `.msix` | `.deb` |
| Memory | 8 GB minimum, 16 GB recommended | 8 GB minimum, 16 GB recommended | 8 GB minimum, 16 GB recommended |
| Recommended free disk space | 20 GB or more | 20 GB or more | 25 GB or more |

Claude Desktop runs a virtual machine on the device for tasks, so leave room for it:

* **Memory**: the virtual machine uses up to 4 GB while it runs. On a device with 8 GB or less, the virtual machine can start, but tasks can run slowly.
* **Disk space**: leave the space free on the drive that holds the [application-data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives). With less than about 16 GB free, the app can refuse to download the virtual machine. In Claude Desktop 19.9903.0 and later, [`workspaceVmDiskSizeGB`](https://claude.com/docs/third-party/claude-desktop/configuration#workspacevmdisksizegb) sets the size of each user's disk for the working files of tasks, from 10 GB (the default) to 100 GB. On a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway), and before Claude Desktop 19.28495.0, use the key's earlier name, `coworkVmDiskSizeGB`. If you raise the size, add the increase to the recommended free disk space.
* **Page file (Windows)**: make sure that memory and the page file together have at least 4 GB free when the virtual machine starts. The [readiness check](#check-device-readiness) warns when less is free. To free more, close other apps or increase the size of the page file.

The virtual machine also requires working hardware virtualization and, on Windows, the Virtual Machine Platform optional feature. The [readiness check](#check-device-readiness) verifies both along with the macOS and Windows requirements above.

On Linux, the virtual machine also needs the packages and device access listed under [the Linux requirements](https://code.claude.com/docs/en/desktop-linux#cowork-requirements). The readiness check verifies these and the CPU architecture, but not the distribution or its version.

### Tasks without the virtual machine

In Claude Desktop 20.3155.0 or later, users can also run tasks on a device that can't run Claude's virtual machine. Tasks on such a device have these limits:

* **Shell commands**: Claude can't run shell commands in a task
* **File formats**: Claude can't create Word, Excel, PowerPoint, or PDF files in a task, and writes Markdown, HTML, or CSV files instead

In Claude Desktop 20.10192.0 or later, these limits also apply to tasks on a Windows device with the [legacy `.exe` install](#prepare-windows-devices), because that install leaves out the virtual machine. Before Claude Desktop 20.10192.0, a device with that install can't run tasks.

On some Windows devices, the app finds out that the virtual machine can't run only when the virtual machine fails to start, for example because virtualization is off in the firmware or because a [security policy blocks it](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#windows-security-policy-blocks-the-workspace). On these devices, tasks start in every version, and the shell commands that Claude runs in them fail.

On other devices that can't run the virtual machine, no tasks run before Claude Desktop 20.3155.0. With [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) on, a message sent from the home screen then starts a Chat conversation. After the update, [scheduled tasks](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md) that a user already has on such a device start to run at their next scheduled time. The app skips the runs that the tasks missed before the update, and turns off a one-time task whose time has passed.

### Prepare Windows devices

Check these on Windows devices before rollout:

* **Installer**: to let Claude run shell commands in tasks, install the `.msix` package. An install from the legacy `.exe` installer has no virtual machine, so its tasks have the limits under [Tasks without the virtual machine](#tasks-without-the-virtual-machine). [Move those devices to the `.msix` package](#deploy-to-windows-devices).
* **Apps from outside the Microsoft Store**: make sure Windows policy allows trusted app packages to install from outside the Microsoft Store. If your security baseline configures **Allow all trusted apps to install** (the `ApplicationManagement/AllowAllTrustedApps` policy), set it to enabled. Windows Developer Mode isn't required. If provisioning the `.msix` package fails with error `0x80073CFF`, check this policy.
* **Log on as a service**: if your organization assigns this user right through Group Policy or MDM, the policy can stop Claude's virtual machine from starting. See [Windows security policy blocks the workspace](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#windows-security-policy-blocks-the-workspace).
* **Hooks**: a [hook](https://code.claude.com/docs/en/hooks) command written for Bash needs Git for Windows on the device. If your Windows devices have hooks in plugins or in Claude Code managed settings, see [Hooks on Windows devices without Git for Windows](https://claude.com/docs/third-party/claude-desktop/hooks.md#hooks-on-windows-devices-without-git-for-windows).
* **Virtual desktops**: on virtual desktop infrastructure, Windows itself runs in a virtual machine, so Claude's virtual machine starts only where the hosting platform exposes nested virtualization to the virtual machine that runs Windows. Run the [readiness check](#check-device-readiness) on one desktop in each pool. On desktops that reset when users sign out, also [keep each user's Windows profile](https://claude.com/docs/third-party/claude-desktop/data-storage.md#virtual-desktops).

## Check device readiness

Before installing Claude Desktop, you can confirm that a device can run Claude's virtual machine by running the readiness check: a small standalone program that requires no installation or sign-in.

| Platform | Download |
| - | - |
| macOS | [Readiness check for macOS](https://claude.ai/api/desktop/darwin/universal/cowork-readiness-check/latest/redirect) |
| Windows (Arm) | [Readiness check for Windows arm64](https://claude.ai/api/desktop/win32/arm64/cowork-readiness-check/latest/redirect) |
| Windows (x64) | [Readiness check for Windows x64](https://claude.ai/api/desktop/win32/x64/cowork-readiness-check/latest/redirect) |
| Linux (Arm) | [Readiness check for Linux arm64](https://claude.ai/api/desktop/linux/arm64/cowork-readiness-check/latest/redirect) |
| Linux (x64) | [Readiness check for Linux x64](https://claude.ai/api/desktop/linux/x64/cowork-readiness-check/latest/redirect) |

Open the downloaded program to run the check. A ready device reports **This computer is ready for Claude's workspace**.

On Linux, run the downloaded file in your terminal, from the folder that holds it and without `sudo`: `chmod +x cowork-readiness-check && ./cowork-readiness-check`. A ready device prints `Result: SUPPORTED`. Until the [QEMU and UEFI firmware packages](https://code.claude.com/docs/en/desktop-linux#cowork-requirements) are installed, the check prints `Result: NOT SUPPORTED`. `apt install claude-desktop` installs them by default.

For fleet deployments, run the check on one device of each hardware model in your fleet before the broad rollout to identify unsupported models early.

## Choose a configuration delivery model

Configuration reaches devices in one of three ways:

| | [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) | [MDM profile](https://claude.com/docs/third-party/claude-desktop/mdm.md) | [Bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) |
| - | - | - | - |
| What you deploy to devices | Only the app, which downloads each user's configuration when they sign in with their work account | The full configuration, exported as a `.mobileconfig` or `.reg` profile, or as the [Linux configuration file](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#the-linux-configuration-file) | A minimal profile containing only the bootstrap keys (`bootstrapUrl`, optionally `bootstrapOidc` or request headers) |
| Where settings live | In the Enterprise Admin Console, which Anthropic hosts and your administrators edit in a browser | In the profile, identical for every device the profile targets | On an HTTPS endpoint you operate, which returns each user's configuration at sign-in |
| Per-user values | Permission policies per group of users | Separate profiles per device group | The server keys its response to the signed-in user |
| Changing settings | Save the change in the console. Running apps pick it up at their next check and, for most settings, ask the user to relaunch | Export and push an updated profile | Change your server's response; devices pick it up at the next fetch, with no profile push |

Choose the one that fits your organization:

* **Enterprise Admin Console**: you want to manage the configuration centrally without operating MDM profiles or a server, and your users can sign in to Claude Desktop with a Claude account tied to their work email. Anthropic stores your user list and the settings you save. Prompts still go only to your inference provider, and conversations stay on the device. For more of what Anthropic stores, see [Where your data goes](https://claude.com/docs/third-party/claude-desktop/admin-console-data.md). Contact your Anthropic representative to have an organization provisioned.
* **MDM profile**: one configuration, or a few group-scoped profiles, covers your fleet. A profile that points at your own cloud provider or gateway needs no sign-in to Anthropic.
* **Bootstrap server**: your organization doesn't use MDM, or per-user credentials or frequently changing settings would make per-group profiles unwieldy.

On a device that has more than one of these sources, see [Which configuration source applies on a device](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device) and [Devices with a managed profile](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#devices-with-a-managed-profile).

On the MDM and bootstrap paths, deploy the configuration before the app so users open Claude for the first time and land directly in the third-party deployment. With the Enterprise Admin Console, save a configuration in the console first, and users then install the app and sign in.

## Install the app

Download the installer for your platform:

| Platform | Installer | Download | Notes |
| - | - | - | - |
| macOS | `.dmg` | [claude.com/download](https://claude.com/download) | Drag **Claude.app** to Applications |
| macOS | `.pkg` | [Claude PKG](https://claude.ai/api/desktop/darwin/universal/pkg/latest/redirect) | Deploy with your MDM to [Macs with standard user accounts](https://claude.com/docs/third-party/claude-desktop/updates.md#update-claude-desktop-on-macs-with-standard-user-accounts) |
| Windows (x64) | `.msix` | [Claude MSIX (x64)](https://claude.ai/api/desktop/win32/x64/msix/latest/redirect) | Supports per-machine provisioning for enterprise deployment |
| Windows (Arm) | `.msix` | [Claude MSIX (arm64)](https://claude.ai/api/desktop/win32/arm64/msix/latest/redirect) | Supports per-machine provisioning for enterprise deployment |
| Linux (beta) | `.deb` | [Claude Desktop on Linux](https://code.claude.com/docs/en/desktop-linux#install) | Install with `apt` from Anthropic's repository |

> [!NOTE]
>
> If your devices can't reach `downloads.claude.ai`, see [Offline installation](https://claude.com/docs/third-party/claude-desktop/offline-installation.md). To update that package on Linux, see [Update the offline package on Linux](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#update-the-offline-package-on-linux).

If your devices run binary-authorization or EDR software, see [Endpoint security software](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#endpoint-security-software) for the programs to allow.

### Deploy to Windows devices

On Windows, installing the `.msix` package requires administrator rights. Provision the package for all users of each device:

* **Intune, with auto-update enabled**: deploy the package as a Win32 app with Anthropic's [install and detection scripts](https://downloads.claude.ai/releases/enterprise/intune/Claude-Intune-README.md), and set the app's **Install behavior** to **System**.
* **Intune, with auto-update disabled** ([`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates)): deploy the package as a line-of-business app in device context, assigned to a device group.
* **Other software-distribution tools**: from the system account or an elevated PowerShell session, run `Add-AppxProvisionedPackage -Online -PackagePath <path to .msix> -SkipLicense`.

Users, including standard users, get the app after they next sign in to Windows.

On claude.com/download, the Windows download of Claude Desktop is Claude Setup (`Claude Setup.exe`), an interactive installer for a single device. On Windows devices that you manage, deploy the `.msix` package or the [offline installer](https://claude.com/docs/third-party/claude-desktop/offline-installation.md), and tell users not to run Claude Setup. Without an administrator's approval, Claude Setup can offer the legacy `.exe` install, which has no virtual machine and so [limits what Claude can do in tasks](#tasks-without-the-virtual-machine).

### Remove a legacy Windows install

Provisioning the `.msix` package leaves an existing legacy `.exe` install in place, and users who open it get only [tasks without the virtual machine](#tasks-without-the-virtual-machine). Remove it as each affected user, not from the system account or an elevated session:

1. Quit Claude Desktop.
2. In a Command Prompt, run `"%LOCALAPPDATA%\AnthropicClaude\Update.exe" --uninstall -s`.
3. After the command finishes, delete the `%LOCALAPPDATA%\AnthropicClaude` folder and the Start menu shortcut `%APPDATA%\Microsoft\Windows\Start Menu\Programs\Claude.lnk`.

## Single-machine setup

Configure a single machine directly in the app for an evaluation or a pilot, or if your organization doesn't use MDM.

1. Install Claude Desktop from [claude.com/download](https://claude.com/download). Don't install it on a device where your organization has already deployed Claude Desktop. On Windows, approve the administrator prompt, or have an administrator approve it. Without that approval, Claude [can't run shell commands in tasks](#tasks-without-the-virtual-machine).
2. Launch the app. **Do not sign in or create an Anthropic account.** From the macOS menu bar (or on Windows and Linux, the application menu ☰ in the top-left of the login screen), go to **Help → Troubleshooting → Enable Developer Mode**, then **Developer → Configure Third-Party Inference…** to open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md).
3. Enter the provider, endpoint, and credential values. Get them from your administrator, or follow the guide for an [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md), [Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/bedrock.md), [Amazon Bedrock Mantle](https://claude.com/docs/third-party/claude-desktop/mantle.md), [Claude Platform on AWS](https://claude.com/docs/third-party/claude-desktop/claude-platform-on-aws.md), [Google Cloud's Agent Platform](https://claude.com/docs/third-party/claude-desktop/vertex.md), [Claude Models on Google Cloud (Anthropic managed)](https://claude.com/docs/third-party/claude-desktop/google-cloud-anthropic-managed.md), [Microsoft Foundry](https://claude.com/docs/third-party/claude-desktop/foundry.md), or the [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md).
4. Click **Apply Changes**, then click **Save & Restart**. The app relaunches and the sign-in screen now offers the option to start in Claude Desktop on 3P using the configuration you entered.

The configuration is written to the application's local config file and applies only to that device and user account. It can be edited from the same window at any time. To return to standard Claude Desktop, choose the Anthropic sign-in option on the sign-in screen instead.

If your organization runs a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) but doesn't use MDM, your administrator can instead supply a small configuration file containing only the bootstrap keys. Load it with **Import configuration** in the same window; the bootstrap server supplies everything else after you sign in.

When the configuration works on a single machine, roll it out to the fleet with the [delivery model you chose](#choose-a-configuration-delivery-model); on the MDM path, you can export the tested configuration as the profile you deploy.

## Verifying the deployment

On any configured device, open Claude Desktop, go to **Help → Troubleshooting → Generate Diagnostic Report**, and click **Export to file**. In the saved `.zip` file, check these files:

* **`managed-config.txt`**: shows where the configuration was read from and each key's configured or default value, with secret values redacted and anything that the app could not parse listed under `Parse errors`.
* **`provider-status.txt`**: shows whether the provider settings are complete and valid.
* **`deployment-mode.txt`**: shows whether the app is running in third-party mode. If it isn't, see [Troubleshooting](#troubleshooting).

Also confirm that the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) (**Developer → Configure Third-Party Inference…**) opens read-only on a managed device. If your profile deliberately sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence), an editable window is expected.

Check for misspelled keys too:

* **macOS**: the app reads managed keys from the profile by name and silently ignores a misspelled key rather than reporting an error. A window that is still editable means no recognized key reached the app, even if your MDM shows the profile as delivered.
* **Windows**: even a misspelled value under `HKLM\SOFTWARE\Policies\Claude` counts as machine policy and locks the window, so compare each key's value in `managed-config.txt` with the value you set.
* **Linux**: a misspelled key appears under `Parse errors` in `managed-config.txt` as an unrecognized key. For what the app then does, see [Keys that an earlier version does not recognize](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize).

## Troubleshooting

If installation or setup fails, find the symptom, or [generate a diagnostic report](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#generate-a-diagnostic-report) for your Anthropic representative:

* [The app shows the claude.ai sign-in screen](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#the-app-shows-the-claude-ai-sign-in-screen)
* [The app shows a configuration error](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#the-app-shows-a-configuration-error)
* [Workspace or Claude CLI fails to download](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#workspace-or-claude-cli-fails-to-download)
* [Windows security policy blocks the workspace](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#windows-security-policy-blocks-the-workspace)
* [Claude keeps crashing after a new version is installed](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#claude-keeps-crashing-after-a-new-version-is-installed)
* [Endpoint security software blocks chats, tasks, and Code sessions](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#endpoint-security-software)

## Next steps

Follow the guide for your task:

* [Manage updates](https://claude.com/docs/third-party/claude-desktop/updates.md), including on [Macs with standard user accounts](https://claude.com/docs/third-party/claude-desktop/updates.md#update-claude-desktop-on-macs-with-standard-user-accounts)
* [Restart open apps after you install a new version](https://claude.com/docs/third-party/claude-desktop/updates.md#restart-open-apps-after-you-install-a-new-version)
* On Windows, [back up user data](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#back-up-user-data-before-a-package-change) before you [replace the standard package with the offline package](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#replace-the-standard-package-with-the-offline-package-on-windows)
* Use [SSH remote sessions with the offline installer](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#ssh-remote-sessions-with-the-offline-installer)
