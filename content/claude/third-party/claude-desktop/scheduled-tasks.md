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

# Scheduled tasks in Claude Desktop on 3P

> What scheduled tasks in Claude Desktop on 3P need in order to run, what users are told when a run is late or fails, and the keys that control them

A scheduled task is a prompt that a user saves with a schedule, such as every weekday at 8:00 AM, on the **Scheduled** page in the Claude tab or the Code tab. Claude Desktop on third-party (3P) runs the prompt in a new session at each scheduled time, even when the user is away. A recurring task starts up to ten minutes after its scheduled time, unless the user turns on **Run at the exact time** for the task on the Claude tab's **Scheduled** page.

Scheduled tasks run locally, in Claude Desktop on the user's device, which must be awake with the app open. The exception is a deployment that runs every session on a server and none on the device: that server keeps and runs the tasks, and this page doesn't describe them.

## What a scheduled task needs to run

A run needs each of the following:

* **The device is awake and Claude Desktop is open**: a task that misses its scheduled time runs once after the device wakes or the app opens. If the task missed several scheduled times, it runs for the latest one only, and the task's **History** shows the earlier ones as one **Skipped** entry. A recurring task doesn't run for a missed time that is more than seven days old, and that time isn't listed.
* **The device can reach your inference provider**: while the device has no network connection, the run waits. If your provider or gateway doesn't answer, or returns a server error such as 500, 503, or 529, before Claude starts to respond, Claude Desktop starts the run again up to eight times over three to four hours, stopping at the task's next scheduled time. The user is notified of the first failure and of the final outcome. Claude Desktop doesn't retry a 401, 403, or 429 response, or a failure after Claude starts to respond. In Claude Desktop 20.10192.0 or later, while the task's model is overloaded, the run first tries [other models on your list](https://claude.com/docs/third-party/claude-desktop/models.md#when-a-model-is-overloaded).
* **The user is signed in**: where users sign in to your gateway, inference provider, or bootstrap server, runs wait while the sign-in has expired. Claude Desktop notifies the user to sign in again, and the runs start after that.
* **The task's connectors are signed in**: otherwise the run continues without the connector, and its notification reads **Reconnect** or **Couldn’t use**, followed by the connector's name
* **The task's project isn't paused**: in Claude Desktop 20.3155.0 or later, a user can pause a project that has a [project chat](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-chats). The project's scheduled tasks then don't run until the user resumes the project, and the task's **History** says that the project was paused. When the user resumes the project, a one-time task that was due more than a day earlier is turned off and doesn't run.
* **Each step that asks for approval gets an answer**: otherwise the run waits at the prompt, and Claude Desktop notifies the user.
  * **In the Claude tab**: Claude Desktop declines a prompt that goes unanswered for two hours, and then declines every later prompt in that run at once. The run goes on without those steps and reports **Scheduled task skipped a step**. While the prompt waits, it delays the task's next scheduled run.
  * **In Code**: Claude Desktop denies a prompt that goes unanswered for about 48 minutes, and the run stops. If the prompt is for a connector tool that the user set to always need approval, Claude Desktop denies it after 45 minutes instead, and the run goes on without that step.

### Runs that a quit or an update interrupts

In Claude Desktop 19.39161.0 or later, a run that a quit or an update interrupted in the last 24 hours can continue when the app next starts, even with nobody at the device. Tasks that a user starts in the Claude tab, and local Code sessions, can continue in the same way. To keep a run, task, or session from continuing, the user clicks **Stop** in it before quitting.

### Keep the device awake and the app open

The user goes to **Settings > Desktop app** and turns on two toggles:

* **Keep computer awake**: while Claude Desktop is open, the device doesn't go to sleep when idle. Closing a laptop's lid still puts it to sleep.
* **Run on startup**: Claude Desktop opens when the user logs in to the device

## Approvals that last across runs

Each run is a new session, so an approval for that run alone ends with it. The built-in browser has [separate rules for sites on your private network](https://claude.com/docs/third-party/claude-desktop/browser.md#flagged-sites-and-private-networks). For a task to finish unattended, the user answers each prompt once with the option that lasts:

* **Connector tools**: the user chooses **Allow for all scheduled runs** in the Claude tab or **Always allow** in the Code tab, or **Allow for 7 days**, for example, under your [time limit](https://claude.com/docs/third-party/claude-desktop/configuration.md#tool-approvals-on-scheduled-tasks).
  * A tool that your [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#tool-permissions-for-managed-mcp-servers) sets to `"ask"` has no such option, so each run in which Claude calls the tool waits for the user.
  * By default, a [built-in connector's write tools](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md#how-built-in-servers-behave) also make the run wait, except in a task in the Claude tab that runs in **Auto**. In **Auto**, the safety classifier decides on most of these calls without asking the user. In Claude Desktop 20.12914.0 or later, most Microsoft 365 write tools also don't make the run wait in the Code tab in **Auto** or in bypass permissions mode, even if you set [`mcpScheduledTaskApprovalLifetimeDays`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpscheduledtaskapprovallifetimedays). In the Claude tab, a user's [**Allow for all tasks**](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#approvals-that-last-for-write-tools) for one of these tools also covers scheduled runs, unless you set that key or set `mcpPersistentAlwaysAllowEnabled` to `false`. To keep the prompt, [set the tool to `"ask"`](https://claude.com/docs/third-party/claude-desktop/built-in-connectors#write-tools-in-auto-mode).
* **Built-in tools**: a lasting approval can also cover a shell command, a file path, or a website. It has no time limit.
* **File deletion in the Claude tab**: the prompt that asks before Claude deletes files in a folder offers **Allow for 30 days**, or for the number of days in your time limit. The approval covers that folder and its subfolders until the date shown. It's offered only for a folder chosen on the task itself, and not when the task's permission mode is [**Auto**](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled).

The task's page lists these approvals under **Always allowed**, where the user can remove them. An **Allow for all tasks** approval for a [plugin's own server](https://claude.com/docs/third-party/claude-desktop/plugin-mcp-servers.md#approvals-that-users-keep-for-a-plugin-server) can also answer a run. The plugin's page lists it, not the task's page.

In Claude Desktop 19.56994.0 or later, a scheduled task also needs an [approval to exchange files with a managed MCP server](https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers.md#let-a-scheduled-task-exchange-files). The task's page doesn't list that approval.

In Claude Desktop 19.28495.1 or later, an unattended run of a recurring task in the Code tab can pause its own task without asking, in every permission mode. Claude Desktop notifies the user, and the task's page shows **Paused** with **By Claude**. A deny or ask rule for `mcp__scheduled-tasks__update_scheduled_task` still applies. In Claude Desktop 20.12914.0 or later, a run in the Claude tab in **Auto** on macOS and Linux can also pause its own task without asking, if the safety classifier allows it.

### Permission mode of a scheduled task in the Claude tab

In Claude Desktop 19.56994.0 or later, the mode in which a new scheduled task in the Claude tab starts depends on [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled):

* **`true`**: the task starts in **Auto**, whether Claude creates the task or the user creates it on the **Scheduled** page. A task that Claude creates in a [project chat's thread](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-chats) starts in **Manual**.
* **`false` or unset**: the task starts in **Manual**

Before that release, every new scheduled task in the Claude tab starts in **Manual**. An update doesn't change the mode of a task that already exists. A new task doesn't take the mode that the user last picked for a session.

Where `autoModeEnabled` is `true`, the user can choose **Auto** or **Manual** under **Permissions** when creating or editing the task. **Auto** needs a [model that supports it](https://code.claude.com/docs/en/permission-modes#eliminate-prompts-with-auto-mode).

In Claude Desktop 20.3155.0 or later, the user can also choose **Skip all approvals** there if you set `skipApprovalsEnabled` to `true`. Then scheduled runs act without most approvals, also when nobody is at the device. See [Tasks that skip all approvals](https://claude.com/docs/third-party/claude-desktop/configuration.md#tasks-that-skip-all-approvals).

## Reminders that Claude sets in a task

In Claude Desktop 20.12914.0 or later, a user can ask Claude in a task in the Claude tab to remind them of something or to check on something later. Claude can also set a reminder for itself, for example to look again at work that's under way. At the set time, Claude Desktop sends the reminder into the same task, and Claude goes on working there, even when the user is away.

* **Approval**: Claude sets a reminder without asking the user. The work that follows runs in the task's permission mode, and its prompts wait for the user.
* **While the app is closed**: a reminder that came due is sent the next time that the app opens
* **Limit**: after 100 reminders in a row with no message from the user, Claude can't set another one in that task
* **Turn reminders off**: set [`scheduledTasksEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#scheduledtasksenabled) to `false`. Claude then can't set reminders, and those that are waiting aren't sent.

## Where users see what ran

Users can see how each task's latest run went without opening the run:

* **Sidebar**: each scheduled task in the Claude tab that is turned on has its own row, marked when its latest run failed, is waiting for the user, is unread, or is running
* **Scheduled pages in the Claude and Code tabs, and each task's page**: the status of the latest run, such as **Last run failed, will try again**, **Needs input**, **Waiting for you to sign in**, or **Didn’t run**. Code's **Scheduled** page leaves out a one-time task that has finished, until the user opens the page's sort menu and selects **Include completed**
* **Notifications**: unless the user has turned them off, Claude Desktop sends a desktop notification when a run finishes, fails, waits for the user, or can't start. In Claude Desktop 20.10192.0 or later, users can turn off these notifications alone with the **Scheduled tasks** switch under **Notifications** in **Settings**, and the notification about a finished run can show a line in which Claude says what it found. When a recurring task's run finds nothing new, Claude can end the run without a notification

For a support request, the [diagnostic report](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#generate-a-diagnostic-report) has a **Scheduled tasks** section.

## Configuration keys for scheduled tasks

These keys control scheduled tasks for your organization:

* [`scheduledTasksEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#scheduledtasksenabled): turns scheduled tasks on or off in the Claude and Code tabs
* [`keepAwakeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#keepawakeenabled): allows keep-awake, or blocks it and hides its toggles
* [`mcpScheduledTaskApprovalLifetimeDays`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpscheduledtaskapprovallifetimedays): sets how many days a task's approvals of connector tools and file deletion last. For its values and the approvals that it doesn't cover, see [Tool approvals on scheduled tasks](https://claude.com/docs/third-party/claude-desktop/configuration.md#tool-approvals-on-scheduled-tasks).
