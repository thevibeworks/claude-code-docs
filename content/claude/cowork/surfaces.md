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

# Use Cowork on web, desktop, and mobile

> Start a Cowork task on one device and pick it up on another, and check which features work on desktop, web, and mobile.

With Claude, you can move between devices and pick up your work where you left off. For example, you can start a Cowork task on your phone and finish it at your desk. Because your conversations and files are saved to your Claude account, they're available in a browser, Claude Desktop, and the mobile app.

## Where you can use Cowork

Cowork is available on [Pro, Max, Ultra, Team, and Enterprise plans](https://claude.com/pricing). If your message box has no separate Chat and Cowork options, the [two are combined](https://claude.com/docs/cowork/overview.md) and this page applies to every conversation. You can use it in these places:

* **Claude Desktop for macOS, Windows, and Linux (beta)**: [download or update the app](https://claude.com/download).
* **Web and mobile**: go to [claude.ai](https://claude.ai), or open the Claude app for iOS or Android.
* **Claude in Chrome side panel**: click the Claude icon in your toolbar. On Enterprise plans, an owner needs to enable Claude in Chrome and Cowork in the cloud. Check [Claude in Chrome admin controls](https://support.claude.com/en/articles/13065128) for the steps.

> [!NOTE]
>
> **Legacy:** If your message box shows **Chat** and **Cowork**, using Cowork on the web and mobile is in beta on Team plans. On Enterprise plans, an owner needs to turn on **Cowork in the cloud** first.

## Start a task

You can describe your task in any conversation. It starts as a chat and moves to the cloud when the task needs to run code or work with files.

> [!NOTE]
>
> **Legacy:** If your message box shows **Chat** and **Cowork**, select **Cowork** first. The Chrome side panel skips this step.

To have a conversation without using or adding to your memory, turn off **Memory** in the **+** menu before you start.

## Switch devices during a task

You don't need to stop a task to switch devices:

1. Start a task on any device.
2. Open the same conversation on another one to check progress, answer questions, or redirect the work.
3. Pick up the finished output wherever you are.

For example, ask about a dashboard in the Chrome side panel, then open the conversation on desktop to work with the downloaded files. When a task finishes or needs your input, you get a notification on your phone.

## Compare devices

| Feature | Desktop | Web | Mobile |
| - | - | - | - |
| Start, steer, and review tasks | ✅ | ✅ | ✅ |
| Resume a conversation from another device | ✅ | ✅ | ✅ |
| Connectors | ✅ | ✅ | ✅ |
| Skills and plugins | ✅ | ✅ | ✅ |
| Preview files Claude creates | ✅ | ✅ | ✅ |
| Scheduled tasks | ✅ | ✅ | ✅ |
| Projects | ✅ | ✅ | ✅ |
| Live artifacts (created before August 19, 2026) | ✅ | | |
| Artifacts (created August 19, 2026 or later) | ✅ | ✅ | ✅ |
| Local file access | ✅ | ✅\* | ✅\* |
| Browser use | ✅ | ✅\* | ✅\* |
| Computer use | ✅ | ✅\* | ✅\* |

\*Works through Claude Desktop, which has to be open on your computer. Claude in Chrome can work with the app closed.

> [!NOTE]
>
> This table covers tasks that run in the cloud. A task that stayed on your computer shows a banner saying it runs only there, so keep working on it in Claude Desktop.

These features have limits the table doesn't show:

* **Computer use**: works on macOS and Windows, not Linux, and is available on Pro, Max, and Ultra plans. On Team and Enterprise plans, it's in beta and works once an owner turns it on. Some of these organizations don't have it. Check [Let Claude use your computer in Cowork](https://support.claude.com/en/articles/14128542) for setup.
* **Projects**: if you created a project from a folder on your computer, it moves to your Claude account automatically. The files themselves aren't uploaded. Check [Organize your tasks with projects in Claude Cowork](https://support.claude.com/en/articles/14116274) for what moves.
* **Artifacts**: check [Use live artifacts in Claude Cowork](https://support.claude.com/en/articles/14729249) for how the older kind works.
* [**Incognito chats**](https://support.claude.com/en/articles/12260368-use-incognito-chats): if you have the unified Claude experience, Claude can't create files or run code in them.

> [!NOTE]
>
> **Legacy:** If your message box shows **Chat** and **Cowork**, two limits apply on Team and Enterprise plans. A project tied to a local folder supports Cowork sessions on desktop only, and computer use doesn't work in tasks started with the **Cowork** option.

## What needs Claude Desktop open

Cloud tasks that you've started can keep running when you close your laptop, but Claude needs the desktop app to reach things on your computer:

* **Local files**: Claude reads and writes files in folders you've connected on your computer. A session in the cloud reaches these files only while the desktop app is open, only for folders you've connected, and with the permissions you've already set.
* **Local connectors**: this includes plugins that use them.
* **Browser use**: the built-in browser needs the app open, but Claude in Chrome can work without it. Check [Use the built-in browser](https://claude.com/docs/cowork/built-in-browser.md) for how to choose.
* **Computer use**: Claude clicks, types, and navigates your screen directly.

If the app is closed, the task keeps running but can't reach your local files.

## Tasks that stayed on your computer

Where chat and Cowork are combined, tasks you start in a conversation run in the cloud on every device. There's no setting to choose where a task runs on Pro, Max, and Ultra plans. Earlier tasks that ran on your computer stay there so you can finish them. On Enterprise plans, they open read-only if an admin turns off Cowork for your role or organization. To save a transcript before then, type `/export` in the task.

Your folders stay on your computer. Claude reaches only the folders you've connected, through the desktop app, and only while it's open. Computer use, desktop extensions, and local MCP servers aren't limited to those folders. When a task needs a file in the cloud, Claude fetches a copy of just that file. On Pro, Max, and Ultra plans, when you delete a session, the copies Claude fetched are deleted too, per our [data retention practices](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data). On those plans, whether your conversations are used to improve Claude follows the **Help improve our AI models** setting in [**Settings > Privacy**](https://claude.ai/settings/data-privacy-controls).

For new tasks that run only on your computer, use Claude Code in the desktop app. To bring a Cowork task with you:

1. Open the task and select **Download task data**.
2. Unzip the download and open the folder in Claude Code.
3. Run `/port-task-data` to pick up with your context.

If the Claude Desktop home shows a card about these tasks, you can keep a copy of everything by selecting **Export Cowork data**.

> [!NOTE]
>
> **Legacy:** On Team and Enterprise plans with separate **Chat** and **Cowork** options, sessions can run in the cloud or on a member's computer. Check [Manage Cowork on Team and Enterprise plans (Legacy)](https://claude.com/docs/cowork/team-enterprise-legacy.md) for the settings.

## Next steps

* Check [Use Cowork safely](https://claude.com/docs/cowork/safety.md) to limit what Claude can reach
* Check [Schedule recurring tasks](https://claude.com/docs/cowork/scheduled-tasks.md) to run work with no device online
