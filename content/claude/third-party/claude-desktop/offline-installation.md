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

# Offline installation

> Install Claude Desktop on 3P on networks that can't reach downloads.claude.ai, or replace the standard Windows package with the offline package.

Use the offline installer to install Claude Desktop on third-party (3P) on networks that can't reach `downloads.claude.ai`.

[Standard installs](https://claude.com/docs/third-party/claude-desktop/installation.md#install-the-app) fetch the VM workspace bundle and the Claude CLI binary from `downloads.claude.ai`. The offline installer has both components built in and verified against checksums compiled into the application, so sessions can start without any connection to Anthropic. The offline installers are several gigabytes larger than the standard ones.

## Deploy the offline installer

Check the [system requirements](https://claude.com/docs/third-party/claude-desktop/installation.md#system-requirements), then follow these steps.

**1. Download the installer**

From a connected machine, download the installer from [your platform's download URL](#offline-installer-download-urls).

**2. Turn off automatic updates**

Set [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) to `true`. The app cannot reach the update feed from an air-gapped network, and you update the fleet by distributing each new offline installer through your MDM. In Claude Desktop 19.28495.1 or later, with `disableAutoUpdates` set to `true`, the app doesn't turn to `downloads.claude.ai` for a component that the offline installer includes.

**3. Turn off or mirror the model catalog**

Set [`modelCatalogEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogenabled) to `false`, or point [`modelCatalogUrl`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogurl) at a mirror inside your network. Otherwise the app keeps requesting the [model catalog](https://claude.com/docs/third-party/claude-desktop/telemetry.md#model-catalog) from `downloads.claude.ai`.

**4. Distribute the installer**

Bring the installer across your network boundary with your usual software-distribution process.

* **Windows devices without the app**: provision the package for all users, as described in [Deploy to Windows devices](https://claude.com/docs/third-party/claude-desktop/installation.md#deploy-to-windows-devices).
* **Windows devices that already have the standard package**: follow [Replace the standard package with the offline package on Windows](#replace-the-standard-package-with-the-offline-package-on-windows).

With updates and the catalog fetch handled this way, the only egress an air-gapped deployment needs is your inference provider; see [Firewall rules](https://claude.com/docs/third-party/claude-desktop/firewall.md). In Claude Desktop 19.28495.1 or later, the diagnostic report then doesn't test `downloads.claude.ai`.

### Offline installer download URLs

Each supported platform and architecture has a fixed download URL that serves the current offline installer:

| Platform | Format | Download URL |
| - | - | - |
| Windows (x64) | `.msix` | `https://claude.ai/api/desktop/win32/x64/offline/latest/redirect` |
| Windows (Arm) | `.msix` | `https://claude.ai/api/desktop/win32/arm64/offline/latest/redirect` |
| macOS (Apple silicon) | `.dmg` | `https://claude.ai/api/desktop/darwin/arm64/offline/latest/redirect` |
| macOS (Intel) | `.dmg` | `https://claude.ai/api/desktop/darwin/x64/offline/latest/redirect` |

Each URL redirects to the installer for the newest version whose rollout has completed. The redirect's `Location` header contains the version number, so tooling can detect a new version by requesting the URL without following the redirect.

If the offline installer for the version the URL serves is not yet available, the download fails with HTTP 404 rather than falling back to an older installer. This can happen just after a new version appears in the `Location` header. Keep the installer you last downloaded and retry later.

## Replace the standard package with the offline package on Windows

In an elevated Windows PowerShell session, list the installed and provisioned packages:

```powershell theme={null}
Get-AppxPackage -AllUsers -Name Claude
Get-AppxProvisionedPackage -Online | Where-Object DisplayName -eq 'Claude'
```

* **One installed package, provisioned, an older `Version` than your offline package**: remove nothing. Have each signed-in user select **☰ > File > Exit** in Claude Desktop. [Back up each user's data](#back-up-user-data-before-a-package-change). Then run `Add-AppxProvisionedPackage -Online -PackagePath <path to offline .msix> -SkipLicense`. Users get the new version after they next sign in to Windows.
* **One installed package, the same `Version`**: follow [Replace a package when the versions match](#replace-a-package-when-the-versions-match). `Add-AppxProvisionedPackage` alone fails with error `0x80073CFB` ("The provided package is already installed") and removes the standard package's provisioning. If the package is provisioned, Anthropic's [`Install-Claude.ps1`](https://downloads.claude.ai/releases/enterprise/intune/Claude-Intune-README.md) prints "Nothing to do.", exits with code 0, and leaves the standard package in place.
* **More than one installed package**: have each user sign out of Windows, sign in, start Claude Desktop, and select **☰ > File > Exit**. Then list the packages again.
* **Anything else, or still more than one**: remove nothing and contact your Anthropic representative.

### Back up user data before a package change

As a precaution before you change the package, back up these folders, where they exist, for every user of the device. They can hold the user's [conversations and settings](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives). Before you copy, run `Get-Process -Name claude -ErrorAction SilentlyContinue` in an elevated Windows PowerShell session, and go on only when it lists nothing.

* `C:\Users\<user>\AppData\Local\Claude-3p`
* `C:\Users\<user>\AppData\Local\Packages\Claude_pzs8sxrjxfjjc\LocalCache`

For the backup:

* **Tool**: use a copy tool that supports paths longer than 260 characters, and check that it copied every file
* **Size**: each folder can be 10 GB or more
* **Profiles you can't reach**: a profile in a container that isn't attached, for example, isn't in the backup
* **Protection**: the backup holds full conversations and sign-ins. Encrypt it, restrict access to it, and delete it when you no longer need it.
* **Restore**: contact your Anthropic representative

### Replace a package when the versions match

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

From the system account, run `Uninstall-Claude.ps1`, one of Anthropic's [Intune scripts](https://downloads.claude.ai/releases/enterprise/intune/Claude-Intune-README.md). Otherwise, run these commands with the `PackageFullName` that `Get-AppxPackage` listed:

```powershell theme={null}
Get-AppxProvisionedPackage -Online | Where-Object DisplayName -eq 'Claude' | Remove-AppxProvisionedPackage -Online
Remove-AppxPackage -Package <PackageFullName> -AllUsers
```

Run `Get-AppxPackage -AllUsers -Name Claude` again. If it still lists a package, don't provision, don't have users sign out, and contact your Anthropic representative.

**5. Provision the offline package**

Right after the removal, run Anthropic's [Intune script](https://downloads.claude.ai/releases/enterprise/intune/Claude-Intune-README.md) `Install-Claude.ps1 -MsixPath <path to offline .msix>` from the system account, or this command from an elevated session:

```powershell theme={null}
Add-AppxProvisionedPackage -Online -PackagePath <path to offline .msix> -SkipLicense
```

If the command fails with error `0x80070005` ("Access is denied"), or the script prints "ERROR: Access is denied." and exits with code 1, have each signed-in user select **☰ > File > Exit**. Then run it again right away. If it fails again or with another error, don't restart or have users sign out, and contact your Anthropic representative.

**6. Check the result**

Users get the app after they next sign in to Windows. Have a user without administrator rights who has used Claude Desktop sign in and confirm that a conversation and a task start and that earlier conversations are listed. If they don't, contact your Anthropic representative.

## SSH remote sessions with the offline installer

With the offline installer, neither the device nor the host needs to reach `downloads.claude.ai` to set up a Linux host for an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md). The installed Claude Desktop package then includes copies of the two programs that Claude Desktop [puts on a host](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#files-on-the-host), the remote server and the Claude Code engine. Claude Desktop uses those copies without a setting.

* **Linux hosts**: both programs are included for x64 and arm64, with glibc or musl. Claude Desktop uploads them over the SSH connection. Expect an upload for each user account on a host and each Claude Desktop version, of about 3 MB for the remote server and 100 MB for the engine.
* **macOS and Windows hosts**: neither program is included. If `downloads.claude.ai` is blocked, the session fails with a message that the installer doesn't include the programs, so connect to Linux hosts only.
* **Updates of both programs**: the Claude Desktop version determines the version of both programs. With [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) set, both programs change on your hosts only when you distribute a new installer. Claude Desktop also starts the engine with [`DISABLE_AUTOUPDATER`](https://code.claude.com/docs/en/env-vars) set to `1`, which turns off the engine's background updates.

The host still has to reach your inference endpoint and, if configured, your OTLP collector. See [Host requirements](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#host-requirements).
