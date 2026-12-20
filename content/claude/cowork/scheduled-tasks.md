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

# Schedule recurring tasks

> Have Claude run a task on a schedule or on demand, in the cloud or on your computer, and manage the tasks you've set up.

You can describe recurring work once and have Claude deliver it on a schedule, such as a morning briefing or a Friday report. Scheduled tasks can run in the cloud, so they keep going when your computer is off. You can also run one on demand.

## Availability

Scheduled tasks are available on all [paid plans](https://claude.com/pricing) (Pro, Max, Ultra, Team, and Enterprise).

> [!NOTE]
>
> **Legacy:** If your message box shows **Chat** and **Cowork**, scheduled tasks on web and mobile are in beta on Team plans. On Enterprise plans, an owner needs to enable Cowork there first.

## What scheduled tasks can do

Scheduled tasks have access to connected tools, skills, and installed plugins. Common uses include:

* **Daily briefings**: Summarize the past 24 hours of messages, emails, or calendar events from [apps you've connected](https://claude.com/docs/connectors/getting-started.md), such as Slack or Gmail.
* **Weekly reports**: Compile data from Google Drive, spreadsheets, or connected tools into a formatted summary.
* **Recurring research**: Track topics, competitors, or industry news on a regular cadence.
* **File organization**: Periodically sort, clean up, or process files in a folder you choose.
* **Team updates**: Generate status updates or standup summaries from project management tools you've connected.

## Create a scheduled task

In any conversation, describe the task and how often it should run. For example:

> *Every Monday at 9 AM, summarize last week's messages in my team's Slack channels.*

Claude may ask about the details first. If you're asked to confirm, review the task name, schedule, and instructions, then select **Schedule**. You'll get a new summary each Monday.

> [!NOTE]
>
> **Legacy:** If your message box shows **Chat** and **Cowork**, select **Scheduled** in the left sidebar, then **New task > Create with Claude**.

To fill in the details yourself:

1. Select **Scheduled** in the left sidebar or under **Explore**. If you don't see it, go to [claude.ai/scheduled-task](https://claude.ai/scheduled-task).
2. Select **New task > Set up manually**.
3. Enter these details:
   * Task name
   * The prompt describing what your task does
   * The approval mode
   * How frequently the task runs (such as hourly, daily, weekly, on weekdays, or manually)
   * The model you want to use (optional)
   * Which folder Claude should work in (optional)
4. Save the task.

If you pick a folder, **Require this computer** turns on, and the task runs only while your computer is awake and Claude Desktop is open. If Claude Desktop doesn't offer that option, ask an admin to turn on **Computer access**.

## Choose how a task handles approvals

Tasks that Claude creates for you start in Auto if your organization allows it. Their runs use tools without asking first ([changelog, October 1](https://claude.com/docs/cowork/changelog.md#v2-19675-0)). To switch to Manual, edit the task.

Some scheduled tasks can run in **Skip all approvals**. In that mode, Claude asks before using a connector tool you've set to **Always ask**. For most other actions, it doesn't pause to ask, and nothing checks them automatically.

> [!NOTE]
>
> **Legacy:** If your message box shows **Chat** and **Cowork**, Manual is **Manually approve** and Auto is **Automatically approve**.

Before you schedule a task, check the connector tools it needs. If you've set a connector tool to **Always ask**, or your organization requires approval for it, a scheduled task that uses it may wait for your answer or finish without the tool. When your organization requires approval for a tool, you can't allow it for all scheduled runs. Check [Have Claude always ask before using a connector tool](https://claude.com/docs/cowork/safety.md#have-claude-always-ask-before-using-a-connector-tool) for the steps.

If a site shows a CAPTCHA, a scheduled task may wait for your answer or finish without that site.

> [!WARNING]
>
> Scheduled tasks run when you're not watching. Don't schedule tasks that access sensitive files, send messages on your behalf, make purchases, or take other actions that are difficult to undo. Check [Use Cowork safely](https://claude.com/docs/cowork/safety.md) for more best practices.

## Where tasks run

Each scheduled task runs as its own session, and you can review the results like any other task. Tasks can run in these places:

* **In the cloud**: the task runs on schedule even if your computer is asleep or Claude Desktop is closed. It works with your connectors and the files saved to your Claude account.
* **With your computer**: a task that uses a folder or has **Require this computer** on runs only while your computer is awake and Claude Desktop is open.

### Move tasks to the cloud

If a task is saved on your computer, Claude Desktop can move it to the cloud automatically while the app is open. To move one yourself, open the task's menu and select **Move to cloud**. A task that uses a folder still needs your computer after it moves.

> [!WARNING]
>
> After a task moves, its runs can read, change, and run commands on files in the task's folders without waiting for anyone's approval, whatever the task's permission mode. They delete files there only after a person approves.

Some tasks stay where they are, such as ones that run more than once an hour or use a project saved on your computer.

If your tasks don't move on a Team or Enterprise plan, ask an admin to check that **Scheduled tasks** is enabled, along with **Chat and Cowork unified** or **Cowork in the cloud**. A custom role needs the same access.

> [!NOTE]
>
> **Legacy:** Scheduled tasks you created in Dispatch that are still on your computer stop running when Dispatch turns off for your account. Tasks that already moved to the cloud keep running, so check your scheduled tasks before you set one up again. Check [What happened to Dispatch in Claude Cowork](https://support.claude.com/en/articles/13947068) for what you can keep.

## Tools a task can use

A cloud task you create from a conversation can use the connectors on your account, except any tools you turned off in that conversation. Each run starts fresh, so put everything the task needs in its instructions.

These limits apply:

* **Web pages**: in Manual, a scheduled run can fetch a page only if its address is in the instructions or comes from a search or an earlier fetch ([changelog, October 27](https://claude.com/docs/cowork/changelog.md#v4-29-0)).
* **Tools that need a person**: if a connector marks a tool this way, scheduled tasks go on without it ([changelog, October 22](https://claude.com/docs/cowork/changelog.md#v3-6556-1)).
* **Personal Finance**: scheduled tasks can't use your linked accounts. Check [Use Personal Finance in Claude](https://support.claude.com/en/articles/18185620-use-personal-finance-with-claude) for details.

## Manage your scheduled tasks

Select **Scheduled** in the left sidebar or under **Explore**, or go to [claude.ai/scheduled-task](https://claude.ai/scheduled-task). From there you can:

* View all the scheduled tasks you've created
* Review upcoming and past runs
* Open a task to edit its instructions, cadence, or approval mode (on the web and in Claude Desktop, if your account has modes to choose from)
* Pause a task, or resume a paused one
* Run a task on demand
* Delete a task

> [!NOTE]
>
> Deleting a scheduled task may also remove the sessions it started, so save any results you want to keep first ([changelog, November 17](https://claude.com/docs/cowork/changelog.md#v6-6395-0)).

On Team and Enterprise plans, admins control access to Cowork. Check [Manage Cowork on Team and Enterprise plans (Legacy)](https://claude.com/docs/cowork/team-enterprise-legacy.md) for the settings.
