# Use Claude Cowork on web, desktop, and mobile

Claude Cowork is available on desktop, web, mobile, and in the Claude in Chrome side panel. Your sessions and files live with your Claude account and go where you go, on any device. This article explains how to start a Cowork session and what's available on each surface.

## Availability

Claude Cowork is available on paid plans (Pro, Max, Ultra, Team, and Enterprise):

- **Claude Desktop for macOS, Windows, and Linux (beta):** All paid plans. Download or update at **claude.com/download**.

- **Web and Claude Mobile:** Pro, Max, Ultra, and Team plans (in beta on Team), and Enterprise plans when an owner enables it.

- **Claude in Chrome side panel:** All paid plans. On Enterprise plans, an owner needs to enable Claude in Chrome and Cowork in the cloud. See **[Claude in Chrome admin controls](https://support.claude.com/en/articles/13065128-claude-in-chrome-admin-controls#h_bdb63199e1)**.

The new Claude experience, which combines chat and Cowork, is rolling out to Pro, Max, and Ultra plans. On Team and Enterprise plans, it's available where **Chat and Cowork unified** is turned on. If your message box no longer shows "Chat" and "Cowork" options, you have the new experience, and some steps in this article may look different. Learn more in **[Claude Cowork and chat are one Claude](https://support.claude.com/en/articles/16761823)**.

---

## Start a Cowork session

On desktop, web, and mobile, chat and Cowork share one home, so you start both from the same place. Find the message box, select "Cowork" in the bottom left corner, then describe your task. To go back to a regular conversation, select "Chat."

If you have the new Claude experience, there's no "Cowork" option to select. Describe your task in any conversation, and Claude takes it from there.

The Chrome side panel works differently. Opening the side panel starts a Cowork session directly, with no selector to switch between chat and Cowork.

- **Web:** Go to **[claude.ai](https://claude.ai)** and find the “Home” tab.

- **Mobile:** Open the latest version of Claude for iOS or Claude for Android. If you don't see the Cowork option in the message box, update the app.

- **Desktop:** Open the latest version of the Claude Desktop app. If you don't see the Cowork option in the message box, update the app. Desktop is the full Cowork experience, where Claude can also use your local files and browser.

- **Chrome:** Click the Claude icon in your Chrome toolbar to open the side panel. The side panel starts a Cowork session, so there's no need to select "Cowork" first.

**Note:** To run a task without using or adding to your memory, turn off "Memory" in the "+" menu before you start the task.

---

## How Cowork in the cloud works

When using Cowork in the cloud, Claude's work runs on Anthropic's servers instead of your computer, and your sessions and files are saved to your Claude account. This changes what Cowork can do:

- Work continues in the background. Close your laptop and Claude keeps going.

- Scheduled tasks run with no device online.

- The same sessions and files are available on desktop, web, and mobile.

- On Pro, Max, and Ultra plans, new sessions run in the cloud on every surface. Tasks you started on your computer before October 6 stay there so you can finish them.

There’s no setting to choose where a task runs on Pro, Max, and Ultra plans.

For details on how cloud and local sessions are isolated and what each can access, see **[Claude Cowork architecture overview](https://support.claude.com/en/articles/14479288)**. For safety guidance, see **[Use Claude Cowork safely](https://support.claude.com/en/articles/13364135)**.

---

## What changed for Pro, Max, and Ultra plans on October 6

On October 6, 2026, new Cowork tasks on Pro, Max, and Ultra plans run in the cloud. The **Only on your computer** option in **[Settings > General](https://claude.ai/settings/general)** was removed. If you were still set to run Cowork only on your computer, you’re moved to the cloud the next time you open the desktop app, and you’ll see a notice. There’s nothing to set up, and you can’t switch back.

Tasks you already started on your computer stay there, and you can keep working on them until they're done. Each one shows a banner saying it runs only on this computer.

Your folders stay on your computer. Claude reaches only the folders you've connected, through the desktop app, and only while it's open. When a task needs a file in the cloud, Claude fetches a copy of just that file. When you delete a session, the copies Claude fetched are deleted too, per our **[data retention practices](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data)**. Whether your conversations are used to improve Claude follows the **Help improve our AI models** setting in **[Settings > Privacy](https://claude.ai/settings/data-privacy-controls)**.

Scheduled tasks you created on your computer move to the cloud automatically. New scheduled tasks run in the cloud. See **[Schedule recurring tasks in Claude Cowork](https://support.claude.com/en/articles/13854387)**.

Scheduled tasks you created in Dispatch that are still on your computer stop running when Dispatch turns off for your account. Tasks that already moved to the cloud keep running, so check your scheduled tasks before you set one up again. See **[Assign tasks from anywhere in Claude Cowork](https://support.claude.com/en/articles/13947068)**.

### If you want tasks to run on your computer

For new tasks that run only on your computer, use Claude Code in the desktop app. It runs on your computer and keeps your folders and history there. **[Get Claude Code desktop](https://claude.com/download)**. To bring a Cowork task with you:

1. Open the task and select “Download task data.”

2. Unzip the download and open the folder in Claude Code.

3. Run /port-task-data to pick up with your context.

To keep a copy of everything, select “Export your Cowork data” on the card on the desktop home.

If you use Claude at work and at home and want them separate, use a separate account for each. Shared logins aren't supported.

---

## What's available on each surface

Here's what you can use on each surface:

| **Feature**                                     | **Desktop** | **Web** | **Mobile** |
| ----------------------------------------------- | ----------- | ------- | ---------- |
| Start, steer, and review tasks                  | ✅           | ✅       | ✅          |
| Resume a session started on another surface     | ✅           | ✅       | ✅          |
| Connectors                                      | ✅           | ✅       | ✅          |
| Skills and plugins                              | ✅           | ✅       | ✅          |
| Preview files Claude creates                    | ✅           | ✅       | ✅          |
| Scheduled tasks                                 | ✅           | ✅       | ✅          |
| Projects                                        | ✅           | ✅       | ✅          |
| Live artifacts (created before August 19, 2026) | ✅           |         |            |
| Artifacts (created August 19, 2026 or later)    | ✅           | ✅       |            |
| Local file access                               | ✅           | ✅\*     | ✅\*        |
| Browser use                                     | ✅           | ✅\*     | ✅\*        |
| Computer use                                    | ✅           | ✅\*     | ✅\*        |

A few notes on the table:

- *Local file access, local connectors, browser use, and computer use from web and mobile work through the Claude Desktop app. A cloud session can read and write files in folders you've connected on your computer only while the desktop app is open on that computer. If the app is closed, the session keeps running but can't reach your local files.

- Projects are available on every surface. From a project you can start a chat or a Cowork session, and Claude uses the project's knowledge as context. Projects tied to a local folder support Cowork sessions on desktop only, and Cowork won't change a project's contents, so add anything you want to keep to the project yourself. For more information, see **[Organize your tasks with projects in Claude Cowork](https://support.claude.com/en/articles/14116274)** and **[Use live artifacts in Claude Cowork](https://support.claude.com/en/articles/14729249)**.

- Artifacts created on or after August 19, 2026 are available on the desktop app and web. Live artifacts created before that date are available on the desktop app only. For more information, see **[Use artifacts in Claude Cowork](https://support.claude.com/en/articles/14729249)**.

- Local connectors and plugins that include local MCP servers work through the desktop app only.

- Scheduled tasks run in the cloud, so they no longer need your computer to be awake. For more information, see **[Schedule recurring tasks in Claude Cowork](https://support.claude.com/en/articles/13854387)**.

- Computer use is available on Pro, Max, and Ultra plans. On Team and Enterprise plans, computer use is in beta and rolling out to organizations gradually. It doesn't work in tasks started with the "Cowork" option. It works in the new Claude experience once an owner turns it on. For more information, see **[Let Claude use your computer in Cowork](https://support.claude.com/en/articles/14128542)**.

## What requires the desktop app

Some capabilities reach things on your computer, so they need the Claude Desktop app open on your machine, even when your session runs in the cloud:

- **Local file access.** Claude reads and writes files in folders you've connected on your computer. A session in the cloud reaches these files only while the desktop app is open, only for folders you've connected, and with the permissions you've already set.

- **Local connectors.** This includes plugins using those connectors.

- **Browser use.** On desktop, Claude uses a browser built into the Claude Desktop app by default, or your own Chrome browser through Claude in Chrome if that's your preferred browser. When the desktop app is online, the built-in browser is also available in Cowork on web or mobile. A session started on desktop can be steered from web or mobile while the desktop app stays open. In the Chrome side panel, Claude can read the tab you're on without the desktop app. Claude driving a browser as part of a task still needs the desktop app open. Learn more in **[Use the built-in browser in Claude Cowork](https://support.claude.com/en/articles/16607400)**.

- **Computer use.** Claude clicks, types, and navigates your screen directly.

## Move between surfaces

When using Cowork in the cloud, sessions follow your account, so you can switch surfaces mid-task:

1. Start a task on any surface.

2. Open the same session from another surface to check progress, answer Claude's questions, or redirect the work.

3. Pick up the finished output wherever you are.

For example, start a task in the Chrome side panel while you're looking at a dashboard, then pick it up on desktop to work with the downloaded files.

When Claude finishes a task or needs your input, you'll get a notification on your phone. To get started, see **[Get started with Claude Cowork](https://support.claude.com/en/articles/13345190)**.