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

User accounts vary by deployment:

* **Your cloud provider or gateway, configured from MDM, a local file, or a bootstrap server**: users need no Claude account.
* **[Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: users sign in with a Claude account to receive their settings. [Where your data goes](https://claude.com/docs/third-party/claude-desktop/admin-console.md#where-your-data-goes) lists the main kinds of data and whether Anthropic stores each one.
* **[Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md)**: users can sign in with Claude Console.
* **[Claude for Government](https://claude.com/docs/government/deploy-desktop/configure.md)**: users sign in with a Claude for Government account.

Data handling at the inference endpoint depends on the provider, as described under [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider).

## Identity

When the app first launches in 3P mode, it generates a random identifier for the device and OS user account and writes it to the `ant-did` file in the application-data directory. While [essential or non-essential telemetry](https://claude.com/docs/third-party/claude-desktop/telemetry.md#telemetry-categories) is on, the app sends this identifier to Anthropic with an [organization ID](https://claude.com/docs/third-party/claude-desktop/configuration.md#deploymentorganizationuuid). On macOS and Windows, update checks also send the identifier until you [turn off auto-updates](https://claude.com/docs/third-party/claude-desktop/telemetry.md#auto-updates). With the Enterprise Admin Console, [usage analytics](https://claude.com/docs/third-party/claude-desktop/admin-console.md#usage-analytics) reports carry it too. The identifier is random and holds no name or email address. If a person signs in to Claude or Claude Console from the app, Anthropic can link the identifier to that account or its organization.

The OpenTelemetry export goes to your own collector, not to Anthropic, and the export identifies the user directly. Each exported record carries an `enduser.id` resource attribute with the user's identity and a `process.owner` attribute with the operating-system login name, so attributing activity to named users needs no collector-side correlation. See [User attribution](https://claude.com/docs/third-party/claude-desktop/telemetry.md#user-attribution) for where the identity comes from and the `endUserAttribution` key that controls it.

## Where data lives

Claude Desktop on 3P keeps its application data and logs in directories of its own, separate from those of standard Claude Desktop. A few locations in the user's home directory are outside these directories, and [standard Claude Desktop uses them too](#data-shared-with-standard-claude-desktop).

| Platform | Application data | Logs |
| - | - | - |
| macOS | `~/Library/Application Support/Claude-3p/` | `~/Library/Logs/Claude-3p/` |
| Windows | `%LOCALAPPDATA%\Claude-3p\` | (under the application-data directory) |
| Linux | `~/.config/Claude-3p/` | (under the application-data directory) |

> [!NOTE]
>
> With the MSIX installer on Windows versions before Windows 11 (build 22000), for example on Windows 10, this directory can be at `%LOCALAPPDATA%\Packages\Claude_pzs8sxrjxfjjc\LocalCache\Local\Claude-3p\`, so check there too. In Claude Desktop 7.37095.0 or later, on Windows 10 version 21H2 or later and on Windows Server 2022, except with the Microsoft Store package, the app creates the directory at `%LOCALAPPDATA%\Claude-3p\` for a user who has no data yet. Data that is already at the `Packages` path stays there. On a device that used Claude Desktop on Windows 10 before it was upgraded in place to Windows 11, data from before the upgrade can still be at that `Packages` path. After the upgrade, the app uses `%LOCALAPPDATA%\Claude-3p\` and doesn't read the `Packages` path, so the user's earlier chats, Cowork tasks, and settings can be missing from the app. Before you upgrade a Windows 10 device in place, [back up each user's data](https://claude.com/docs/third-party/claude-desktop/installation.md#back-up-user-data-before-a-package-change).
>
> On Windows, Claude Desktop versions earlier than 1.5186.0 stored this data under `%APPDATA%\Claude-3p\` (the Roaming profile). On first launch after an update from one of those versions, the app moves the existing directory to `%LOCALAPPDATA%` automatically, unless `%LOCALAPPDATA%\Claude-3p\` already exists. Update any external tooling, backup jobs, or endpoint policies that reference `%APPDATA%\Claude-3p\`. With the MSIX installer, data from those versions can still be at `%LOCALAPPDATA%\Packages\Claude_pzs8sxrjxfjjc\LocalCache\Roaming\Claude-3p\`.
>
> An uninstall or a reset of the MSIX package can delete the data at a `Packages` path, so [back up that data](https://claude.com/docs/third-party/claude-desktop/installation.md#back-up-user-data-before-a-package-change) first. The data at `%LOCALAPPDATA%\Claude-3p\`, including sign-ins, stays on the device after an uninstall or a reset. To delete that data, see [Removing data](#removing-data).

Within the application-data directory:

| Path | Contents |
| - | - |
| `ant-did` | The random device identifier. See [Identity](#identity). |
| `configLibrary/` | Locally authored configuration (from the in-app configuration window). `_meta.json` records which saved configuration is applied; each saved configuration is a `<id>.json` file beside `_meta.json`. API keys in these files are encrypted where the app can use the device's secure storage (see [Credentials](#credentials)). This configuration is ignored when a managed profile is present. |
| `local-agent-mode-sessions/.../cowork_account_settings.json` | User-level preferences set in the app, such as locale, the memory toggle, and the text entered under **Instructions for Claude**. |
| `local-agent-mode-sessions/` | Cowork and Chat conversation history. One `local_<uuid>.json` file plus a working directory per session, scoped by the `ant-did` device identifier and the organization ID, not by who is signed in to the app. The working directory includes an `uploads/` subdirectory with copies of files attached to the conversation and an `outputs/` subdirectory for files Claude creates. |
| `local-agent-mode-sessions/.../memory/` | Cowork memory: a `CLAUDE.md` instructions file plus a `memory/` subdirectory of Markdown notes Claude writes about the user's preferences, projects, and feedback. See [Memory](#memory). |
| `local-agent-mode-sessions/.../spaces/<projectId>/memory/` | Markdown memory notes for one project, used by Cowork sessions and Chat conversations inside that project. See [Memory](#memory). |
| `local-agent-mode-sessions/.../<working-directory>/audit.jsonl` | Log of one Cowork session or Chat conversation, in its [working directory](#session-working-directory-names). The log holds the full text of prompts, Claude's responses, and tool inputs and results. See [Session audit log](#session-audit-log). |
| `typed-artifacts/` | [Designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md), with the comments on them, and the design systems that users added on the computer. The files of up to 20 of the newest saves of each design or deck stay here, so those files can include content that users have since removed. |
| `claude-code-sessions/` | Code session records holding each session's working folder, settings, title, and sometimes a short summary. The conversation transcripts themselves are in Claude Code's own store at `~/.claude/projects/`, outside this directory. |
| `scratch-workspaces/` | The private working folders of Code sessions that users start without choosing a folder. When a user deletes such a session, the app deletes its folder, with its files, about a week later. [Automatic deletion of idle sessions](#automatic-deletion-of-idle-sessions) deletes the folder when it deletes the session. A folder that another session still uses stays. A folder that a [scheduled task](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md) runs in also stays, unless automatic deletion deletes the session. Where [`codeSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#codesessionretentiondays) is set, the folder stays only while the task's creation or last run falls within that period. |
| `claude-code/`, `claude-code-fixed/`, `claude-code-vm/` | Claude Code binary, on macOS a copy of it that [Code sessions can start from](https://claude.com/docs/third-party/claude-desktop/installation.md#endpoint-security-software), and VM workspace data for Code sessions. |
| `import-bundles/` | The unzipped copy of a [Claude Desktop export](https://claude.com/docs/third-party/claude-desktop/import.md#move-your-data-to-another-device) that a user chose to import. |
| `vm_bundles/` | Cached copy of the VM workspace bundle that Cowork uses, plus the data disk the app creates to hold Cowork sessions' home directories inside the VM. |
| `local-agent-mode-sessions/.../cowork_plugins/` | User-installed and [org-provisioned](https://claude.com/docs/third-party/claude-desktop/extensions.md#organization-plugins-admin) plugins. Created on first plugin install. |
| `plugin-mcp-auth/`, `connectors/*/plugin-mcp/` | On Windows and Linux, the `.credentials.json` file that holds the user's sign-ins to plugin servers, made outside **Code**. See [Credentials](#credentials). |
| `IndexedDB/`, `Local Storage/`, `Session Storage/` | Renderer-side UI state (window layout, recent folders, preferences). |

Other standard OS accounts on the same machine can't read the files in this directory, but administrators can. On macOS and Linux, the app creates the directory with owner-only permissions. On Windows, the directory takes the permissions of the user's profile.

The app doesn't encrypt conversations, settings, or the locally applied configuration other than its API keys. On Windows and Linux, it also doesn't encrypt the user's sign-ins to plugin servers or secret plugin settings entered in **Code**. Protection at rest for those files depends on the device's full-disk encryption, such as FileVault or BitLocker. The app encrypts some credentials with the operating system's secure storage, such as API keys saved from the in-app configuration window and the OAuth tokens of managed MCP servers (see [Credentials](#credentials)).

The logs directory contains `main.log` (application and configuration-validation events), `ssh.log` (SSH connection events), `cowork_vm_node.log` (sandbox VM activity), `claude.ai-web.log` (renderer events), and `mcp.log` / `mcp-server-<name>.log` (MCP connection events).

Separately from the application-data directory, Claude Desktop writes live artifacts (interactive pages) and scheduled-task results to `~/Claude/` in the user's home directory, or `~/Documents/Claude/` on legacy installs. This folder is intended for the user to browse directly and is not removed when you delete the application-data directory. To back up a user's data, copy every location listed under [Copy the data to the new device](#copy-the-data-to-the-new-device).

### Entries in the operating system

Claude Desktop adds entries of its own to the operating system, such as the macOS Dock menu and Spotlight, the Windows taskbar jump list, and folder menus. These entries can include the titles of Code sessions and Cowork tasks, and the paths of folders. To remove the entries, set [`disableDeepLinkRegistration`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeeplinkregistration) to `true`, which also stops `claude://` links from opening the app. [Sign-in to a plugin server outside Code](https://claude.com/docs/third-party/claude-desktop/extensions.md#requirements-for-plugin-server-sign-in-outside-code) needs those links.

### Virtual desktops

On Windows virtual desktops that reset when users sign out, keep each user's whole Windows profile, including `%LOCALAPPDATA%`, from one sign-in to the next, for example with a profile container. Roaming profiles alone aren't enough, because by default they leave out `%LOCALAPPDATA%`.

FSLogix profile containers aren't enough where the data is at the `Packages` path above, because FSLogix doesn't keep the package's `LocalCache` folder. In Claude Desktop 7.37095.0 or later, on Windows 10 version 21H2 or later and on Windows Server 2022, except with the Microsoft Store package, a user with no data at that path gets a directory at `%LOCALAPPDATA%\Claude-3p\`, which FSLogix keeps. If [endpoint security software blocks the program that creates that directory](https://claude.com/docs/third-party/claude-desktop/installation.md#endpoint-security-software), the data goes to the `Packages` path. Users lose data that isn't kept, such as chats, Cowork tasks, memory, designs, and slide decks.

### Session working directory names

Each Cowork session or Chat conversation that runs on the device has a working directory beside its `local_<uuid>.json` file, under `local-agent-mode-sessions/` in the [application-data directory](#where-data-lives). If your backup, collection, or endpoint tooling finds working directories by name, match both of these names:

* **The first eight characters of the UUID**: the name that a new session gets. For example, the session in `local_9f8e7d6c-5b4a-4c3d-9e1f-0a1b2c3d4e5f.json` uses the directory `9f8e7d6c/`.
* **`local_<uuid>/`**: the name that a new session gets when the eight-character name is already in use. Working directories that an earlier version of Claude Desktop created also keep this name.

The parent directories can also have eight-character names, so look for working directories only in the directory that holds the `local_<uuid>.json` files.

### Data shared with standard Claude Desktop

Unless you [restrict a device to one deployment mode](https://claude.com/docs/third-party/claude-desktop/mdm.md#restrict-a-device-to-one-deployment-mode), a user can switch, in the same OS user account, between Claude Desktop on 3P and standard Claude Desktop, where users sign in to claude.ai. On a device where you haven't turned on the [migration to Claude Enterprise](https://claude.com/docs/third-party/claude-desktop/move-to-claude-enterprise.md), the two modes handle the user's data as follows:

* **Chats, Cowork tasks, projects, and memory**: standard Claude Desktop doesn't show, import, or upload those stored in the 3P [application-data directory](#where-data-lives). It reads and writes some settings files in that directory, such as the user's choice of mode. It also reads the Code session records in `claude-code-sessions/`, so that it doesn't list those sessions or delete their folders.
* **Code sessions**: each mode lists only its own, but **Code** in both modes and Claude Code in the terminal keep their transcripts in the same folder, `~/.claude/`. Each mode reads the transcripts there to count usage, and the figures that standard Claude Desktop shows for `/stats` in **Code** include sessions from both modes and the terminal. Claude Code in the terminal can resume a session from either mode, and then sends the earlier conversation to the provider that the terminal uses.
* **Claude Code setup**: `~/.claude/` and `~/.claude.json` also hold Claude Code's setup, such as skills, plugins, hooks, permission rules, trusted folders, and MCP servers, shared by **Code** in both modes and Claude Code in the terminal. Sign-ins to MCP servers made in **Code** are in [Claude Code's own credential store](https://code.claude.com/docs/en/authentication#credential-management), which **Code** in both modes and Claude Code in the terminal share too.
* **Connectors**: standard Claude Desktop doesn't load the connectors, plugins, or extensions that users added outside **Code**. From your [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) entries, it loads only a built-in Microsoft 365 connector set in the device's managed profile.
* **Connector sign-ins**: on a device configured by MDM, a local file, or a bootstrap server, switching modes leaves [connector sign-ins](#credentials) made outside **Code** in place and doesn't revoke them. Standard Claude Desktop doesn't use them, and Claude Desktop on 3P uses them again when the user switches back.
* **Files in `~/Claude/`**: by default, both modes write live artifacts, scheduled tasks, and project files here, and each lists only its own. To give Claude Desktop on 3P a folder of its own, have the user go to **Settings > Desktop app** and click **Change** next to **Storage folder**. The app copies everything in the current folder, the other mode's files included, to the new location and leaves the old folder in place.

With the migration on, standard Claude Desktop also copies the data described under [What is migrated](https://claude.com/docs/third-party/claude-desktop/move-to-claude-enterprise.md#what-is-migrated). `~/.claude/`, `~/.claude.json`, and `~/Claude/` are still shared.

No configuration key moves these three locations. They are in the user's home directory, so each OS user account has its own.

A [diagnostic report](https://claude.com/docs/third-party/claude-desktop/installation.md#troubleshooting), or the `.zip` file from **Help > Troubleshooting > Show Logs in Finder** (**Show Logs in File Explorer** on Windows), includes app log lines from both modes, whichever mode the user creates it in.

### Session audit log

As a Cowork session or Chat conversation runs on the device, the app writes an `audit.jsonl` file in the session's working directory, under `local-agent-mode-sessions/` in the [application-data directory](#where-data-lives). The file holds the conversation's content. The session's transcript, under the same directory, holds it too. The app appends the full text of:

* The user's prompts
* Claude's responses
* Tool inputs and results, such as the text of a file that Claude reads or writes

The file also records any thinking text that Claude returns, permission decisions, and session details such as the model and token usage. Code sessions don't write this file.

The app handles the file as follows:

* **Protection**: the file isn't encrypted, so protection at rest depends on the device's full-disk encryption
* **Transfer**: the app doesn't send the file off the device
* **Deletion**: the app deletes the file with its session. By default, a session stays until the user deletes it, as described under [Automatic deletion of idle sessions](#automatic-deletion-of-idle-sessions).
* **Configuration**: no configuration key, including [`otlpContentCapture`](https://claude.com/docs/third-party/claude-desktop/telemetry#content-capture), turns the file off or changes what it records
* **Signing**: when the app has a signing key for the session, in the `.audit-key` file beside the log, each entry carries a keyed hash (HMAC) linked to the signed entries before it. Otherwise, entries are unsigned. The app doesn't check these hashes, and they don't reveal entries removed from the end of the file.

To retain an audit trail, use the [OpenTelemetry export](https://claude.com/docs/third-party/claude-desktop/telemetry.md#sending-telemetry-to-your-own-collector) to your own collector.

## Memory

During Cowork sessions, Claude writes short Markdown files recording what it has learned about the user (working preferences, project context, and corrections) and reads them at the start of subsequent sessions. In a scheduled Cowork task outside a project, Claude can read these files but doesn't save to them. These files live under `local-agent-mode-sessions/.../memory/memory/`. The app doesn't sync them to a server. The files themselves leave the device if the user [exports them](#turn-on-export-and-import) or you copy them. What Claude reads from them becomes part of the session, so it goes to your configured inference provider with the rest of the conversation.

Where sessions run on the device, users find the memory controls in these places:

* **Pause memory**: users go to **Settings > Your Claude** and turn off the **Use memory in sessions** toggle to pause memory (existing files are kept but not read or updated). In Claude Desktop 19.9903.0 and later, the pause counts from the next message in every Cowork task and Chat conversation on the device, and a turn that is under way keeps its memory until it ends. Before Claude Desktop 19.9903.0, sessions that users started while memory was on can still read and save notes. In Claude Desktop 7.37095.0 or later, the app then asks how to turn off memory, and users select **Pause memory**
* **Reset memory**: in Claude Desktop 7.37095.0 or later, users turn off the same toggle and select **Reset memory**. The app then turns off memory and deletes the notes that Claude uses in Cowork and projects on that device. The `CLAUDE.md` instructions file stays, and so do notes that Claude saved on that device for a different organization. After a reset, sessions that users started earlier keep what Claude already read from the deleted notes, and a turn that is under way can save a new note until it ends. Before Claude Desktop 19.9903.0, Claude can also save new notes when users continue those sessions
* **Start one task without memory**: users open the **+** menu in the message box of a new Cowork task and turn off **Memory**. Claude doesn't use or update memory in that task
* **Review, edit, and delete notes**: where your configuration allows Cowork and the device can run it, users go to **Settings > Your Claude** and click **Open** next to **Claude’s memory**. The page lists each note with a summary and the time of its last update, and lists a project's notes under the project's name. Users can read, edit, and delete each note there.
* **Edit instructions**: users go to **Settings > Your Claude** and edit **Instructions for Claude**. Text that a user entered earlier under **Global instructions** shows in the same box. When the user saves the box, the app keeps that text there and empties the `CLAUDE.md` file that held it

To turn memory off for everyone, add `mcp__memory` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools). This entry works in Claude Desktop 19.9903.0 or later, and earlier versions leave memory on.

* **What stops**: Claude neither reads nor saves notes in Cowork sessions, Chat conversations, and scheduled tasks, inside a project or outside one. A session that began before you added the entry follows the entry the next time the session starts
* **What users see**: in **Settings > Your Claude**, the **Use memory in sessions** toggle is off and locked, with the line "Your organization manages this setting." **Claude’s memory** lists no notes
* **What stays**: the notes stay on the device, and Claude uses them again once you remove the entry. The entry doesn't cover the memory that Claude Code keeps in Code sessions
* **Which entry counts**: `mcp__memory` or `mcp__memory__*`. A wider pattern, such as `mcp__*`, doesn't turn memory off
* **If the list already has either entry**: each also blocks an MCP server named `memory`. If you added the entry for that reason, memory turns off when a device updates

### Project memory

Each [project](https://claude.com/docs/cowork/guide/projects.md) keeps its own memory under `local-agent-mode-sessions/.../spaces/<projectId>/memory/`. Cowork sessions inside a project, scheduled tasks included, read and update the project's memory rather than the files under `local-agent-mode-sessions/.../memory/memory/`. A Chat conversation inside a project can also read and update the project's memory, as described under [Chat conversations](#chat-conversations).

To review a project's memory files, users open [the project's page](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-page-of-a-project) and click the **Memory** row. Users click a file to read it, or right-click it and select **Copy path** to get its location on the device. To edit or delete a project's notes, users open **Claude’s memory** in **Settings**, as described under [Memory](#memory).

## Chat conversations

[Chat](https://claude.com/docs/third-party/claude-desktop/chat.md) conversations follow the same storage model as Cowork sessions: each conversation is a session state file plus a working directory under `local-agent-mode-sessions/`, in the layout described under [Where data lives](#where-data-lives). The state file records the conversation; the working directory holds the transcript, an `uploads/` directory with copies (or hard links) of files attached to the conversation, an `outputs/` directory for files Claude creates during the conversation (its scratch space), and the [session audit log](#session-audit-log). Because attachments are hard-linked where the filesystem allows it, edits made to the original file while the conversation is open can be visible to the conversation. Conversation content leaves the device as inference requests to your configured provider, as web search queries to your configured search backend, through web access your egress configuration allows, through [sandbox network access](https://claude.com/docs/third-party/claude-desktop/chat.md#sandbox-network-access), in connector tool calls permitted by your `toolPolicy` configuration and the user's approvals, in telemetry to your own collector if you have enabled [content capture](https://claude.com/docs/third-party/claude-desktop/telemetry.md#content-capture), in the zip files that users export if you have [turned on export](#turn-on-export-and-import), and in any copy that you make. The [hooks](https://claude.com/docs/third-party/claude-desktop/extensions.md#plugin-hooks) and [mods](https://claude.com/docs/third-party/claude-desktop/code.md#claude-code-mods) of a plugin that the conversation loads are a further route: they receive prompts and tool results. A hook's command and a mod's code run on the device as the user, outside the sandbox, and `coworkEgressAllowedHosts` and your tool policies don't apply to the requests that they make themselves.

Security reviews most often ask about the following in Chat:

* **Chat reads and updates memory only inside projects.** A Chat conversation inside a project can read and update that project's memory unless memory was paused when the conversation started. In Claude Desktop 19.9903.0 and later, a pause also counts from the next message in a conversation that started earlier. Chat conversations outside a project don't read or update memory.
* **Project folders are read-only.** A Chat conversation inside a project can read files in folders added to the project in Claude Desktop, under the conditions in [Project folders in Chat](https://claude.com/docs/third-party/claude-desktop/chat.md#project-folders-in-chat), and cannot change them.
* **Claude cannot search past chats.** Users can search their own conversations in the app, which scans the per-session files on the device on demand, but there is no index of conversation content, server-side or local (history exists only as the per-session files above), and in a Chat conversation Claude has no tools for listing or reading other sessions' transcripts. Each conversation is isolated to its own directory.
* **The advanced file analysis sandbox writes only inside the session directory.** When [advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis) is enabled, code runs in a local sandbox. Commands in it can reach the hosts in `coworkEgressAllowedHosts`, as described under [Sandbox network access](https://claude.com/docs/third-party/claude-desktop/chat.md#sandbox-network-access). The sandbox writes only to the conversation's `outputs/` directory, and reads its `uploads/` directory, its transcript, and its saved tool results plus, for a conversation inside a project, that project's memory. For a conversation inside a project, the sandbox can also read the folders added to the project in Claude Desktop, under the conditions in [Advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis).

Deleting a conversation's session state file and working directory removes all of this.

## Access between Cowork sessions

[Projects](https://claude.com/docs/cowork/guide/projects.md) don't keep a user's Cowork sessions apart. In a Cowork session, Claude can list the user's other Cowork sessions and read what the user and Claude wrote in them, without asking first. Claude can't list or read archived sessions or Chat conversations this way. With [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md), conversations that start from the home screen are usually Cowork sessions.

To stop Claude from listing and reading other sessions, add these tool names to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools) in the [configuration source that applies on the device](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device).

```json theme={null}
["mcp__session_info__list_sessions", "mcp__session_info__read_transcript"]
```

Claude can still open live artifacts, designs, and slide decks that were made in other sessions.

With Claude Desktop 18.57950.1 or later, where Cowork sessions run on the device and you set [`projectCoordinatorEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#projectcoordinatorenabled) to `true` in the [configuration source that applies on the device](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device), each Cowork project has a project chat, in which Claude starts a thread for each piece of work and reads what the threads write. The key is off until you set it. A thread is a Cowork session of the project, and up to five threads work at a time. A thread starts in the project chat's permission mode, but never in **Skip all approvals**, and only the user answers its approval prompts. When a thread ends, Claude Desktop starts a turn in the project chat by itself, and the project chat's permission mode decides whether Claude asks the user before it starts another thread in that turn.

If you turn the key off again, users keep their projects and tasks. They can still read a project chat, but they can't send messages in it. In place of the message box, the chat shows **Project chats are turned off**. A thread that is at work goes on, and the project's scheduled tasks keep running. To stop scheduled tasks, set [`scheduledTasksEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#scheduledtasksenabled) to `false`, which stops all scheduled tasks. To hide Projects, set [`projectsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#projectsenabled) to `false`. Project chats then take no messages either. Projects also have no project chat where `disabledBuiltinTools` lists `mcp__session_info__read_transcript`, because the project chat reads its threads with that tool.

## Credentials

Credentials are handled according to how they're delivered:

* **Managed configuration** (for example, `inferenceGatewayApiKey`, `inferenceBedrockBearerToken`): read from the OS preference store or registry at launch and held in memory.
* **API keys saved in the in-app configuration window**: stored in the `configLibrary/` files, encrypted with the operating system's secure storage where the app can use it (Keychain on macOS, DPAPI on Windows, GNOME Keyring or KWallet on Linux). Requires Claude Desktop 4.4212.0 or later, which also encrypts a key that an earlier version saved, at the next launch where secure storage is available. See [Unreadable saved API keys](#unreadable-saved-api-keys).
* **OAuth tokens** (in-app Google sign-in, MCP servers with `oauth: true` in `managedMcpServers` or in an `org-plugins/` plugin): stored in the application-data directory, encrypted with the operating system's secure storage (Keychain on macOS, DPAPI on Windows).
* **[Sign-ins to plugin servers](https://claude.com/docs/third-party/claude-desktop/extensions.md#sign-in-to-a-plugin-server)**: the OAuth tokens from a sign-in outside **Code** are stored as follows, and any program that runs under the user's OS account can read them:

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
| `ccd-session-secrets/<session-id>/` | The short-lived AWS credentials files of a session on Amazon Bedrock with [in-app AWS sign-in](https://claude.com/docs/third-party/claude-desktop/bedrock.md#in-app-aws-sign-in). A session on Google Cloud's Agent Platform writes no file here. The directory is created with owner-only permissions (mode `0700` on macOS; per-user ACLs on Windows). | Created when the session starts; removed when the session ends; the whole directory is swept at each launch and when the user signs out of the inference provider. |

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

By default, chats, Cowork tasks, and Code sessions stay on the device until the user deletes them. To delete them after a period without activity, set [`chatSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#chatsessionretentiondays), [`coworkSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#coworksessionretentiondays), or [`codeSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#codesessionretentiondays) to a number of days from 1 to 3650. Each key covers one kind of session, and a kind you leave unset is kept until the user deletes it. Idle time counts from the session's last activity, such as a message, or from when the app imported the session, whichever is later. Pinned sessions aren't exempt. Before Claude Desktop 6.28899.6, the app can delete an imported Code session soon after the import if the session's last activity is older than the period.

> [!WARNING]
>
> If you set `chatSessionRetentionDays` or `coworkSessionRetentionDays`, Claude Desktop 6.28899.2 and later delete idle chats and Cowork tasks that earlier versions keep past the period you set. The app can delete many of them at once, shortly after it first starts on 6.28899.2 or later. Users see no notice, and deleted sessions can't be recovered.
>
> Earlier versions keep an idle chat or Cowork task for one more period after actions such as these, which Claude Desktop 6.28899.2 and later don't count as activity:
>
> * **Turning a connector or tool on or off**: from Claude Desktop 3.1623.0 until 6.28899.2, when a user does this, the app can keep all of that user's idle chats and Cowork tasks
> * **Renaming or pinning a chat or task without sending a message**: this affects only that chat or task
>
> If you want those sessions deleted, you don't need to do anything. To keep some users' sessions, make the change described under [Keep sessions for some users](#keep-sessions-for-some-users) now, before their devices update.

With [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) on, a conversation started from the home screen on a device that can run Cowork is a Cowork session. `coworkSessionRetentionDays` covers it along with users' other Cowork tasks, and `chatSessionRetentionDays` still covers Chat conversations. While `coworkSessionRetentionDays` is unset, neither key deletes a home-screen conversation that is a Cowork session, even if `chatSessionRetentionDays` is set. If you use `chatSessionRetentionDays`, keep it and set `coworkSessionRetentionDays` as well.

The app deletes whole sessions in the background:

* **Chats**: the app deletes a chat, its copies of attached files, its outputs, and the live artifacts (interactive pages) that Claude created in the chat. The live artifacts of chats deleted before Claude Desktop 4.16336.0 stay on the device.
* **Cowork tasks**: the app deletes a task, its copies of attached files, and its outputs. The task's live artifacts stay. A home-screen conversation that is a Cowork session is deleted the same way, and its live artifacts stay.
* **[Designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md)**: when the app or the user deletes a chat, the app also deletes the designs and decks made in the chat, if `artifactsEnabled` is `true` at that time. It deletes them even if the user edited them after the chat's last activity. A copy that the user made of a design or deck with **Duplicate** isn't deleted with the chat, and stays on the device until the user deletes the copy. The designs and decks made in a Cowork task, or in a home-screen conversation that is a Cowork session, stay on the device until the user [deletes them](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#use-design-and-slides).
* **Code sessions**: the app deletes a session and its conversation. It also removes the session's [Git worktree](https://code.claude.com/docs/en/worktrees), except in some cases, such as when the worktree has uncommitted changes or the session is pinned. Other files in a working folder that the user chose stay. For a session that the user started without choosing a folder, the app also deletes the private folder that it made, with every file in it. If another session still uses that folder, the folder stays. Code sessions on an SSH host or in WSL aren't affected, unless you set [`codeSessionRetentionIncludeSshAndWsl`](https://claude.com/docs/third-party/claude-desktop/configuration#codesessionretentionincludesshandwsl) to `true`. With that key, the app deletes the session and the app's own copy of its conversation. Every file on the SSH host or inside the WSL distribution stays, including worktrees and Claude Code's own transcripts. See [Delete idle SSH and WSL sessions](#delete-idle-ssh-and-wsl-sessions).
* **Task folders with no session record**: if both `chatSessionRetentionDays` and `coworkSessionRetentionDays` are set, the app also deletes the folder of a new task that stopped before the app saved it, once nothing in the folder has changed for the longer period.
* **Code sessions from the terminal**: a session that the user resumes in **Code** from Claude Code in the terminal, or imports with **Help > Troubleshooting > Import Claude Code CLI Sessions…**, uses the terminal's own transcript in `~/.claude/projects/`, not a copy. When the app deletes the session, it deletes that transcript too, except in some cases, such as when Claude Code is running the conversation or wrote to the transcript in the last `codeSessionRetentionDays` days.

Projects and memory stay. A session that is running or open on screen is skipped until a later pass. On a device that gets its configuration from a server, the app stops deleting idle sessions shortly after it loses contact with that server.

### Delete idle SSH and WSL sessions

To have `codeSessionRetentionDays` also cover Code sessions on an SSH host or in WSL, set `codeSessionRetentionIncludeSshAndWsl` to `true` in the same source as `codeSessionRetentionDays`. Users get no warning and no notice, and the app can't restore a deleted session. Requires Claude Desktop 18.19841.0 or later. Update each device before you add `codeSessionRetentionIncludeSshAndWsl`, because a version that doesn't recognize the key [can turn off other settings](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize). On a Linux device, such a version can also leave automatic deletion of idle sessions off.

* **What the app deletes**: the session and the app's copy of its conversation on the user's device. The app also deletes pinned sessions.
* **When**: once the session has been idle for the period plus 7 days. The app deletes sessions that have already been idle that long at its first pass after `codeSessionRetentionIncludeSshAndWsl` reaches the device, which can be within minutes.
* **On the host**: on an SSH host that the app is connected to, the app first ends the session's Claude Code process if the app knows of no work in that process. Any work in that process that the app can't see ends with that process. The app can be connected to a host without a user opening a session, because the app reconnects, when it starts, to the hosts that the user used most recently, however long ago that was. In WSL, the app doesn't end the process.
* **What delays the deletion**: in a session on an SSH host, a background command or a scheduled task that the app knows of delays the deletion, and so does a message that is waiting to be sent. A Claude Code process also delays the deletion if the app can't end that process, because the host isn't connected or the session is in WSL. The delay usually lasts until the session has been idle for the period plus 37 days, and then the app deletes the session anyway. If the app is connected to the SSH host at that point, the app first ends the process, which also stops the process's background commands. Messages that are waiting to be sent and unsaved edits are lost, and a process that the app couldn't end can keep running on the host or in the WSL distribution.
* **What stays**: every file on the host or inside the WSL distribution, including project files, worktrees, and Claude Code's own transcripts. A WSL distribution is on the user's device, so a WSL session's conversation stays on that device. By default, Claude Code keeps these transcripts at any age. To [give them an age limit](https://code.claude.com/docs/en/claude-directory#cleaned-up-automatically), set `cleanupPeriodDays` in [Claude Code managed settings](https://code.claude.com/docs/en/managed-settings) or [`desktopSessionCleanupPeriodDays`](https://code.claude.com/docs/en/settings-reference#desktopsessioncleanupperioddays) in Claude Code's user or managed settings, on each host and in each distribution. If a host or a distribution has no Claude Code managed settings yet, also set `parentSettingsBehavior` to `"merge"` in the managed settings that you create. Otherwise, the new managed settings replace the [policy that Claude Desktop supplies](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#managed-configuration-on-the-remote-host). Where managed settings exist already, leave `parentSettingsBehavior` as it is, set or unset. Where [resuming a saved session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#where-resuming-a-saved-session-is-available) is available, a user can start a new session from a transcript that is still on the host. The app then copies the conversation back to the device. If the host or the WSL distribution no longer has the transcript, the conversation is gone.

To keep some users' sessions, see [Keep sessions for some users](#keep-sessions-for-some-users). To stop deleting SSH and WSL sessions, remove `codeSessionRetentionIncludeSshAndWsl` or set it to `false`.

### Keep sessions for some users

> [!WARNING]
>
> `sessionRetentionHold` is deprecated. Claude Desktop stops reading it at 12:00 PM Pacific Time on December 17, 2026. From then on, the app deletes the idle sessions of the users it covers, under the periods that are set for them. Deleted sessions can't be recovered.
>
> If you use `sessionRetentionHold`:
>
> 1. Change `chatSessionRetentionDays`, `coworkSessionRetentionDays`, and `codeSessionRetentionDays` for the same users before that date, or now if it has passed, as described under [Keep sessions for some users](#keep-sessions-for-some-users).
> 2. If the hold is in the catch-all policy (`match: {}`) of a Claude apps gateway, it also covers the users of every other policy that leaves `sessionRetentionHold` out. If it is in the organization-wide settings of the Enterprise Admin Console, it also covers the users of every per-group permission policy that leaves it out. In either case, set all three keys to `3650` where the hold is and in every policy that sets any of the three keys. You don't need to add a policy or change the order of your policies.
> 3. Once the change has reached the devices of every user that the hold covers, remove `sessionRetentionHold`.

To keep some users' idle sessions from being deleted, for example under a legal hold, change `chatSessionRetentionDays`, `coworkSessionRetentionDays`, and `codeSessionRetentionDays` for those users. Make the change in the source that their devices get their configuration from:

* **[Bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) or [MDM profile](https://claude.com/docs/third-party/claude-desktop/mdm.md)**: if those users' devices use a bootstrap server, make the change in the server's response, because the app then ignores these keys in the MDM profile. Set the three keys to `3650`, the longest period, or leave them out, which keeps sessions until the user deletes them.
* **MDM profile on macOS**: if those users' Macs get these keys from an MDM profile and have a [machine profile](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration) for the app, make the change in the machine profile, then remove the three keys from any user profile.
* **[Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: set the three keys to `3650` in a [per-group permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) for those users' group. Rank that policy above their other policies. If the policy leaves a key out, those users keep the period that they had. To keep every user's sessions, set the three keys to `3650` in the organization-wide settings and in every per-group permission policy that sets any of them.
* **[Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway)**: set all three keys to `3650` in the `desktop` block of a policy that matches only those users, and put that policy before every other policy that matches them. If this policy leaves one of the keys out, those users can [get a shorter period for it from a policy listed after it](https://code.claude.com/docs/en/claude-apps-gateway-config#claude-desktop-overlay), such as the catch-all policy. By default, the gateway applies only the [first policy that matches a user](https://code.claude.com/docs/en/claude-apps-gateway-config#managed), and takes any setting that policy leaves out from the catch-all policy. Copy into this policy any other settings that those users need. To keep every user's sessions, set all three keys to `3650` in the catch-all policy, keep it last, and set them to `3650` in every other policy that sets any of the three keys.

A running app finds a change on a server at its next [configuration check](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#when-a-configuration-change-on-a-device-takes-effect) (every 10 minutes by default), and a change to an MDM profile once the profile reaches the device. It then stops deleting under the old period, without a restart. Until then, it can still delete sessions under the old period.

Other deletions continue, such as these:

* **By users**: users can delete their own sessions, for example from the sidebar. In the [**Storage** window](#how-users-free-up-disk-space), they can delete inactive chats and Cowork tasks and remove the Git worktrees of Code sessions, including uncommitted changes and files that Git ignores.
* **By Claude Code**: [Claude Code's own cleanup](https://code.claude.com/docs/en/claude-directory#cleaned-up-automatically) deletes some of its older files, such as checkpoints and large tool outputs. If [Claude Code managed settings](https://code.claude.com/docs/en/managed-settings) set `cleanupPeriodDays`, it also deletes Code session conversations older than that number of days. For users whose sessions you must keep, set `cleanupPeriodDays` to `36500` in the Claude Code managed settings on their devices, in server-managed settings or a Claude apps gateway's `code` settings too if their Code sessions get them, and on each SSH host or WSL distribution where they run Code sessions. Where a device, host, or distribution has no Claude Code managed settings yet, also set `parentSettingsBehavior` to `"merge"` in the settings that you create, so that Claude Code still applies the [managed policy](https://claude.com/docs/third-party/claude-desktop/code.md#applied-as-managed-policy) that Claude Desktop supplies. If developers on those devices sign in to the Enterprise Admin Console from Claude Code, also set `forceLoginOrgUUID` to your organization's ID in those settings, as described under [Keep managed settings beside the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#keep-managed-settings-beside-the-console), because otherwise Claude Code ignores your console settings on those devices. Claude Code then keeps the conversations, checkpoints, and large tool outputs of those users' sessions.

## How users free up disk space

The **Storage** window shows how much disk space Claude uses on the device. To open it, users go to **Settings > Desktop app** and click **Manage** next to **Storage**. They can also enter `/storage` in the message box in Chat, Cowork, or Code. The window requires Claude Desktop 3.6556.1 or later.

In the window, users can free up disk space that their own sessions use on the device, except for pinned sessions:

* **Chats and Cowork tasks**: the app deletes inactive ones, including runs of scheduled tasks. It also deletes their outputs and their copies of attached files in the [application-data directory](#where-data-lives). For a chat, the app also deletes the live artifacts (interactive pages) that Claude created in the chat. If `artifactsEnabled` is `true` at that time, it also deletes the [designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md) made in the chat, but not those made in a Cowork session. Other files stay, such as the live artifacts of a Cowork task or of a [home-screen conversation that is a Cowork session](https://claude.com/docs/third-party/claude-desktop/unified-claude.md), the rest of `~/Claude/`, and files in folders that the user connected. The live artifacts of chats deleted before Claude Desktop 4.16336.0 stay too.
* **Code sessions**: the user selects sessions in a list, and the app removes their [Git worktrees](https://code.claude.com/docs/en/worktrees), including files that Git ignores. The list leaves out worktrees that the app can't safely remove and those of sessions that are running or open. If a selected worktree has uncommitted changes, the app asks the user to confirm, and then those changes are lost. The sessions and their conversations stay. Before Claude Desktop 6.28899.2, the user could also use the window to delete inactive Code sessions and their conversations.

Users can't undo these deletions.

When the disk that holds the application-data directory has less than 10 GB free, the app shows a **Low disk space** notice. Users can click **Manage storage** in the notice to open the **Storage** window.

You can't hide the **Storage** window or the **Low disk space** notice with a configuration key.

## Move a user to a new device

You can move a user's Claude Desktop data to a new device with an export or a copy:

* **Export and import**: you [turn on two settings](#turn-on-export-and-import). The user exports their data to a zip file on the old device and imports it on the new device.
* **[Copy the data](#copy-the-data-to-the-new-device)**: on devices that get their configuration from MDM (directly or through a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md)) or from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), you copy the user's [application-data directory](#where-data-lives) and related folders to the same paths on the new device

### When to use an export or a copy

Both ways need the same platform (macOS, Windows, or Linux) on both devices. A copy moves more data.

Copy the data if:

* **The user's Cowork projects and scheduled tasks use many folders.** After an import, the user adds each folder again.
* **On Windows, the user's Code sessions or Code scheduled tasks use folders on a mapped network drive.** An import leaves out those sessions and tasks.
* **The user needs their live artifacts, or the comments on their designs and slide decks, on the new device.** An export leaves both out. An export also leaves out design systems that the user added, which the user can [add again](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#add-a-design-system-on-one-computer). Designs and slide decks move only between devices that [meet the version requirement](#turn-on-export-and-import).
* **Your policies don't let users save their conversations and files to a zip file**
* **Claude Desktop doesn't open on the old device**, so the user can't start an export
* **You set `allowedOrganizationUuids`** under [`claudeAiImport`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport), which turns off import from a file
* **The user has more than 20 GB of data or 5,000,000 files to export.** An export leaves out some of their files, or stops with the message **This export is over the import limit of 20 GB or 5,000,000 files.** Versions before 6.6395.0 have a [100 MB limit](https://claude.com/docs/third-party/claude-desktop/import.md#what-a-claude-desktop-export-moves) on some files.

Use an export and import if:

* **The new device has a different OS user name or home-directory path.** A copy needs the same user name and path.
* **The user already works on the new device.** An import adds to their data, and a copy replaces it.

### Turn on export and import

Both settings are off by default.

* **Managed configuration**: set [`claudeAiImport`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport) to `{"enabled": true, "exportEnabled": true}`, along with any fields you already set in it
* **[Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: go to the **Capabilities** page and turn on the **Enable import** and **Enable export for import on another device** switches under **Claude.ai data import**. To turn them on for some users, use a [per-group permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies).

Both devices need Claude Desktop 4.23118.0 or later, the same platform, and [the same organization](#requirements-for-the-new-device). Earlier versions export only sessions, their output files, and project names. Designs and slide decks need Claude Desktop 18.19841.0 or later on both devices.

If a setting is already on, it applies to [the additional data](#what-can-leave-and-enter-a-device) as soon as a user's app [updates](https://claude.com/docs/third-party/claude-desktop/installation.md#updates) to 4.23118.0 or later. The setting applies to designs and slide decks as soon as the app updates to 18.19841.0 or later. With `enabled`, users can import that data. With `exportEnabled` too, users can export it. To stop either one, turn off that setting.

For the user's steps and the full list of data that moves, see [Move your data to another device](https://claude.com/docs/third-party/claude-desktop/import.md#move-your-data-to-another-device).

### What can leave and enter a device

`exportEnabled` works only when `enabled` is on.

* **`exportEnabled`**: users can export their data to a zip file anywhere they can save files. The file contains sessions with attached and output files, projects, the files of each project folder that's directly inside the **Projects** folder of the user's Cowork files folder (`~/Claude/Projects` by default), memory, scheduled tasks, saved skills, uploaded plugins, some app preferences, and the commands, arguments, and environment variable names of local MCP servers. It also lists the paths of the other folders that projects use, and of the folders and files that scheduled tasks use. The file also contains [designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md), without the comments on them, even while `artifactsEnabled`, `artifactsDesignEnabled`, or `artifactsSlidesEnabled` is off. For each design or deck, the file holds the files of up to five saves and the design's or deck's uploads, which can include content that the user has since removed. The file also holds the contents of the design's or deck's own database, where a script in the design or deck can store data. If you set `allowedOrganizationUuids`, the file contains only sessions, their files, and project names and instructions.
* **`enabled`**: users can import an export file from another device, a claude.ai data export, and earlier sessions on the device. Claude Desktop can't verify who made an export file, so it asks the user to confirm that the file is their own. If the user doesn't confirm, only the sessions are imported, with the projects and attached files that they use.

After the user confirms:

* **Memory**: Claude uses it right away, including when scheduled tasks run. Paused memory is in the file but isn't imported.
* **App preferences**: those that the user hasn't set on the new device apply right away
* **Project instructions**: Claude uses them after the user accepts them
* **Project files**: the import copies them into a new folder for each project
* **Designs and slide decks**: they're imported only if [`artifactsEnabled`](https://claude.com/docs/third-party/claude-desktop/design-and-slides#turn-on-design-and-slides) is `true`, and users find them under **Artifacts**. To keep designs out of an import, set `artifactsDesignEnabled` to `false`, and to keep decks out, set `artifactsSlidesEnabled` to `false`. Leaving out either key doesn't keep designs or decks out. While Cowork is off, designs and decks are imported only if Chat is on.
* **The Design and Slides switches in the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#in-the-enterprise-admin-console)**: a **Design** or **Slides** switch whose row shows **Default** sets no key, so that switch doesn't keep designs or decks out of an import. To set that switch's key to `false`, turn the switch on, turn the switch off, and click **Save changes**.
* **Folders**: the import doesn't connect any to a project or a Cowork task. It imports a Code session or a Code scheduled task only if the new device trusts its folder. The last screen lists the folders that the user's projects and scheduled tasks used. On Claude Desktop 5.1231.0 and later, it also lists [folders of Code sessions that weren't imported](https://claude.com/docs/third-party/claude-desktop/import.md#problems-when-you-move-to-another-device). The new device normally doesn't trust the private folder of a Code session that the user started without choosing a folder, so the import leaves that session out, and the last screen doesn't list a folder for that session.
* **Uploaded plugins, saved skills, and scheduled tasks**: they stay off until the user turns them on. Setting [`userPluginUploadsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginuploadsenabled), [`skillCreationEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skillcreationenabled), or [`scheduledTasksEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#scheduledtasksenabled) to `false` keeps that kind of data out of the import.
* **Local MCP servers**: for each import, a second dialog lists up to five servers with their full commands and environment variables. Claude Desktop tries right away to start the servers that the user adds. Blocks that the user set on tools on the old device don't apply, because tool permissions aren't imported. The app writes no values of these servers' environment variables into an export. Until the user enters the values, a server might not work, or might run without a limit that the user set in a variable. Setting [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) to `false` keeps local MCP servers out of the export and the import.

> [!WARNING]
>
> The zip file isn't encrypted. Sessions, project files, designs, slide decks, memory, scheduled tasks, skills, plugins, and the arguments of local MCP servers are copied as they are, with any passwords or API keys written in them. Sign-ins, connector tokens, saved provider API keys, and the values of environment variables for the local MCP servers that users added stay on the old device. Tell users to import only their own exports, to keep the file private, and to delete every copy when they no longer need it.

The old device keeps its data until you [remove it](#removing-data).

### Fix the `UNPACK_FOLDER_BLOCKED` error

When a user chooses an export file to import, Claude Desktop unzips the file into the `import-bundles` folder of the user's [application-data directory](#where-data-lives). If the app can't use that folder, for example because the user's account can't open it, the import wizard shows **Couldn’t unpack this export** with the code `UNPACK_FOLDER_BLOCKED`. Take these steps on the user's device:

1. Have the user quit Claude Desktop. Closing its window can leave the app running.
2. Delete `import-bundles`, whether it's a folder, a file, or a link. If it's a link, delete only the link, not what it points to. The `import-bundles` folder holds only unzipped copies of export files. The export files themselves stay where the user saved them.
3. Have the user open Claude Desktop and import the same export file. The app creates the folder again.

If the message comes back, send the code and a [diagnostic report](https://claude.com/docs/third-party/claude-desktop/installation.md#troubleshooting) to your Anthropic representative.

### What a copy moves

A [copy](#copy-the-data-to-the-new-device) moves:

* Chats, Cowork tasks, and Code sessions
* Projects, project instructions, and memory
* Live artifacts (interactive pages), [designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md), and design systems that the user added
* Scheduled tasks, skills, and plugins
* Attached files
* Local MCP server settings and app preferences

### What the user sets up again

After a copy, ask the user to:

* Sign in to the inference provider, if the app asks
* Enter the provider API key again, if the user saved it in the in-app configuration window (see [Unreadable saved API keys](#unreadable-saved-api-keys))
* Reconnect each connector
* Enter the environment variables for Code sessions from their original source, because the app masks saved values
* In each project they use from Chat, use **Choose a folder > Choose a different folder** to select the same folders again, then start a new conversation in the project
* Add any keys, sign-ins, or settings that their plugins need
* Set command permissions for plugins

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
2. If the new device has an application-data directory (see [Where data lives](#where-data-lives)), delete it. This removes anything the user created in it. If you copy on top of it instead, replacing files of the same name, the chats that the user made on the new device no longer appear in the app.
3. Copy these to the same paths. On Windows, use a copy tool that supports paths longer than 260 characters.
   * The application-data directory, except these files and folders in it:

     * `ccd-session-secrets/`, `spaces-present/*/*/link-key`, `ccd-environment-config.json`, and `cowork-enabled-cli-ops.json`, which the app creates again when it needs them
     * `plugin-mcp-auth/` and `connectors/*/plugin-mcp/`, which on Windows and Linux hold the user's sign-ins to plugin servers. The user signs in to those servers again on the new device.
     * Any `host-creds-*.json` file, which an earlier version of Claude Desktop can leave behind
     * Any `reset-app-data` file, which makes the app delete the user's chats and other data at its next launch

     If you copied any of these files or folders, quit Claude Desktop on the new device, then delete them.
   * The user's Cowork files folder: `~/Claude/`, or `~/Documents/Claude/` on legacy installs. If the user changed it, note the folder shown under **Storage folder** in **Settings > Desktop app** on the old device before step 1, and copy that folder instead. Before Claude Desktop 19.9903.0, the app shows the folder under **Cowork files** in **Settings > Cowork**.
   * `~/.claude/` and `~/.claude.json`
   * The folders and repositories that the user's projects, scheduled tasks, and Code sessions use
4. Make the user the owner of the copied files, with read and write access. Give no other user account access to the application-data directory, the user's Cowork files folder, `~/.claude/`, or `~/.claude.json`. On Windows, let SYSTEM and the Administrators group keep their access.
5. Have the user launch Claude Desktop and sign in if the app asks. If your users sign in to get their configuration from a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) or the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), expect the app to ask for that sign-in once after the copy. Then have the user confirm that their chats, Cowork tasks, Code sessions, and projects appear. If any are missing, check that:
   * The user owns the copied files. On Windows, if the user's account has no access to the application-data directory, the app shows **Claude Desktop failed to launch**. Repeat step 4.
   * The [`ant-did`](#identity) file in the application-data directory has the same contents as on the old device. If it doesn't, start again from step 1.
   * With MDM, both devices' managed configurations set the same `deploymentOrganizationUuid`, or neither sets it
   * With the Enterprise Admin Console, the account menu at the bottom of the sidebar shows the same organization as on the old device. If it shows another name, look for a managed profile that [keeps the device off the admin console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#keep-a-device-on-its-managed-profile). If you find one, remove it, then have the user relaunch Claude Desktop and sign in if the app asks. Otherwise, have the user choose your organization from the account menu and sign in if the app asks.
6. Have the user [set up what the copy doesn't move](#what-the-user-sets-up-again).
7. Retire the old device, or turn off its scheduled tasks in Claude Desktop there. If the old device stays in use, its enabled scheduled tasks run on both devices. Any scheduled task that recently missed a run also runs once, soon after launch on the new device. To remove the user's data from the old device, see [Removing data](#removing-data).

## Removing data

To fully reset a device's Claude Desktop on 3P state, delete the [application-data directory](#where-data-lives) and the `~/Claude/` user-files folder. On macOS, also delete `~/Library/Caches/claude-hostloop-plugins/`, which holds copies of plugins. Code session transcripts are in Claude Code's store at `~/.claude/projects/`, which Claude Code in the terminal also uses, so delete them there separately if you need to remove them. For [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#host-requirements), transcripts are in `~/.claude/projects/` and attached files in `~/.claude/uploads/` in the SSH user's home directory on the remote host. Claude Desktop also copies those transcripts to the device, into folders in `~/.claude/projects/` whose names start with `ssh-`, so delete them in both places. Sign-ins to plugin servers made in **Code** and [secret plugin settings](#credentials) entered there stay too, in [Claude Code's own credential store](https://code.claude.com/docs/en/authentication#credential-management), which Claude Code in the terminal also uses.

Before you delete these folders or uninstall the app, set `disableDeepLinkRegistration` to `true` and have each user quit and reopen Claude Desktop. Otherwise, Claude Desktop's [entries in the operating system](#entries-in-the-operating-system) can stay on the device.

On a device that also runs standard Claude Desktop, `~/Claude/` and `~/.claude/` hold that mode's files too, so deleting them deletes those as well. See [Data shared with standard Claude Desktop](#data-shared-with-standard-claude-desktop).

> [!NOTE]
>
> On macOS, the user's sign-ins to plugin servers, made outside **Code**, stay in the login keychain after you delete the application-data directory. To end them, have the user [disconnect each server](https://claude.com/docs/third-party/claude-desktop/extensions.md#sign-in-to-a-plugin-server) first, or revoke them at the server's authorization server.

To return to standard Claude Desktop without removing data, choose the Anthropic sign-in option on the sign-in screen; to also remove the locally authored 3P configuration, delete the `configLibrary/` directory.

Except for SSH remote sessions and any export or copy that was made, conversation history exists only on this device, so deleting it is unrecoverable. Deleting an SSH remote session in the app doesn't delete its transcript on the remote host.
