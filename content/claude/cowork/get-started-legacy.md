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

# Get started with Cowork (Legacy)

> Start a Cowork session where Chat and Cowork are separate options, choose an approval mode, work in a local folder, and set standing instructions.

In a Cowork session, you describe an outcome and Claude works through the steps to reach it, such as reading files, using your connectors, and creating documents. Start your first session on claude.ai or in Claude Desktop, then choose when Claude asks for your approval.

> [!NOTE]
>
> This page is for accounts where the message box shows **Chat** and **Cowork** as separate options. If yours doesn't, check [Claude Cowork and chat in one conversation](https://claude.com/docs/cowork/overview.md) for how to start.

These topics are covered on other pages:

* **What Cowork can do**: check the [Cowork overview](https://claude.com/docs/cowork/overview.md)
* **Managing Cowork for an organization**: check [Manage Cowork on Team and Enterprise plans (Legacy)](https://claude.com/docs/cowork/team-enterprise-legacy.md) and [Monitoring](https://claude.com/docs/cowork/monitoring.md)
* **Using Cowork on your phone or across devices**: check [Use Cowork on web, desktop, and mobile](https://claude.com/docs/cowork/surfaces.md)

## Start a Cowork session

You start a Cowork session from the same message box as a chat.

1. **Open Claude.** Go to [claude.ai/new](https://claude.ai/new) or open Claude Desktop.
2. **Select Cowork.** In the message box, select **Cowork**.
3. **Describe the outcome.** Enter what you want done in everyday language.
4. **Send the message.** The session starts.

Check [Cowork is missing from the message box](#cowork-is-missing-from-the-message-box) if you don't see the option.

Choose an [approval mode](#choose-when-claude-asks-for-approval) to set when Claude asks before it acts.

## Choose when Claude asks for approval

The approval mode controls when Claude asks you before taking an action, such as using a connector. Select a mode from the picker below the message box. The menu's text for a mode appears when you hover over it.

| Mode in the menu | Label on the picker | What the menu says |
| - | - | - |
| **Manually approve** | **Manual** | Claude asks before using new tools or opening new sites. |
| **Automatically approve** | **Auto** | Claude runs on its own and pauses to ask if anything looks unsafe. |
| **Skip all approvals** | **Skip** | Claude never pauses, even for unsafe actions. |

Conditions such as these change which modes you can pick:

* **Team and Enterprise plans**: an admin decides which modes members get. **Automatically approve** appears unless it's off for your organization, and **Skip all approvals** appears after an admin allows it. If neither is available, the picker doesn't appear.
* **Model**: a mode you can't use with the selected model is grayed out.

**Automatically approve** and **Skip all approvals** also apply to your connectors. In **Skip all approvals**, tools set to **Needs approval** run without asking you. [Set tool permissions](https://claude.com/docs/connectors/getting-started.md#manage-or-disconnect-a-connector) to choose what Claude can use in each connector.

> [!NOTE]
>
> **Skip all approvals** can put your data at risk. Check [Use Cowork safely](https://claude.com/docs/cowork/safety.md) before you select it.

## Work in a folder on your computer

You need Claude Desktop to work in a folder on your computer.

1. **Select Cowork.** In Claude Desktop, select **Cowork** in the message box.
2. **Open the picker.** Click **Project or folder** below the message box.
3. **Choose the folder.** Select a folder from the list, or click **Add folder** at the end of the menu to browse for one.

On claude.ai, the picker reads **Project** and lists your projects.

Claude can ask to permanently delete files in the folder. If you click **Allow**, the permission covers the whole folder for the rest of the session, including files other than the one Claude names. Deleted files can't be restored.

## Give Claude standing instructions

Standing instructions save you from repeating your preferences, conventions, or background in every session. You can set them for your whole account or for one folder.

### Instructions for every session

Global instructions apply to all Cowork sessions. To set them:

1. Go to [**Settings > Cowork**](https://claude.ai/settings/cowork).
2. Click **Edit** next to **Global instructions**.
3. Type your instructions and click **Save**.

### Instructions for one folder

To set instructions for a folder you've selected in a session, add a file named `CLAUDE.md` to it and describe how you want Claude to work there. You can create and edit the file yourself or ask Claude to. When Claude reads or changes the file, the session lists it as **Folder instructions**.

## Delete a task

You control your Cowork tasks and can delete a task at any time using the "Delete" option (click "⋮" next to the task, or select tasks from your Tasks list and click the trash icon). Your Cowork task will be removed from your task history immediately, and deleted from our backend storage systems within 30 days, in accordance with our [data retention periods](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data).

## Troubleshooting

### Cowork is missing from the message box

The **Chat** and **Cowork** options are hidden in cases such as these:

* **Chat and Cowork are combined for your account**: describe the task in any new conversation, without selecting anything first. Check [Claude Cowork and chat in one conversation](https://claude.com/docs/cowork/overview.md) for what changed.
* **Incognito is on**: Cowork isn't available in an incognito chat. Turn off incognito to bring the options back.
* **Your organization has turned off Cowork**: if **Settings > Cowork** in Claude Desktop shows "Cowork isn't enabled for your organization", ask an admin to turn it on.
* **Cowork in the cloud is off for you**: on Team and Enterprise plans, Cowork on the web and mobile needs **Cowork in the cloud**, which is off by default on Enterprise plans. Check [Turn cloud sessions on or off](https://claude.com/docs/cowork/team-enterprise-legacy.md#turn-cloud-sessions-on-or-off) for who gets it.

If selecting **Cowork** asks you to upgrade, your plan doesn't include it.

### Setting up Claude's workspace...

Claude Desktop is downloading the workspace for running tasks on your computer.

### Claude stopped working on my task

For local sessions, ensure the Claude Desktop app was open throughout the entire task. If the app was closed or your computer went to sleep, the session may have ended. Sessions in the cloud keep running in the background, so open the session from any device to check its progress.

### I'm hitting usage limits quickly

Multi-step tasks use more of your usage than quick questions. Group related work into one task, start a new conversation for unrelated work, and check your usage in [**Settings > Usage**](https://claude.ai/settings/usage). Check [Usage limit best practices](https://support.claude.com/en/articles/9797557-usage-limit-best-practices) for more ways to use less.

### Files aren't appearing where expected

Check that you've granted Claude the appropriate file access permissions. Review the output location Claude specified when completing the task.

## Next steps

* [Organize work with projects](https://claude.com/docs/cowork/guide/projects.md) to keep folders, instructions, and memory together for recurring work
* [Install plugins](https://claude.com/docs/cowork/guide/plugins.md) to add skills and connectors for your role
* [Schedule recurring tasks](https://claude.com/docs/cowork/scheduled-tasks.md) to run a task on a cadence
