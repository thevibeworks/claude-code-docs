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

# Open and sign in to the Claude Science desktop app

> Open the Claude Science desktop app, sign in, and see where your files are kept on macOS, Windows, and Linux.

> [!WARNING]
>
> Claude Science has moved from the standalone Claude Science desktop app into Claude. Access to the standalone app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

Open the Claude Science desktop app on your computer, and sign in with your Claude account. These steps are for a computer where the app is already installed. The app is no longer offered for download (see [Reinstalling and new computers](https://claude.com/docs/claude-science/update-claude-science.md#reinstalling-and-new-computers)). See [Requirements](https://claude.com/docs/claude-science/overview.md#requirements) for which accounts can sign in to the Claude Science desktop app. For what each plan includes and how usage works, see [Plans and usage](https://claude.com/docs/claude-science/overview.md#plans-and-usage). If you're moving your work to Claude, see [Migration FAQ](https://claude.com/docs/claude-science/migration-faq.md).

## Open the app

If you've used the Claude Science desktop app before, sign in with the same Claude account.

> [tab] macOS
>
> On a Mac where the Claude Science desktop app is installed, open **Claude Science** from the Dock or the **Applications** folder. On first launch, the app sets up its runtime and starter Python and R environments, which takes a few minutes, then opens a new tab in your default browser. If no browser tab appears, click **Claude Science** in the Dock.
>
> **Updates.** Installing an update from inside Claude Science can switch it from a browser tab to its own window. See [Claude Science in its own window on macOS](https://claude.com/docs/claude-science/mac-app-window.md).
>
> * **If it opens in a browser tab**: Claude Science checks for updates in the background and shows **Update available** when one is ready. Choose **Restart to update** to install it.
> * **If it opens in its own window**: Claude Science downloads updates by itself and installs them when you quit. To check for an update right away, choose **Claude Science > Check for App Updates…** in the menu bar.

> [tab] Windows
>
> On a computer where the Claude Science desktop app is installed, open **Claude Science** from the Start menu or the desktop. On first launch, Claude Science sets up the sandbox and downloads its app window engine (about 150 MB) from `downloads.claude.ai` before the window appears, so the first start takes longer than later ones, and a notice shows progress. The starter Python and R environments keep setting up in the background for several minutes after the window opens.
>
> **One-time Windows permission.** If Claude Science asks for one-time permission from Windows so that cells can run git and Command Prompt scripts and PowerShell can change folders, **Yes** lets Windows ask for approval (an administrator's password if you aren't one) and **No** leaves those features off. Python and R cells work either way, and the **Ask Windows now** button under **Settings** > **Permissions** grants the permission later.
>
> **Notification-area icon.** Closing the window leaves Claude Science running, with an icon in the notification area of the taskbar. Click the icon to reopen the window, or choose **Quit Claude Science** from the icon's menu to stop the app.
>
> **Updates.** Claude Science checks for updates in the background and shows **Update available** when one is ready; choose **Restart to update** to install it. Administrators who distribute the app themselves can turn the background check off with `auto_update = false` under `[update]` in `config.toml` (see [Manage Claude Science on devices](https://claude.com/docs/claude-science/manage-on-devices.md#deploy-configuration-with-device-management)).
>
> **Uninstall.** To remove the app, follow the Windows steps in [If you want to remove the app](#if-you-want-to-remove-the-app).
>
> **Corporate networks.** Claude Science follows the proxy configured in Windows proxy settings and trusts corporate root certificates installed for the whole computer, so most managed PCs need no Claude Science configuration. See [Use Claude Science on a corporate network](https://claude.com/docs/claude-science/corporate-networks.md).
>
> **Differences on Windows:**
>
> * Claude runs shell commands with PowerShell. Command Prompt scripts, git inside cells, and folder changes in PowerShell need the one-time Windows permission.
> * Only folders on local NTFS or ReFS drives can be granted, not network shares, mapped network drives, FAT or exFAT drives (many USB sticks and memory cards), or a whole drive such as `D:\`. Copy such files to a local folder or attach them in the chat.
> * [Custom connectors](https://claude.com/docs/claude-science/custom-connectors.md) that run a local command start with `npx`, `node`, `python`, or the full path of a program. Connectors launched through `npm` or a `.cmd`, `.bat`, or `.ps1` file aren't supported.
> * The **Model endpoints** section of **Settings** > **Compute** (NVIDIA BioNeMo NIM) isn't available.
>
> **Linux version under WSL.** To use Claude Science from a Linux environment on your Windows computer, run the Linux command-line version under Windows Subsystem for Linux (WSL 2, not WSL 1) with Ubuntu 24.04 or later. The Windows app itself doesn't need WSL. Inside the Ubuntu terminal, where the Linux version is already installed, start Claude Science with `claude-science serve --port 8765 --no-browser` and open the printed link, which starts with `http://127.0.0.1:8765`, in a Windows browser. Projects you create there stay in WSL, and the Windows app keeps its own.
>
> If Claude Science under WSL shows one of these errors or problems, use the matching fix:
>
> * `daemon already running`: Claude Science is already running. Run `claude-science url` to print a fresh link, and open it in a Windows browser.
> * `port 8765 is already in use`: another program, or another copy of Claude Science, has that port. Start with a different one, for example `--port 8080`.
> * The link stops working: check that Claude Science is still running with `claude-science status`. If it's still running, run `claude-science url` for a fresh link and open it in a Windows browser. Claude Science stops when WSL shuts down, for example after `wsl --shutdown`. Start it again by running `claude-science serve --port 8765 --no-browser` in the Ubuntu terminal.
> * An SSH host can't be added: under WSL, Claude Science reads the SSH settings in Ubuntu's `~/.ssh`, not the ones in Windows. Copy the host's entry from `C:\Users\<you>\.ssh\config`, and its key file, into Ubuntu's `~/.ssh` folder, then run `chmod 600` on them.
> * `The database is on /mnt/*`: Claude Science's data folder is on a Windows drive, which it can't use under WSL. If that folder has work you need, don't move it or remove the database, even if the message says to. If you use Claude Science in Windows too, quit it from its notification-area icon. Before you start Claude Science again, copy the whole folder somewhere safe, and contact [Claude support](https://support.claude.com/en/articles/9015913-how-to-get-support). To start without that work, change the `data_dir` line of [config.toml](https://claude.com/docs/claude-science/configuration-file-reference.md), or the `--data-dir` you use, to a folder in your Ubuntu home folder, such as the default `~/.claude-science`. The old folder stays as it is. If you use a folder other than the default, choose a new, empty one, because Claude Science can delete files in that folder that it didn't create.
> * Claude Science opens without your work after you moved its data folder to `~/.claude-science`: the folder went inside `~/.claude-science` and kept its name. Don't move it again, and contact [Claude support](https://support.claude.com/en/articles/9015913-how-to-get-support).

> [tab] Linux
>
> Install the sandbox dependencies. The sandbox needs bubblewrap 0.8.0 or later and socat, and installing them for the whole system takes administrator (root or `sudo`) access. Claude Science runs them from system folders such as `/usr/bin` and `/usr/local/bin` and doesn't search your PATH. If you don't have administrator access, ask your system administrator to install them, or [approve a copy of your own](https://claude.com/docs/claude-science/run-on-remote-linux-server.md#approve-your-own-copy-of-bubblewrap-or-socat), such as one from conda.
>
> * Ubuntu or Debian: `sudo apt-get update && sudo apt-get install -y curl bubblewrap socat`
> * Fedora or RHEL: `sudo dnf install -y curl bubblewrap socat`
> * Arch: `sudo pacman -S curl bubblewrap socat`
>
> Ubuntu 24.04's repositories carry a new enough bubblewrap and Ubuntu 22.04's don't; on any distribution, confirm with `/usr/bin/bwrap --version` that the installed version is 0.8.0 or later before you start Claude Science.
>
> Where the Linux version is already installed, start it:
>
> ```bash theme={null}
> claude-science serve
> ```
>
> First launch prints a local URL right away, then continues setting up its starter Python and R environments. To run Claude Science on a remote server and use it from your computer, see [Run on a remote Linux server](https://claude.com/docs/claude-science/run-on-remote-linux-server.md).

To update Claude Science later, or when it asks you to update, see [Update Claude Science](https://claude.com/docs/claude-science/update-claude-science.md).

> [!NOTE]
>
> The Claude Science desktop app is a local application, not a website, so it has no public URL. On Windows it opens in its own window, and on Linux it opens in a browser tab. On a Mac it opens in a browser tab, or in its own window once an update has switched it over (see [Claude Science in its own window on macOS](https://claude.com/docs/claude-science/mac-app-window.md)). Open it from the application itself: Claude Science in Applications or the Dock on macOS, the Start menu on Windows, or the `claude-science` command on Linux. On a remote server, the sign-in link reaches your browser through an SSH tunnel; see [Run on a remote Linux server](https://claude.com/docs/claude-science/run-on-remote-linux-server.md).

## Sign in and complete setup

When the app opens, sign in with your Claude account. If Claude Science opens in its own window, on Windows or on a Mac, click the **Sign in on the web** button and confirm with **Continue**. Claude Science then opens claude.ai in your default browser. Once you approve the sign-in there, Claude Science continues in its own window. No API key is required.

In a browser tab or in the Windows app, if you approve the sign-in in your browser but Claude Science doesn't continue (for example, on a remote server when the sign-in can't return through the SSH tunnel), sign in with a code instead:

1. Go back to the Claude Science sign-in screen and select **Paste code instead**, then **Open on web**.
2. Approve access in the browser, then copy the whole code the page shows.
3. Paste the code into Claude Science. If the sign-in doesn't continue on its own, select **Continue**.

After sign-in, a setup wizard walks you through enabling connectors and skills, setting which websites Claude can access, and choosing whether memory is on. You can change these at any time in Settings.

> [!NOTE]
>
> Claude Science keeps your data in a single folder in your home directory: `~/.claude-science` on macOS and Linux, and `%USERPROFILE%\.claude-science` on Windows. On Linux, the `claude-science` command itself installs to `~/.local/bin`, and on Windows the app installs to `%LOCALAPPDATA%\Programs\ClaudeScience` and adds that folder to your user PATH. Beyond that, it doesn't modify your existing conda installation, R libraries, or shell configuration. To remove Claude Science, see [If you want to remove the app](#if-you-want-to-remove-the-app).

## If you want to remove the app

Before you uninstall, know that the app is no longer offered for download, including to install it again (see [Reinstalling and new computers](https://claude.com/docs/claude-science/update-claude-science.md#reinstalling-and-new-computers)).

Uninstalling removes the application and keeps your data folder. Your projects, artifacts, and conversation history stay on your computer until you delete that folder. On Windows, `claude-science uninstall --purge` can also delete them.

> [!WARNING]
>
> Deleting the data folder (`~/.claude-science`, or `%USERPROFILE%\.claude-science` on Windows) removes all your projects, artifacts, conversation history, environments, and settings, and signs you out. Deleting it also removes the work you could add to Claude, so add it first at [claude.ai/move-claude-science](https://claude.ai/move-claude-science). The app can't get its folder back from your Claude account, so also copy any other files you want to keep before you delete the folder. Use **Download** on an artifact, or copy the project's folder from inside the data folder. Conversations aren't in a project's folder. To save one as a JSON file, see [Download your work](https://claude.com/docs/claude-science/artifacts.md#download-your-work). To keep them all in the app, don't delete the data folder or the folder shown under **Settings > Storage > Data location**.
>
> Before you uninstall, check where your data is under **Settings > Storage > Data location**. If it shows a folder other than the default, the default folder still holds your environments and your sign-in, and it can also hold projects from before that location was set. To remove all your data:
>
> * The folder that **Data location** shows holds your current projects. Move anything else you stored there yourself out of it, then delete that folder.
> * Delete the default folder (`~/.claude-science`, or `%USERPROFILE%\.claude-science` on Windows).
>
> Files in the folders you granted Claude access to aren't affected unless they're inside the folder that **Data location** shows.

> [tab] macOS
>
> **1. Quit Claude Science**
>
> In the Dock, Control-click the **Claude Science** icon and choose **Quit**. If you started Claude Science from Terminal with `claude-science serve`, also run `claude-science stop`.
>
> **2. Move the application to the Trash**
>
> In Finder, open the **Applications** folder and move **Claude Science** to the Trash. If **Claude Science** isn't there, look in the **Applications** folder inside your home folder.
>
> **3. Remove the Terminal command**
>
> The app also adds a `claude-science` command for Terminal. Remove it with `rm ~/.local/bin/claude-science`.
>
> To remove your data as well, first add your work to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), then delete the `~/.claude-science` folder. If Claude Science opened in its own window, also delete `~/Library/Application Support/Claude Science`, which holds that window's own settings and stored data.

> [tab] Windows
>
> **1. Quit Claude Science**
>
> Right-click the Claude Science icon in the notification area of the taskbar and choose **Quit Claude Science**. The uninstaller doesn't run while the app is running.
>
> **2. Uninstall the app**
>
> In Windows **Settings**, go to **Apps > Installed apps** and uninstall **Claude Science**, or run `claude-science uninstall` in a terminal. Both keep your data.
>
> > [!WARNING]
> >
> > `claude-science uninstall --purge` removes the app and permanently deletes your projects, artifacts, and conversation history, along with everything else in the same folder, including your own files. The files don't go to the Recycle Bin. To keep your work, leave out `--purge`.
>
> Before you use `--purge`, check your version with `claude-science --version` in a terminal:
>
> * **Version 0.1.73 and later** list what they delete and ask you to type `yes` first. They delete `%USERPROFILE%\.claude-science`, with your sign-in, your environments, and any projects from before you set another data location, and keep a data location outside that folder.
> * **Version 0.1.72 and earlier** don't ask. They delete the folder that **Data location** shows. If that's another folder, `%USERPROFILE%\.claude-science` stays.

> [tab] Linux
>
> For the Linux version under Windows Subsystem for Linux (WSL), run these commands in the Ubuntu terminal.
>
> **1. Stop Claude Science**
>
> ```bash theme={null}
> claude-science stop
> ```
>
> **2. Delete the command**
>
> ```bash theme={null}
> rm ~/.local/bin/claude-science
> ```
>
> If you installed it somewhere else, `command -v claude-science` shows where.
>
> To remove your data as well, first add your work to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), then delete the `~/.claude-science` folder.

## Troubleshooting first launch

* macOS says the application isn't supported, or the app icon appears crossed out: the app is for the other kind of Mac and can't run on this one. It's no longer offered for download (see [Reinstalling and new computers](https://claude.com/docs/claude-science/update-claude-science.md#reinstalling-and-new-computers)).
* Nothing opened on macOS, or no browser tab appeared on Linux: on macOS, click **Claude Science** in the Dock, or open it from the **Applications** folder. On Linux, copy the printed URL into a browser on the same machine, or run `claude-science url` to print a fresh one.
* On macOS, some of Claude's tools can't start and the error mentions the Xcode license, usually right after an Xcode update: macOS won't run the Python that comes with Apple's developer tools until the license is accepted. Open Xcode and agree to the license with an administrator account, or run `sudo xcodebuild -license accept` in Terminal, then ask Claude to try again.
* A Claude Science message on Windows says the app was not installed because the file could not be confirmed: the copy you opened still runs but isn't installed. You can keep using that copy until the [date for your plan](https://claude.com/docs/claude-science/migration-faq.md). The app is no longer offered for download (see [Reinstalling and new computers](https://claude.com/docs/claude-science/update-claude-science.md#reinstalling-and-new-computers)). If your IT team distributes the app, ask them why the PC couldn't confirm the file.
* The Windows app reports that it couldn't set up the app window engine: the first launch downloads that engine from `downloads.claude.ai`, and this usually means the app couldn't reach it. Check the internet connection, and on a corporate network ask IT to allow that domain (see [Network requirements](https://claude.com/docs/claude-science/network-requirements.md)).
* On Linux, the shell reports `command not found` for `claude-science`: `~/.local/bin` isn't on your PATH. Add `~/.local/bin` to your PATH in your shell profile, then open a new terminal.
* On Linux, `claude-science serve` stops with a `Sandbox unavailable:` message that says `bwrap not found in` a list of folders, or `bwrap was found on PATH at` a path: bubblewrap isn't installed in a system folder. In version 0.1.71 and later, Claude Science runs bubblewrap and socat only from the system folders that the message lists or from a copy you've approved. It doesn't search your PATH. Install both with the command for your distribution in the Linux tab of [Open the app](#open-the-app). Without administrator access, [approve a copy of your own](https://claude.com/docs/claude-science/run-on-remote-linux-server.md#approve-your-own-copy-of-bubblewrap-or-socat) with the `claude-science sandbox approve` command that the message prints. If this happened after you typed `claude-science update`, you can [go back to version 0.1.70](https://claude.com/docs/claude-science/troubleshooting.md#not-approved). If Anthropic [requires a later version](https://claude.com/docs/claude-science/manage-on-devices.md#required-updates), Claude doesn't reply on 0.1.70 until you update.
* On Linux, `claude-science serve` stops with a `Sandbox unavailable:` message such as `/usr/bin/bwrap is too old`: the bubblewrap it names is older than 0.8.0. Check its version in a terminal with that path, for example `/usr/bin/bwrap --version`, then upgrade bubblewrap. Ubuntu 24.04's repositories carry a new enough version and Ubuntu 22.04's don't. If you can't upgrade it, [approve a newer copy of your own](https://claude.com/docs/claude-science/run-on-remote-linux-server.md#approve-your-own-copy-of-bubblewrap-or-socat).
* On Linux, `claude-science serve` stops with `Sandbox unavailable: bwrap cannot create unprivileged user namespaces`: the kernel or an AppArmor profile blocks the sandbox from creating user namespaces. The rest of the message names the settings to check on Ubuntu, Debian, and other distributions, and changing them takes administrator (`sudo`) access.
* On Linux, `claude-science serve` stops with `Sandbox unavailable: socat is required for Linux sandbox networking`: socat isn't installed in a system folder, and Claude Science doesn't search your PATH for it. Install socat with the command for your distribution in the Linux tab of [Open the app](#open-the-app). Without administrator access, you can [approve a copy of your own](https://claude.com/docs/claude-science/run-on-remote-linux-server.md#approve-your-own-copy-of-bubblewrap-or-socat) so that Claude Science starts. Until socat is in a system folder, environment setup fails with `Package downloads are being blocked by network policy`, because code that Claude runs has no network access. If this happened after you typed `claude-science update`, you can [go back to version 0.1.70](https://claude.com/docs/claude-science/troubleshooting.md#not-approved). If Anthropic [requires a later version](https://claude.com/docs/claude-science/manage-on-devices.md#required-updates), Claude doesn't reply on 0.1.70 until you update.
* On Linux, a line starting `[sandbox]` says `sandboxed commands run without network access`, in the terminal where `claude-science serve` runs or in the output of `claude-science logs`: Claude Science started, but the sandbox has no network access. The sandbox runs socat only from system folders such as `/usr/bin`, and doesn't use a copy from conda, pixi, a cluster module, or your home folder, including a copy that you approved. Code that Claude runs can't reach the internet, and environment setup fails with `Package downloads are being blocked by network policy` even when your network blocks nothing. Install socat with the command for your distribution in the Linux tab of [Open the app](#open-the-app), or if you don't have administrator access, ask your system administrator to install it for the whole system.
* Projects from another computer don't appear: by design, Claude Science keeps your work on the computer where it's installed, so each computer starts with its own projects. Your earlier projects are still on the other computer. See [Use Claude Science on more than one computer](https://claude.com/docs/claude-science/multiple-computers.md).
* Projects you created under another sign-in on this computer don't appear automatically, for example, after you move from a personal plan to your organization's Team plan: your earlier projects are still in that sign-in's folder. Select the **Review** button on the banner at the top of the home screen, or select **Review** next to **Access previously saved Claude Science work on this computer** under **Settings** > **General** > **Account**, to access them. On Team and Enterprise plans, if there's no banner and the setting is grayed out, your admin controls it. See [Access work from another sign-in on your computer](https://claude.com/docs/claude-science/multiple-computers.md#access-work-from-another-sign-in-on-your-computer).
* Sign-in stops at claude.ai: access to the app has ended for your plan (see [Get your work after app access ends](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends)), your account can't use the Claude Science desktop app (see [Requirements](https://claude.com/docs/claude-science/overview.md#requirements)), the redirect couldn't return (in a browser tab or in the Windows app, use **Paste code instead**), or your Team or Enterprise organization hasn't [enabled Claude Science](https://claude.com/docs/claude-science/enable-claude-science.md) yet.
* After you paste a code, Claude Science says the code wasn't recognized or was issued for an earlier sign-in attempt: select **Open on web** again, approve access, and paste the whole new code. If it says `PKCE state missing or expired` instead, select **Back** and follow the steps in [Sign in and complete setup](#sign-in-and-complete-setup) again.
