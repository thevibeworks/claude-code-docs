# Set up and manage the new unified Claude experience for your Enterprise organization

The new unified Claude experience brings chat and Cowork together on web, desktop, and mobile. Members no longer choose between chat and Cowork before they start. Every conversation starts as a chat, and when a task needs to run code or work with files, Claude continues the same conversation in an isolated cloud sandbox managed by Anthropic, then returns the finished work for review. When unified Claude is on, agentic capabilities are available from chat, even if Cowork is turned off for your organization or a member’s role.

This article explains how admins turn on the new unified Claude experience, which settings apply to it, and how it fits your security, compliance, and data retention setup.

The new unified Claude experience is available on Enterprise plans, where it appears in admin settings as **Chat and Cowork unified**. It's on by default for new Enterprise organizations. For eligible existing organizations, it turned on by default on November 16, 2026, if no admin had turned it on or off.

---

## How the new unified Claude experience works

1. **One conversation, two modes.** The new unified Claude experience starts as a chat and moves into a Cowork cloud session when a task needs agentic work. Members aren't asked to switch modes and agentic capabilities are made available to chat users.

2. **Longer tasks run in an isolated cloud environment.** Each conversation that needs one gets its own virtual machine, managed by Anthropic. After a few minutes idle, the virtual machine is stopped and its disk is saved as an encrypted snapshot. The sandbox environment expires 30 days after it was created.

3. **The conversation stays on record.** Chat history, sharing, export, the Compliance API, and your data retention setting all work from the conversation.

4. **Work moves across devices.** Members can start a task on the desktop app and pick it up on web or mobile.

5. **Local access stays optional.** Through the Claude desktop app, members can link their computers so Claude can work with local folders, local MCP servers, and applications. Your Computer access and device policies govern this.

---

## Before you begin

The new unified Claude experience requires two capabilities to be on for your organization:

1. **Chat**, since chat is where every conversation starts.

2. **Cloud code execution and file creation**, since agentic work runs remotely.

It doesn't require Cowork or Cowork in the cloud to be on. It is meant to replace both over time.

**Important:** Chat and Cowork unified and Cowork are separate settings. Turning Cowork off doesn't turn off unified Claude. If Cowork is off and Chat and Cowork unified is on, members still get agentic capabilities in chat, such as running code and working with files.

If members have earlier Cowork tasks that ran on their computers, keep **Cowork** on for their roles and your organization while they still need those tasks. These tasks don't need **Cowork in the cloud**. When Cowork is off for a member's role or your organization, those tasks open read-only, and scheduled tasks on that member's computer stop. Before you turn Cowork off, ask members to type `/export` in each task they want to keep. This saves the task's transcript as a zip file for reference only. It can't be reopened as a task.

Earlier cloud tasks don't need **Cowork** or **Cowork in the cloud**. They keep working with **Chat and Cowork unified** as long as the role has **Chat** and **Code execution and file creation**, plus **Scheduled tasks** for scheduled ones.

| **Your organization today**                    | **What to do**                                                                                                                                                       |
| ---------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Chat only                                      | Turn on **Chat and Cowork unified.** You don't need to turn on Cowork or Cowork in the cloud separately. Make sure **Cloud code execution and file creation** is on. |
| Cowork only, or Cowork and Cowork in the cloud | Turn on the Chat capability, then turn on **Chat and Cowork unified**. Make sure **Cloud code execution and file creation** is on.                                   |
| Chat and Cowork                                | Make sure **Cloud code execution and file creation** is on, then turn on **Chat and Cowork unified**.                                                                |

