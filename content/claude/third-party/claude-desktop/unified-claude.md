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

# Unified Claude in Claude Desktop on 3P

> Unified Claude brings quick chats and longer agentic tasks together in the Claude tab of Claude Desktop on third-party platforms.

With Unified Claude, users of Claude Desktop on third-party (3P) get a single **Claude** tab for both quick chats and longer agentic tasks. [Code](https://claude.com/docs/third-party/claude-desktop/code.md) stays separate. Unified Claude is [on by default](#enabling-unified-claude) in current versions of Claude Desktop.

## What users see with Unified Claude

With Unified Claude on, users type into the message box on the home screen without first choosing between a chat and a task. Each message sent from the home screen starts a task. On a device without Claude's virtual machine, the user gets [tasks without shell commands](https://claude.com/docs/third-party/claude-desktop/installation.md#tasks-without-the-virtual-machine).

Earlier versions of Claude Desktop start a [chat](https://claude.com/docs/third-party/claude-desktop/chat.md) instead of a task on these devices:

* **Before Claude Desktop 20.3155.0**: a device where the app finds that the virtual machine can't run
* **Before Claude Desktop 20.10192.0**: a Windows device with the legacy `.exe` install

A task is a conversation in the Claude tab in which Claude has more tools than in a chat. For example, Claude can create and change files in folders the user attaches, and create scheduled tasks.

In Claude Desktop 20.10192.0 or later, if a user attaches a text file without saying what to do with it, and the file contains instructions, Claude usually asks the user before it follows them. To have Claude follow the instructions right away, the user says so in the message.

Users keep their earlier chats and tasks, and the sidebar lists them together.

### First start for a new user

In Claude Desktop 20.3155.0 or later, the app asks a new user what kind of work they do before it shows the home screen. A user counts as new when the app's [data folder](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) for the user's account on the device holds nothing from earlier use, so an update of the app doesn't bring up the question. The app also doesn't ask on a Windows virtual desktop if it recognizes the desktop as one that [resets when users sign out](https://claude.com/docs/third-party/claude-desktop/data-storage.md#virtual-desktops). While [product analytics](https://claude.com/docs/third-party/claude-desktop/telemetry.md#non-essential-telemetry) are on, they can include the answer.

If the user has a connector, a plugin, or a plugin marketplace from your configuration, Claude can then start a guided setup as the user's first task. In that task, Claude shows the user the plugins and connectors that your organization set up. The task sends requests to your inference provider, as any other task does.

In Claude Desktop 20.10192.0 or later, you can skip both the question and the guided setup by setting [`disableFeatureDiscovery`](https://claude.com/docs/third-party/claude-desktop/configuration#disablefeaturediscovery) to `true`. That key also hides the app's announcements of new features. Users can still start the guided setup themselves by entering `/setup-claude` in the message box.

## Enabling Unified Claude

When a current version of Claude Desktop starts, it reads an unset [`desktopHome`](https://claude.com/docs/third-party/claude-desktop/configuration#desktophome) as `standard`, the value that turns on Unified Claude. The [configuration changelog](https://claude.com/docs/third-party/claude-desktop/configuration-changelog.md) lists the releases that changed this default.

> [!WARNING]
>
> The default turns on chats and tasks even if [`chatTabEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#chattabenabled), `chatAdvancedFileAnalysisEnabled`, or [`coworkTabEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#coworktabenabled) is `false`. Since December 17, 2026, this includes a configuration that used those keys to leave only Code on.
>
> To keep only Code, set `desktopHome` to `off`.
>
> * **Enterprise Admin Console**: If your settings left only Code on, the [console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#unified-claude-in-the-admin-console) does this for you.
> * **A bootstrap server**: Set `desktopHome` in your [bootstrap response](https://claude.com/docs/third-party/claude-desktop/bootstrap.md). Once Claude Desktop gets a bootstrap response, it ignores `desktopHome` in your [MDM profile](https://claude.com/docs/third-party/claude-desktop/mdm.md), even if the response leaves the key out.

If you use [`chatSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#chatsessionretentiondays), set [`taskSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#tasksessionretentiondays) as well. On a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway), and before Claude Desktop 19.28495.0, use that key's [earlier name](https://claude.com/docs/third-party/claude-desktop/configuration.md#earlier-names-of-six-keys), `coworkSessionRetentionDays`. `taskSessionRetentionDays` covers every task, including new conversations that start as tasks, as described under [Automatic deletion of idle sessions](https://claude.com/docs/third-party/claude-desktop/data-storage.md#automatic-deletion-of-idle-sessions).

With Unified Claude on, a device that can run Claude's virtual machine needs the VM workspace bundle. A device that doesn't have the bundle downloads it (more than 1 GB) from `downloads.claude.ai` when the user starts their first new conversation. If a proxy or firewall limits downloads on your network, make the changes under [Workspace or Claude CLI fails to download](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#workspace-or-claude-cli-fails-to-download).

To control Unified Claude, use the setting for your deployment:

* **Enterprise Admin Console**: In **Organization settings**, go to the **Capabilities** page under **Desktop 3P** and find the **Unified Claude** switch under **Allowed surfaces**, as described under [Unified Claude in the admin console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#unified-claude-in-the-admin-console).
* **MDM or a bootstrap server**: Set [`desktopHome`](https://claude.com/docs/third-party/claude-desktop/configuration#desktophome):
  * **`standard`**: Unified Claude is on. Use this value to turn on Unified Claude in earlier versions of Claude Desktop.
  * **`off`**: the Claude tab is off.
  * **A value that Claude Desktop doesn't recognize**, such as `Standard`: Claude Desktop reads it as `off`.

## How Unified Claude interacts with other settings

Claude Desktop ignores [`chatTabEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#chattabenabled), `chatAdvancedFileAnalysisEnabled`, and [`coworkTabEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#coworktabenabled) when your configuration sets `desktopHome`, whether to `standard` or to `off`. It also ignores them while Unified Claude is on by default.

Your other settings still apply, including [`isClaudeCodeForDesktopEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#isclaudecodefordesktopenabled), which controls Code.

To limit what Claude can do in a task, use settings such as [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools), [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy), [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders), and [`scheduledTasksEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#scheduledtasksenabled). For example, to stop Claude from running shell commands, add `"Bash"` to `disabledBuiltinTools`. That entry applies in Code sessions too, as described under [Sandbox network access](https://claude.com/docs/third-party/claude-desktop/chat.md#sandbox-network-access).

## Give users ready-made projects

In Claude Desktop 20.10192.0 or later, you can add projects that you prepare, with instructions for Claude, to every user's projects. Update your devices first, because an [earlier version doesn't recognize the key](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize). Then list the projects in [`managedProjects`](https://claude.com/docs/third-party/claude-desktop/configuration#managedprojects):

```json theme={null}
{
  "managedProjects": [
    {
      "id": "release-notes",
      "name": "Release notes",
      "description": "Draft release notes in the company's format",
      "instructions": "Write one short paragraph for each change, and name the team that made it."
    }
  ]
}
```

Each user gets their own copy of the project on the device, under **Projects**. Claude gets the project's instructions in every task in the project. In the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), the **Add** menu of **Managed projects** also offers **Ask your org**, a project in which Claude answers questions about your organization from the connectors that the user has on.

* **If you change an entry**: the change reaches only the copies whose name, description, and instructions the user hasn't changed
* **If a user deletes their copy**: the project doesn't come back for that user. An entry with a new `id` makes a new project for everyone.
* **If you remove an entry**: users keep their copy

## Let users start incognito chats

In Claude Desktop 20.10192.0 or later, you can let users start incognito chats. An incognito chat stays out of the user's history and search, and Claude doesn't use [memory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#memory) in it. Update your devices first, because an [earlier version doesn't recognize the key](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize). Then set [`incognitoChatsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#incognitochatsenabled) to `true`. The key is off by default.

Users then start an incognito chat with **Use incognito**, the ghost icon at the top right of the home screen.

* **When the app deletes the chat**: Claude Desktop deletes an incognito chat from the device when the app quits or restarts, or when the user signs out. After a crash, the app deletes the chat the next time that the user starts the app. While the app stays open, it deletes an incognito chat that nobody has used for 30 days, or for the number of days in [`chatSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#chatsessionretentiondays) if you set that key. Deleted chats can't be recovered, so leave `incognitoChatsEnabled` unset if your organization must keep users' conversations.
* **Who gets the content**: your inference provider gets what any chat sends, and a connector gets the calls that Claude makes to it. Your [OpenTelemetry collector](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md) gets nothing about incognito chats.
* **What Claude can't do**: Claude can read the files that the user attaches, but can't create or change files or artifacts, and can't run code
* **Plugins**: plugins that the user uploaded, or installed from a marketplace that isn't your organization's, don't load. Your organization's plugins load, and so do plugins from its marketplaces. Their [hooks](https://claude.com/docs/third-party/claude-desktop/hooks.md#plugin-hooks) receive prompts and tool results, as in any chat.

If you turn the key off again, users can't start new incognito chats. The ones that are open continue, and the app still deletes them.

## Location metadata in Claude Desktop

Claude is told each user's time zone, so that it can work with the user's dates and times. In Claude Desktop 20.10192.0 or later, you can keep the time zone from Claude:

* **For one user**: the user turns off the **Location metadata** switch in **Settings > Privacy**
* **For everyone**: set [`locationMetadataEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#locationmetadataenabled) to `false`. Users then see the switch off and can't turn it on. Update your devices first, because an [earlier version doesn't recognize the key](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize).

With the switch off, Claude Desktop doesn't tell Claude the time zone, except in Code sessions on an SSH host that the user started before the change. In a task or a Code session on the user's computer, Claude can still find out the time zone from that computer's clock. Claude Desktop doesn't tell Claude the user's city or region, whether the switch is on or off.
