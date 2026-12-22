# Use Claude’s chat search and memory to build on previous context

You can prompt Claude to search through your previous conversations to find and reference relevant information in new chats. Claude can also remember context from your chats and carry it into new conversations and Cowork tasks. This article explains how chat search and memory work, what Claude does and doesn't remember, how to review and edit what's saved, and how to turn these features on or off.

## Search past chats with Claude

Searching past chats is available to users on paid plans (Pro, Max, Ultra, Team, and Enterprise plans) on the web, Claude Desktop, and Claude Mobile apps.

You can prompt Claude to search through your previous conversations to find relevant information across sessions and reference specific details when needed. Simply ask Claude to find what you discussed before, and it will pull together the appropriate context to keep your conversation flowing. These searches use Retrieval-Augmented Generation (RAG) and will appear as tool calls during your conversations.

## What Claude can search

You can prompt Claude to search conversations within these boundaries:

- All chats outside of projects.

- Individual project conversations (searches are limited to within each specific project).

Claude is designed not to search chats in which it has used your linked accounts in Personal Finance.

Claude Duet can search both your Claude Duet chats and your chats in Claude.

## Search and reference past chats

In most Team and Enterprise organizations created on or after December 8, 2026 (Pacific Time), **Search and reference chats** is on by default. If it's off for you, turn it on in **Settings > Your Claude** (or **Settings > Capabilities** on Claude Mobile). Then just ask Claude about your previous conversations naturally, such as:

- "What did we discuss about [topic]?"

- "Can you find our conversation about [subject]?"

- "Let's continue where we left off with [project]."

When Claude searches your previous chats, you will see this reflected in your current chat as a tool call.

## Can I prevent Claude from searching my past chats?

Yes, navigate to **Settings > Your Claude** (or **Settings > Memory** in the older Settings layout) and switch the toggle next to **Search and reference chats** off.

