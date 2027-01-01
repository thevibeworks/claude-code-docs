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

# Move to a new device

> Move a user's chats, tasks, projects, and other Claude Desktop on 3P data to a new device with an export and import, or by copying their folders

Claude Desktop on third-party (3P) keeps a user's conversations and settings [on the device](https://claude.com/docs/third-party/claude-desktop/data-storage.md). To take that data to a new device, use an export or a copy:

* **[Export and import](#move-data-with-an-export)**: an administrator turns on two settings. The user exports their data to a zip file on the old device and imports it on the new device.
* **[Copy the data](#move-data-with-a-copy)**: on devices that get their configuration from MDM (directly or through a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md)) or from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), an administrator copies the user's [application-data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) and related folders to the same paths on the new device.

If you're moving your own data, ask your administrator which way your organization uses. Your data stays on the old device, so keep that device until you finish the move.

## When to use an export or a copy

Both ways need the same platform (macOS, Windows, or Linux) on both devices. A copy moves more data.

As an administrator, copy the data if:

* **The user's projects and scheduled tasks use many folders.** After an import, the user adds each folder again.
* **On Windows, the user's Code sessions or Code scheduled tasks use folders on a mapped network drive.** An import leaves out those sessions and tasks.
* **The user needs their live artifacts, or the comments on their designs and slide decks, on the new device.** An export leaves both out.
* **Your policies don't let users save their conversations and files to a zip file**
* **Claude Desktop doesn't open on the old device**, so the user can't start an export
* **You set `allowedOrganizationUuids`** under [`claudeAiImport`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport), which turns off import from a file
* **The user has more than 20 GB of data or 5,000,000 files to export.** An export leaves out some of their files, or stops.

Use an export and import if:

* **The new device has a different OS user name or home-directory path.** A copy needs the same user name and path.
* **The user already works on the new device.** An import adds to their data, and a copy replaces it.

## Move data with an export

For an export, both devices need Claude Desktop 4.23118.0 or later, the same operating system (macOS, Windows, or Linux), and [the same organization](#requirements-for-the-new-device). If either device runs an earlier version, update it first. Otherwise, the export moves only sessions, their output files, and project names. Designs and slide decks need Claude Desktop 18.19841.0 or later on both devices.

After an administrator turns on export and import, the user does the remaining steps.

### Turn on export and import

Both settings are off by default. As an administrator, review [what can leave and enter a device](https://claude.com/docs/third-party/claude-desktop/data-storage.md#what-can-leave-and-enter-a-device), then turn them on:

* **Managed configuration**: set [`claudeAiImport`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport) to `{"enabled": true, "exportEnabled": true}`, along with any fields you already set in it
* **[Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: go to the **Capabilities** page and turn on the **Enable import** and **Enable export for import on another device** switches under **Claude.ai data import**. To turn them on for some users, use a [per-group permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies).

Then send the user [the export steps](#export-your-data-from-the-old-device). The old device keeps its data until you [remove it](https://claude.com/docs/third-party/claude-desktop/data-storage.md#removing-data).

### Export your data from the old device

Before you export, check the [requirements for both devices](#move-data-with-an-export) and [what an export moves](#what-a-claude-desktop-export-moves).

> [!WARNING]
>
> The zip file isn't encrypted. Anyone who opens it can read your data, including any passwords or API keys written in it. Keep the file private, and delete every copy when you no longer need it.

1. Go to **Settings > Import & export** and click **Export…**.
2. Select how far back to include sessions, then click **Export**. A design or slide deck made in a session that you leave out stays behind.
3. Choose where to save the zip file.
4. Check the last screen, which lists what the export left out.
5. Copy the zip file to the new device in a way that your organization allows.

![Export your data dialog with the date ranges Last 30 days, Last 90 days, and Everything, a count of 7 sessions, a list headed Export will include, a paragraph on what is not included, and Cancel and Export buttons.](https://mintcdn.com/claude-ai/N1iPOvc6aWC33eM5/images/third-party/import/export-dialog.png?fit=max\&auto=format\&n=N1iPOvc6aWC33eM5\&q=85\&s=55012d77e1e63bf4868f58bd7cbc6f71)

The export dialog, with the date range and what the export includes.

If the export shows an error or leaves out something that you need, see [Export problems](#export-problems).

### Import your data on the new device

Set up Claude Desktop on the new device first. The import adds to the data there and replaces nothing.

1. If you use the **Code** tab, copy the folders of your Code sessions and Code scheduled tasks to the same paths on the new device, or to the same place under your new home folder if its path changed. Then open each folder in the **Code** tab and click **Trust workspace**.
2. Go to **Settings > Import & export**, click **Import…**, click **Choose file…**, and select the zip file.
3. Continue to the **Review** step and click **Import**.
4. When Claude Desktop asks whether the file is your own export, click **Import as my own**. Click it only for a file that you made yourself. **Import sessions only** imports the sessions, and only the projects and attached files that they use.
5. If the file has local MCP servers, a second dialog lists up to five of them with their commands. If you click **Add**, Claude Desktop tries to start all the listed servers right away, so click it only if you recognize every command. If a message then says that a server couldn't start, close it and finish the import. If you click **Don’t add**, the rest of the import continues.
6. Note the folders that the last screen lists. Then look for these lists on that screen:
   * **Local MCP servers not imported yet**: import the same file again.
   * **Folders with Code sessions not imported yet**: repeat step 1 for those folders, then import the same file again.
   * **Artifacts not imported yet**: the sessions in which you made those designs and decks weren't imported. Import the same file again, and where the import asks how far back to include sessions, include those sessions.
   * **Artifacts already on this computer**: those designs and decks may have changes on the old device that weren't imported. To replace one, delete it under **Artifacts** on the new device, then import the same file again. The delete also removes its comments and any changes that you made on the new device.
7. Finish the setup:
   * Accept each project's instructions on [the project's page](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-page-of-a-project).
   * Copy your folders, and add them again with **Add** next to **Folder** on the same page.
   * [Turn on the plugins, skills, and scheduled tasks that you want](#turn-on-imported-plugins-skills-and-scheduled-tasks).
   * [Set up your local MCP servers](#set-up-imported-local-mcp-servers).
   * Reconnect your connectors.

If something goes wrong, see [Import errors](#import-errors) or [Data is missing after an import](#data-is-missing-after-an-import).

If you import more than once:

* **The same file**: you don't get duplicates, unless the first import [couldn't copy a session's attached files or output files](#data-is-missing-after-an-import) or the [automatic copy](https://claude.com/docs/third-party/claude-desktop/import.md#automatic-import-of-earlier-third-party-sessions) has since copied the imported data to a new configuration.
* **A new export**: a session that changed on the old device since the last export arrives as a separate session.
* **Designs and slide decks**: if a design or slide deck is already on the new device, importing again doesn't update it, even if you changed it on the old device. When you import the same file again, a design or deck that you deleted on the new device comes back.

### Turn on imported plugins, skills, and scheduled tasks

Plugins, skills, and scheduled tasks from an export file are turned off, even if they were on before. The import's last screen names the ones that were on. Before you turn on a scheduled task, turn it off on the old device, or it runs on both devices.

Turn on the ones you want:

* **Plugins and skills**: go to **Plugins > Your plugins > Show all**. The ones that are turned off are under **Not active**. Enter any keys or settings a plugin needs.
* **Scheduled tasks in the Claude tab**: go to **Scheduled** in that tab. If a task used folders or files, choose them again.
* **Code scheduled tasks**: go to **Scheduled** in the **Code** tab

### Set up imported local MCP servers

The programs that the servers run don't move, and each server's command keeps the paths of the old device. Install the programs at the same paths, or change the paths in the config file. Tools that you blocked on the old device aren't blocked on the new one. To block them again, go to **Plugins > Your plugins > Show all**, select the server, and open the **Permissions** tab.

The export leaves the values of these servers' environment variables empty. Until you enter the values, a server might not work, or might run without a limit that you set in a variable. To enter the values or change a path:

1. Go to **Settings > Developer** and click **Edit config** to find the config file. If Settings has no **Developer** page, go to **Settings > Desktop app**, click **Manage** next to **Extensions**, and click **Edit config** under **Local MCP servers**.
2. Quit Claude Desktop. If you edit the file while the app is open, the app can overwrite your changes.
3. Open the file in a text editor, make your changes, and save it. The values are in the same file on the old device.
4. Open Claude Desktop again.

## Move data with a copy

As an administrator, you can copy a user's data on devices that get their configuration from MDM or the Enterprise Admin Console. A copy moves:

* Chats, tasks, and Code sessions
* Projects, project instructions, and memory
* Live artifacts (interactive pages), [designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md), and design systems that the user added
* Scheduled tasks, skills, and plugins
* Attached files
* Local MCP server settings and app preferences

### Requirements for the new device

On Windows with the MSIX installer, contact your Anthropic representative before you copy the data to the new device if at least one of these is true:

* The Windows build of one or both devices is below 22000 (for example, Windows 10)
* On the old device, the user's `C:\Users\<user>\AppData\Local\Packages\Claude_pzs8sxrjxfjjc\LocalCache` folder has a `Local\Claude-3p` or `Roaming\Claude-3p` folder

For a copy, the new device needs:

* The same platform (macOS, Windows, or Linux) and CPU architecture as the old device
* The same OS user name and home-directory path. Otherwise, Code sessions, scheduled tasks, plugins, and project folders stop working.
* The same organization as the old device:
  * **MDM**: the managed configuration in place before Claude Desktop launches. A profile that only points to a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) counts as MDM. Both devices' managed configurations set the same [`deploymentOrganizationUuid`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentorganizationuuid), or neither sets it.
  * **Enterprise Admin Console**: no managed configuration to deploy. When the app asks the user to sign in to Claude, they use the same account and organization as on the old device.
* Anything on the device that your configuration relies on for credentials, set up as on the old device. For example, a [credential helper](https://claude.com/docs/third-party/claude-desktop/credential-helper.md) or other helper script, an [AWS named profile](https://claude.com/docs/third-party/claude-desktop/bedrock.md#named-profile), or a [Google Cloud credentials file](https://claude.com/docs/third-party/claude-desktop/vertex.md#credentials-file).
* The same Claude Desktop version, or a newer one

### Copy the data to the new device

Before you start, check that both devices meet the [requirements](#requirements-for-the-new-device).

> [!WARNING]
>
> The copy holds full conversations. Encrypt any intermediate copy, restrict access to it, and delete it when you're done.

1. Quit Claude Desktop on both devices, without signing out. Closing its window isn't enough.
2. If the new device has an application-data directory (see [Where data lives](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives)), delete it. This removes anything the user created in it. If you copy on top of it instead, replacing files of the same name, the chats that the user made on the new device no longer appear in the app.
3. Copy these to the same paths. On Windows, use a copy tool that supports paths longer than 260 characters.
   * The application-data directory, except these files and folders in it:

     * `ccd-session-secrets/`, `spaces-present/*/*/link-key`, `ccd-environment-config.json`, and `cowork-enabled-cli-ops.json`, which the app creates again when it needs them
     * `plugin-mcp-auth/` and `connectors/*/plugin-mcp/`, which on Windows and Linux hold the user's sign-ins to plugin servers. The user signs in to those servers again on the new device.
     * Any `host-creds-*.json` file, which an earlier version of Claude Desktop can leave behind
     * Any `reset-app-data` file, which makes the app delete the user's chats and other data at its next launch

     If you copied any of these files or folders, quit Claude Desktop on the new device, then delete them.
   * The user's Claude files folder: `~/Claude/`, or `~/Documents/Claude/` on legacy installs. If the user changed it, note the folder shown under **Storage folder** in **Settings > Desktop app** on the old device before step 1, and copy that folder instead. Also copy the folder that the app used before the change, because projects that already had a folder there keep using it. Before Claude Desktop 19.9903.0, the app shows the folder under **Cowork files** in **Settings > Cowork**.
   * `~/.claude/` and `~/.claude.json`
   * The folders and repositories that the user's projects, scheduled tasks, and Code sessions use
4. Make the user the owner of the copied files, with read and write access. Give no other user account access to the application-data directory, the user's Claude files folder, `~/.claude/`, or `~/.claude.json`. On Windows, let SYSTEM and the Administrators group keep their access.
5. Have the user launch Claude Desktop and sign in if the app asks. If your users sign in to get their configuration from a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) or the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), expect the app to ask for that sign-in once after the copy. Then have the user confirm that their chats, tasks, Code sessions, and projects appear. If any are missing, see [Data is missing after a copy](#data-is-missing-after-a-copy).
6. Have the user [set up what the copy doesn't move](#what-the-user-sets-up-again).
7. Retire the old device, or turn off its scheduled tasks in Claude Desktop there. If the old device stays in use, its enabled scheduled tasks run on both devices. Any scheduled task that recently missed a run also runs once, soon after launch on the new device. To remove the user's data from the old device, see [Removing data](https://claude.com/docs/third-party/claude-desktop/data-storage.md#removing-data).

### What the user sets up again

After a copy, ask the user to:

* Sign in to the inference provider, if the app asks
* Enter the provider API key again, if the user saved it in the in-app configuration window (see [Unreadable saved API keys](https://claude.com/docs/third-party/claude-desktop/data-storage.md#unreadable-saved-api-keys))
* Reconnect each connector
* Enter the environment variables for Code sessions from their original source, because the app masks saved values
* In each project that they use from Chat, click **Add** next to **Folder**, select **Choose a different folder**, and select the same folders again, then start a new conversation in the project. If the menu shows **Choose a folder** instead, select that first. In Claude Desktop 20.3155.0 or later, this includes the folder with the files that they added under **Files**. After the copy, the project's page lists that folder in the **Folder** row, not the files under **Files**.
* Add any keys, sign-ins, or settings that their plugins need
* Set command permissions for plugins

## What a Claude Desktop export moves

An export holds up to 20 GB of data and 5,000,000 files. Past either limit, it leaves out all of a project's files, all of a session's attached files, or all of a session's output files, starting with whichever is largest in total. Versions before 6.6395.0 leave out any of the three that totals more than 100 MB. Update the old device before you export. An export past either limit can also leave out a whole design or slide deck, and the export's last screen lists it.

**Moves:**

* Chats and tasks
* Their attached files and output files
* Memory, including project memory. If you paused memory on the old device, it's in the file but isn't imported.
* Some app preferences, such as keep-awake settings and prompt suggestions
* With Claude Desktop 18.19841.0 or later on both devices, [designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md), without comments on them. Designs and slide decks are imported if your administrator has turned on Design and Slides, and you find them under **Artifacts**. Before you can send a comment to Claude from an imported design's or deck's own page, [continue the imported chat or task](https://claude.com/docs/third-party/claude-desktop/import.md#continue-an-imported-conversation) that made the design or deck.

**Moves, but needs a step from you:**

* Projects. Accept each project's instructions on [the project's page](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-page-of-a-project).
* Each project's files, if the project's folder is directly inside the **Projects** folder of your [Claude files folder](https://claude.com/docs/third-party/claude-desktop/data-storage.md#data-shared-with-standard-claude-desktop) and holds no more than 10,000 files and folders. By default, the **Projects** folder is `~/Claude/Projects`.
  * If you chose more than one folder there for a project, only the files of the first folder move.
  * A project that you create in Claude Desktop 19.9903.0 or later has only the folders that you choose, so its files move only if you chose a folder that is directly inside the **Projects** folder.
  * In Claude Desktop 20.3155.0 or later, files that you add to a project yourself also move, because the app keeps them in such a folder. On the new device, the project's page lists that folder in the **Folder** row, and doesn't list the files under **Files**.
  * To use a project's files in Chat, [add the project's folder again](https://claude.com/docs/third-party/claude-desktop/import.md#make-an-imported-project-folder-readable-in-chat).
  * Hidden files and symbolic links don't move, and some files arrive under another name, such as `CLAUDE.md.txt`.
* Code sessions and Code scheduled tasks. [Copy and trust their folders](#import-your-data-on-the-new-device) before you import.
* Skills you saved, plugins you uploaded, and scheduled tasks. [Turn on the ones you want](#turn-on-imported-plugins-skills-and-scheduled-tasks).
* Local MCP servers that you added, if your organization allows them. [Enter the values of their environment variables again](#set-up-imported-local-mcp-servers).

**Doesn't move:**

* Other folders that your projects, tasks, and scheduled tasks in the Claude tab use. Copy them yourself, then choose them again, or ask your administrator to [copy your data](#copy-the-data-to-the-new-device).
* Your **Instructions for Claude** (**Settings > Your Claude**). Copy the text to the new device yourself. Before Claude Desktop 19.9903.0, the old device has the text under **Instructions for Claude** (**Settings > Appearance**) and **Global instructions** (**Settings > Cowork**).
* Live artifacts (interactive pages). To move them, ask your administrator to [copy your data](#copy-the-data-to-the-new-device).
* Design systems that you added on the computer. Copy their folders and [add them again](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#add-a-design-system-on-one-computer). The folders don't hold the [changes that Claude made](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#ask-claude-to-change-a-design-system) to a design system after you added it.
* Sign-ins, saved API keys, connectors, and tool permissions such as **Always allow** and **Blocked**
* Desktop extensions, other plugins and marketplaces, plugin settings, other app preferences such as language, theme, and notifications, environment variables for Code sessions, and the values of environment variables for the local MCP servers that you added
* Plugins that you uploaded in the **Code** tab on a version before 4.23118.0. Upload them again on the new device.
* Files that you attached to Code sessions. Attach them again on the new device.
* On Windows, Code sessions and Code scheduled tasks whose folder is on a mapped network drive
* Code sessions on an [SSH host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) or in Windows Subsystem for Linux (WSL). The zip file can hold copies of their conversations. If the import brings a copy, that copy is a session on the new device and isn't connected to the host or to WSL. If your organization uses Amazon Bedrock, see [Resume a session that is saved on the host](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#resume-a-session-that-is-saved-on-the-host) to continue an SSH session on the new device.
* Claude Code sessions that you started in a terminal, and Claude Code's own settings and plugins

## Problems when you move to another device

If a move goes wrong, find the message or the problem that you see.

### Export problems

> [accordion] Settings has no Import & export page, or the page has no Export… button
>
> Ask your administrator to [turn on export and import](#turn-on-export-and-import).

> [accordion] This export is over the import limit of 20 GB or 5,000,000 files
>
> If the dialog offers **Shorten date range**, click it, select a shorter range, and click **Export**. If it doesn't, delete sessions from the last 30 days that you no longer need and export again. Deleting a chat also deletes the live artifacts, designs, and slide decks made in that chat, so first, on the old device, save a copy of each live artifact, design, or deck that you need, in the way that step 2 of [Get files that an earlier export left out](#get-files-that-an-earlier-export-left-out) explains.
>
> To move all your sessions, ask your administrator to [copy your data](#copy-the-data-to-the-new-device).

> [accordion] The export stopped before it finished, and no file was saved
>
> Click **Try again**. If it stops again, ask your administrator to [copy your data](#copy-the-data-to-the-new-device).

> [accordion] The export's last screen lists items that you need
>
> * On Windows, close other programs and export again, because the export can leave out a file that another program has open.
> * If the old device runs a version before 6.6395.0, update it and export again, because earlier versions have a [100 MB limit](#what-a-claude-desktop-export-moves) on some files.
> * If a design or slide deck is listed and you chose **Last 30 days** or **Last 90 days**, export again with **Everything**.
>
> If the items are still listed, ask your administrator to [copy your data](#copy-the-data-to-the-new-device).

> [accordion] The export's last screen lists Code sessions resumed from an SSH host
>
> Each of these sessions continues a conversation that you selected with `/resume`. An export doesn't move these sessions, but their conversations are saved on the SSH host. To continue one of these sessions on the new device, see [Resume a session that is saved on the host](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#resume-a-session-that-is-saved-on-the-host). Your other sessions on an SSH host [don't move](#what-a-claude-desktop-export-moves) either.

> [accordion] The export's last screen lists other items, and a project's folder has symbolic links
>
> An export doesn't move symbolic links. Copy the files that the links point to onto the new device yourself.

### Import errors

* **Couldn’t read that file. Choose a different zip.** On Windows, if you chose the file from a network path such as `\\server\share`, copy the file to a local folder on the new device, or choose it from a mapped network drive such as `Z:\`. Otherwise, copy the file from the old device again, or export again.
* **That export was made in another organization. Choose an export made in this organization.** Ask your administrator to check that both devices are in the same organization.
* **Couldn’t unpack this export**, with the code `UNPACK_FOLDER_BLOCKED` under the message. Wait a moment, then choose the file again. If the message comes back, ask your administrator to [fix the `UNPACK_FOLDER_BLOCKED` error](#fix-the-unpack_folder_blocked-error).

### Fix the `UNPACK_FOLDER_BLOCKED` error

When a user chooses an export file to import, Claude Desktop unzips the file into the `import-bundles` folder of the user's [application-data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives). If the app can't use that folder, for example because the user's account can't open it, the import wizard shows **Couldn’t unpack this export** with the code `UNPACK_FOLDER_BLOCKED`. As an administrator, take these steps on the user's device:

1. Have the user quit Claude Desktop. Closing its window can leave the app running.
2. Delete `import-bundles`, whether it's a folder, a file, or a link. If it's a link, delete only the link, not what it points to. The `import-bundles` folder holds only unzipped copies of export files. The export files themselves stay where the user saved them.
3. Have the user open Claude Desktop and import the same export file. The app creates the folder again.

If the message comes back, send the code and a [diagnostic report](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#generate-a-diagnostic-report) to your Anthropic representative.

### Data is missing after an import

First check that the missing item is one that [an export moves](#what-a-claude-desktop-export-moves).

> [accordion] Only your sessions were imported
>
> These steps also apply if the import's last screen shows **Memory and project files weren’t imported**, **Memory, project files, designs, and slide decks weren’t imported**, or **Memory, project files, and artifacts weren’t imported**.
>
> If you imported a zip file, import the same file again. On the **Review** step, click **Import** even if it shows **Nothing new to import**. Then click **Import as my own** when Claude Desktop asks. If it doesn't ask, or you can't click **Continue** on the step before **Review**, update both devices to Claude Desktop 4.23118.0 or later and export again.
>
> If you imported a folder, this is expected. [A folder doesn't bring memory or project files](https://claude.com/docs/third-party/claude-desktop/import.md#step-2-local-tasks-and-code-sessions).

> [accordion] Chats or tasks are missing their attached files, and the new device had little free disk space
>
> Claude Desktop 5.11492.0 and later don't copy an attached file if free disk space would fall below 512 MB during the import. Until the import ends, the unzipped export also takes up space on the same disk.
>
> Free up disk space, then import the same file again and click **Import as my own**. The import adds a second copy of each of those sessions, with its attached files, and the first copy stays.
>
> Keep both imports under **Import history** in **Settings > Import & export**. **Remove** next to the first import deletes every session that it brought, not only the copies without files. **Remove** next to the newer import deletes the copies that have the files.

> [accordion] A Code session is missing
>
> A session that ran on an SSH host or in WSL [doesn't move](#what-a-claude-desktop-export-moves). Otherwise, first [copy and trust its folder](#import-your-data-on-the-new-device), then import the same file again and click **Import as my own**. On the last screen, Claude Desktop 5.1231.0 and later list the folders that you still need to copy and trust, under **Folders with Code sessions not imported yet**.
>
> If the last screen lists the folder under **Folders with Code sessions that can’t be imported**, or on Windows the folder is on a mapped network drive, the session doesn't move. A Code session that you started without choosing a folder doesn't move either, and the last screen doesn't list a folder for that session. Ask your administrator to [copy your data](#copy-the-data-to-the-new-device).

> [accordion] Folders with Code sessions on an SSH host or in WSL that weren’t imported
>
> These sessions [don't move](#what-a-claude-desktop-export-moves). They stay on the old device, where you can still open them. An SSH session's conversation is also saved on the host.

> [accordion] A Code scheduled task is missing
>
> On Windows, if its folder is on a mapped network drive, it doesn't move. Ask your administrator to [copy your data](#copy-the-data-to-the-new-device), or create the task again. Otherwise, [copy its folder and trust it](#import-your-data-on-the-new-device), then import the file again. If the task is still missing, create it again.

> [accordion] A chat or task is missing attached files or output files, and the export is from a version before 6.6395.0
>
> Those versions can leave out these files. [Get the files with a new export](#get-files-that-an-earlier-export-left-out).

> [accordion] A project is missing files or folders, and the export is from a version before 6.28899.2
>
> Those versions can leave out some of a project's files. What to do depends on whether you merged the project into another project:
>
> * **You didn't merge the project**: update the old device and [export again](#export-your-data-from-the-old-device). If a chat or task is missing files too, [delete it on the new device before you import](#get-files-that-an-earlier-export-left-out). Then import the new file on the new device. On the **Review** step, click **Import** even if it shows **Nothing new to import**, then click **Import as my own**. The import adds the missing files to the project's folder.
> * **You merged the project**: a later import doesn't bring its files, so copy the project's folder from the old device yourself. To find the folder, go to **Settings > Desktop app** on the old device and read the path under **Storage folder**. Before Claude Desktop 19.9903.0, the path is under **Cowork files** in **Settings > Cowork**. By default, the project's folder is in the **Projects** folder there. Don't let the copy replace a folder with the same name on the new device. Then [add the copied folder](https://claude.com/docs/third-party/claude-desktop/import.md#if-a-project-already-exists) to the project that you merged it into.

> [accordion] A Code session that was imported before the move is missing, and the export is from a version before 7.37095.0
>
> An export from a version before 7.37095.0 leaves out a Code session that the [import wizard](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-import-wizard) or the [automatic copy](https://claude.com/docs/third-party/claude-desktop/import.md#automatic-import-of-earlier-third-party-sessions) added, unless you [sent a message in it](https://claude.com/docs/third-party/claude-desktop/import.md#continue-an-imported-conversation) afterward. The export's last screen doesn't list the session. Update the old device to 7.37095.0 or later and export again, with a date range that covers the session. Then [import the new file](#import-your-data-on-the-new-device).

### Get files that an earlier export left out

Use these steps only if an earlier [Claude Desktop export](#move-data-with-an-export) left out the attached files or output files of chats or tasks. If the new device had little free disk space, [import the same file again](#data-is-missing-after-an-import) instead. To get a project's files, see [Data is missing after an import](#data-is-missing-after-an-import).

A later import doesn't add files to a session that's already there. To get the files, make a new export. Then delete the sessions that are missing files on the new device. When you import the new file, it brings them back with their files. If many sessions are missing files, read [Remove the whole earlier import instead](#remove-the-whole-earlier-import-instead) before you export.

1. Update both devices to Claude Desktop 6.6395.0 or later. Then [export again](#export-your-data-from-the-old-device) on the old device. Select a date range that covers the sessions that are missing files. If the export's last screen lists items that you need, stop here and see [Export problems](#export-problems).
2. Deleting a chat or task deletes anything that you added to it since the import. Deleting a chat also deletes the live artifacts, [designs, and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md) made in that chat, and importing the new file doesn't bring back what you made or changed on the new device.

   First, on the new device, save a copy of each live artifact, design, or deck that you need. [Export a design or deck to a file](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#use-design-and-slides). For a live artifact, open it, click **⋯**, select **Export**, and click **PDF**. Before Claude Desktop 20.3155.0, click **⋯**, and then click **Download as PDF**. The PDF shows the page as it looks now and isn't interactive.

   Open each copy to check that it has what you need. Then delete each chat or task that's missing files.
3. [Import the new file](#import-your-data-on-the-new-device) and click **Import as my own**. With Claude Desktop 18.19841.0 or later on both devices, importing the new file brings the designs and decks that are in that file, as they were on the old device when you exported.

These steps don't delete your other sessions, your projects, or your scheduled tasks.

> [accordion] Remove the whole earlier import instead
>
> If many sessions are missing files, you can remove the whole earlier import. This replaces step 2 of [Get files that an earlier export left out](#get-files-that-an-earlier-export-left-out).
>
> **Remove** can't be undone. It deletes more than the sessions with missing files:
>
> * All the sessions that the earlier import brought, and anything that you added to those sessions since.
> * The projects that the earlier import made. Their folders stay on the computer, and sessions that you started in these projects stay in the app, but no longer belong to a project.
> * The designs and slide decks that the earlier import brought, with your changes to them.
>
> Scheduled tasks stay, but a scheduled task in the Claude tab that belonged to one of those projects no longer has a project, even after the new import. Other imported data, such as memory that doesn't belong to a project, stays. Notes in those projects' memory that aren't in the new file stay on the computer, but the app doesn't show them. Ask your administrator to restore them.
>
> In step 1, select a date range that covers every session that you want to keep. A session that isn't in the new file doesn't come back. Instead of step 2, go to **Settings > Import & export** on the new device. Under **Import history**, click **Remove** next to the earlier import. Then do step 3.

### Data is missing after a copy

If chats, tasks, Code sessions, or projects are missing after you [copy a user's data](#copy-the-data-to-the-new-device), check that:

* The user owns the copied files. On Windows, if the user's account has no access to the application-data directory, the app shows **Claude Desktop failed to launch**. Repeat step 4 of the copy.
* The [`ant-did`](https://claude.com/docs/third-party/claude-desktop/data-storage#identity) file in the application-data directory has the same contents as on the old device. If it doesn't, start the copy again from step 1.
* With MDM, both devices' managed configurations set the same `deploymentOrganizationUuid`, or neither sets it
* With the Enterprise Admin Console, the account menu at the bottom of the sidebar shows the same organization as on the old device. If it shows another name, look for a managed profile that [keeps the device off the admin console](https://claude.com/docs/third-party/claude-desktop/admin-console-sign-in.md#keep-a-device-on-its-managed-profile). If you find one, remove it, then have the user relaunch Claude Desktop and sign in if the app asks. Otherwise, have the user choose your organization from the account menu and sign in if the app asks.
