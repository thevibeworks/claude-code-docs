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

# User identity and local data

> How Claude Desktop on 3P identifies users and where it stores conversations, settings, and credentials on disk

Claude Desktop on third-party (3P) keeps conversations, settings, and credentials on the device. For [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md), the remote host also stores their conversations and, for most credential kinds, receives your [inference credential](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host).

Data handling at the inference endpoint depends on the provider, as described under [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider).

Start with what you need to do:

* **Find data and logs**: see [Where data lives](#where-data-lives)
* **Set retention**: [delete idle sessions automatically](#automatic-deletion-of-idle-sessions), or [keep some users' sessions](#keep-sessions-for-some-users), for example under a legal hold
* **Answer a security review**: see [Identity](#identity), [File permissions and encryption](#file-permissions-and-encryption), [Chat conversations](#chat-conversations), [Credentials](#credentials), and [What can leave and enter a device](#what-can-leave-and-enter-a-device)
* **Replace or reset a device**: [move the user's data](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md), or [remove it](#removing-data)

> [!WARNING]
>
> If you use `sessionRetentionHold`, [replace it now](#keep-sessions-for-some-users). Claude Desktop stopped reading the key on December 17, 2026, and deletes the idle sessions of the users that the key covered, under the periods that are set for them. Deleted sessions can't be recovered.

## Identity

User accounts vary by deployment:

* **Your cloud provider or gateway, configured from MDM, a local file, or a bootstrap server**: users need no Claude account.
* **[Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: users sign in with a Claude account to receive their settings. [Where your data goes](https://claude.com/docs/third-party/claude-desktop/admin-console-data.md) lists the main kinds of data and whether Anthropic stores each one.
* **[Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md)**: users can sign in with Claude Console.
* **[Claude for Government](https://claude.com/docs/government/deploy-desktop/configure.md)**: users sign in with a Claude for Government account.

When the app first launches in 3P mode, it generates a random identifier for the device and OS user account and writes it to the `ant-did` file in the application-data directory. The identifier is random and holds no name or email address. If a person signs in to Claude or Claude Console from the app, Anthropic can link the identifier to that account or its organization.

While [essential or non-essential telemetry](https://claude.com/docs/third-party/claude-desktop/telemetry.md#telemetry-categories) is on, the app sends this identifier to Anthropic with an [organization ID](https://claude.com/docs/third-party/claude-desktop/configuration.md#deploymentorganizationuuid). On Claude Platform on AWS and Claude Models on Google Cloud (Anthropic managed), Anthropic can link usage metrics to your organization's workspace. On macOS and Windows, update checks also send the identifier until you [turn off auto-updates](https://claude.com/docs/third-party/claude-desktop/telemetry.md#auto-updates). With the Enterprise Admin Console, [usage analytics](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#usage-analytics) reports carry it too.

The OpenTelemetry export goes to your own collector, not to Anthropic, and the export identifies the user directly. [User attribution](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#user-attribution) says which attributes identify the user, where the identity comes from, and what the `endUserAttribution` key controls.

## Where data lives

Claude Desktop on 3P keeps its application data and logs in directories of its own, separate from those of standard Claude Desktop. A few locations in the user's home directory are outside these directories, and [standard Claude Desktop uses them too](#data-shared-with-standard-claude-desktop).

| Platform | Application data | Logs |
| - | - | - |
| macOS | `~/Library/Application Support/Claude-3p/` | `~/Library/Logs/Claude-3p/` |
| Windows | `%LOCALAPPDATA%\Claude-3p\` | (under the application-data directory) |
| Linux | `~/.config/Claude-3p/` | (under the application-data directory) |

On Windows, also check the [other data locations](#other-data-locations-on-windows).

The logs directory contains `main.log` (application and configuration-validation events), `ssh.log` (SSH connection events), `cowork_vm_node.log` (sandbox VM activity), `claude.ai-web.log` (renderer events), and `mcp.log` / `mcp-server-<name>.log` (MCP connection events).

Separately from the application-data directory, Claude Desktop writes live artifacts (interactive pages) and the instructions of scheduled tasks to `~/Claude/` in the user's home directory, or `~/Documents/Claude/` on legacy installs. In Claude Desktop 20.3155.0 or later, and in Claude Desktop 19.56994.0 or later where [project chats](#project-chats) are on, the files that users add to a project are also there, in a folder for the project under `~/Claude/Projects/`.

Users can browse `~/Claude/` directly, and the folder stays when you delete the application-data directory. To back up a user's data, copy every location listed under [Copy the data to the new device](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#copy-the-data-to-the-new-device).

### Other data locations on Windows

With the MSIX installer, a user's data can also be in these folders under `%LOCALAPPDATA%\Packages\Claude_pzs8sxrjxfjjc\LocalCache\`, so check there too:

* **`Local\Claude-3p\` on Windows versions before Windows 11 (build 22000)**, for example on Windows 10: the application-data directory can be here. In Claude Desktop 7.37095.0 or later, on Windows 10 version 21H2 or later and on Windows Server 2022, except with the Microsoft Store package, the app creates the directory at `%LOCALAPPDATA%\Claude-3p\` for a user who has no data yet, unless [endpoint security software blocks the program that creates it](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#endpoint-security-software). Data that is already in the `Packages` folder stays there.
* **`Local\Claude-3p\` on a device that was upgraded in place from Windows 10 to Windows 11**: data from before the upgrade can still be here. After the upgrade, the app uses `%LOCALAPPDATA%\Claude-3p\` and doesn't read this folder, so the user's earlier chats, tasks, and settings can be missing from the app. Before you upgrade a Windows 10 device in place, [back up each user's data](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#back-up-user-data-before-a-package-change).
* **`Roaming\Claude-3p\`**: data from Claude Desktop versions earlier than 1.5186.0 can still be here.

> [!WARNING]
>
> An uninstall or a reset of the MSIX package can delete the data in these folders, so [back up that data](https://claude.com/docs/third-party/claude-desktop/offline-installation.md#back-up-user-data-before-a-package-change) first. The data at `%LOCALAPPDATA%\Claude-3p\`, including sign-ins, stays on the device after an uninstall or a reset. To delete that data, see [Removing data](#removing-data).

On Windows, Claude Desktop versions earlier than 1.5186.0 stored the application data under `%APPDATA%\Claude-3p\`. On first launch after an update from one of those versions, the app moves the existing directory to `%LOCALAPPDATA%` automatically, unless `%LOCALAPPDATA%\Claude-3p\` already exists. Update any external tooling, backup jobs, or endpoint policies that reference `%APPDATA%\Claude-3p\`.

### Contents of the application-data directory

Within the application-data directory:

| Path | Contents |
| - | - |
| `ant-did` | The random device identifier. See [Identity](#identity). |
| `configLibrary/` | [Locally authored configuration](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#where-claude-desktop-reads-configuration-on-a-device), from the in-app configuration window. API keys in these files are encrypted where the app can use the device's secure storage (see [Credentials](#credentials)). A managed profile [can replace this configuration](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device). |
| `local-agent-mode-sessions/.../cowork_account_settings.json` | User-level preferences set in the app, such as locale, the memory toggle, and the text entered under **Instructions for Claude**. In Claude Desktop 20.3155.0 or later, this file also holds the name that the user wants Claude to call them. |
| `local-agent-mode-sessions/.../cowork_profile_photos.json` | In Claude Desktop 20.3155.0 or later, the profile photo that the user chose under **Settings > Account**. |
| `local-agent-mode-sessions/` | Conversation history of the Claude tab. One `local_<uuid>.json` file plus a working directory per session, scoped by the `ant-did` device identifier and the organization ID, not by who is signed in to the app. The working directory includes an `uploads/` subdirectory with copies of files attached to the conversation and [of long pasted texts](#chat-conversations), and an `outputs/` subdirectory for files Claude creates. |
| `local-agent-mode-sessions/.../memory/` | Memory: a `CLAUDE.md` instructions file plus a `memory/` subdirectory of Markdown notes Claude writes about the user's preferences, projects, and feedback. See [Memory](#memory). |
| `local-agent-mode-sessions/.../spaces/<projectId>/memory/` | Markdown memory notes for one project. Sessions in the Claude tab inside that project read and update them. In Claude Desktop 20.10192.0 or later, sessions outside the project can also read them by default. See [Project memory](#project-memory). |
| `local-agent-mode-sessions/.../<working-directory>/audit.jsonl` | The [session audit log](#session-audit-log) of one task or Chat conversation, in its [working directory](#session-working-directory-names). |
| `typed-artifacts/` | [Designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md), with the comments on them, and the design systems that users added on the computer. The files of up to 20 of the newest saves of each design or deck stay here, and in Claude Desktop 20.10192.0 or later those of each design system too, so those files can include content that users have since removed. |
| `claude-code-sessions/` | Code session records holding each session's working folder, settings, title, and sometimes a short summary. The conversation transcripts themselves are in Claude Code's own store at `~/.claude/projects/`, outside this directory. |
| `scratch-workspaces/` | The private working folders of Code sessions that users start without choosing a folder. When a user deletes such a session, the app deletes its folder, with its files, about a week later. [Automatic deletion of idle sessions](#automatic-deletion-of-idle-sessions) deletes the folder when it deletes the session. A folder that another session still uses stays. A folder that a [scheduled task](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md) runs in also stays, unless automatic deletion deletes the session. Where [`codeSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#codesessionretentiondays) is set, the folder stays only while the task's creation or last run falls within that period. |
| `claude-code/`, `claude-code-fixed/`, `claude-code-vm/` | Claude Code binary, on macOS a copy of it that [Code sessions can start from](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#endpoint-security-software), and a Linux build of it for Claude's virtual machine. |
| `import-bundles/` | The unzipped copy of a [Claude Desktop export](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#move-data-with-an-export) that a user chose to import. |
| `vm_bundles/` | Cached copy of the VM workspace bundle, plus the data disk the app creates to hold tasks' home directories inside the VM. |
| `local-agent-mode-sessions/.../cowork_plugins/` | User-installed and [org-provisioned](https://claude.com/docs/third-party/claude-desktop/organization-plugins.md) plugins. Created on first plugin install. In Claude Desktop 20.10192.0 or later, this folder also holds up to 20 earlier versions of each plugin that the user uploaded. |
| `local-agent-mode-sessions/skills-plugin/` | Skills that the user created or uploaded. In Claude Desktop 20.10192.0 or later, this folder also holds up to 20 [earlier versions](https://claude.com/docs/third-party/claude-desktop/extensions.md#user-extensions) of each skill, which can include content that the user has since removed. |
| `plugin-mcp-auth/`, `connectors/*/plugin-mcp/` | On Windows and Linux, the `.credentials.json` file that holds the user's sign-ins to plugin servers, made outside **Code**. See [Credentials](#credentials). |
| `IndexedDB/`, `Local Storage/`, `Session Storage/` | Renderer-side UI state (window layout, recent folders, preferences), and messages that the user typed and didn't send, which can include the files attached to them. In Claude Desktop 19.28495.1 or later, `Local Storage/` can also hold the text of a file that the user edited in the **Code** tab and didn't save, so that the edit survives a quit. Such an edit expires after 14 days, and the app deletes the edit the next time that the app starts. `Local Storage/` can also hold the text and the file paths of a message in the Claude tab that failed to send, or that Claude hadn't read when the app quit. In Claude Desktop 20.3155.0 or later, `IndexedDB/` can also hold the pictures of such a message. The app keeps the message and its pictures until the user sends or discards the message, for about a week at most. In Claude Desktop 20.10192.0 or later, the app can keep such a message and its pictures for up to 37 days, in some cases even after the task is deleted. `IndexedDB/` and `Local Storage/` can also hold data that connectors' [MCP Apps](https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers.md#mcp-apps) save. In Claude Desktop 20.10192.0 or later, when the app deletes a conversation, it also deletes the data that an MCP App saved for that conversation alone. Data that an MCP App shares between conversations can stay. |

### File permissions and encryption

Other standard OS accounts on the same machine can't read the files in the [application-data directory](#where-data-lives), but administrators can. On macOS and Linux, the app creates the directory with owner-only permissions. On Windows, the directory takes the permissions of the user's profile.

The app doesn't encrypt conversations, settings, or the locally applied configuration other than its API keys. On Windows and Linux, it also doesn't encrypt the user's sign-ins to plugin servers or secret plugin settings entered in **Code**. Protection at rest for those files depends on the device's full-disk encryption, such as FileVault or BitLocker. The app encrypts some credentials with the operating system's secure storage, such as API keys saved from the in-app configuration window and the OAuth tokens of managed MCP servers (see [Credentials](#credentials)).

### Crash files

When Claude Desktop crashes, the app can write a crash dump to `Crashpad/`, `Crashpad-local/`, or `Crashpad-log/` in the [application-data directory](#where-data-lives). A dump isn't encrypted and can hold conversation text or a credential. Leave those folders out of backups, along with `sentry/queue/`, which holds unsent crash reports. To clear the dumps and reports, quit Claude Desktop, then delete `sentry/queue/` and the `.dmp` files under the other three folders.

### Entries in the operating system

Claude Desktop adds entries of its own to the operating system, such as the macOS Dock menu and Spotlight, the Windows taskbar jump list, and folder menus. These entries can include the titles of Code sessions and tasks, and the paths of folders. To remove the entries, set [`disableDeepLinkRegistration`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeeplinkregistration) to `true`, which also stops `claude://` links from opening the app. [Sign-in to a plugin server outside Code](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md#requirements-for-plugin-server-sign-in-outside-code) needs those links.

### Virtual desktops

On Windows virtual desktops that reset when users sign out, keep each user's whole Windows profile, including `%LOCALAPPDATA%`, from one sign-in to the next, for example with a profile container. Roaming profiles alone aren't enough, because by default they leave out `%LOCALAPPDATA%`.

FSLogix profile containers aren't enough where a user's data is in a [`Packages` folder](#other-data-locations-on-windows), because FSLogix keeps `%LOCALAPPDATA%\Claude-3p\` but not the package's `LocalCache` folder. Users lose data that isn't kept, such as chats, tasks, memory, designs, and slide decks.

In Claude Desktop 20.3155.0 or later, the app can also ask users [what kind of work they do](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#first-start-for-a-new-user) again after each reset of a desktop that doesn't keep this data, and Claude can then start the guided setup again as a new task. The app doesn't ask in these cases:

* Windows signed the user in with a temporary profile
* Windows created the user's profile folder less than a day ago, and the desktop is a remote session, runs multi-session Windows, or has a profile tool such as Citrix Profile Management

### Session working directory names

Each task or Chat conversation that runs on the device has a working directory beside its `local_<uuid>.json` file, under `local-agent-mode-sessions/` in the [application-data directory](#where-data-lives). If your backup, collection, or endpoint tooling finds working directories by name, match both of these names:

* **The first eight characters of the UUID**: the name that a new session gets. For example, the session in `local_9f8e7d6c-5b4a-4c3d-9e1f-0a1b2c3d4e5f.json` uses the directory `9f8e7d6c/`.
* **`local_<uuid>/`**: the name that a new session gets when the eight-character name is already in use. Working directories that an earlier version of Claude Desktop created also keep this name.

The parent directories can also have eight-character names, so look for working directories only in the directory that holds the `local_<uuid>.json` files.

### Data shared with standard Claude Desktop

Unless you [restrict a device to one deployment mode](https://claude.com/docs/third-party/claude-desktop/mdm.md#restrict-a-device-to-one-deployment-mode), a user can switch, in the same OS user account, between Claude Desktop on 3P and standard Claude Desktop, where users sign in to claude.ai. On a device where you haven't turned on the [migration to Claude Enterprise](https://claude.com/docs/third-party/claude-desktop/move-to-claude-enterprise.md), the two modes handle the user's data as follows:

* **Chats, tasks, projects, and memory**: standard Claude Desktop doesn't show, import, or upload those stored in the 3P [application-data directory](#where-data-lives). It reads and writes some settings files in that directory, such as the user's choice of mode. It also reads the Code session records in `claude-code-sessions/`, so that it doesn't list those sessions or delete their folders.
* **Code sessions**: each mode lists only its own, but **Code** in both modes and Claude Code in the terminal keep their transcripts in the same folder, `~/.claude/`. Each mode reads the transcripts there to count usage, and the figures that standard Claude Desktop shows for `/stats` in **Code** include sessions from both modes and the terminal. Claude Code in the terminal can resume a session from either mode, and then sends the earlier conversation to the provider that the terminal uses.
* **Claude Code setup**: `~/.claude/` and `~/.claude.json` also hold Claude Code's setup, such as skills, plugins, hooks, permission rules, trusted folders, and MCP servers, shared by **Code** in both modes and Claude Code in the terminal. Sign-ins to MCP servers made in **Code** are in [Claude Code's own credential store](https://code.claude.com/docs/en/authentication#credential-management), which **Code** in both modes and Claude Code in the terminal share too.
* **Connectors**: standard Claude Desktop doesn't load the connectors, plugins, or extensions that users added outside **Code**. From your [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) entries, it loads only a built-in Microsoft 365 connector set in the device's managed profile.
* **Connector sign-ins**: on a device configured by MDM, a local file, or a bootstrap server, switching modes leaves [connector sign-ins](#credentials) made outside **Code** in place and doesn't revoke them. Standard Claude Desktop doesn't use them, and Claude Desktop on 3P uses them again when the user switches back.
* **Files in `~/Claude/`**: by default, both modes write live artifacts, scheduled tasks, and project files here, and each lists only its own. To give Claude Desktop on 3P a folder of its own, have the user go to **Settings > Desktop app** and click **Change** next to **Storage folder**. The app copies everything in the current folder, the other mode's files included, to the new location and leaves the old folder in place.

With the migration on, standard Claude Desktop also copies the data described under [What is migrated](https://claude.com/docs/third-party/claude-desktop/move-to-claude-enterprise.md#what-is-migrated). `~/.claude/`, `~/.claude.json`, and `~/Claude/` are still shared.

No configuration key moves these three locations. They are in the user's home directory, so each OS user account has its own.

A [diagnostic report](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#generate-a-diagnostic-report), or the `.zip` file from **Help > Troubleshooting > Show Logs in Finder** (**Show Logs in File Explorer** on Windows), includes app log lines from both modes, whichever mode the user creates it in.

### Session audit log

As a session in the Claude tab runs on the device, the app writes an `audit.jsonl` file in the session's working directory, under `local-agent-mode-sessions/` in the [application-data directory](#where-data-lives). The file holds the conversation's content. The session's transcript, under the same directory, holds it too. The app appends the full text of:

* The user's prompts
* Claude's responses
* Tool inputs and results, such as the text of a file that Claude reads or writes

The file also records any thinking text that Claude returns, permission decisions, and session details such as the model and token usage. Code sessions don't write this file.

The app handles the file as follows:

* **Protection**: the file isn't encrypted, so protection at rest depends on the device's full-disk encryption
* **Transfer**: the app doesn't send the file off the device
* **Deletion**: the app deletes the file with its session. By default, a session stays until the user deletes it, as described under [Automatic deletion of idle sessions](#automatic-deletion-of-idle-sessions).
* **Configuration**: no configuration key, including [`otlpContentCapture`](https://claude.com/docs/third-party/claude-desktop/telemetry-export#content-capture), turns the file off or changes what it records
* **Signing**: when the app has a signing key for the session, in the `.audit-key` file beside the log, each entry carries a keyed hash (HMAC) linked to the signed entries before it. Otherwise, entries are unsigned. The app doesn't check these hashes, and they don't reveal entries removed from the end of the file.

To retain an audit trail, use the [OpenTelemetry export](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md) to your own collector.

## Memory

During tasks, Claude writes short Markdown files recording what it has learned about the user (working preferences, project context, and corrections) and reads them at the start of subsequent sessions. In Claude Desktop 20.3155.0 or later, Claude also reads and writes these files in Chat conversations outside a project, except in [Claude for Government](https://claude.com/docs/government/deploy-desktop/configure.md). In a scheduled task in the Claude tab outside a project, Claude can read these files but doesn't save to them.

In Claude Desktop 20.10192.0 or later, Claude is instructed to save what the user said, and not its own conclusions. Claude is also instructed to save private details, such as health conditions, pay, or ID numbers, only when the user asks Claude to remember them. In Claude Desktop 20.12914.0 or later, Claude is also instructed to update a private detail that a file already holds when the user says that the detail has changed. These are instructions to Claude, and Claude Desktop doesn't check the files against them.

In Claude Desktop 20.12914.0 or later, before Claude saves a note in the Claude tab, a Claude model on your inference provider checks the note for planted instructions, such as ones from a web page. Each check sends the whole note to your provider and counts toward the user's token limit. Claude doesn't save a note that fails the check. If the check doesn't finish within 10 seconds or your provider answers with an error, Claude saves the note anyway, unless you set [`skillScanningEnabled`](https://claude.com/docs/third-party/claude-desktop/extensions#skill-scanning) to `true`. The check doesn't cover notes that users type themselves, imported notes, or the memory of Code sessions.

These files live under `local-agent-mode-sessions/.../memory/memory/`. The app doesn't sync them to a server. The files themselves leave the device if the user [exports them](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#turn-on-export-and-import) or you copy them. What Claude reads from them becomes part of the session, so it goes to your configured inference provider with the rest of the conversation.

### Turn off memory for everyone

To turn memory off for everyone, add `mcp__memory` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools). You can also turn off the **Memory** switch, which adds this entry for you, under **Capabilities** in the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) or, in Claude Desktop 20.3155.0 or later, in the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md). This entry works in Claude Desktop 19.9903.0 or later, and earlier versions leave memory on.

* **What stops**: Claude neither reads nor saves notes in tasks, chats, and scheduled tasks, inside a project or outside one. A session that began before you added the entry follows the entry the next time the session starts
* **What users see**: in **Settings > Your Claude**, the **Use memory in sessions** toggle is off and locked, with the line "Your organization manages this setting." **Claude’s memory** lists no notes
* **What stays**: the notes stay on the device, and Claude uses them again once you remove the entry. The entry doesn't cover the memory that Claude Code keeps in Code sessions
* **Which entry counts**: `mcp__memory` or `mcp__memory__*`. A wider pattern, such as `mcp__*`, doesn't turn memory off
* **If the list already has either entry**: each also blocks an MCP server named `memory`. If you added the entry for that reason, memory turns off when a device updates

### Memory controls for users

Where sessions run on the device, users find the memory controls in these places:

* **Pause memory**: users go to **Settings > Your Claude** and turn off the **Use memory in sessions** toggle to pause memory (existing files are kept but not read or updated). In Claude Desktop 7.37095.0 or later, the app then asks how to turn off memory, and users select **Pause memory**
* **Reset memory**: in Claude Desktop 7.37095.0 or later, users turn off the same toggle and select **Reset memory**. The app then turns off memory and deletes the notes that Claude uses in tasks, chats, and projects on that device. The `CLAUDE.md` instructions file stays, and so do notes that Claude saved on that device for a different organization
* **Ask Claude to forget something**: in Claude Desktop 20.12914.0 or later, when a user asks Claude in a task or a chat to forget something, Claude can delete the note that holds it. The app doesn't ask for approval first, unless you set both `Write` and `Edit` to `"ask"` in [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy), and the note can't be restored. Claude can't delete notes in a scheduled task
* **Start one task or chat without memory**: users open the **+** menu in the message box of a new task and turn off **Memory**. Claude doesn't use or update memory in that task. In Claude Desktop 20.3155.0 or later, users can do the same for a new chat
* **Review, edit, and delete notes**: where your configuration turns on the Claude tab, users go to **Settings > Your Claude** and click **Open** next to **Claude’s memory**. The page lists each note with a summary and the time of its last update, and lists a project's notes under the project's name. Users can read, edit, and delete each note there. Before Claude Desktop 20.3155.0, the device must also be able to run Claude's virtual machine. In Claude Desktop 20.10192.0 or later, the page also has a box in which users tell Claude what to change, and Claude then adds, edits, or deletes notes. For such a change, Claude Desktop sends the list of notes, and the notes that Claude reads, to your inference provider.
* **Edit instructions**: users go to **Settings > Your Claude** and edit **Instructions for Claude**. Text that a user entered earlier under **Global instructions** shows in the same box. When the user saves the box, the app keeps that text there and empties the `CLAUDE.md` file that held it. In Claude Desktop 20.10192.0 or later, users can also ask Claude in a task or a chat to change the text, except in a HIPAA-ready organization on the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md). Claude shows the change on a card, and the app saves the change only when the user clicks **Apply**. To turn this off, add `mcp__cowork__propose_setting_change` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools).

A pause or a reset affects sessions that have already started as follows:

* **After a pause**: in Claude Desktop 19.9903.0 and later, the pause counts from the next message in every task and Chat conversation on the device, and a turn that is under way keeps its memory until it ends. Before Claude Desktop 19.9903.0, sessions that users started while memory was on can still read and save notes.
* **After a reset**: sessions that users started earlier keep what Claude already read from the deleted notes, and a turn that is under way can save a new note until it ends. Before Claude Desktop 19.9903.0, Claude can also save new notes when users continue those sessions.

### Project memory

Each [project](https://claude.com/docs/cowork/guide/projects.md) keeps its own memory under `local-agent-mode-sessions/.../spaces/<projectId>/memory/`. Tasks inside a project, scheduled tasks included, read and update the project's memory, and don't change the files under `local-agent-mode-sessions/.../memory/memory/`. A Chat conversation inside a project can also read and update the project's memory, as described under [What a Chat conversation can reach](https://claude.com/docs/third-party/claude-desktop/chat.md#what-a-chat-conversation-can-reach).

In Claude Desktop 20.10192.0 or later, a project shares memory with the user's chats and tasks outside the project by default, scheduled tasks included. Claude can read the user's memory from outside the project while it works in the project, and can read the project's memory while it works outside the project. In both directions, Claude only reads the notes and doesn't change them. In a [project chat](#project-chats), and in a project's Chat conversations in Claude for Government, Claude reads only the project's memory.

To keep a project's memory separate:

* **For one project**: the user opens the project's page, clicks the **Memory** row, and turns off **Use account memory**.
* **For everyone**: add `mcp__cowork__memory_list` and `mcp__cowork__memory_read` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools). Claude then also can't read the user's memory in scheduled tasks outside a project.

To review a project's memory files, users open [the project's page](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-page-of-a-project) and click the **Memory** row. Users click a file to read it, or right-click it and select **Copy path** to get its location on the device. To edit or delete a project's notes, users open **Claude’s memory** in **Settings**, as described under [Memory controls for users](#memory-controls-for-users).

## Chat conversations

[Chat](https://claude.com/docs/third-party/claude-desktop/chat.md) conversations are stored the same way as tasks, in the layout described under [Where data lives](#where-data-lives). A session state file under `local-agent-mode-sessions/` records the conversation, and a working directory holds:

* The transcript and the [session audit log](#session-audit-log)
* `uploads/`: copies (or hard links) of files attached to the conversation. Because attachments are hard-linked where the filesystem allows it, edits made to the original file while the conversation is open can be visible to the conversation. In Claude Desktop 20.12914.0 or later, this folder also holds a copy of each long text that the user pastes into a message, in tasks and in chats where Claude can run commands.
* `outputs/`: files Claude creates during the conversation (its scratch space)

Deleting a conversation's session state file and working directory removes all of this.

Conversation content leaves the device by these routes:

* Inference requests to your configured provider
* Web search queries to your configured search backend, and web access your egress configuration allows
* [Sandbox network access](https://claude.com/docs/third-party/claude-desktop/chat.md#sandbox-network-access)
* Connector tool calls permitted by your `toolPolicy` configuration and the user's approvals
* Telemetry to your own collector, if you have enabled [content capture](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#content-capture)
* The zip files that users export, if you have [turned on export](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#turn-on-export-and-import), and any copy that you make
* The [hooks](https://claude.com/docs/third-party/claude-desktop/hooks.md#plugin-hooks) and [mods](https://claude.com/docs/third-party/claude-desktop/code-mods.md#claude-code-mods) of a plugin that the conversation loads, which receive prompts and tool results. A hook's command and a mod's code run on the device as the user, outside the sandbox, and `allowedEgressHosts` and your tool policies don't apply to the requests that they make themselves.

Security reviews most often ask about the following in Chat:

* **Claude can read and update memory in Chat.** In Claude Desktop 20.3155.0 or later, Claude uses the user's [memory](#memory) in a conversation outside a project, and the project's memory in a conversation inside a project. In Claude Desktop 20.10192.0 or later, except in Claude for Government, Claude can by default also [read the user's memory inside a project, and a project's memory outside it](#project-memory). Before Claude Desktop 20.3155.0, and in Claude for Government, Claude uses memory only in conversations inside a project. See [What a Chat conversation can reach](https://claude.com/docs/third-party/claude-desktop/chat.md#what-a-chat-conversation-can-reach).
* **Project folders are read-only.** See [Project folders in Chat](https://claude.com/docs/third-party/claude-desktop/chat.md#project-folders-in-chat).
* **Claude can search past chats.** In Claude Desktop 19.56994.0 or later, Claude can search and read the user's other chats and tasks on the device, unless the user or you turn that off. See [Access between chats and tasks](#access-between-tasks). Each search, by Claude or by the user, scans the per-session files on the device on demand. There is no index of conversation content, server-side or local. Each conversation's files stay in a directory of their own.
* **The advanced file analysis sandbox writes only inside the session directory.** The sandbox writes only to the conversation's `outputs/` directory. Commands in the sandbox can reach the hosts in `allowedEgressHosts`, as described under [Sandbox network access](https://claude.com/docs/third-party/claude-desktop/chat.md#sandbox-network-access). For what the sandbox can read, see [Advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis).

## Access between chats and tasks

Claude can read the user's other chats and [tasks](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#what-users-see-with-unified-claude) on the device without asking first. What Claude reads becomes part of the conversation, which goes to your inference provider. Claude uses a search or a list of tasks, and neither one reaches Code sessions. Before Claude Desktop 19.56994.0, Claude has only the list of tasks.

In a task, Claude can also find, open, and change the live artifacts, designs, and slide decks that other sessions made on the device. In Claude Desktop 20.3155.0 or later, Claude can do the same in a chat. In a chat, Claude makes most of these changes without asking, and asks first in cases such as a live artifact that can use connectors. Before Claude Desktop 20.3155.0, Claude reaches in a chat only the artifacts that the chat itself made.

### Turn off access between chats and tasks

To turn off the search and the list of tasks for everyone, add these tool names to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools) in the [configuration source that applies on the device](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device):

```json theme={null}
[
  "mcp__session_info__list_sessions",
  "mcp__session_info__read_transcript"
]
```

Either name turns off the search, and `mcp__session_info__read_transcript` also removes [project chats](#project-chats). While `disabledBuiltinTools` lists one of these names, Claude can't open, in a chat, the live artifacts, designs, and slide decks that other sessions made. In a task, Claude can still open them.

* **To keep project chats**: list `mcp__session_info__conversation_search` instead of those two names. In Claude Desktop 20.3155.0 or later, this name turns off both the search and the list of tasks, and Claude can still read a project's threads in its project chat. In Claude Desktop 20.12914.0 or later, even with this name listed, Claude in a thread can also read the thread's project chat and that chat's other threads. In a chat, Claude then also can't open the live artifacts, designs, and slide decks that other sessions made. Before Claude Desktop 20.3155.0, this name turns off only the search.
* **To let each user choose**: list none of these names. In Claude Desktop 19.56994.0 or later, a user can go to **Settings > Your Claude** and turn off **Search and reference chats**. That stops both the search and the list of tasks in the user's own chats and tasks. In Claude Desktop 20.12914.0 or later, Claude can still read a thread's [project chat](#project-chats) and that chat's other threads from the thread. The toggle doesn't cover live artifacts, designs, and slide decks: in Claude Desktop 20.3155.0 or later, Claude can still open and change those of other sessions in a chat.

The **Search and reference chats** toggle starts on, except in a [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans) organization on the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md). A toggle that starts off stops only the search, so in a task Claude can still list and read the user's other tasks, and in a chat Claude can still open the artifacts of other sessions. To stop both, list both names from the JSON example.

### What the search and the list of tasks reach

With [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md), conversations that start from the home screen are usually tasks. The search and the list of tasks reach different sessions:

| Scope | Search | List of tasks |
| - | - | - |
| Where Claude can use it | In a chat or a task | In a task |
| Finds tasks | Yes | Yes |
| Finds chats | Yes | No |
| Finds archived sessions | Yes | No |
| Finds runs of [scheduled tasks](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md) | No | Yes |
| Keeps [projects](https://claude.com/docs/cowork/guide/projects.md) apart | Yes | No |

In both cases, Claude reads what the user and Claude wrote. These details apply to the search, with which Claude can also list recent chats and tasks and read one:

* **Projects**: in a project, Claude finds only that project's chats and tasks. Outside a project, Claude finds only those that are in no project.
* **Attachments and tools**: Claude also reads the names of attached files, text that the user added to a message (such as pasted text), and the names of the tools that Claude used with the paths of their files. Claude doesn't get the tools' results.
* **Links**: in Claude Desktop 20.10192.0 or later, the user can ask Claude for a link to a chat or task that the search found. When the user clicks the link, the chat or task opens in Claude Desktop.
* **Scheduled runs, [project chats](#project-chats), and their threads**: Claude can't search from these sessions, and the search doesn't find them.
* **Tasks and chats [without memory](#memory-controls-for-users)**: Claude can't search from such a task or chat, but other chats and tasks can find it. In Claude Desktop 20.10192.0 or later, Claude also can't use the list of tasks from such a task.
* **Chats and tasks that a safety check stopped**: in Claude Desktop 20.3155.0 or later, the search leaves out a chat or task in which a safety check blocked Claude's reply, unless another attempt got past the block.

### Project chats

With Claude Desktop 18.57950.1 or later, where tasks run on the device and you set [`projectCoordinatorEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#projectcoordinatorenabled) to `true` in the [configuration source that applies on the device](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device), each project has a project chat, in which Claude starts a thread for each piece of work and reads what the threads write. The key is off until you set it.

* **Threads**: a thread is a task of the project, and up to five threads of a project work at a time. In Claude Desktop 20.12914.0 or later, a project can go over five until the threads at work in all projects reach one for each 3 GB of the device's memory, or six on a device with less than 18 GB
* **Files of a deleted thread**: in Claude Desktop 20.3155.0 or later, when a user deletes a thread on the project's page, the app first copies the files that Claude made in the thread to the project's folder under `~/Claude/Projects/`, where they stay. If the app can't keep the files, for example because `allowedWorkspaceFolders` doesn't allow that folder, the app tells the user before it deletes the thread that the files are deleted too
* **Permission mode**: in Claude Desktop 19.56994.0 or later, a project chat starts in **Auto** where [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) is `true` and the model can run Auto mode, unless the user has picked another mode for that chat. This includes the project chats that users already have. Before that release, and where the key is `false` or unset, a project chat starts in **Manual**.
* **Approvals**: a thread starts in the project chat's permission mode, but never in **Skip all approvals**, and only the user answers its approval prompts
* **Web access**: in Claude Desktop 20.10192.0 or later, Claude can use [Web Search and Web Fetch](https://claude.com/docs/third-party/claude-desktop/web-tools.md) in a project chat, under the same settings as in a task. In an earlier version, Claude uses them only in the project's threads
* **Automatic turns**: when a thread ends, or when a reminder that the user set on a thread comes due, Claude Desktop starts a turn in the project chat by itself. The project chat's permission mode decides whether Claude asks the user before it starts another thread in that turn. In Claude Desktop 20.12914.0 or later, Claude also starts and steers threads in that turn without asking in **Manual** and **Accept edits** mode, unless you set [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) to `false`. What one thread reports can then set another to work with nobody asked. In **Auto**, the safety classifier decides. Each thread still asks as its own mode says.

If you turn the key off again, users keep their projects and tasks, but a project chat becomes read-only and shows **Project chats are turned off**. A thread that is at work goes on. The project's scheduled tasks keep running unless you set [`scheduledTasksEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#scheduledtasksenabled) to `false`, which stops all scheduled tasks. Project chats also take no messages when you hide Projects by setting [`projectsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#projectsenabled) to `false`, and projects have no project chat where `disabledBuiltinTools` lists `mcp__session_info__read_transcript`.

## Credentials

Credentials are handled according to how they're delivered:

* **Managed configuration** (for example, `inferenceGatewayApiKey`, `inferenceBedrockBearerToken`): read from the OS preference store or registry at launch and held in memory.
* **API keys saved in the in-app configuration window**: stored in the `configLibrary/` files, encrypted with the operating system's secure storage where the app can use it (Keychain on macOS, DPAPI on Windows, GNOME Keyring or KWallet on Linux). Requires Claude Desktop 4.4212.0 or later, which also encrypts a key that an earlier version saved, at the next launch where secure storage is available. See [Unreadable saved API keys](#unreadable-saved-api-keys).
* **OAuth tokens** (in-app Google sign-in, MCP servers with `oauth: true` in `managedMcpServers` or in an `org-plugins/` plugin): stored in the application-data directory, encrypted with the operating system's secure storage (Keychain on macOS, DPAPI on Windows, GNOME Keyring or KWallet on Linux). On Linux without an unlocked keyring, Claude Desktop 20.10192.0 or later keeps these tokens only in memory, until the user quits the app. Claude Desktop 20.12914.0 or later does the same on a Mac whose keychain can't be opened, and on Windows while secure storage isn't available. While secure storage isn't available, Code sessions don't get the environment variables that the user saved in the app's settings, and on a Mac or on Windows the built-in browser keeps cookies and other website data only in memory. A restart of the app can bring secure storage back, so have the user try that first.
* **[Sign-ins to plugin servers](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md#sign-in-to-a-plugin-server)**: the OAuth tokens from a sign-in outside **Code** are stored as follows, and any program that runs under the user's OS account can read them:

  * **Windows and Linux**: an unencrypted `.credentials.json` file under `plugin-mcp-auth/` or `connectors/*/plugin-mcp/` in the application-data directory
  * **macOS**: the login keychain, or that file if the keychain rejects the write

  The tokens from a sign-in in **Code** are in [Claude Code's own credential store](https://code.claude.com/docs/en/authentication#credential-management).
* **Secret plugin settings**: a plugin can ask the user for a value that it marks as sensitive, such as an API key. A value entered in **Code** is in [Claude Code's own credential store](https://code.claude.com/docs/en/authentication#credential-management):
  * **Linux, and Windows by default**: an unencrypted file
  * **macOS**: the login keychain, or that file if the keychain rejects the write
* **Credential-helper output**: held in memory for `inferenceCredentialHelperTtlSec` seconds, then discarded and re-fetched.

### Transient credential files

Processes that cannot receive credentials through an in-memory channel read them from short-lived files that the app writes for them. All of these files are created with owner-only permissions and are cleaned up automatically:

| Path (within the application-data directory) | Contents | Lifecycle |
| - | - | - |
| `ccd-session-secrets/<session-id>/` | The short-lived AWS credentials files of a session on Amazon Bedrock or Claude Platform on AWS with [in-app AWS sign-in](https://claude.com/docs/third-party/claude-desktop/bedrock.md#in-app-aws-sign-in). A session on Google Cloud's Agent Platform writes no file here. The directory is created with owner-only permissions (mode `0700` on macOS; per-user ACLs on Windows). | Created when the session starts; removed when the session ends; the whole directory is swept at each launch, at each quit, and when the user signs out of the inference provider. |
| `cli-probe/` | The same kind of AWS credentials files, for **Test connection** in the in-app configuration window. | Removed when the test ends, and at each quit. |

### Unreadable saved API keys

An encrypted API key can be decrypted only through the secure storage of the OS user account that saved it, so a copy of the `configLibrary/` files alone can't be decrypted elsewhere. Where that account's secure storage moves with the user, for example in a Windows roaming profile that carries the user's DPAPI keys, the key also decrypts on the other device.

When Claude Desktop can't decrypt the key that its connection uses, it shows the banner **Claude can’t read your saved key** and doesn't start sessions. Connectors set in the same saved configuration aren't listed or started until the app can decrypt the key. The saved file stays as it is.

Have the user enter the key again in the in-app configuration window, then restart the app, after any of these:

* **The data moves without its secure storage**: the application-data directory is copied or restored to another device or another OS user account, for example by a setup script, disk image, or profile template
* **A Windows profile changes**: the profile is rebuilt, roams without the user's DPAPI keys, or belongs to a local account whose password an administrator reset
* **The macOS login keychain is reset**
* **The Claude Safe Storage item is removed from the macOS keychain**
* **The desktop environment changes on Linux**: a key saved under GNOME Keyring can't be decrypted in a KDE session, or the reverse
* **The app is rolled back**: versions earlier than Claude Desktop 4.29.0 send the encrypted text as the key, and the provider refuses it

These cases call for something else:

* **Windows profiles that don't keep the user's DPAPI keys between sign-ins**: the user has to enter the key at each sign-in, so deliver the key through managed configuration instead
* **Secure storage that isn't available as the app launches**: have the user restart the app once secure storage is available. They don't need to enter the key again. For example, on Linux the app can start at login before the keyring does.
* **A macOS keychain that the app can't access as it launches**: this happens, for example, when the user dismisses the keychain prompt. Have the user restart the app, and enter their password or click **Allow** if macOS asks. If the banner stays, have the user enter the key again.
* **A key entered again while secure storage isn't available**: the app saves the key unencrypted and uses it after a restart. At the next launch where secure storage is available, the app encrypts the key, so a later launch without secure storage shows the banner again.
* **Devices with no secure storage that the app can use**, such as Linux without GNOME Keyring or KWallet: the key stays unencrypted, and the configuration window shows **This key is saved unencrypted on this computer.** under the key
* **Tools that read or write the `configLibrary/` files**: a tool that reads the key gets the encrypted value. Don't write that value into another device's files, a managed profile, or a bootstrap response. A tool that writes an unencrypted key still works, and the app encrypts that key at the next launch where secure storage is available.

An API key that managed configuration delivers is never stored in the `configLibrary/` files or encrypted by the app, so it can't become unreadable this way. For users who don't have the key, deliver it through [managed configuration](https://claude.com/docs/third-party/claude-desktop/mdm.md), or send them an exported **JSON config** file to [import](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#set-up-a-device-without-mdm). Where users type a key in, keep it somewhere they can get it again.

## Automatic deletion of idle sessions

By default, chats, tasks, and Code sessions stay on the device until the user deletes them, except [incognito chats](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#let-users-start-incognito-chats). To delete them after a period without activity, set [`chatSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#chatsessionretentiondays), [`taskSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#tasksessionretentiondays), or [`codeSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#codesessionretentiondays) to a number of days from 1 to 3650. Each key covers one kind of session, and a kind you leave unset is kept until the user deletes it. On a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway), and before Claude Desktop 19.28495.0, use `coworkSessionRetentionDays`, the earlier name of `taskSessionRetentionDays`.

Idle time counts from the session's last activity, such as a message, or from when the app imported the session, whichever is later. In Claude Desktop 20.10192.0 or later, opening a chat or a task also counts as activity. Before Claude Desktop 20.10192.0, opening one counts as activity only until the app quits. Pinned sessions aren't exempt. Before Claude Desktop 6.28899.6, the app can delete an imported Code session soon after the import if the session's last activity is older than the period.

> [!WARNING]
>
> If you set `chatSessionRetentionDays` or `taskSessionRetentionDays`, Claude Desktop 6.28899.2 and later delete idle chats and tasks that earlier versions keep past the period you set. The app can delete many of them at once, shortly after it first starts on 6.28899.2 or later. Users see no notice, and deleted sessions can't be recovered.
>
> Earlier versions keep an idle chat or task for one more period after actions such as these, which Claude Desktop 6.28899.2 and later don't count as activity:
>
> * **Turning a connector or tool on or off**: from Claude Desktop 3.1623.0 until 6.28899.2, when a user does this, the app can keep all of that user's idle chats and tasks
> * **Renaming or pinning a chat or task without sending a message**: this affects only that chat or task
>
> If you want those sessions deleted, you don't need to do anything. To keep some users' sessions, make the change described under [Keep sessions for some users](#keep-sessions-for-some-users) now, before their devices update.

With [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) on, a conversation started from the home screen is a task on every device that [can run tasks](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#what-users-see-with-unified-claude). From Claude Desktop 20.3155.0, that includes devices that can't run Claude's virtual machine. From Claude Desktop 20.10192.0, that also includes Windows devices with the legacy `.exe` install. `taskSessionRetentionDays` covers such a conversation along with users' other tasks, and `chatSessionRetentionDays` still covers Chat conversations. While `taskSessionRetentionDays` is unset, neither key deletes a home-screen conversation that is a task, even if `chatSessionRetentionDays` is set. If you use `chatSessionRetentionDays`, keep it and set `taskSessionRetentionDays` as well.

### Chats and tasks in a project

In Claude Desktop 20.10192.0 or later, the chats and tasks of a [project](https://claude.com/docs/cowork/guide/projects.md) stay until nobody has used the project for the period, so some of them stay longer than the period. The app then deletes them, and keeps the project. Before Claude Desktop 20.10192.0, the app deletes each chat and task by its own idle time, even if the project is in use.

* **What counts as use of the project**: for example, a message in one of its chats or tasks, opening one of them or the project's page, a change to the project's name, instructions, or folders, a file that the user adds or removes in the app, and a run of one of its scheduled tasks. Code sessions don't count, and neither does a change that another program makes to the project's files.
* **What also keeps the chats and tasks**: a scheduled task in the project that is on, unless you set [`scheduledTasksEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#scheduledtasksenabled) to `false`. A reminder that the user set on one of the project's threads keeps them until the period has passed after the time of the reminder. In Claude Desktop 20.12914.0 or later, so does a reminder that [Claude set](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md#reminders-that-claude-sets-in-a-task) in one of the project's tasks
* **Each period on its own**: the app applies `chatSessionRetentionDays` to the project's chats and `taskSessionRetentionDays` to its tasks, so the chats can go before the tasks
* **Runs of scheduled tasks**: the app deletes a run by the run's own idle time, also while the project is in use. Where [project chats](#project-chats) are on, the runs stay with the project's other tasks instead.
* **A chat or task that leaves its project**: if the user takes it out of the project, or deletes the project, a new period starts for the chat or task

### What automatic deletion removes

The app deletes whole sessions in the background:

* **Chats**: the app deletes a chat, its copies of attached files, its outputs, and the live artifacts (interactive pages) that Claude created in the chat, except the artifacts that the next two bullets say stay. The live artifacts of chats deleted before Claude Desktop 4.16336.0 stay on the device.
* **Artifacts that are still in use**: in Claude Desktop 20.10192.0 or later, when automatic deletion deletes a chat, a live artifact, a design, or a deck that the chat made stays if the user or Claude opened or changed it within the period that `chatSessionRetentionDays` sets. The app deletes the artifact later, once nobody has opened or changed it for that period. While a run of a scheduled task is due or under way, the app keeps these artifacts for up to 30 days longer. Claude Desktop 20.12914.0 or later also keeps them, for no more than the same 30 days, after a scheduled task's run fails, or starts without one of the task's folders or without your bootstrap server's settings, until a run of that task ends well. Before Claude Desktop 20.10192.0, automatic deletion deletes the artifact with the chat, even if the artifact is still in use.
* **Artifacts that several chats changed**: in Claude Desktop 20.3155.0 or later, a live artifact, a design, or a deck that a chat made can stay after that chat is deleted:
  * **Automatic deletion**: an artifact that another chat has also changed is deleted with the last of those chats, or later if the artifact is still in use. Before Claude Desktop 20.10192.0, a change made in a task or a Code session doesn't keep the artifact.
  * **Deletion by the user**: an artifact that another chat, a task, or a Code session has also changed stays. If another chat has changed it, automatic deletion can still delete it with the last of those chats.
* **Tasks**: the app deletes a task, its copies of attached files, and its outputs. The task's live artifacts stay. A home-screen conversation that is a task is deleted the same way, and its live artifacts stay.
* **[Designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md)**: when the app or the user deletes a chat, the app also deletes the designs and decks made in the chat, if `artifactsEnabled` is `true` at that time. A design or a deck stays in the cases that the bullets on artifacts that are still in use and on artifacts that several chats changed describe.
  * A copy that the user made of a design or deck with **Duplicate** isn't deleted with the chat, and stays on the device until the user deletes the copy.
  * The designs and decks made in a task, in a home-screen conversation that is a task, or in a Code session stay on the device until the user [deletes them](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#use-design-and-slides).
* **Code sessions**: the app deletes a session and its conversation.
  * **Working folder**: the app also removes the session's [Git worktree](https://code.claude.com/docs/en/worktrees), except in some cases, such as when the worktree has uncommitted changes or the session is pinned. Other files in a working folder that the user chose stay.
  * **A session that another session came from**: in Claude Desktop 20.3155.0 or later, the app keeps an idle session, also past the period, while a session that was forked or started from it is in use or hasn't been idle for the period itself
  * **Addresses visited in the built-in browser**: in Claude Desktop 20.3155.0 or later, the app also deletes the [visited addresses](https://claude.com/docs/third-party/claude-desktop/browser.md#site-approvals-and-protections-in-the-built-in-browser) that are older than the period
  * **A session started without choosing a folder**: the app also deletes the private folder that it made, with every file in it. In Claude Desktop 19.28495.1 or later, the app keeps such a session and its folder while any file in the folder has changed within the period. If another session still uses that folder, the folder stays.
  * **On an SSH host or in WSL**: sessions aren't affected, unless you set [`codeSessionRetentionIncludeSshAndWsl`](https://claude.com/docs/third-party/claude-desktop/configuration#codesessionretentionincludesshandwsl) to `true`. Even with that key, every file on the SSH host or inside the WSL distribution stays, including worktrees and Claude Code's own transcripts. See [Delete idle SSH and WSL sessions](#delete-idle-ssh-and-wsl-sessions).
* **Task folders with no session record**: if both `chatSessionRetentionDays` and `taskSessionRetentionDays` are set, the app also deletes the folder of a new task that stopped before the app saved it, once nothing in the folder has changed for the longer period.
* **Code sessions from the terminal**: a session that the user resumes in **Code** from Claude Code in the terminal, or imports with **Help > Troubleshooting > Import Claude Code CLI Sessions…**, uses the terminal's own transcript in `~/.claude/projects/`, not a copy. When the app deletes the session, it deletes that transcript too, except in some cases, such as when Claude Code is running the conversation or wrote to the transcript in the last `codeSessionRetentionDays` days.

The app keeps each project, with its files, instructions, and memory, and keeps the user's memory. Files that Claude made in a project's chats and tasks, and didn't save in the project's folders, are outputs of those chats and tasks, so the app deletes them too. A session that is running or open on screen is skipped until a later pass. On a device that gets its configuration from a server, the app stops deleting idle sessions shortly after it loses contact with that server.

### Delete idle SSH and WSL sessions

To have `codeSessionRetentionDays` also cover Code sessions on an SSH host or in WSL, set `codeSessionRetentionIncludeSshAndWsl` to `true` in the same source as `codeSessionRetentionDays`. Users get no warning and no notice, and the app can't restore a deleted session.

Requires Claude Desktop 18.19841.0 or later. Update each device before you add `codeSessionRetentionIncludeSshAndWsl`, because a version that doesn't recognize the key [can turn off other settings](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize). On a Linux device, such a version can also leave automatic deletion of idle sessions off.

* **What the app deletes**: the session and the app's copy of its conversation on the user's device. The app also deletes pinned sessions.
* **When**: once the session has been idle for the period plus 7 days. The app deletes sessions that have already been idle that long at its first pass after `codeSessionRetentionIncludeSshAndWsl` reaches the device, which can be within minutes.
* **On the host**: on an SSH host that the app is connected to, the app first ends the session's Claude Code process if the app knows of no work in that process. Any work in that process that the app can't see ends with that process. The app can be connected to a host without a user opening a session, because the app reconnects, when it starts, to the hosts that the user used most recently, however long ago that was. In WSL, the app doesn't end the process.
* **What delays the deletion**: in a session on an SSH host, a background command or a scheduled task that the app knows of delays the deletion, and so does a message that is waiting to be sent. A Claude Code process also delays the deletion if the app can't end that process, because the host isn't connected or the session is in WSL. The delay usually lasts until the session has been idle for the period plus 37 days, and then the app deletes the session anyway. If the app is connected to the SSH host at that point, the app first ends the process, which also stops the process's background commands. Messages that are waiting to be sent and unsaved edits are lost, and a process that the app couldn't end can keep running on the host or in the WSL distribution.
* **What stays**: every file on the host or inside the WSL distribution, including project files, worktrees, and Claude Code's own transcripts. A WSL distribution is on the user's device, so a WSL session's conversation stays on that device. By default, Claude Code keeps these transcripts at any age, and you can [give them an age limit](#limit-the-age-of-ssh-and-wsl-transcripts).
* **What a user can resume**: where [resuming a saved session](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#where-resuming-a-saved-session-is-available) is available, a user can start a new session from a transcript that is still on the host. The app then copies the conversation back to the device. If the host or the WSL distribution no longer has the transcript, the conversation is gone.

To keep some users' sessions, see [Keep sessions for some users](#keep-sessions-for-some-users). To stop deleting SSH and WSL sessions, remove `codeSessionRetentionIncludeSshAndWsl` or set it to `false`.

### Limit the age of SSH and WSL transcripts

To [give Claude Code's own transcripts an age limit](https://code.claude.com/docs/en/claude-directory#cleaned-up-automatically), set `cleanupPeriodDays` in [Claude Code managed settings](https://code.claude.com/docs/en/managed-settings) or [`desktopSessionCleanupPeriodDays`](https://code.claude.com/docs/en/settings-reference#desktopsessioncleanupperioddays) in Claude Code's user or managed settings, on each SSH host and in each WSL distribution.

If you use managed settings, follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md), because new managed settings can replace Claude Desktop's policy, including the sandbox.

### Keep sessions for some users

> [!WARNING]
>
> `sessionRetentionHold` is deprecated. Claude Desktop stopped reading it at 12:00 PM Pacific Time on December 17, 2026. The app deletes the idle sessions of the users that the key covered, under the periods that are set for them. Deleted sessions can't be recovered.
>
> If you use `sessionRetentionHold`, do the following. On a Claude apps gateway, and for devices before Claude Desktop 19.28495.0, use `coworkSessionRetentionDays`, the earlier name of `taskSessionRetentionDays`.
>
> 1. Change `chatSessionRetentionDays`, `taskSessionRetentionDays`, and `codeSessionRetentionDays` for the same users now, as described under [Keep sessions for some users](#keep-sessions-for-some-users).
> 2. If the hold is in the catch-all policy (`match: {}`) of a Claude apps gateway, it also covers the users of every other policy that leaves `sessionRetentionHold` out. If it is in the organization-wide settings of the Enterprise Admin Console, it also covers the users of every per-group permission policy that leaves it out. In either case, set all three keys to `3650` where the hold is and in every policy that sets any of the three keys. You don't need to add a policy or change the order of your policies.
> 3. Once the change has reached the devices of every user that the hold covers, remove `sessionRetentionHold`.

To keep some users' idle sessions from being deleted, for example under a legal hold, change `chatSessionRetentionDays`, `taskSessionRetentionDays`, and `codeSessionRetentionDays` for those users. If your configuration has `coworkSessionRetentionDays`, the earlier name of `taskSessionRetentionDays`, change the value under that name. If it has both names, change both values. Make the change in the source that their devices get their configuration from:

* **[Bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) or [MDM profile](https://claude.com/docs/third-party/claude-desktop/mdm.md)**: if those users' devices use a bootstrap server, make the change in the server's response, because the app then ignores these keys in the MDM profile. Set the three keys to `3650`, the longest period, or leave them out, which keeps sessions until the user deletes them.
* **MDM profile on macOS**: if those users' Macs get these keys from an MDM profile and have a [machine profile](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration) for the app, make the change in the machine profile, then remove the three keys from any user profile.
* **[Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: set the three keys to `3650` in a [per-group permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) for those users' group. Rank that policy above their other policies. If the policy leaves a key out, those users keep the period that they had. To keep every user's sessions, set the three keys to `3650` in the organization-wide settings and in every per-group permission policy that sets any of them.
* **[Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway)**: set all three keys to `3650` in the `desktop` block of a policy that matches only those users, and put that policy before every other policy that matches them. There, use `coworkSessionRetentionDays`, the earlier name of `taskSessionRetentionDays`.
  * If this policy leaves one of the keys out, those users can [get a shorter period for it from a policy listed after it](https://code.claude.com/docs/en/claude-apps-gateway-config#claude-desktop-overlay), such as the catch-all policy.
  * By default, the gateway applies only the [first policy that matches a user](https://code.claude.com/docs/en/claude-apps-gateway-config#managed), and takes any setting that policy leaves out from the catch-all policy. Copy into this policy any other settings that those users need.
  * To keep every user's sessions, set all three keys to `3650` in the catch-all policy, keep it last, and set them to `3650` in every other policy that sets any of the three keys.

A running app finds a change on a server at its next [configuration check](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#when-a-configuration-change-on-a-device-takes-effect) (every 10 minutes by default), and a change to an MDM profile once the profile reaches the device. It then stops deleting under the old period, without a restart. Until then, it can still delete sessions under the old period.

Other deletions continue, such as these:

* **By users**: users can delete their own sessions, for example from the sidebar. In the [**Storage** window](#how-users-free-up-disk-space), they can delete inactive chats and tasks and remove the Git worktrees of Code sessions, including uncommitted changes and files that Git ignores.
* **By Claude Code**: [Claude Code's own cleanup](https://code.claude.com/docs/en/claude-directory#cleaned-up-automatically) deletes some of its older files, such as checkpoints and large tool outputs. If [Claude Code managed settings](https://code.claude.com/docs/en/managed-settings) set `cleanupPeriodDays`, it also deletes Code session conversations older than that number of days. Other Claude Code settings can also give those conversations an age limit, such as [`desktopSessionCleanupPeriodDays`](https://code.claude.com/docs/en/settings-reference#desktopsessioncleanupperioddays) in user or managed settings.

For users whose sessions you must keep, also make these changes to Claude Code's settings, and deploy them together:

* Set `cleanupPeriodDays` to `36500` in the Claude Code managed settings on their devices, in server-managed settings or a Claude apps gateway's `code` settings too if their Code sessions get them, and on each SSH host or WSL distribution where they run Code sessions.
* Where a device, host, or distribution has no Claude Code managed settings yet, also set `parentSettingsBehavior` to `"merge"` in the settings that you create, so that Claude Code still applies the [managed policy](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy) that Claude Desktop supplies. Follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md).
* If developers on those devices sign in to the Enterprise Admin Console from Claude Code, also set `forceLoginOrgUUID` to your organization's ID in those settings, as described under [Keep managed settings beside the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-managed-settings-beside-the-console), because otherwise Claude Code ignores your console settings on those devices.

Claude Code then keeps the conversations, checkpoints, and large tool outputs of those users' sessions.

## How users free up disk space

The **Storage** window shows how much disk space Claude uses on the device. To open it, users go to **Settings > Desktop app** and click **Manage** next to **Storage**. They can also enter `/storage` in the message box in the Claude or Code tab. The window requires Claude Desktop 3.6556.1 or later.

In the window, users can free up disk space that their own sessions use on the device, except for pinned sessions:

* **Chats and tasks**: the app deletes inactive ones, including runs of scheduled tasks, together with the files, live artifacts, designs, and slide decks that [automatic deletion](#what-automatic-deletion-removes) deletes with a chat or task. In Claude Desktop 20.3155.0 or later, an artifact that another chat, a task, or a Code session has also changed stays, as when the user deletes the chat. In Claude Desktop 20.10192.0 or later, the window deletes a chat's artifacts even if they're still in use, which automatic deletion doesn't do. The window also deletes inactive chats and tasks of a project that is in use. Where [project chats](#project-chats) are on, the window in Claude Desktop 20.10192.0 or later first copies the files that Claude made in a project's thread to the project's folder. If the window can't copy the files, it keeps the thread. Other files stay too, such as a task's live artifacts, designs, and slide decks, the rest of `~/Claude/`, and files in folders that the user connected.
* **Code sessions**: the user selects sessions in a list, and the app removes their [Git worktrees](https://code.claude.com/docs/en/worktrees), including files that Git ignores. The list leaves out worktrees that the app can't safely remove and those of sessions that are running or open. If a selected worktree has uncommitted changes, the app asks the user to confirm, and then those changes are lost. The sessions and their conversations stay. Before Claude Desktop 6.28899.2, the user could also use the window to delete inactive Code sessions and their conversations.

Users can't undo these deletions.

When the disk that holds the application-data directory has less than 10 GB free, the app shows a **Low disk space** notice. Users can click **Manage storage** in the notice to open the **Storage** window.

You can't hide the **Storage** window or the **Low disk space** notice with a configuration key.

## Move a user to a new device

You can [move a user's Claude Desktop data to a new device](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md) with an export or a copy:

* **Export**: review [what can leave and enter a device](#what-can-leave-and-enter-a-device), [turn on export and import](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#turn-on-export-and-import), or [fix the `UNPACK_FOLDER_BLOCKED` error](https://claude.com/docs/third-party/claude-desktop/move-to-new-device#fix-the-unpack_folder_blocked-error)
* **Copy**: check [what a copy moves and requires](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#move-data-with-a-copy), then [copy the data to the new device](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#copy-the-data-to-the-new-device)

## What can leave and enter a device

You [turn on export and import](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#turn-on-export-and-import) with `exportEnabled` and `enabled` under [`claudeAiImport`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport). `exportEnabled` works only when `enabled` is on.

> [!WARNING]
>
> The zip file isn't encrypted. Sessions, project files, designs, slide decks, memory, scheduled tasks, skills, plugins, and the arguments of local MCP servers are copied as they are, with any passwords or API keys written in them. Sign-ins, connector tokens, saved provider API keys, and the values of environment variables for the local MCP servers that users added stay on the old device. Tell users to import only their own exports, to keep the file private, and to delete every copy when they no longer need it.

### What an export file contains

With `exportEnabled`, users can export their data to a zip file anywhere they can save files. The file contains:

* Sessions with attached and output files
* Projects, and the files of each project's folder directly inside the **Projects** folder of the user's Claude files folder (`~/Claude/Projects` by default). If the user chose several folders there for a project, the export includes only the first. The export also includes the files that the user added under **Files**, and the folders there that [**Merge into existing**](https://claude.com/docs/third-party/claude-desktop/import.md#if-a-project-already-exists) added.
* Memory, scheduled tasks, saved skills, uploaded plugins, and some app preferences
* The commands, arguments, and environment variable names of local MCP servers
* The paths of the other folders that projects use, and of the folders and files that scheduled tasks use
* [Designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md), without the comments on them, even while `artifactsEnabled`, `artifactsDesignEnabled`, or `artifactsSlidesEnabled` is off. For each design or deck, the file holds the files of up to five saves and the design's or deck's uploads, which can include content that the user has since removed. The file also holds the contents of the design's or deck's own database, where a script in the design or deck can store data.

If you set `allowedOrganizationUuids`, the file contains only sessions, their files, and project names and instructions.

Versions before Claude Desktop 4.23118.0 export only sessions, their output files, and project names. If `enabled` or `exportEnabled` is already on, that setting applies to the other data in this list as soon as a user's app [updates](https://claude.com/docs/third-party/claude-desktop/updates.md) to 4.23118.0 or later. The setting applies to designs and slide decks as soon as the app updates to 18.19841.0 or later. With `enabled`, users can import that data. With `exportEnabled` too, users can export it. To stop either one, turn off that setting.

### What an import adds to a device

With `enabled`, users can import an export file from another device, a claude.ai data export, and earlier sessions on the device. Claude Desktop can't verify who made an export file, so it asks the user to confirm that the file is their own. If the user doesn't confirm, only the sessions are imported, with the projects and attached files that they use.

In Claude Desktop 20.10192.0 or later, a claude.ai data export can also bring the memory that Claude has of the user on claude.ai. The import wizard has a checkbox for that memory, which starts out selected if the user signed in to claude.ai to get the export. Claude uses the imported memory right away, including when scheduled tasks run. To keep that memory out, [turn off memory for everyone](#turn-off-memory-for-everyone).

For an export file from another device, after the user confirms:

* **Memory**: Claude uses it right away, including when scheduled tasks run. Paused memory is in the file but isn't imported.
* **App preferences**: those that the user hasn't set on the new device apply right away
* **Project instructions**: Claude uses them after the user accepts them
* **Project files**: the import copies them into a new folder for each project
* **Designs and slide decks**: they're imported only if [`artifactsEnabled`](https://claude.com/docs/third-party/claude-desktop/design-and-slides#turn-on-design-and-slides) is `true`, and users find them under **Artifacts**. To keep designs out of an import, set `artifactsDesignEnabled` to `false`, and to keep decks out, set `artifactsSlidesEnabled` to `false`. Leaving out either key doesn't keep designs or decks out. While tasks are turned off, designs and decks are imported only if Chat is on or users can run Code sessions on the device.
* **The Design and Slides switches in the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#in-the-enterprise-admin-console)**: a **Design** or **Slides** switch whose row shows **Default** sets no key, so that switch doesn't keep designs or decks out of an import. To set that switch's key to `false`, turn the switch on, turn the switch off, and click **Save changes**.
* **Folders**: the import doesn't connect any to a project or a task. It imports a Code session or a Code scheduled task only if the new device trusts its folder. The new device normally doesn't trust the private folder of a Code session that the user started without choosing a folder, so the import leaves that session out.
* **Uploaded plugins, saved skills, and scheduled tasks**: they stay off until the user turns them on. Setting [`userPluginUploadsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginuploadsenabled), [`skillCreationEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skillcreationenabled), or [`scheduledTasksEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#scheduledtasksenabled) to `false` keeps that kind of data out of the import.
* **Local MCP servers**: for each import, a second dialog lists up to five servers with their full commands and environment variables. Claude Desktop tries right away to start the servers that the user adds.
  * Blocks that the user set on tools on the old device don't apply, because tool permissions aren't imported.
  * The app writes no values of these servers' environment variables into an export. Until the user enters the values, a server might not work, or might run without a limit that the user set in a variable.
  * Setting [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) to `false` keeps local MCP servers out of the export and the import.

## Removing data

> [!WARNING]
>
> Except for SSH remote sessions and any export or copy that was made, conversation history exists only on this device, so deleting it is unrecoverable.
>
> On a device that also runs standard Claude Desktop, `~/Claude/` and `~/.claude/` hold that mode's files too, so deleting them deletes those as well. See [Data shared with standard Claude Desktop](#data-shared-with-standard-claude-desktop).

To fully reset a device's Claude Desktop on 3P state:

1. On macOS, the user's sign-ins to plugin servers, made outside **Code**, stay in the login keychain after you delete the application-data directory. To end them, have the user [disconnect each server](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md#sign-in-to-a-plugin-server) first, or revoke them at the server's authorization server.
2. Set `disableDeepLinkRegistration` to `true` and have each user quit and reopen Claude Desktop. Otherwise, Claude Desktop's [entries in the operating system](#entries-in-the-operating-system) can stay on the device after you delete its folders or uninstall the app.
3. Delete the [application-data directory](#where-data-lives) and the `~/Claude/` user-files folder. On Windows, also delete these folders if they exist: `%APPDATA%\Claude-3p\`, and any folder in `%LOCALAPPDATA%` named `Claude-3p.` followed by a date, in which Claude Setup kept the user's earlier data.
4. On macOS, also delete `~/Library/Caches/claude-hostloop-plugins/`, which holds copies of plugins, and the logs in `~/Library/Logs/Claude-3p/`.

Other data stays unless you remove it separately, including:

* **Code session transcripts**: in `~/.claude/projects/`, which Claude Code in the terminal and standard Claude Desktop also use, so deleting the folder deletes their transcripts too.
* **Feedback reports from Code sessions**: in Claude Desktop 20.3155.0 or later, a user can save a report on a Code session with **Send feedback** or `/feedback`. Claude Code writes the user's words and the session's transcript, with known API keys and tokens removed, to a zip file in `~/.claude/feedback-bundles/`, and doesn't send the report to Anthropic. For a session over SSH, the file is on the remote host. [Claude Code's own cleanup](https://code.claude.com/docs/en/claude-directory#cleaned-up-automatically) can delete older reports. To turn off these reports, set [`disableNonessentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialtelemetry) to `true`.
* **[SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#files-on-the-host)**: transcripts are in `~/.claude/projects/` and attached files in `~/.claude/uploads/` in the SSH user's home directory on the remote host. Claude Desktop also copies those transcripts to the device, into folders in `~/.claude/projects/` whose names start with `ssh-`, so delete them in both places. Deleting an SSH remote session in the app doesn't delete its transcript on the remote host.
* **Sign-ins to plugin servers made in Code, and [secret plugin settings](#credentials) entered there**: in [Claude Code's own credential store](https://code.claude.com/docs/en/authentication#credential-management), which Claude Code in the terminal also uses.

To return to standard Claude Desktop without removing data, click **Or sign in with Claude.ai** on the sign-in screen. If your organization uses the Enterprise Admin Console, click **Return to Claude.ai sign-in** instead. To also remove the locally authored 3P configuration, delete the `configLibrary/` directory.
