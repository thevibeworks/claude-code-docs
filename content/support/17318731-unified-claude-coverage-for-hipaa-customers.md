# Unified Claude Coverage for HIPAA customers

The unified HIPAA configuration is an organization setting on Enterprise plans. It includes chat, Claude Code, and Claude Cowork on members' computers, and several cloud features, and your Business Associate Agreement (BAA) with Anthropic can cover them under one configuration. This article is for the Primary Owner, who applies the configuration, and for Owners who help prepare for it.

"HIPAA-ready" means the product is configured to support your HIPAA obligations under the BAA. Compliance remains your organization's responsibility.

## Find your path

Start here:

- **[What the unified HIPAA configuration is](#h_02e6b6fe31)**

- **[Compare the configurations](#h_d7ce2e58e2)**

Choose where your organization is today:

- **[We use HIPAA for chat only](#h_8fa7e371d8)**

- **[We use HIPAA for Claude Code and Cowork (local mode)](#h_0661d987dc)**

- **[We haven't enabled HIPAA](#h_931ca6916f)**

- **[We have ZDR for Claude Code](#h_4ba8fc7e17)**

Then:

- **[Check what's covered, and what isn't](#h_4ac1002022)**

- **[Apply the configuration](#h_bb86e1da33)**

- **[Turn features on](#h_0b64169fca)**

- **[Confirm the configuration and manage data](#h_37d57d42d5)**

---

## What the unified HIPAA configuration is

The unified HIPAA configuration includes:

- Chat

- Claude Code (local mode): Claude Code in the terminal and in the Code tab of Claude Desktop

- Cowork (local mode): Cowork in Claude Desktop

- Unified Claude, which combines chat and Cowork in one experience

- Claude Code cloud sessions, such as Claude Code on the web

- Scheduled tasks that run in the cloud

- Remote Control

Know these points before you start:

- **Applying it doesn't turn any cloud feature on.** Your BAA covers unified Claude, cloud sessions, cloud scheduled tasks, and Remote Control only after the configuration is applied and an Owner has the feature turned on.

- **It applies to your whole organization, and you can't undo it.** Some settings turn off, and your earlier settings aren't restored automatically.

- **It doesn't cover every feature.** Cowork in the cloud, for example, isn't included. See **[Check what's covered](#h_4ac1002022)**.

- **Two names sound alike.** "Unified Claude" is a product experience. The "unified HIPAA configuration" is the organization setting that this article describes. You can have the configuration without turning on unified Claude.

Only the Primary Owner can apply the configuration. If **Apply** is grayed out and tells you to contact Anthropic Support, your organization can't apply it on its own.

---

## Compare the configurations

An organization that has enabled HIPAA has one of these configurations. "Covered" means your BAA covers the feature once it's on, on the conditions in **[Check what's covered](#h_4ac1002022)**.

| **Feature**                  | **Chat only**                                       | **Claude Code and Cowork (local mode)** | **Unified**     |
| ---------------------------- | --------------------------------------------------- | --------------------------------------- | --------------- |
| Chat                         | ✅ Covered                                           | ✅ Covered                               | ✅ Covered       |
| Claude Code (local mode)     | ⚠️ Not covered, unless you have ZDR for Claude Code | ✅ Covered                               | ✅ Covered       |
| Cowork (local mode)          | ⚠️ Not covered                                      | ✅ Covered                               | ✅ Covered       |
| Unified Claude               | ❌ Not available                                     | ❌ Not available                         | ✅ Covered       |
| Claude Code cloud sessions   | ⚠️ Not covered                                      | ❌ Not available                         | ✅ Covered       |
| Scheduled tasks in the cloud | ⚠️ Not covered                                      | ❌ Not available                         | ✅ Covered       |
| Remote Control               | ⚠️ Not covered                                      | ❌ Not available                         | ✅ Covered       |
| Cowork in the cloud          | ⚠️ Not covered                                      | ❌ Not available                         | ❌ Not available |

What changes depends on where your organization starts:

| **Where you start**                 | **What changes**                                                                                                                             |
| ----------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- |
| Chat only                           | **Most changes.** Many settings turn off, and some features become unavailable.                                                              |
| Claude Code and Cowork (local mode) | **Fewest changes.** Some settings turn off. No feature you can use today becomes unavailable.                                                |
| HIPAA not enabled                   | **Most changes.** Everything in the chat-only path, plus the limits that come with enabling HIPAA.                                           |
| ZDR for Claude Code                 | **Extra step.** Contact your account team to enable **Apply**. The chat-only changes apply, and ZDR turns off automatically after you apply. |

---

## Move from chat only

Use this section if your organization has enabled HIPAA but hasn't applied a HIPAA configuration to Claude Code and Cowork. You move in one step. These changes affect chat too, where chat uses the same setting.

### What turns off

An Owner can turn these back on. Turning a feature on doesn't change whether your BAA covers it. Pages are in **Organization settings**.

| **What turns off**                                                                                                                          | **Where an Owner turns it back on**                                                                    |
| ------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------ |
| Connectors whose terms no Owner has accepted. Their tool permissions change to **Blocked**                                                  | **Connectors**, one connector at a time. Accept the terms, then set tool permissions again             |
| The built-in GitHub integration, even if an Owner accepted its terms                                                                        | **Connectors**                                                                                         |
| Desktop extensions whose terms no Owner has accepted. They're removed from the allowlist                                                    | **Connectors** > **Desktop extension allowlist**. Add each one again                                   |
| "Always allow" for connector tools that make changes, in Cowork, unified Claude, and cloud sessions                                         | **Capabilities** > **Tool approvals**                                                                  |
| Network egress, unless an Owner accepted its terms. Your domain list is kept                                                                | **Capabilities** > **Code execution**                                                                  |
| Code execution and file creation                                                                                                            | **Capabilities** > **Code execution**                                                                  |
| Cowork (local mode)                                                                                                                         | **Cowork**                                                                                             |
| "Automatically approve" mode                                                                                                                | **Capabilities** > **Tool approvals**                                                                  |
| The Code tab in Claude Desktop                                                                                                              | **Claude Code** > **Desktop**                                                                          |
| Dynamic workflows                                                                                                                           | **Claude Code** > **Dynamic workflows**                                                                |
| Skills, skill creation, and skill sharing                                                                                                   | **Plugins & skills** > **Policy**                                                                      |
| Plugins that your organization distributes                                                                                                  | **Plugins**. Distribute each one again                                                                 |
| Claude in Chrome                                                                                                                            | **Claude in Chrome**                                                                                   |
| Inference hooks. **Requests aren't inspected while hooks are off**                                                                          | **Data and privacy** > **Inference hooks**. Turn on hooks, then **Enforce verdicts**                   |
| Artifacts, including existing ones. They aren't deleted                                                                                     | **Artifacts**. Accept the notice again                                                                 |
| Ask your org and interactive content                                                                                                        | **Capabilities** > **Data sources**                                                                    |
| Connectors in artifacts<br>Right now, new artifacts can't use connectors in organizations with HIPAA enabled, even when this setting is on. | **Capabilities** > **Visuals**                                                                         |
| Claude for Microsoft 365: "Let Claude work across apps"                                                                                     | **Office Agents**                                                                                      |
| Claude Design and Claude Science                                                                                                            | Each product's own page                                                                                |
| Cloud session sharing and Computer access                                                                                                   | Sharing: **Data and privacy** > **Sharing**<br>Computer access: **Capabilities** > **Remote sessions** |

Members also need to approve their local scheduled tasks again.

**Cloud features that are already on:** Cloud sessions, Remote Control, and cloud scheduled tasks stay on only if they were already on and available to your members. If one was off, or never set, it's off after you apply. Remote Control stays on only if cloud sessions do. Unified Claude starts off.

### What becomes unavailable

No setting turns these on after you apply:

- Cowork in the cloud, and Dispatch

- Claude Code Review, Claude Security, and Claude Tag

- Self-hosted environments and MCP tunnels, including existing tunnels

- Web fetch in Claude Code. Web fetch in Cowork is already unavailable

- The built-in browser, and "Skip all approvals" mode

- Claude Code usage and GitHub analytics, and Channels

- The plugin directory, team memory, and memory sync in Claude Code, and export of Cowork and local sessions

Chat, web search, and Research keep working. Projects in chat keep working only while **Chat and Cowork unified** is off. Claude Code in the terminal stays available, with the limits above.

### Do these first

1. Record which settings are on, and each connector's tool permissions.

2. In GitHub, remove any required Claude Code Review check. Otherwise, pull requests that need it can't merge.

3. Plan how to replace MCP tunnels, and who turns inference hooks back on right away.

4. Ask members to save work from Cowork in the cloud. They can't open it after you apply.

5. Ask members to back up local work. Their computers can permanently delete Code tab sessions, Cowork (local mode) tasks, and Claude Code transcripts and prompt history that have been idle for 30 days, or for the cleanup period you set. This can start within minutes of the app next opening.

6. Ask your IT team to update Claude Code and Claude Desktop and prepare members' computers. Older versions stop working. See **[Set up Claude Code (local mode) for a HIPAA-ready organization](https://code.claude.com/docs/en/hipaa-setup)**.

Next: **[Apply the configuration](#h_bb86e1da33)**.

---

## Move from Claude Code and Cowork (local mode)

Use this section if your organization already has the HIPAA configuration for Claude Code (local mode) and Cowork (local mode). You keep that coverage, and no feature you can use today becomes unavailable.

### What turns off

These settings turn off if they're on today. An Owner can turn them back on in **Organization settings**.

| **What turns off**                                                                         | **Where an Owner turns it back on**                                                        |
| ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ |
| Network egress, unless an Owner accepted its terms. Your domain list is kept               | **Capabilities** > **Code execution**                                                      |
| The built-in GitHub integration, even if an Owner accepted its terms                       | **Connectors**                                                                             |
| "Always allow" for connector tools that make changes                                       | **Capabilities** > **Tool approvals**                                                      |
| Connectors whose terms no Owner has accepted. Their tool permissions change to **Blocked** | **Connectors**, one connector at a time. Accept the terms, then set tool permissions again |

### What stays the same

- Cowork (local mode), code execution, Skills, and Claude in Chrome stay as you've set them. The Code tab in Claude Desktop can turn off when you apply, so have an Owner check the Desktop toggle in **Organization settings > Claude Code** afterward.

- Features that are unavailable today stay unavailable, except the four newly covered features: unified Claude, cloud sessions, cloud scheduled tasks, and Remote Control. They start off until an Owner turns them on. Cloud session sharing also starts off until an Owner turns on **Share cloud sessions** in **Data and privacy**.

- The move itself doesn't delete local work. The cleanup that already runs on members' computers continues.

### Do these first

1. Record which of the settings above are on, and each connector's tool permissions.

2. Review your own network policy before you turn network egress or GitHub back on. Both can open an outbound path from cloud sessions.

3. Tell members what will turn off, and when.

4. Read the local Cowork note in **[Turn features on](#h_0b64169fca)** before you turn on unified Claude.

Next: **[Apply the configuration](#h_bb86e1da33)**.

---

## Enable HIPAA for the first time

Use this section if your organization hasn’t enabled unified HIPAA. When the Primary Owner enables unified HIPAA, the unified HIPAA configuration is applied in the same step. Enabling HIPAA for chat only does not confer coverage for unified Claude, please review your settings to configure the correct coverage. For eligibility and steps, see **[HIPAA-ready Enterprise plans](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans)**.

Everything in **[Move from chat only](#h_8fa7e371d8)** applies, with these differences:

- **Connectors and extensions:** All connectors, built-in integrations, and desktop extensions turn off, and some default connectors are removed. Network egress also turns off.

- **Cloud features:** Cloud sessions, Remote Control, and cloud scheduled tasks turn off, even if they were on. Only unified Claude can stay on, with code execution, if members could already use it.

- **Also unavailable:** Computer use, feedback, ratings and surveys, sharing chats outside your organization, and some other features.

Enabling HIPAA can't be undone from organization settings. Before you enable it, download and review the BAA and the Implementation Guide, and follow the steps in **[Do these first](#h_b88fe29411)**. Also ask members to save any files they need from chats, Cowork tasks, and Claude Code cloud sessions. Some of those files may not be available afterward.

---

## Move from zero data retention (ZDR) for Claude Code

Use this section if your organization has ZDR for Claude Code. If you want to keep your existing access through ZDR, don't apply the configuration. With ZDR, your BAA covers Claude Code (local mode) through ZDR. It doesn't cover Cowork, unified Claude, cloud sessions, cloud scheduled tasks, or Remote Control.

The configuration replaces ZDR for Claude Code. "Apply" is grayed out until your Anthropic account team enables it, so contact them to get started. After you apply, Anthropic turns ZDR off automatically, usually about an hour later, and cloud features stay unavailable until then. You can't undo this.

When you switch:

- The changes in **[Move from chat only](#h_8fa7e371d8)** apply. If you haven't enabled HIPAA, the changes in **[Enable HIPAA for the first time](#h_931ca6916f)** apply too.

- Once ZDR is removed, Anthropic keeps Claude Code data under standard retention, as it does for your chat data.

---

## Check what's covered

These tables apply after the unified HIPAA configuration is applied. Process protected health information (PHI) only with features marked ✅. The Implementation Guide for HIPAA Entities on the **[Anthropic Trust Center](https://trust.anthropic.com/resources)** is the authoritative list. For more detail, see **[Business Associate Agreements (BAA) for Commercial Customers](https://support.claude.com/en/articles/8114513-business-associate-agreements-baa-for-commercial-customers)**.

### ✅ Covered

Coverage depends on the version of your BAA. Chat and Cowork (local mode) need a BAA accepted after December 2, 2025.

| **Feature**                                     | **Covered when**                                                                                                            |
| ----------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| Chat, including voice, web search, and Research | HIPAA is enabled                                                                                                            |
| Projects in chat                                | Used in chat                                                                                                                |
| Artifacts in chat                               | Only legacy artifacts created in a chat. New artifacts aren't covered                                                       |
| File creation and code execution                | An Owner has it on. Network access and external websites aren't covered                                                     |
| Claude Code in the terminal                     | Members sign in with their Claude Enterprise account, and Claude Code connects directly to Anthropic                        |
| Claude Code in the Code tab (local sessions)    | An Owner has **Desktop** on                                                                                                 |
| Cowork (local mode)                             | An Owner has Cowork on                                                                                                      |
| Unified Claude                                  | An Owner has **Chat and Cowork unified** on                                                                                 |
| Claude Code cloud sessions                      | An Owner has cloud sessions on                                                                                              |
| Scheduled tasks in the cloud                    | An Owner has them on, after unified Claude                                                                                  |
| Remote Control                                  | An Owner has it on                                                                                                          |
| Skills                                          | An Owner has Skills on. Only storage of skill files is covered, not actions that skills drive. Don't put PHI in skill names |
| Inference hooks                                 | An Owner has set them up. The endpoint that receives requests isn't covered                                                 |
| Compliance API                                  | Covered for chat, local session, and cloud session records                                                                  |

### ⚠️ Available but not covered

Keep PHI out of these features, even after an Owner turns them on:

- Connectors and MCP servers, including the GitHub integration, and Ask your org. An Owner must accept the terms for each connector managed in organization settings before members can use it. *Accepting the terms doesn't add BAA coverage.*

- Plugins, desktop extensions, and Claude in Chrome

- Network access from code execution or cloud sessions, and external websites

- New artifacts, Claude for Microsoft 365, Claude Design, and Claude Science

- Claude Code extensions for VS Code and JetBrains

- Claude Code or Cowork through a cloud provider, or Claude Code through an LLM gateway or custom base URL

- Claude Code with a Claude Console API key, unless that Console organization has ZDR

- Computer access

- Any other beta or research preview feature that isn't marked ✅ above

### ❌ Not available

No setting turns these on:

- Web fetch, including in cloud sessions

- Cowork in the cloud, and Dispatch

- Claude Tag, Claude Code Review, and Claude Security

- Self-hosted environments and MCP tunnels

- Computer use, the built-in browser, and "Skip all approvals" mode

- The new version of projects (beta). Classic projects in chat stay covered

- The plugin directory, Channels, and Claude Code usage analytics

- Sharing artifacts outside your organization, session export, and feedback

---

## Apply the configuration

Use these steps if you're moving from chat only or from Claude Code and Cowork (local mode). You must be the Primary Owner and have a verified email address. Choose a quiet time, and keep an Owner available afterward to turn features back on.

**Warning:** Settings start turning off as soon as you confirm. You can't undo this, and earlier settings aren't restored automatically.

1. Sign in to Claude as the Primary Owner and go to **[Organization settings](https://claude.ai/admin-settings/data-privacy-controls)**[> **Data and privacy**](https://claude.ai/admin-settings/data-privacy-controls).

2. Find **Unified HIPAA configuration** and select **Apply unified HIPAA configuration**.

3. Review what changes. Download the Implementation Guide, and the BAA if your organization has none on file. Have your legal and compliance teams review both.

4. Select **Apply unified HIPAA configuration**. This accepts Anthropic's updated BAA.

5. Check which features are on. *Wait one hour before you turn on any cloud feature.*

Sessions and scheduled runs that started before, or just after, you apply aren't stopped. They can keep their earlier network access.

If the button is grayed out, check that you're the Primary Owner and that your email address is verified. If it's still grayed out, follow the message next to it, or contact your account team if you have one.

---

## Turn features on

Turn on only what your policies allow. To restore a setting that turned off, use the table for your path. For new cloud features, wait one hour after you apply, then use this order. If you use custom roles, also check that each role includes the feature.

1. **Unified Claude:** Go to **[Organization settings](https://claude.ai/admin-settings/capabilities)**[> **Capabilities**](https://claude.ai/admin-settings/capabilities). Make sure chat and code execution are on, then turn on **Chat and Cowork unified**. If members rely on projects, leave this off for now. While it's on, Claude can't use a project's instructions or files in chats. If it's already on, ask members to download any files they need from their chats and tasks before you turn it off. While it's off, those chats are read-only and cloud tasks are hidden. Files kept only in a chat or task are deleted about 30 days after it started.

2. **Cloud sessions and Remote Control:** Go to **[Organization settings](https://claude.ai/admin-settings/claude-code)**[> **Claude Code**](https://claude.ai/admin-settings/claude-code). Turn on cloud sessions before Remote Control.

3. **Scheduled tasks:** Go to **[Organization settings](https://claude.ai/admin-settings/capabilities)**[> **Capabilities**](https://claude.ai/admin-settings/capabilities) > **Remote sessions**. Turn on unified Claude first, or cloud tasks created in chat or Cowork fail. Existing Claude Code routines start running again by themselves when you turn scheduled tasks on. Members can only see them once scheduled tasks is on, so review them right after you turn it on. Some organizations see **Routines** instead of **Scheduled tasks**.

4. **Network access and GitHub:** Review your own network policy first. Both can open an outbound path from cloud sessions, and your BAA doesn't cover data that leaves through them.

**Important:** After unified Claude is on for a member, their new tasks run in the cloud, and they can't start a new Cowork (local mode) task. To keep some members on Cowork (local mode), give them a custom role without unified Claude.

---

## Confirm the configuration and manage data

### Confirm it's applied

Keep PHI out of newly covered features until all the checks that apply pass:

- **Organization settings:** **Data and privacy** shows that the unified HIPAA configuration is applied. If your organization was already on Claude Code and Cowork (local mode), an older HIPAA label doesn't confirm the move.

- **Cloud features:** At least one hour has passed, and an Owner has turned on the feature you plan to use.

- **Claude Code (local mode):** After a restart, `/status` lists **HIPAA** on the **Organization configuration** line.

- **Claude Desktop:** After a restart, the title bar shows a **HIPAA configured** label. On a Mac, open the sidebar to see it.

The Claude Code and Claude Desktop checks confirm local coverage only. They don't confirm that the unified HIPAA configuration is applied.

### Manage local data

Claude Code (local mode) and Cowork (local mode) store session data on members' computers. Securing and deleting that data is your organization's responsibility. Automatic cleanup runs only when a member opens the app. Keep full-disk encryption on, and wipe a computer when a member leaves.

### Monitor sessions

- **Compliance API:** Reads chat activity, and local Claude Code and Cowork sessions for up to 30 days, or for your retention period if it's shorter. It must be on for your organization. Claude Code sessions aren't captured while you have ZDR for Claude Code. The Compliance API also reads cloud sessions.

- **Audit logs:** Record administrative changes, such as applying the configuration. They don't include session content.

- **OpenTelemetry:** Sends local Claude Code and Cowork events to your own tools. Exported data isn't covered. By default, Cowork events include prompts, responses, and tool inputs, which may contain PHI. Your IT team can turn this content off on each computer.

---

## Get help

For questions about your BAA, the Implementation Guide, or the configuration, contact your Anthropic account team. If you don't have one, contact **[our support team](https://support.claude.com/en/articles/9015913-how-to-get-support)**. Don't include PHI in a support request.