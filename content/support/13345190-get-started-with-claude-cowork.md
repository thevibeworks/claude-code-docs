# Get started with Claude Cowork

This article explains how to use **[Claude Cowork](https://claude.com/product/cowork)**, which brings Claude Code's agentic capabilities to knowledge work beyond coding.

## Availability

Claude Cowork is available on paid plans (Pro, Max, Ultra, Team, and Enterprise):

- **Claude Desktop for macOS, Windows, and Linux (beta)**:  Available on all paid plans. Download or update at **[claude.com/download](https://claude.com/download)**.

- **Web and Claude Mobile:** Pro, Max, Ultra, and Team plans (in beta on Team), and Enterprise plans when an owner enables it.

- **Claude in Chrome side panel:** All paid plans. On Enterprise plans, an owner needs to enable Claude in Chrome and Cowork in the cloud. See **[Get started with Claude in Chrome](https://support.claude.com/en/articles/12012173-get-started-with-claude-in-chrome)** for more information.

The new Claude experience, which combines chat and Cowork, is rolling out to Pro, Max, and Ultra plans. On Team plans (in beta) and Enterprise plans, it's available where **Chat and Cowork unified** is turned on. If your message box no longer shows "Chat" and "Cowork" options, you have the new experience, and some steps in this article may look different. Learn more in **[Claude Cowork and chat are one Claude](https://support.claude.com/en/articles/16761823)**.

On desktop, web, and mobile, chat and Cowork share one home, so you start both from the same place. Find the message box and select "Cowork," then describe your task. To go back to a regular conversation, select "Chat." In the Chrome side panel, opening the panel starts a Cowork session directly.

---

## What is Claude Cowork?

Claude Cowork uses the same agentic architecture that powers Claude Code, with no terminal required. Instead of responding to prompts one at a time, Claude can take on complex, multi-step tasks and execute them on your behalf.

With Cowork, you can describe an outcome, step away, and come back to finished work—formatted documents, organized files, synthesized research, and more. Cowork runs your sessions remotely in the cloud, so your sessions and files live with your Claude account and follow you across desktop, web, and mobile. Chat and Cowork now share one home, so handing Claude a task starts from the same message box as a conversation. With scheduled tasks, Claude can complete work for you automatically. With projects, you can organize related tasks into persistent workspaces with their own files, links, instructions, and memory.

**Important:**

- Cowork has unique risks due to its agentic nature and internet access.

- Cowork respects your current network egress permissions.

  - **Important:** Network egress permissions don't apply to the web fetch or **[web search](https://support.claude.com/en/articles/10684626-enabling-and-using-web-search)** tools or MCPs, including Claude in Chrome. Web fetch runs server-side and is limited to search results and URLs you've shared.

  - Team or Enterprise plan owners can turn off web search for Cowork and Chat in **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**, or Claude in Chrome via **[Organization settings > Claude in Chrome](https://claude.ai/admin-settings/browser-extension).**

- You control your Cowork tasks and can delete a task at any time using the "Delete" option (click "⋮" next to the task, or select tasks from your Tasks list and click the trash icon). Your Cowork task will be removed from your task history immediately, and deleted from our backend storage systems within 30 days, in accordance with our **[data retention periods](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data)**.

- For more information, review **[Use Cowork safely](https://support.claude.com/en/articles/13364135-using-cowork-safely)**.

For important limitations and considerations for Team and Enterprise organizations using Cowork, see **[Cowork for Team and Enterprise plans](https://support.claude.com/en/articles/13455879-cowork-for-team-and-enterprise-plans)**.

### Key capabilities

- **Work from anywhere:** Sessions in the cloud follow your Claude account. Start a task on one surface, steer it from another, and pick up the finished output wherever you are. See **[Use Claude Cowork on web, desktop, and mobile](https://support.claude.com/en/articles/15520349)**.

- **Work that continues without you:** In sessions in the cloud, Claude keeps working when you close your laptop or step away.

- **Shared memory with chat:** In sessions in the cloud, Claude starts from what it already remembers from your chats, and what comes up in a Cowork task carries back to chat. To run a single task without memory, turn "Memory" off in the "+" menu before you send the first message. This is set when the task starts and can't be changed later. Learn more about **[Claude's memory](https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context#h_82126ebcc9)**.

- **Direct local file access:** On desktop, Claude can read from and write to your local files without manual uploads or downloads.

- **Sub-agent coordination:** Claude breaks complex work into smaller tasks and coordinates parallel workstreams to complete them.

- **Professional outputs:** Generate polished deliverables like Excel spreadsheets with working formulas, PowerPoint presentations, and formatted documents.

- **Edit drafts in place:** When Claude drafts a Markdown document, highlight the text you want changed, click "Edit with Claude," and type your request. Claude makes the edit right where you marked it, with no need to describe the section in your task thread.

- **Long-running tasks:** Work on complex tasks for extended periods without conversation timeouts or context limits interrupting your progress.

- **Scheduled tasks:** Create and save tasks that you can have Claude run on-demand or automatically on a cadence of your choosing. Scheduled tasks run in the cloud, with no device online.

- **Spreadsheets and presentations:** Cowork can produce spreadsheets and slides that can be further edited with Claude for Excel and Powerpoint.

- **Projects:** Group related tasks into workspaces with their own files, context, instructions, and memory. See **[Organize your tasks with projects in Cowork](https://support.claude.com/en/articles/14116274-organize-your-tasks-with-projects-in-cowork)**.

- **Browser actions:** For tasks that touch websites, Claude can open sites, read pages, click, type, and fill forms. On desktop, Claude uses a browser built into the Claude Desktop app by default, with nothing to install. If you already use Claude in Chrome, Claude works in your own browser instead, and you can change your preferred browser anytime in **[Settings > Cowork](https://claude.ai/settings/cowork)**. You can also run a Cowork session directly in the Chrome side panel. Learn more in **[Use the built-in browser in Claude Cowork](https://support.claude.com/en/articles/16607400)** and **[Get started with Claude in Chrome](https://support.claude.com/en/articles/12012173-get-started-with-claude-in-chrome)**.

---

## How Claude Cowork runs your tasks

Cowork runs your tasks in the cloud. Claude's work runs on Anthropic's servers, in an isolated environment, and your sessions and files are saved to your Claude account. Work continues if you close your laptop, and you can open the same session from any surface.

When a task needs something on your computer, like a local file or your browser, Claude reaches it through the Claude Desktop app on that computer. When you start a task in Cowork, Claude:

1. Analyzes your request and creates a plan.

2. Breaks complex work into subtasks when needed.

3. Runs code and shell commands in an isolated environment on Anthropic's servers.

4. Coordinates multiple workstreams in parallel if appropriate.

5. Delivers finished outputs to your session, where you can preview and download them.

You maintain visibility into what Claude is planning and doing throughout the process so you can steer when it matters, or let Claude run independently.

---

## Get started

### Requirements

- **Paid Claude subscription:** Cowork is available to paid Claude plans (Pro, Max, Ultra, Team, Enterprise) only.

- **For local file access, browser use, and computer use:** The **[Claude Desktop app](https://support.claude.com/en/articles/10065433-installing-claude-desktop)** for macOS or Windows, open and connected. These capabilities reach things on your computer, so they need the app even though your session runs in the cloud.

- **Active internet connection:** Required throughout the session.

## Start a Cowork session

**Note:** If your message box doesn’t show “Chat” and “Cowork” options, you have the new Claude experience. Skip step 2, since every conversation can take on a Cowork task.

Chat and Cowork share one home. To start a session on any surface:

1. Open Claude on the web at claude.ai, in the Claude Desktop app, or in the Claude mobile app.

2. In the message box, select "Cowork."

3. Describe the task you want Claude to complete.

4. Review Claude's approach, then let it run.

**Note:** Sessions keep running even when the desktop app is closed or your computer is asleep. If your task uses local files, your browser, or your computer, keep the desktop app open so Claude can reach them.

## What to expect during a task

When Claude is working on a task in Cowork:

- **Progress indicators** show what Claude is doing at each step.

- **Transparency:** Claude surfaces its reasoning and approach so you can follow along.

- **Steering:** You can jump in to course-correct or provide additional direction mid-task.

- **Check in from anywhere:** Open the same session on another surface to monitor progress, answer Claude's questions, or redirect the work.

- **Parallel work:** For complex tasks, Claude may coordinate multiple sub-agents working simultaneously.

- **Deletion protection:** By default, Claude asks for your permission before permanently deleting files in folders you've connected from your computer. You'll see a permission prompt and must select "Allow." Claude doesn't ask before deleting the files a task keeps for itself, in the cloud or on your computer.

Tasks can run for extended periods depending on complexity. You can monitor progress or step away and return when Claude finishes.

---

## Choose how Claude checks with you

Cowork has three modes that control when Claude asks your permission before taking an action, like using your connectors. You can change the mode at any time from the mode selector in the chat box.

**Note:** If you have the new Claude experience, the permission setting in the message box offers **Auto** (rolling out as the default on Pro, Max, Ultra, and Team plans) and **Manual** (default on Enterprise plans, except in the Cowork side panel in Chrome). If you last chose Manual in a browser or app, new conversations there keep starting in Manual. If you haven't chosen a mode, new conversations start in the default.

|                   | **Connector tool permission: "Always allow"**                                                                                                                                                             | **Connector tool permission: "Needs approval"**                               | **Connector tool permission: "Always ask"** | **Connector tool permission: "Blocked"** |
| ----------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------- | ------------------------------------------- | ---------------------------------------- |
| **"Manual" mode** | Approved                                                                                                                                                                                                  | Asks for permission                                                           | Asks for permission                         | Denied                                   |
| **"Auto" mode**   | Runs without asking you and without the automated check. The exception is a tool its connector marks as destructive, such as one that deletes data: that tool is still checked, or Claude asks you first. | Runs without asking you, unless an automated check flags the action as risky. | Asks for permission (**see below**)         | Denied                                   |
| **"Skip" mode**   | Approved                                                                                                                                                                                                  | Approved                                                                      | Asks for permission (**see below**)         | Denied                                   |

In Auto mode, an automated check reviews actions before they run, except as noted in the table. It can miss risky actions. To approve every "Needs approval" action yourself, use Manual. As a reminder, you control which connectors Claude can use via the "+" menu in the chat box or the **[Customize > Connectors](https://claude.ai/customize/connectors)** page.

**Note:** On Team and Enterprise plans, your admin controls whether "Automatically approve" is available to your organization and whether new tasks start in it. If your admin turns it off, the mode doesn't appear in your mode selector. Your organization may also require per-task approval for write-capable connector tools, so "Always allow" preferences may not apply. See **[Use Claude Cowork on Team and Enterprise plans](https://support.claude.com/en/articles/13455879-use-claude-cowork-on-team-and-enterprise-plans#h_1bd1fa754d)**.

**Manually approve (Manual)**, formerly "Ask before acting." Claude pauses and asks for approval for actions. You review each request and choose Allow or Deny.

**Automatically approve (Auto).** Claude keeps working without stopping to ask about every step. Instead, Claude reviews each action for safety (such as checking for data exfiltration or **[prompt injection](https://support.claude.com/en/articles/13364135-use-claude-cowork-safely)**) and automatically blocks anything it determines to be unsafe. Connector tools you've set to "Always allow" are the exception: see the table above. When an action is blocked, Claude looks for a safer way to finish the task or pauses and asks you directly. If Claude keeps running into blocks, it switches back to asking your permission for each step. When Claude uses a browser or your computer, the automated check that reviews its actions can see the latest screenshot, and Anthropic can keep a copy of that screenshot in its record of the check.

Before making auto mode the default in Claude Code, we tested it internally and with third-party red-teaming. We used those findings to strengthen how auto mode works across all our products. It gives you the speed of letting Claude work without interruptions, with a layer of protection that "Skip all approvals" doesn't have: actions are reviewed before they happen, except connector tools you've set to "Always allow." *Of course, no defense is perfect and no mode replaces your judgment. For work with real consequences—money, messages sent as you, important files—stay close and review what Claude does or consider switching back to "Manually approve."*

Auto mode applies to all of your existing connectors, plugins, the built-in browser, Claude in Chrome, and some Cowork actions like fetching websites.

**Skip all approvals (Skip)**, formerly "Act without asking." Claude doesn't pause to ask and nothing checks its actions automatically. The exception is a connector tool you've set to "Always ask." Claude is built to ask before each use of that tool, even in Skip. A scheduled task may finish without it. Only use "Skip" when you completely trust every action, connector, file, app, etc. involved in the task.

### Have Claude always ask before using a connector tool

"Always ask" is rolling out gradually on Pro, Max, Ultra, Team, and Enterprise plans. On Team and Enterprise plans, your organization's settings come first, so you may not see this option.

To approve a specific connector tool yourself, such as one that sends email, set it to "Always ask." Claude is built to ask before each use of that tool, in chat and Cowork, in every mode. It isn't fully supported in Dispatch or research yet.

1. On the web or in Claude Desktop, navigate to **[Customize > Connectors](https://claude.ai/customize/connectors)**.

2. Select the connector.

3. Select the **Permissions** tab to see **Tool permissions**.

4. On the tool's row, choose "Always ask."

Claude pauses until you choose "Allow once" or decline. Your answer replaces Auto mode's automated check for this tool, so review each request before you allow it. If you choose "Always allow" for the tool or its group, including in a chat or on your phone, it overrides this setting.

"Always ask" applies only to the tool you choose. Claude may be able to get the same information with a different tool, in this connector or another one, without asking you. If other tools can reach that information, set them to "Always ask" too, if they have this option.

Scheduled tasks may wait for your answer or finish without the tool. To let one task use the tool without asking, click "Scheduled" in the left sidebar on the web or in Claude Desktop, or go to **[your scheduled tasks](https://claude.ai/scheduled-task)**. Then open the task and edit it. Set its approval mode to Manual, and choose "Allow for all scheduled runs" when Claude asks.

---

## Add global and folder instructions

### Global instructions

You can give Claude standing instructions that apply to every Cowork session. Use this to specify your preferred tone, output format, or background on your role.

**Note:** In the new Claude experience, **Global instructions** are part of **Instructions for Claude** in **Settings > Your Claude** (or **Settings > Account** in the older Settings layout), and they apply to every conversation.

To set global instructions:

1. Navigate to **[Settings > Cowork](https://claude.ai/settings/cowork)**.

2. Click "Edit" next to **Global instructions**.

3. Type your instructions in the text box and click "Save":

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2525926874/15324ac4155d7802272e8bdef04b/ec66cd09-a4db-4f1d-8f30-226c9d126333)

### Folder instructions

Folder instructions add project-specific context to Cowork when you select a local folder on desktop. Claude can also update these on its own during a session.

---

## Claude Cowork plugins

Plugins customize how Claude works for your role, team, and company. Each one bundles skills, connectors, and sub-agents into a single package. A plugin you add is saved to your account, so it works in chat and Claude Code as well as Cowork. For details on finding, adding, and customizing plugins, see **[Use plugins in Claude](https://support.claude.com/en/articles/13837440-use-plugins-in-cowork)**.

---

## Schedule recurring tasks

You can set up tasks that Claude runs automatically or on demand. To schedule a task, type `/schedule` in any Cowork task. You can also click "Scheduled" in the left sidebar, or go to **[your scheduled tasks](https://claude.ai/scheduled-task)**, to view, create, and manage your scheduled tasks.

Scheduled tasks run in the cloud, so they don't need your computer to be awake or the desktop app open.

For more in-depth details, see **[Schedule recurring tasks in Cowork](https://support.claude.com/en/articles/13854387-schedule-recurring-tasks-in-cowork)**.

---

## Usage limits

Multi-step tasks, like ones that run code, create files, or use your connected apps and browser, use more of your usage than a quick question. Each step Claude takes uses tokens.

If you're hitting usage limits often, try:

- Grouping related work into one task instead of several.

- Starting a new conversation for unrelated work, so Claude isn't carrying extra context.

- Telling Claude when you only need a quick answer, not a file or finished deliverable.

- Checking your usage in **[Settings > Usage](https://claude.ai/settings/usage)**.

For more information, see **[Usage limit best practices](https://support.claude.com/en/articles/9797557-usage-limit-best-practices)**.

---

## Permissions and security

Cowork runs with layered protections:

- **Session isolation:** Claude's work runs in an isolated environment on Anthropic's servers, separate from your computer and your network. Shell commands and code Claude writes run inside that environment. Isolation protects your computer; it doesn't change what Claude can read or do through the access you've granted.

- **Controlled file and network access:** Claude can only read and write files in folders you've connected, and network access follows the egress settings you've configured.

**Important:** Claude has access to the local files you grant it permission to access, and can take real actions on your behalf. Review Claude's planned actions before allowing it to proceed, especially when working with sensitive files.

Permissions work the same as for chat. You control:

1. Which **[MCPs you connect to Claude](https://claude.ai/settings/connectors)** and how often they ask for permission. In Auto mode, tools set to "Needs approval" can run without asking you. See **[Choose how Claude checks with you](#h_c274f6c9b5)**.

2. **[Claude's internet access](https://claude.ai/settings/capabilities)**

Please carefully assess how much you trust an MCP or website before extending access beyond Claude's default settings.

---

## Example use cases

Cowork is designed for complex, multi-step work that benefits from file access and extended execution time. Here are some examples:

### File and document management

- **Organize files:** "Organize my Downloads folder by type and date" — Claude can sort hundreds of files into categorized folders.

- **Process receipts:** Drop receipts in a folder and ask Claude to create a formatted expense report.

- **Batch rename:** Rename files with consistent patterns like YYYY-MM-DD formatting.

### Research and analysis

- **Research synthesis:** Combine information from web searches, articles, papers, and notes into coherent reports or summaries.

- **Transcript analysis:** Extract themes, key points, and action items from meeting notes, interviews, or lecture recordings.

- **Personal knowledge synthesis:** Analyze your notes, journals, or research files to surface patterns, themes, and connections you might have missed.

### Document creation

- **Spreadsheets with formulas:** Generate Excel files with working VLOOKUP, conditional formatting, and multiple tabs—not just CSVs that need fixing.

- **Presentations:** Create slide decks from rough notes or meeting transcripts.

- **Reports from messy inputs:** Turn voice memos and scattered notes into polished documents.

### Data and analysis

- **Statistical analysis:** Outlier detection, cross-tabulation, and time-series analysis on your data files.

- **Data visualization:** Generate charts using your data.

- **Data transformation:** Clean, transform, and process datasets.

For more detailed examples, see our **[use cases](https://claude.com/resources/use-cases)** and filter by the "Cowork" category.

---

## Current limitations

Some Cowork capabilities are not yet available:

- **No session sharing:** Sessions can't be shared with others, but you can share individual artifacts you create during a session. Learn more about **[using artifacts in Claude Cowork](https://support.claude.com/en/articles/14729249)**.

- **Some features are desktop-only:** Live artifacts created before August 19, 2026 and plugins that include local MCP servers work through the desktop app only.

We're iterating on Cowork based on feedback. To share feedback on Free, Pro, Max and Ultra plans, use the feedback button in the app. If you're on a Team or Enterprise plan, you won't see a feedback button in the app, so you should contact your organization admin or your Anthropic Contact if you have suggestions.

---

## Troubleshooting

### I'm seeing "Setting up Claude's workspace" when I start Cowork; what does this mean?

This message is expected and indicates that Cowork is updating to the most recent version to apply any fixes and improvements.

### Claude stopped working on my task

For local sessions (on Pro, Max, and Ultra plans, **[tasks you started on your computer before October 6](https://support.claude.com/en/articles/15520349-use-claude-cowork-on-web-desktop-and-mobile#h_f951c27c48)**), ensure the Claude Desktop app was open throughout the entire task. If the app was closed or your computer went to sleep, the session may have ended. Sessions in the cloud keep running in the background; open the session from any surface to check its progress.

### I'm hitting usage limits quickly

Multi-step tasks use more of your usage than quick questions. Group related work into one task, start a new conversation for unrelated work, and check your usage in **[Settings > Usage](https://claude.ai/settings/usage)**. Learn more in **[Usage limit best practices](https://support.claude.com/en/articles/9797557-usage-limit-best-practices)**.

### Files aren't appearing where expected

Check that you've granted Claude the appropriate file access permissions. Review the output location Claude specified when completing the task.