**Note:** This setting also controls whether Claude Duet can search your past chats. Learn more about **[getting started with Claude](https://support.claude.com/en/articles/17631495)**[**Duet**](https://support.claude.com/en/articles/17631495).

## Can I exclude a specific past chat from searches?

Incognito chats are available to all Claude users (Free, Pro, Max, Ultra, Team, and Enterprise plans). See **[Use incognito chats](https://support.claude.com/en/articles/12260368)** for more information.

When starting a new chat with Claude outside of a project, you'll see a ghost icon in the upper right corner of your screen.

Clicking the ghost icon will open an incognito chat, creating a temporary conversation that isn’t saved to your chat history. Claude won’t pull information from incognito chats when searching previous conversations.

**Important:** If you’re using an Enterprise or Team plan account, incognito chats are included in standard data exports and follow your organization's data retention policies.

---

## What is Claude's memory?

Claude can generate memory based on your chats. With the addition of memory, Claude transforms from a stateless chat interface into a knowledgeable collaborator that builds understanding over time.

Memory is on by default for Free, Pro, Max, and Ultra plans on the web, Claude Desktop, and Claude Mobile (update to the latest version of the app). On Team and Enterprise plans, owners control whether memory is available. In most organizations created on or after October 31, 2026 (Pacific Time), memory starts on for each member unless they've turned it off before with the same account. In older organizations, it's off for each member until they turn it on. On January 19, 2027, it turns on for members who haven't chosen a setting. To keep memory off for everyone, an owner can turn it off in **Organization settings > Capabilities** before then. If your organization uses custom data retention, this may not apply to you. For the exceptions, see **[Controls for Team and Enterprise plan owners](#h_0feedd3ca9)**. Memory is shared between Chat and Claude Cowork when Cowork runs in the cloud; Cowork sessions that run locally on your computer don't use memory.

## How does Claude’s memory work?

In addition to searching past chats, enabling Claude's memory feature adds several capabilities.

### How Claude stores memory

Claude saves memory as a set of individual topics as you chat, rather than summarizing conversations after they end. Mention that a deadline moved, and your next conversation already knows. Claude saves on its own, and you can also tell Claude to "remember this" to save something directly.

### How Claude finds relevant memory

When you send a message with memory on, Claude can automatically find the saved memory that's relevant and use it in its reply. There's nothing to set up, and your existing memory settings apply.

This is rolling out gradually on Pro, Max, and Ultra plans. It doesn't apply in projects, Cowork tasks, shared chats, incognito chats, or chats with memory turned off.

### How Claude reviews your memory

From time to time, Claude reviews your memory in the background on Pro, Max, and Ultra plans. It links related notes, merges duplicates, and moves outdated lines under a History heading in the same note.

Lines it removes are kept for up to 30 days and may be restored, then deleted. To ask for a restore, contact **[our support team](https://support.claude.com/en/articles/9015913-how-to-get-support)** within 14 days.

You can review and edit your memory any time in Settings. Pausing or resetting memory stops this, and the lines that are kept are usually deleted within a week.

As with other deleted data, copies can remain in our systems for up to 30 more days, or longer where the law or our safety policies require.

### Project memory

Each project has its own memory. While working in a project, Claude uses the project's memory alongside your memory from chats outside of projects, but not memory from other projects. New memory is saved to the project, and if you have memory turned on, Claude can reference it in chats outside of projects too. To keep a project's memory separate, turn off "Use account memory" under **Memory** on the project's page.

### One memory across chat, Claude Duet, and Claude Cowork

What Claude remembers from your chats is available when you hand it a task in Cowork in the cloud, and what comes up in a Cowork task carries back to chat. For example, ask Cowork to draft an update for your manager, and it already knows who that is and how they like updates written.

Claude Duet also uses and adds to your memory, so what Claude knows about you is there from your first message. It also keeps some working notes that don't appear in Settings.

To run a single chat or Cowork task without memory, open a new chat, click the “+” menu, and turn off "Memory." Claude won't use or add to your memory in that chat or task, and your other chats and tasks aren't affected. Your memory setting is set when the task starts and can't be changed later.

**Note:** Memory across Cowork and chat only works when Cowork runs in the cloud. It isn't available in Cowork sessions that run locally on your computer. Learn more about **[Cowork in the cloud](https://support.claude.com/en/articles/15520349-use-claude-cowork-on-web-desktop-and-mobile)**.

## Turn memory on or off for your account

**Note:** Members of Team and Enterprise plans can turn memory on or off for themselves unless it's turned off for their organization. On Enterprise plans, members whose role is set to Custom also need memory in one of their custom roles. For more information, see **[Controls for Team and Enterprise plan owners](#h_0feedd3ca9)**.

You can toggle Claude's memory on by navigating to **[Settings > Your Claude](https://claude.ai/settings/personalization)** (or **Settings > Memory** in the older Settings layout) and turning on **Generate memory from chats**.

If you want to disable Claude’s memory, click the toggle and you'll see two options:

- **Pause memory:** Claude keeps its existing memory, including sensitive topics if you have it turned on, but won't use memory or make new memories. Conversations while memory is paused won't be added to memory if you turn it back on. If you unpause memory, both your memory and sensitive topics memory will be on.

- **Reset memory:** Permanently deletes all memories including project memories. Chats that used these memories aren't deleted, and may still contain their text. Once you select this option and click "Reset memory," this cannot be undone. Upon re-enabling the feature, you’ll start from scratch and Claude will not have its previous memory, except in chats that still contain it.

## Turn off memory for a single chat

Turning off memory for a single chat is available on the web, Claude Desktop, and the latest version of Claude Mobile.

You can leave memory on for your account and still turn it off for one chat. Claude won't use what it remembers about you in that chat, and nothing from the chat is saved to memory. Unlike an incognito chat, the chat stays in your chat history and Claude can still find it when searching past chats from your other conversations.

You need to turn memory off before you send the first message. Once the chat starts, the setting can't be changed. To change it, start a new chat.

### On the web and Claude Desktop

1. Start a new chat.

2. Click "+" in the message box.

3. Click "Memory" to turn it off for this chat.

4. Send your first message.

After you send your first message, a crossed-out memory icon appears next to the chat title. Chats with memory on don't show an icon.

### On Claude Mobile

1. Start a new chat.

2. Tap "+" next to the message box.

3. Turn off the "Memory" switch and close the sheet. If you don't see the switch, tap “More” first.

4. Send your first message.

After you send your first message, the switch stays visible in the "+" menu (under “More” in some versions) but locked, so you can check a chat's settings at any time.

This works the same way in projects. A chat started with memory off in a project doesn't use your memory or the project's memory. If you want to start the chat in voice mode, turn memory off first, then tap the voice button.

**Note:** This option only turns memory off. If memory is already off for your account or your organization, or your plan doesn't include it, you won't see "Memory" in the "+" menu. It doesn't appear in incognito chats either.

## What Claude remembers

Claude remembers the everyday context that helps it work with you, such as:

- Your role, projects, and professional context

- The people and places in your work and life

- Communication preferences and working style

- Technical preferences and coding style

- Project details and ongoing work

​We apply safeguards and conduct evaluations to memory to help keep users safe.

### Sensitive topics in memory

By default, Claude does not store topics related to personal or sensitive subject matter, like your health, race, ethnicity, religious beliefs, politics, gender identity, and other similar areas.

If these are topics you'd rather not keep re-explaining, you can choose to include them. Turn on **Include sensitive topics in memory** in **Settings > Your Claude** (or **Settings > Memory** in the older Settings layout). You can also turn it on from the one-time notice Claude shows in chat the first time it declines to save a memory because it referenced a sensitive topic.

Once the setting is on:

- Claude saves sensitive topics going forward. Anything from before you turned it on isn't saved retroactively.

- Each time Claude saves something on one of these topics, a notice appears above the message box so you can review it or update your settings.

  - If you’re using Claude for iOS or Android, this notice will only appear if you’re on the latest version of the mobile app. If you’re using an older version of the mobile app, you will not see this notice, and Claude won't save the sensitive topic to its memory.

If you turn the setting off, choose "Reset sensitive topics" to delete what's already saved, or "Pause sensitive topics" to keep it and stop saving new ones.

**Important:** Some information is never saved to memory, even if you ask. This includes government ID numbers, criminal history, financial account numbers, and immigration status. Claude will let you know when it can't save something for this reason.

## What Claude doesn't remember

### Incognito chats

Incognito chats are available to all Claude users (Free, Pro, Max, Ultra, Team, and Enterprise plans).

When starting a chat with Claude outside of a project, you will see a ghost icon in the upper right corner of your screen; clicking this enables incognito chats. When this mode is switched on, Claude won’t remember your chats, so they won’t be saved to Claude’s memory or your chat history. Close your current incognito chat when you’re ready for Claude to start remembering your conversations again.

### Chats with memory turned off

If you turn off memory in the “+” menu when you start a new chat, Claude doesn't use memory in that chat, doesn’t search your past chats from it, and doesn’t save anything from it to memory. Unlike incognito chats, they stay in your chat history.

### Chats that used your linked accounts

Once Claude has used your linked accounts in Personal Finance in a chat, it's designed not to save anything from that chat to memory or search that chat later. Learn more in **[Use Personal Finance in Claude](https://support.claude.com/en/articles/18185620-use-personal-finance-with-claude)**.

---

## Data retention and privacy

- Claude updates memory as you chat.

- When a conversation is deleted, including under a retention period, memory entries generated from it aren’t removed, but you can delete individual memories while memory is on.

- When Claude uses something from your memory in a chat, that text becomes part of the chat. Editing, deleting, or resetting memory, or resetting sensitive topics, removes it from Claude's memory and from future chats, but not from chats where it was already used. To remove it from a chat, delete that chat. Deleted chats follow our usual retention periods, and stored copies of Claude's requests and replies in chats you rated can be kept longer, up to five years.

- Your saved memory is included in data exports.

- Enterprise data retention policies apply to chat search and incognito chats.

- On Team and Enterprise plans, if memory is on, Claude may use it to pick artifacts for you on Explore. Learn more in **[Use Explore to find and make your own artifacts](https://support.claude.com/en/articles/18944521)**.

**Important:** If your organization has set a custom data retention period that covers chats, it also applies to your memory, except project memory, while the new unified Claude experience is on for your organization. A memory entry that hasn’t been updated for longer than that period is deleted, and parts of an entry can be removed while the rest stays. This includes entries saved before the period was set, and it still applies while your memory is paused. Project memory is deleted when the project is deleted. As with chat, we may retain content flagged by our trust and safety systems or as required by law.

---

## User controls and visibility

You have several mechanisms for managing and overseeing Claude's memory.

### View and manage your memory

See what Claude remembers about you in **Settings > Your Claude** by selecting "Open" next to **Claude's memory** (or in **Settings > Memory** in the older Settings layout). Everything Claude remembers is listed under **Topics**, except for some working notes that Claude Duet keeps. To remove those, **[delete your Claude Duet data](https://support.claude.com/en/articles/17631495#h_74900eacac)**. Select any topic to read it, then use the edit icon to change it or select "Delete" to remove it. Fix something in one topic and the change applies to every conversation from then on.

You can also update memory directly from a chat. Tell Claude what you'd like it to remember, change, or forget, and the update applies to your next conversation. Text already used in a chat stays in that chat.

### Past chat citations

When Claude references previous conversations through search, you'll see citations linking back to the original chats, along with the option to delete specific conversations.

### Toggle search past chats and memory on/off

You maintain control over Claude’s ability to search past chats and use memory.  You can turn these features on and off again when needed in **Settings > Your Claude** (or **Settings > Memory** in the older Settings layout), or turn memory off for a single chat or task from the "+" menu before you send the first message.

### Importing your memory from other AI tools

You can now transfer your memory between Claude and other AI services. This feature lets you import memories from other AI assistants or export your Claude memory for backup or migration. This feature is experimental and still in active development, but for best practices, see this article: **[Importing and exporting your memory from Claude](https://support.claude.com/en/articles/12123587-importing-and-exporting-your-memory-from-claude)**.

---

## Controls for Team and Enterprise plan owners

Memory and sensitive topics are two separate controls for your organization. Owners control whether memory is available. In organizations created on or after October 31, 2026 (Pacific Time), memory starts on for each member unless they've turned it off before with the same account, and they can turn it off at any time. In older organizations, it's off for each member until they turn it on. If your organization was upgraded from another plan, what counts is when it was first created, not the date of the upgrade. In HIPAA-enabled organizations, organizations on Claude's government platforms, and Claude for Teachers organizations, memory doesn't start on. Each member can check their own setting in **[Settings > Your Claude](https://claude.ai/settings/personalization)** (see **[Turn memory on or off for your account](#h_c9b905eb3f)**).

### Organization-level memory controls

Owners and Primary Owners can turn memory on or off for the organization in **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**. This organization-wide setting is on by default. While it's on, individual users manage their own memory settings. Owners can't turn memory on for individual users.

Enabling memory doesn't enable sensitive topics, and even if you allow sensitive topics for your organization, nothing in those categories is saved until each user opts in themselves. Once a user has opted in, they control their own sensitive memories: they can view and delete individual entries, or turn sensitive topics off to stop saving new ones. Owners can't edit a user's individual memories, but organization data exports include them. Owners may be able to read, change, or delete the notes Claude keeps in Claude Duet and in some projects in the new version of projects.

When an owner turns memory off for the organization, Claude stops using and saving memory for all users, and users can’t turn it back on for themselves. This doesn’t apply to Claude products that have their own memory, like Claude Tag and Claude Science. Claude Duet also stops using its working notes, but they aren't deleted. Some projects also keep using their own project memory.

**Important:** Turning off memory at the organization level doesn’t delete existing memory entries. Claude can use them again if an owner turns memory back on. While memory is off, users can’t view or delete their entries in Settings.
​
If your organization has a custom data retention period that covers chats, it still applies while memory is off (see **[Data handling and compliance](#h_18ee9f188b)** below).

The new memory experience isn’t available to organizations with HIPAA or public-sector agreements. Organizations with a custom data retention period that covers chats get it only when the new unified Claude experience is on.

### Data handling and compliance

- **Memory entries** are stored with encryption at rest. When a conversation is deleted, including under a retention period, memory entries generated from it aren’t removed, but members can delete individual memories while memory is on.

- If your organization has a custom data retention period that covers chats, it also applies to current members’ memory, except project memory, while the new unified Claude experience is on for your organization. Project memory is deleted when the project is deleted, including under a data retention period that covers projects. For what custom data retention doesn’t cover, see “Data retention and deletion” in **[Set up and manage the new unified Claude experience](https://support.claude.com/en/articles/17444462-set-up-and-manage-the-new-unified-claude-experience-for-your-enterprise-organization#h_aeff3368a6)**.

- **Incognito chats** don't contribute to memory and aren't visible in members' chat histories, but they remain available to owners through data export and are subject to your data retention policies (retained for at least 30 days for safety purposes).

### Audit logging and data exports

- **Audit logging (Enterprise plans only):** The system logs when owners turn org-level memory controls on or off. Standard conversation access logging applies to memory entries. Individual member memory edits aren't logged.

- **Data exports:** Memory entries are included in standard conversation history exports. Turning memory off doesn't remove memory from data exports. Incognito chats are included in organizational data exports.

---

## Information for legacy memory users

**Important:** We've introduced an improved experience for memory from chats. If you see **Settings > Memory**, or a Generate memory from chats setting in **Settings > Your Claude** in the updated Settings layout, you're using the new memory experience and the sections above apply to you. The sections below only apply to people who have the legacy memory experience and see **Memory** in **Settings > Capabilities**, or a **Generate memory from chat history** setting in the updated Settings layout.

### Search past chats with Claude

Searching past chats is available to users on paid plans (Pro, Max, Ultra, Team, and Enterprise plans) on the web, Claude Desktop, and Claude Mobile apps.

You can prompt Claude to search through your previous conversations to find relevant information across sessions and reference specific details when needed. Simply ask Claude to find what you discussed before, and it will pull together the appropriate context to keep your conversation flowing. These searches use Retrieval-Augmented Generation (RAG) and will appear as tool calls during your conversations.

### What Claude can search

You can prompt Claude to search conversations within these boundaries:

- All chats outside of projects.

- Individual project conversations (searches are limited to within each specific project).

### Search and reference past chats

In most Team and Enterprise organizations created on or after December 8, 2026 (Pacific Time), **Search and reference chats** is on by default. If it's off for you, turn it on in **Settings > Your Claude** (or **Settings > Capabilities** on Claude Mobile). Then just ask Claude about your previous conversations naturally, such as:

- "What did we discuss about [topic]?"

- "Can you find our conversation about [subject]?"

- "Let's continue where we left off with [project]."

When Claude searches your previous chats, you will see this reflected in your current chat as a tool call.

### Can I prevent Claude from searching my past chats?

Yes, navigate to **Settings > Your Claude** (or **Settings > Capabilities** in the older Settings layout) and find the **Memory** section. Switch the toggle next to “Search and reference chats” off:

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/1719730889/3fafbf5ecaa0ae31d7d84a66229b/c25536c1-7433-4b94-a5e9-cd5acf97a4fd)

### Can I exclude a specific past chat from searches?

Incognito chats are available to all Claude users (Free, Pro, Max, Ultra, Team, and Enterprise plans). See **[Use incognito chats](https://support.claude.com/en/articles/12260368)** for more information.

When starting a new chat with Claude outside of a project, you'll see a ghost icon in the upper right corner of your screen:

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/1719730893/9549b21954e0070ceb6b85231fd5/88e59234-6fc2-4229-84fe-733b33efff26)

Clicking the ghost icon will open an incognito chat, creating a temporary conversation that isn’t saved to your chat history. Claude won’t pull information from incognito chats when searching previous conversations.

**Important:** If you’re using an Enterprise or Team plan account, incognito chats are included in standard data exports and follow your organization's data retention policies.

---

### What is Claude's memory?

A small number of Free, Pro, Max, Ultra, Team, and Enterprise users still use the legacy memory from chats experience. Memory applies to chats on the web, Claude Desktop, and Claude Mobile, and is not currently available for Cowork.

Claude can now generate memory based on your chat history. With the addition of memory, Claude transforms from a stateless chat interface into a knowledgeable collaborator that builds understanding over time.

### How does Claude’s memory work?

In addition to searching past chats, enabling Claude’s memory feature adds several capabilities.

**Memory summary**

Claude will automatically summarize your conversations and create a synthesis of key insights across your chat history (not including chats in projects). This synthesis is updated every 24 hours and provides context for every new standalone conversation.

**Project memory and summary**

Each project has its own separate memory space and dedicated project summary, so the context within each of your projects is focused, relevant, and separate from other projects or non-project chats.

### Enable Claude’s memory

**Note:** Members of Enterprise plans can only enable this feature individually when it’s enabled by an Owner for their organization. See **[Controls for Enterprise plan Owners](#h_18b0f4a7ce)** for more information.

You can toggle Claude's memory on by navigating to **Settings > Your Claude** (or **Settings > Capabilities** in the older Settings layout):

![](https://downloads.intercomcdn.com/i/o/lupk8zyo/1719730892/62f9f2b68d675a8e33393f06024f/89198978-192f-4c52-915d-5294b16f3fe1)

If you want to disable Claude’s memory, click the toggle to see two options:

- **Pause memory:** Claude keeps its existing memory but won’t use memory or make new memories. Conversations with Claude while memory is paused will not be summarized into its memory should you turn the feature back on.

- **Reset memory:** Permanently deletes all memories including project memories. Once you select this option and click “Reset memory,” this cannot be undone. Upon re-enabling the feature, you’ll start from scratch and Claude will not have its previous memory.

**Note:** Turning memory off also hides your monthly recap. Learn more about **[the monthly recap](https://support.claude.com/en/articles/15672559)**.

### What does Claude remember?

Claude focuses on work-related context that helps improve collaboration. You will see this information reflected in your memory or project summary:

- Your role, projects, and professional context

- Communication preferences and working style

- Technical preferences and coding style

- Project details and ongoing work

### What Claude doesn't remember

**Incognito chats**

Incognito chats are available to all Claude users (Free, Pro, Max, Ultra, Team, and Enterprise plans).

When starting a chat with Claude outside of a project, you will see a ghost icon in the upper right corner of your screen; clicking this enables incognito chats. When this mode is switched on, Claude won’t remember your chats, so they won’t be saved to Claude’s memory or your chat history. Close your current incognito chat when you’re ready for Claude to start remembering your conversations again.

---

### Data retention and privacy

All memory will be retained in accordance with existing chat data retention policies.

- Deleted conversations are removed from memory synthesis.

- Claude’s memory is updated within 24 hours when conversations are created, modified, or deleted.

- All memory data is included in data exports.

- Enterprise data retention policies apply to chat search and incognito chats.

---

### User controls and visibility

You have several mechanisms for managing and overseeing Claude's memory.

**View and manage your memory summary**

See exactly what Claude remembers about you by navigating to **Settings > Your Claude** and selecting "Open" or "Manage" next to **Claude's memory** (or, in the older Settings layout, **Settings > Capabilities** and clicking "View and manage memory"). The **Manage memory** modal displays everything Claude remembers about you. In addition to asking Claude to edit the existing summary, you can also tell Claude what you want it to remember. To add custom instructions to Claude’s memory, click the pencil icon in the lower left corner of the summary.

You can also update your memory summary directly from your chats. Simply tell Claude what you'd like it to remember, and it will update your memory summary without needing to leave the conversation. Any edits made in this way will immediately apply to your next conversation, so you don’t need to wait for the daily synthesis to run.

**Past chat citations**

When Claude references previous conversations through search, you'll see citations linking back to the original chats, along with the option to delete specific conversations.

**Toggle search past chats and memory on/off**

You maintain control over Claude’s ability to search past chats and use memory – you can always disable these features and enable them again when needed in **Settings > Your Claude** (or **Settings > Capabilities** in the older Settings layout).

**Importing your memory from other AI tools**

You can now transfer your memory between Claude and other AI services. This feature lets you import memories from other AI assistants or export your Claude memory for backup or migration. This feature is experimental and still in active development, but for best practices, see this article: **[Importing and exporting your memory from Claude](https://support.claude.com/en/articles/12123587-importing-and-exporting-your-memory-from-claude)**. Memory imports aren't currently available for Enterprise plans on the legacy memory experience.

---

### Controls for Team and Enterprise plan owners

Team and Enterprise plan Owners and Primary Owners have specific controls for managing memory features across their organizations.

**Organization-level memory controls**

The organization-wide **Generate memory from chat history** toggle is enabled by default. When enabled, individual users can manage their own memory settings. Owners can disable the memory summary feature for their entire organization in **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**. When an owner disables it, Claude stops using and generating memory for all users, and individual users cannot turn it back on for themselves. This does not apply to Claude products that have their own memory, like Claude Tag and Claude Science.

**Important:** Disabling Claude’s memory at the organization level does not delete existing memory synthesis data. Claude can use it again if an owner re-enables memory.

**Data handling and compliance**

- **Chat summaries** are stored alongside conversation data and follow your organization's existing data retention policies. When a conversation is deleted, its summary is also deleted.

- **Memory synthesis** is stored with encryption at rest and is tied to underlying conversations. As conversations are deleted, or expire under a custom data retention period on Enterprise plans, the synthesis updates accordingly.

- **Incognito chats** don't contribute to memory and aren't visible in users' chat histories, but they remain available to owners through data export features and are subject to your existing data retention policies (retained for at least 30 days for safety purposes).

**Audit logging and data exports**

- **Audit logging (Enterprise plans only):** The system logs when org-level memory toggles are enabled or disabled by owners. Standard conversation access logging applies to memory synthesis. Individual user memory edits are not logged.

- **Data exports:** Memory synthesis and chat summaries are included in standard conversation history exports. Turning memory off doesn't remove memory from data exports. Incognito chats are included in organizational data exports. All exported chat summaries remain tied to their source conversations.

**Important:** All memory will be retained and exportable by admins in accordance with your organization's data retention policies.