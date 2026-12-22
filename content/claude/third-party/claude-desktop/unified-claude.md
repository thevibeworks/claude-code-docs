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

With Unified Claude on, users type into the message box on the home screen without first choosing between a chat and a task. On a device that can run Claude's virtual machine, each message sent from the home screen starts a task. On a device that can't run the virtual machine, the message starts a [chat](https://claude.com/docs/third-party/claude-desktop/chat.md) instead.

A task is a conversation in the Claude tab in which Claude has more tools than in a chat. For example, Claude can create and change files in folders the user attaches, and create scheduled tasks.

Users keep their earlier chats and tasks, and the sidebar lists them together.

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