Enterprise organizations using the HIPAA-ready configuration can use the new unified Claude experience once their Primary Owner applies the unified HIPAA configuration and an Owner turns on **Chat and Cowork unified**. See **[Unified Claude Coverage for HIPAA customers](https://support.claude.com/en/articles/17318731)**.

The new unified Claude experience isn't available yet for organizations that use zero data retention (ZDR). See **[Current limitations](#h_8b973139dd)** below.

---

## Turn on the new unified Claude experience

### For your whole organization

1. Sign in to Claude as an Owner or Primary Owner.

2. Go to **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**.

3. Turn on **Chat and Cowork unified**.

4. If you have eligible custom roles (roles with both Chat and code execution selected), a list opens with every eligible role selected, including roles where you turned it off. Roles without Chat or code execution are grayed out and not selected. Clear any role that shouldn’t have it, then confirm.

5. Ask members to refresh the Claude app if they don't see the new experience right away.

This turns on the new unified Claude experience for members with the User, Admin, Owner or Primary Owner role. Members on a custom role get it only if their role also includes Chat and Cowork unified.

Scheduled tasks in the cloud may wait for approval or finish without tools on Always ask (previously Needs approval). Scheduled tasks on a member's computer, other than Claude Code routines, do the same once Claude Desktop is up to date. Turning off **Cowork** for a role or your organization is a separate change that affects tasks on members' computers. See **[Before you begin](#h_9d88aaf702)** above.

### If you haven't changed this setting

On November 16, 2026, **Chat and Cowork unified** turned on by default if no admin had turned it on or off for your organization. Owners and Primary Owners can turn it off in **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)** until your organization's deprecation date. If the setting was already turned on or off, that choice stayed.

If **Chat** or **Cloud code execution and file creation** was off, nothing turned on. The new experience turns on as soon as both are on.

**Custom roles on December 8, 2026:** If your organization was still on by default, the new unified Claude experience turned on for custom roles that had both Chat and code execution selected, even if an admin had turned it off for that role. Admins can turn it off again by role until your organization's deprecation date. If an admin had already turned it on or off for your organization or selected “Keep current role settings,” roles didn’t change.

### For specific members, using roles

The organization setting above must also be on. Once it is, everyone with the User, Admin, Owner or Primary Owner role has access. Before you turn it on, move anyone who shouldn’t have it to a custom role with Chat and Cowork unified turned off. New roles start with All capabilities, which includes it.

When you turn it on for your organization, clear that role in the list that opens, because every eligible role starts selected. If your organization was still on by default on December 8, 2026, check your roles. The new experience turned on for eligible roles, even if you had turned it off for them.

If your organization uses custom roles, you can grant the new unified Claude experience to specific roles:

1. Go to **[Organization settings > Roles](https://claude.ai/admin-settings/roles)**.

2. Open the role you want to update and go to “Capabilities.”

3. Turn on **Chat and Cowork unified** for that role.

4. Assign the role to the members who should have access. You can sync role membership through SCIM to add members in waves.

Access is checked on every request. If you remove a member's role or turn the setting off, they lose access to the new unified Claude experience. If your organization has a deprecation date, this changes after that date. Learn more in **[Manage custom roles on Enterprise plans](https://support.claude.com/en/articles/13930452)**.

To learn how to create a role, see **[Set up role-based permissions on Enterprise plans](https://support.claude.com/en/articles/13930458)**.

### Recommended rollout

1. Share this article with your IT, security, and procurement teams.

2. Complete your security review. Most teams review two components they already know: Claude chat and Cowork in the cloud. If a review of Cowork in the cloud is already underway, it carries over.

3. Pilot with a subset of users through a custom role. If you pilot through a role, clear every other role you can in the list when you turn on the organization setting. Built-in roles and roles on "All capabilities" or "All generally available" can’t be cleared, so users with those roles get it too unless you move them first.

4. Review your network egress, connector, sharing, and Computer access settings before you turn the experience on.

5. Monitor usage and spend, and gather feedback for two weeks. Then, migrate the rest of your users in waves.

---

## Admin settings that apply to the new unified Claude experience

| **Setting**                                                     | **Where**                                             | **How it applies to the new unified Claude experience**                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| --------------------------------------------------------------- | ----------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Chat and Cowork unified                                         | Organization settings > Capabilities                  | Turns the new unified Claude experience on for the organization. Changes are recorded in the activity feed.                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Chat and Cowork unified (per role)                              | Organization settings > Roles > Capabilities          | Grants the new unified Claude experience to members of a role.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| Allow network egress                                            | Organization settings > Capabilities > Code execution | Controls which internet destinations code in the sandbox can reach: off, package managers only, a custom list of domains, or all domains. Off by default for Enterprise.                                                                                                                                                                                                                                                                                                                                                                                                                |
| Connector policies (Blocked, Always ask, per-role restrictions) | Organization settings                                 | Enforced by Anthropic outside the sandbox, on every connector call.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| Always allow for connector tools                                | Organization settings                                 | When off, "Always allow" doesn't apply to connector tools that can make changes, so Claude still asks before using them in chats and cloud sessions. In a Cowork cloud session that a member starts directly, they can allow a tool for the rest of the session. Tools that the connector marks as read-only aren't affected. Claude might still edit a doc in Claude Docs without asking. This setting doesn't cover scheduled tasks, or tasks on a member's computer in Automatically approve mode. To limit a tool in scheduled tasks in the cloud, set it to Always ask or Blocked. |
| Allow "Skip all approvals" mode                                 | Organization settings                                 | When off, users *can’t* let Claude act without asking for approval — including using tools, editing files, and browsing websites. This specifically applies to scheduled tasks and the built-in browser in the unified experience.                                                                                                                                                                                                                                                                                                                                                      |
| Allow “Automatically approve” mode                              | Organization settings                                 | When off, users *can’t* let Claude approve actions on its own. The user must approve each one — including using tools, editing files, and browsing websites.                                                                                                                                                                                                                                                                                                                                                                                                                            |
| Share chats and Share cloud sessions                            | Organization settings                                 | A conversation that has used its sandbox can be shared only when both settings are on. The more restrictive setting applies.                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| Computer access                                                 | Organization settings                                 | When off, web, mobile, and scheduled tasks can't use a member's linked computer.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| Computer use (beta)                                             | Organization settings > Capabilities                  | Lets Claude use a user's computer through Claude Desktop. Off by default. This is rolling out to organizations gradually. This setting also covers computer use and folders in Claude Duet for Mac. Learn more in **[Set up computer use for Team and Enterprise plans](https://support.claude.com/en/articles/18483812-set-up-computer-use-for-team-and-enterprise-plans)**.                                                                                                                                                                                                           |
| Computer use (per role)                                         | Organization settings > Roles > Capabilities          | Grants computer use to members of a role. Members also need Chat and Cowork unified, from this role or another.                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| Require Trusted Devices                                         | Organization settings                                 | Require members to verify each new device before it can connect to Claude on their computer remotely.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| Scheduled tasks                                                 | Organization settings                                 | When off, scheduled tasks that execute remotely are disabled for your org. Users will not be able to create new scheduled tasks in the cloud.                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| Custom data retention                                           | Organization settings                                 | Governs conversations, projects, artifacts, and most Cowork scheduled task runs. See **[Data retention and deletion](#h_aeff3368a6)** below.                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| Compliance API                                                  | Organization settings                                 | Covers conversations in the new unified Claude experience with your existing access keys. For setup and endpoint reference, see **[Access the Compliance API](https://support.claude.com/en/articles/13015708)** and the **[Compliance API documentation](https://platform.claude.com/docs/en/manage-claude/compliance-api)**.                                                                                                                                                                                                                                                          |
| Analytics API                                                   | Organization settings                                 | Covers analytics for the new unified Claude experience with your existing access keys. Please refer to the **[Analytics API documentation](https://platform.claude.com/docs/en/manage-claude/analytics-api)**.<br>                                                                                                                                                                                                                                                                                                                                                                      |
| Admin API                                                       | Organization settings                                 | Works with your existing access keys. The new unified Claude experience appears as the `chat_cowork_unified` permission when you list a custom role's permissions. For endpoint reference, see the **[Admin API documentation](https://platform.claude.com/docs/en/manage-claude/user-management)**.                                                                                                                                                                                                                                                                                    |
| Open Telemetry (OTEL)                                           | Organization settings                                 | If you've set up **[OpenTelemetry export](https://support.claude.com/en/articles/14477985)**, a conversation's cloud session sends the same events as other cloud sessions (metadata only, by default). Anthropic recommends using Compliance API.                                                                                                                                                                                                                                                                                                                                      |
| Device policy for the Claude desktop app                        | Your device management (MDM) tool                     | On managed computers, limits which folders can be connected, disables user-added local MCP servers and extensions, can require sign-in to your organization, and can turn off computer use. On the Enterprise plan, owners can also control auto-updates, workspace folders, local MCP servers, and desktop extensions in Organization settings without MDM. See **[Enterprise configuration for Claude Desktop](https://support.claude.com/en/articles/12622667-enterprise-configuration-for-claude-desktop)**.                                                                        |
| Endpoint detection and response (EDR) sensor                    | Your device management (MDM) tool                     | Runs your EDR sensor inside the VM on a user's computer (beta). It doesn't cover the cloud sandbox, because Anthropic manages that virtual machine. See **[Run your EDR sensor in Claude Cowork](https://support.claude.com/en/articles/17828685-run-your-endpoint-detection-and-response-edr-sensor-in-claude-cowork)**.                                                                                                                                                                                                                                                               |

Identity settings carry over unchanged. Members sign in to Claude as members of your organization, and your SSO (SAML/OIDC), SCIM provisioning, and tenant restrictions apply. The new unified Claude experience adds no separate sign-in.

For recommended Security settings and architecture, see **[Unified Claude and Cowork security best practices](https://trust.anthropic.com/resources?s=uukz8hyx7jmdmo80lys36s&name=claude-cowork-security-best-practices)**.

---

## Data retention and deletion

1. **Conversations.** Conversations are kept until the member deletes them or according to your organization's custom data retention setting if you’ve set one (minimum 30 days). See **[custom data retention](https://support.claude.com/en/articles/10440198)**. Conversations in a project are deleted with the project, once deleted by the user or once the project and all its conversations have been inactive for the project’s retention period. The period is measured from the most recent activity in the conversation or in any cloud session Claude started from it.

2. **Cloud sessions started from a conversation.** When a conversation is deleted, whether by a member, by deleting its project, or under your retention period, the cloud sessions Claude started in it are deleted too, including their transcripts. Deletion finishes in the background after the conversation is removed.

3. **Scheduled task runs.** Most runs of Cowork scheduled tasks in the cloud follow your retention period for chats, or your period for all data. If both are set, the shorter one applies. Once a run has been inactive for that period, it's deleted with its transcript and the files in its workspace. Almost all files that a run sent you on or after October 21, 2026 are deleted with it. Older files may remain. Deleted runs can't be restored. This includes starred and shared runs (shared links stop working), runs from before you set the period, and runs in a project that isn't on the new version of projects, even while that project's chats are kept. Deleting a run doesn't usually delete its scheduled task. If a paused task was set to continue in that run, then when it's turned back on, a repeating task starts a new session and a one-time task ends. If a user continued a run in a conversation, the conversation follows its own activity. Once the run is deleted, files from the run may no longer open there, the conversation may not appear in chat search, and some conversations may lose other content or stop accepting new messages. We're rolling this out from December 2026, starting with the oldest runs, so runs already past your retention period may stay for several weeks.

4. **Memory.** Account memory is covered by your custom data retention setting for chats, and project memory is deleted when the project is deleted, including by your project data retention period. After moving to the new experience, the memory will be moved to a new memory system and the old memory may be deleted 14 days later, or sooner if it’s past the data retention period.

5. **Artifacts.** Artifacts, including those Claude creates in conversations, follow your retention periods for private and shared artifacts, or your period for all data, not the conversation's. These periods don't delete artifacts published with a public link. Some artifacts, such as Research reports and artifacts in some older conversations, are deleted with their conversation instead.

6. **Files Claude gives you.** Almost all files (like documents or spreadsheets) that Claude gives you in a conversation on or after October 8, 2026 are deleted with it, including under your retention period, unless another conversation or project in your organization uses them. Older files may remain after their conversation is deleted.

7. **Not deleted with a conversation.** Custom data retention doesn’t cover:

  1. Cowork cloud sessions a member starts directly, including in a project. These are kept until the member deletes them. Deleting a conversation that continued one can also delete it.

  2. Scheduled tasks themselves (name, instructions, schedule, connectors, and attached files), including tasks created from a conversation. These keep running after that conversation is deleted. To stop them from running, turn off **Scheduled tasks**.

  3. A run that an active scheduled task or reminder is set to continue in. It can be kept for about two years past your retention period. Turning off **Scheduled tasks** can end this exception.

  4. Some other scheduled task runs, such as runs in a project on the new version of projects, runs whose task is in such a project, runs connected to Slack or Microsoft Teams, runs of tasks that aren't on the **Scheduled** page, and sessions that a run started. Some runs from before a project was upgraded to the new version can still be deleted.

  5. Cowork history stored on a member’s computer.

  6. Memory of members who have left your organization.

  7. Transcripts and memory kept by Claude Code (including Claude Code on the web), Claude Tag, and other products outside chat and Cowork.

Deletion happens after the period ends rather than at an exact moment, and deleted data is removed from our back-end systems. As with chat, we may retain content flagged by our trust and safety systems or as required by law. See **[How long do you store my organization’s data?](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data)**

---

## Manage access and spend

1. Pricing stays usage-based, and the spend controls you have today apply.

2. Spend limits can be set at the organization, group, and member level.

3. Usage analytics break out chat, Cowork, and the new unified Claude experience.

4. Models: The model allowlist you set applies to both chat and agentic work in the new unified Claude experience. If you turn on the **[model router (beta)](https://support.claude.com/en/articles/18415222)**, it overrides the allowlist for Haiku 5.5, Sonnet 5.5, and Opus 5.5 for members who have Auto.

---

## Usage and analytics

The new unified Claude experience gets its own line in your reports. When a member has access to the new unified Claude experience, their chat and Cowork usage is reported under **Chat and Cowork unified**, not under Chat or Cowork. Think of it as a new folder for the same work: only where the usage is filed changes, so moving usage to this line doesn't change how it's counted or billed.

### How usage is counted

- **Counting follows each member.** Usage counts toward the new unified Claude experience if the member has access to it when the usage happens. If you turn it on for some roles first, your reports can show Chat, Cowork, and **Chat and Cowork unified** on the same day.

- **It covers chat and Cowork.** A member's chats, their cloud sessions, and their use of the Cowork desktop app count toward the new unified Claude experience.

- **Other products keep their own line.** For example, Claude Code and Claude in Chrome usage is still reported under those products.

- **Past usage stays where it is.** Data for the new unified Claude experience starts the day a member first gets access. Usage from before then stays under Chat or Cowork. If you turn the new unified Claude experience off, past unified usage keeps its **Chat and Cowork unified** label, and new usage goes back to Chat and Cowork.

- **Include it when you add things up.** When you add up spend, tokens, or messages for Chat and Cowork, include **Chat and Cowork unified** too. Otherwise your Chat and Cowork numbers will seem to drop as members move over. For the number of people, use the overall active users count rather than adding products together, since one person can be active in more than one.

### In the analytics dashboard

**A page of its own.** Admins who can view analytics will find a Chat and Cowork unified page under Apps. It shows daily active users.

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2719814921/59cd7abb6c99192d741223dd2016/f2fadd45-8cb0-49db-a9a2-c8f367f29c91)

**Across the dashboard.** You can pick "Chat and Cowork unified" in the Active users, Active members, Total spend, and Spend by model charts. The See all members table on the Overview page has a "Messages in Chat and Cowork unified" column. The Top connectors and Top skills cards don't include it yet.

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/2719816289/17e3ba22d470c32e8df9b3c20251/385c6be9-7019-451d-85f8-025a6e12a34c)

**Who sees it.** The page appears for every organization that can turn on the new unified Claude experience, whether or not it is on yet.

**Give it a day or two.** New activity can take up to two days to show up.

### In the APIs

**Your keys already work.** If you already use these APIs, your existing access keys work. If your scripts check responses against a fixed list of fields or products, add the new ones.

**Cost and Usage API.** Tokens and spend for the new unified Claude experience are reported under the product value `chat_cowork_unified`. You can filter to it with `products[]`. The `chat` and `cowork` values still work, and cover usage from members who didn't have the new unified Claude experience at the time.

**Analytics API.** Member, skill, and connector rows have a `chat_cowork_unified_metrics` object with two parts: `chat`, for chat activity, and `sessions`, for cloud sessions and the Cowork desktop app. Daily summaries add daily, weekly, and monthly active user counts for the new unified Claude experience, such as `chat_cowork_unified_daily_active_user_count`.

### What members see

Members with usage-based seats see their own usage of the new unified Claude experience on their usage page, listed as **Chat and Cowork unified**.

### Unified smart report and analytics chat

To learn how to create a smart report, refer to **[Get started with smart reports](https://support.claude.com/en/articles/16893491-get-started-with-smart-reports#h_85974ef359)**. When choosing products to run the report for, choose “Chat and Cowork unified” to run the report against the new unified Claude experience.

---

## Efficient mode for the new unified Claude experience

When on, org members can use only Sonnet and Haiku models in the new unified Claude experience, and new sessions start on Claude Sonnet 5.5 at low effort. Other products aren’t affected. As lower-cost models become available, Anthropic may update the default model and effort level to keep the best balance of performance and cost.

**How to access it:** Owners can turn it on for the whole org on the Models page, or for specific custom roles on each role's Models tab.

---

## Current limitations

1. **ZDR.** The new unified Claude experience isn't available to organizations with zero data retention. These organizations keep using chat and Cowork as they do today, and admins can't turn on **Chat and Cowork unified**.

2. **CMEK.** If your organization uses customer-managed encryption keys (CMEK), the new unified Claude experience is off until an Owner or Primary Owner turns it on. On February 1, 2027, it turns on by default unless an Owner or Primary Owner selects "Keep disabled" in **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)** before then. This date doesn't apply to organizations that also use a HIPAA-ready configuration or zero data retention (ZDR). Some features are off or work differently. Learn more in **[What CMEK covers on Claude Enterprise](https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-enterprise)**.