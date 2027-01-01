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

> Install Claude Desktop on 3P on networks that can't reach downloads.claude.ai, or replace the standard package with the offline package on Windows or Linux.

Use the offline installer to install Claude Desktop on third-party (3P) on networks that can't reach `downloads.claude.ai`.

[Standard installs](https://claude.com/docs/third-party/claude-desktop/installation.md#install-the-app) fetch the VM workspace bundle and the Claude CLI binary from `downloads.claude.ai`. The offline installer has both components built in and verified against checksums compiled into the application, so sessions can start without any connection to Anthropic. The offline installers are much larger than the standard ones.

## Deploy the offline installer

Check the [system requirements](https://claude.com/docs/third-party/claude-desktop/installation.md#system-requirements), then follow these steps.

**1. Download the installer**

From a connected machine, download the installer from [your platform's download URL](#offline-installer-download-urls). For Linux, download the package's signature too, and check it, as described in [Install the offline package on Linux](#install-the-offline-package-on-linux).

**2. Turn off automatic updates**

Set [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) to `true`. The app cannot reach the update feed from an air-gapped network, and you update the fleet by distributing each new offline installer through your MDM. In Claude Desktop 19.28495.1 or later, with `disableAutoUpdates` set to `true`, the app doesn't turn to `downloads.claude.ai` for a component that the offline installer includes.

**3. Turn off or mirror the model catalog**

Set [`modelCatalogEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogenabled) to `false`, or point [`modelCatalogUrl`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogurl) at a mirror inside your network. Otherwise the app keeps requesting the [model catalog](https://claude.com/docs/third-party/claude-desktop/telemetry.md#model-catalog) from `downloads.claude.ai`.

**4. Distribute the installer**

Bring the installer across your network boundary with your usual software-distribution process.

* **Windows devices without the app**: provision the package for all users, as described in [Deploy to Windows devices](https://claude.com/docs/third-party/claude-desktop/installation.md#deploy-to-windows-devices).
* **Windows devices that already have the standard package**: follow [Replace the standard package with the offline package on Windows](#replace-the-standard-package-with-the-offline-package-on-windows).
* **Linux devices**: follow [Install the offline package on Linux](#install-the-offline-package-on-linux).

With updates and the catalog fetch handled this way, the only egress an air-gapped deployment needs to run sessions is your inference provider. See [Firewall rules](https://claude.com/docs/third-party/claude-desktop/firewall.md). In Claude Desktop 19.28495.1 or later, the diagnostic report then doesn't test `downloads.claude.ai`.

[Web Fetch in Code sessions](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch) checks each domain against Anthropic's blocklist, and fails if it can't reach `api.anthropic.com`. To let it fetch pages without that check, set [`skipWebFetchPreflight`](https://claude.com/docs/third-party/claude-desktop/configuration#skipwebfetchpreflight) to `true`.

### Offline installer download URLs

Each supported platform and architecture has a fixed download URL that serves the current offline installer:

| Platform | Format | Download URL |
| - | - | - |
| Windows (x64) | `.msix` | `https://claude.ai/api/desktop/win32/x64/offline/latest/redirect` |
| Windows (Arm) | `.msix` | `https://claude.ai/api/desktop/win32/arm64/offline/latest/redirect` |
| macOS (Apple silicon) | `.dmg` | `https://claude.ai/api/desktop/darwin/arm64/offline/latest/redirect` |
| macOS (Intel) | `.dmg` | `https://claude.ai/api/desktop/darwin/x64/offline/latest/redirect` |
| Linux (Ubuntu, x64, beta) | `.deb` | `https://claude.ai/api/desktop/linux/x64/offline/latest/redirect` |
| Linux (Ubuntu, Arm, beta) | `.deb` | `https://claude.ai/api/desktop/linux/arm64/offline/latest/redirect` |

Each URL redirects to the installer for the newest version whose rollout has completed. The redirect's `Location` header contains the version number, so tooling can detect a new version by sending a `GET` request to the URL without following the redirect. In a script, replace `claude.ai` in the URL with `api.anthropic.com`, because `claude.ai` can answer a script's request with HTTP 403.

If the offline installer for the version the URL serves is not yet available, the download fails with HTTP 404 rather than falling back to an older installer. This can happen just after a new version appears in the `Location` header. Keep the installer you last downloaded and retry later. On Linux, some versions might have no offline installer, and the download then works again with the next version.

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

## Install the offline package on Linux

The offline `.deb` supports Ubuntu 22.04 or later, on x64 and Arm. It doesn't support Debian, and there is no RPM package.

The package includes Claude Desktop, the Claude CLI binary, and the VM workspace bundle. It doesn't include the system packages that Claude Desktop uses. `apt` installs those from the package mirror that your devices already use, so check that your mirror has them:

* **For tasks**: the [QEMU and UEFI firmware packages](https://code.claude.com/docs/en/desktop-linux#cowork-requirements). That list also names `virtiofsd`, which is optional with the offline package. If the device has no `virtiofsd`, Claude's virtual machine uses the copy in the package, even if the [readiness check](https://claude.com/docs/third-party/claude-desktop/installation.md#check-device-readiness) reported `virtiofsd` as missing before the install.
* **For the sandbox in Code sessions**: `bubblewrap` and `socat`
* **For SSH remote sessions**: `openssh-client`
* **For saved sign-ins and keys**: `gnome-keyring`, unless the device has KDE Plasma

Check each device's storage too:

* **Disk space**: the package takes about 3 GB. Each user who runs tasks also needs the free space listed under [System requirements](https://claude.com/docs/third-party/claude-desktop/installation.md#system-requirements), in their home folder.
* **Mount options**: allow programs to run from `~/.config/Claude-3p`. If that folder is on a file system that's mounted with `noexec`, sessions can't start. The app then says to reinstall Claude, which doesn't help.

Run the commands in each step in your terminal.

**1. Deliver your configuration**

Deliver [your configuration](https://claude.com/docs/third-party/claude-desktop/installation.md#choose-a-configuration-delivery-model) to the devices before you install the package. To stop the app from contacting Anthropic, that configuration needs the keys under [Turn off connections to Anthropic](https://claude.com/docs/third-party/claude-desktop/telemetry.md#turn-off-connections-to-anthropic) too.

* **If you use the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md)**: change those settings in the window before you export the file, because the app can ignore the settings in an exported file that you edit.
* **If you use `/etc/claude-desktop/managed-settings.json`**: don't put those keys in the file on their own. The app then [ignores the user's local configuration](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device), including its inference provider, and tries to load claude.ai.

**2. Download the package and its signature**

Use a computer that's connected to the internet and has `curl`, `dpkg-deb`, and `gpg` 2.4.1 or later, such as an Ubuntu 24.04 computer. Start in an empty folder. For Arm devices, change `x64` to `arm64` in the first command. If you have both kinds of device, use a folder for each.

```bash theme={null}
arch=x64
url=$(curl -fsS -o /dev/null -w '%{redirect_url}' "https://api.anthropic.com/api/desktop/linux/$arch/offline/latest/redirect")
curl -fo claude-desktop-offline.deb "$url"
curl -fo claude-desktop-offline.deb.asc "$url.asc"
```

You now have both files in the current folder.

**3. Check the signature**

`apt` doesn't check the signature of a file that you download, so check it yourself. On the same computer, import Anthropic's signing key and verify the package:

```bash theme={null}
curl -fsSLO https://downloads.claude.ai/claude-desktop/key.asc
gpg --import key.asc
gpg --assert-signer 31DDDE24DDFAB679F42D7BD2BAA929FF1A7ECACE \
  --verify claude-desktop-offline.deb.asc claude-desktop-offline.deb
```

Go on only if `gpg` prints both of these lines.

```text theme={null}
gpg: Good signature from "Anthropic Claude Code Release Signing <security@anthropic.com>" [unknown]
gpg: asserted signer '31DDDE24DDFAB679F42D7BD2BAA929FF1A7ECACE'
```

`gpg` also warns that the key isn't certified with a trusted signature. You can ignore that warning. Stop if `gpg` says that the key is revoked or expired.

The signature doesn't tell you which package the file is. Run `dpkg-deb -f claude-desktop-offline.deb Version Architecture`. Check that the version is the one you expect and ends in `+offline`, and that the architecture is `amd64` for x64 devices or `arm64` for Arm devices.

**4. Install the package**

Copy the `.deb` to each device. If other people can change the file before it reaches the device, check the file again on the device:

* **Ubuntu 24.04 or later**: copy the `.asc` file and `key.asc` too, and repeat the `gpg` and `dpkg-deb` checks.
* **Ubuntu 22.04**: `gpg` is too old for that check. Instead, run `sha256sum` on the `.deb` on the computer where you checked the signature and again on the device, and go on only if the two results match. Don't send the first result along with the file, because someone who can change the file could change the result too.

From the folder that holds the `.deb`, run:

```bash theme={null}
sudo apt install ./claude-desktop-offline.deb
```

If `apt` can't reach a mirror, it stops with `Failed to fetch`. Run this command instead:

```bash theme={null}
sudo apt install --no-install-recommends ./claude-desktop-offline.deb
```

This command skips the packages for tasks, the sandbox, and SSH remote sessions. It also skips `gnome-keyring`, which the app needs to save sign-ins and encrypt saved keys, unless the device has KDE Plasma. Install the skipped packages before people start work. If `apt` still stops with `Failed to fetch`, Claude Desktop needs the package that the message names, so install that package first.

**5. Add users to the kvm group**

Tasks need access to the device's virtualization. Run `sudo usermod -aG kvm <username>` for each person who uses the device, then restart the device. Logging out and back in isn't always enough.

**6. Check the result**

* Run `dpkg-query -W claude-desktop`. The version ends in `+offline`.
* Run `ls /usr/bin/bwrap /usr/bin/socat`. If either file is missing, install `bubblewrap` and `socat`. Without them, Code sessions run commands outside the sandbox. On Ubuntu 24.04 or later, AppArmor can also block the sandbox, and shell commands in Code sessions then fail or run outside it. For what to do on your Ubuntu version, see [AppArmor on Ubuntu](https://claude.com/docs/third-party/claude-desktop/code-sandbox.md#apparmor-on-ubuntu).
* Open Claude Desktop, and start a Code session and a task.

If the app reports missing or damaged files or a download error, [repair the package](#repair-the-offline-package-on-linux).

### Repair the offline package on Linux

If a file in the package is damaged and [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) is `true`, the app shows one of these messages:

* **Failed to start Claude's workspace**, followed by a message that begins **Claude couldn't install a file from its own package**. The damaged file belongs to the VM workspace bundle.
* A message that begins **Claude Code's files are missing or damaged**. The damaged file belongs to the Claude CLI binary.

Without `disableAutoUpdates`, the app first tries to download a replacement from `downloads.claude.ai`. If your network blocks that host, the app shows a download error instead, and the fix is the same.

To list the damaged files, run `dpkg --verify claude-desktop` in a terminal. Then run `sudo apt install --reinstall ./claude-desktop-offline.deb` with the `.deb` of the installed version, and restart the app. If the device gets the package from your own apt repository, run `sudo apt-get install --reinstall claude-desktop` instead.

### Update the offline package on Linux

The offline package doesn't add Anthropic's apt repository, so you deliver each new version. Repeat the steps in [Install the offline package on Linux](#install-the-offline-package-on-linux), or serve the package from your own apt repository:

1. Download the new `.deb` and check its signature.
2. Rename the file with `dpkg-name`, from the `dpkg-dev` package, and add the file to your repository.
3. Sign your repository with your own key, and name that key with `signed-by` in each device's apt source. Don't use `trusted=yes`, because `apt` then accepts your repository without a valid signature.

Keep the offline package in an apt repository of its own. If a device with the standard package can reach this repository, `apt` replaces that package with the same or a newer offline version. The offline package writes an apt pin that blocks standard versions. A pin of your own on `claude-desktop` can override it. If you repackage the file, keep `+offline` in its version.

#### Schedule updates on Linux devices

Each update needs administrator rights. To update devices without a password prompt, add your apt repository to each device's apt sources. Then run these commands as root once a day, from a systemd timer or your management agent:

```bash theme={null}
dpkg --configure -a
apt-get update
apt-get install -y --only-upgrade -o DPkg::Lock::Timeout=600 -o APT::Keep-Downloaded-Packages=false claude-desktop
apt-get clean
```

Run all four commands, even if one fails. Plan for the following:

* **Monitoring**: the commands can succeed without an update when your repository is down, so monitor the version that each device has.
* **Disk space**: keep 6 GB free on each device for an update. If the app is open during the update, about 2.5 GB of that space stays in use until the app restarts.
* **An interrupted update**: the commands finish it the next time they run. If your repository no longer holds the new version, run `sudo apt-get install --reinstall claude-desktop` on the device. This command puts back the version that the device had before the update, so keep that version in your repository until every device has the new one.
* **An interrupted install from a `.deb` file**: run the install command again. Until you do, `apt` installs nothing else, including Ubuntu's security updates.
* **`unattended-upgrades`**: don't add your repository to it. When one download fails, it skips Ubuntu's security updates too.

To move open apps to the new version, see [Restart open apps after you install a new version](https://claude.com/docs/third-party/claude-desktop/updates.md#restart-open-apps-after-you-install-a-new-version).

### Switch between the standard and offline packages on Linux

You can install one package over the other. Each user's conversations and settings stay in `~/.config/Claude-3p`.

#### From the standard package to the offline package

1. Choose an offline package whose version is the same as the installed version or newer.
2. Follow [Install the offline package on Linux](#install-the-offline-package-on-linux).
3. Remove Anthropic's apt repository. If the repository stays, `apt` keeps contacting `downloads.claude.ai`.

   ```bash theme={null}
   sudo rm -f /etc/apt/sources.list.d/claude-desktop.list /etc/apt/sources.list.d/claude-desktop.sources
   ```

#### From the offline package to the standard package

1. If the device gets the offline package from your own apt repository, remove that apt source.
2. Add Anthropic's apt repository, so that `apt` checks the package's signature. Follow only step 1 under [Install](https://code.claude.com/docs/en/desktop-linux#install).
3. Install the standard package. If `apt` lists the change as a downgrade, confirm it.

   ```bash theme={null}
   sudo apt update && sudo apt install claude-desktop/stable
   ```

The app then downloads its components from `downloads.claude.ai` again. On Ubuntu 24.04 or later, tasks in the standard package need `virtiofsd` from the `universe` component of your mirror.

The offline package turned off unattended upgrades for Claude Desktop. To turn them back on:

1. If you set `CLAUDE_DESKTOP_ADD_REPO` in `/etc/default/claude-desktop`, remove that line.

2. Delete the repository entry that you added, and have the package write its own entry and the setting for unattended upgrades:

   ```bash theme={null}
   sudo rm -f /etc/apt/sources.list.d/claude-desktop.list /etc/apt/sources.list.d/claude-desktop.sources && sudo dpkg-reconfigure claude-desktop
   ```

3. Check that `/etc/apt/apt.conf.d/50claude-desktop` exists.

## SSH remote sessions with the offline installer

With the offline installer, neither the device nor the host needs to reach `downloads.claude.ai` to set up a Linux host for an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md). The installed Claude Desktop package then includes copies of the two programs that Claude Desktop [puts on a host](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#files-on-the-host), the remote server and the Claude Code engine. Claude Desktop uses those copies without a setting.

* **Linux hosts**: both programs are included for x64 and arm64, with glibc or musl. Claude Desktop uploads them over the SSH connection. Expect an upload for each user account on a host and each Claude Desktop version, of about 3 MB for the remote server and 100 MB for the engine.
* **macOS and Windows hosts**: neither program is included. If `downloads.claude.ai` is blocked, the session fails with a message that the installer doesn't include the programs, so connect to Linux hosts only.
* **Updates of both programs**: the Claude Desktop version determines the version of both programs. With [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) set, both programs change on your hosts only when you distribute a new installer. Claude Desktop also starts the engine with [`DISABLE_AUTOUPDATER`](https://code.claude.com/docs/en/env-vars) set to `1`, which turns off the engine's background updates.

The host still has to reach your inference endpoint and, if configured, your OTLP collector. See [Host requirements](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#host-requirements).
