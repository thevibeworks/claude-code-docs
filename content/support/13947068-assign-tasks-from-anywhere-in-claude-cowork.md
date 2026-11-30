# Assign tasks from anywhere in Claude Cowork

**Important:** Dispatch is being retired. It turns off for accounts in stages, and you'll see a notice in Dispatch seven days before it turns off for your account. You can keep using Dispatch until it turns off. Your memory and chats don't move unless you choose to move them. To keep your memory and chats, see **[Save your Dispatch data and choose where to work next](#h_200467ec94)** below.

Claude Cowork gives you one continuous conversation with Claude that you can reach from your phone or your desktop. With Dispatch, you can message Claude from your phone and have it work on your desktop computer, using your local files, connectors, plugins, and apps, then come back to the finished work.

Dispatch runs your tasks on your desktop, so your computer needs to be awake and the Claude Desktop app open while Claude works. This is different from a cloud session, which runs on Anthropic's servers and keeps working even when your computer is off. For where Cowork runs on each surface, see **[Use Claude Cowork on web, desktop, and mobile](https://support.claude.com/en/articles/15520349)**.

## Availability

Dispatch is in limited beta on some Pro, Max, Ultra, and Team plans, and it isn't available to new users. Dispatch isn't available to organizations with the HIPAA configuration applied to Claude Code (local mode) and Cowork (local mode). If you already use Dispatch, you can keep using it until it turns off for your account, and this article applies until then. It requires both the Claude Desktop app and the Claude mobile app. If you don't see Dispatch in the Cowork side panel, use Cowork in the cloud instead.

The new Claude experience, which combines chat and Cowork, is rolling out to Pro, Max, and Ultra plans. On Team and Enterprise plans, it's available where **Chat and Cowork unified** is turned on. If your message box no longer shows "Chat" and "Cowork" options, you have the new experience, and some steps in this article may look different. Learn more in **[Claude Cowork and chat are one Claude](https://support.claude.com/en/articles/16761823)**.

---

## Save your Dispatch data and choose where to work next

Dispatch turns off in stages, so your account may turn off earlier or later than someone else's. On the web and in Claude Mobile, the notice points you to Claude Desktop, where you can keep your memory and chats.

### Keep your memory and chats

Your memory and chats don't move unless you choose to move them. Once your notice appears, you can copy your Dispatch data to a project, download it, or do both, depending on your plan and your organization's restrictions. Neither option changes or deletes the data in Dispatch.

To copy or download Dispatch data:

1. Open Claude Desktop on the computer you used with Dispatch, and sign in to the same Claude account.

2. Find the notice in Dispatch, or go to **Settings > Desktop app** and find the **Dispatch is going away** card.

3. Click "Copy to project" or "Download files."

Both options keep the same three things: your Dispatch memory, your chat history, and a list of your scheduled tasks.

- **Copy to project (Pro, Max, and Ultra plans):** Creates a private project called "Claude Dispatch." This uploads the data from your computer to your Claude account. You don't need to have the new version of projects already. Copying turns it on for you, which can take a few minutes.

- **Download files (all plans, except organizations with the HIPAA configuration applied):** Saves a zip file to your Downloads folder.

On Team, Enterprise, and Free plans, and for accounts with zero data retention or other compliance restrictions, only "Download files" is available. Organizations with the HIPAA configuration applied can't use either option.

Both options stay in **Settings > Desktop app** for at least 30 days after your notice appears.

### What happens when you copy to a project

- **Memory:** Your preferences, your ongoing work, and the notes Claude kept are copied into the project's memory and its Library. A note over 100 KB goes to the Library only.

- **Chat history:** Your chat history is added to the project's Library as a file that Claude can read, so you can continue where you left off. Very long chats keep the newest messages, up to 20 MiB when you copy and 64 MiB when you download.

- **Scheduled tasks:** A file lists what each task does, when it runs, and which folders it uses. One-time tasks aren't listed. The file is only a list, so it doesn't run the tasks.

## Where your data stays

After these options are removed, the Dispatch files on your computer stay there, but you can't copy or download them from Claude Desktop.

To find them, open ~/Library/Application Support/Claude on macOS or ~/.config/Claude on Linux, and then open the local-agent-mode-sessions folder. On Windows, search for local-agent-mode-sessions. Inside that folder, open the folder named with your account ID, then the one named with your organization ID, then agent. Your memory notes are in memory, and your chat logs are raw files in folders that start with local_ditto_. Copy the files out instead of moving or deleting them. Your list of scheduled tasks usually isn't in this folder.

### What stops when Dispatch turns off

- You can't send messages to Dispatch or pair a new phone.

- Dispatch notifications stop.

- Scheduled tasks you created in Dispatch that are still on your computer stop running when Dispatch turns off for your account. Tasks that already moved to the cloud keep running, so check your scheduled tasks before you set one up again. Learn more in **[Schedule recurring tasks in Claude Cowork](https://support.claude.com/en/articles/13854387)**.

- Dispatch no longer appears in Claude Desktop or on the web.

- In Claude Mobile, the Dispatch tab becomes read-only if you have chat history. You can read past chats there for now, so save what you want to keep.

### Where to work next

- **Projects (beta):** The new version of projects is rolling out gradually. If you have it, start a project to continue your work. You can message Claude from your phone, and Claude can work with files on your computer while it's awake and connected. To use your files, connect a folder on your computer, then ask Claude to run a thread there. Learn more in **[What are projects?](https://support.claude.com/en/articles/9517075-what-are-projects#h_e9fb2a161e)**

- **Cowork in the cloud:** Start a task on the web, in Claude Desktop, or in Claude Mobile, and Claude keeps working even when your computer is off. Each task is its own session. Tasks that use files, apps, or a browser on your computer need Claude Desktop open. When you start a task in Claude Mobile, you can choose your computer under "Devices," and Claude asks before using a folder. Your computer must be awake with Claude Desktop open. On Team and Enterprise plans, Computer access (also called Remote control) must also be turned on for your organization. Organizations with the HIPAA configuration applied can't use Cowork in the cloud. Learn more in **[Use Claude Cowork on web, desktop, and mobile](https://support.claude.com/en/articles/15520349)**.

- **Claude Code:** Remote Control for Claude Code isn't affected by this change.

**Note:** Projects and Cowork don't match Dispatch feature for feature.

---

## Requirements

To use this capability, you need:

- The most recent version of the **Claude Desktop app** installed and running on your computer (macOS, Windows x64, or Linux). Your computer must be awake and the app must be open for Claude to work on tasks. Download or update at **[claude.com/download](https://claude.com/download)**.

- The most recent version of the **Claude mobile app** installed on your phone. Existing mobile app users will need to update to the latest version before using this capability.

- **A plan that already has Dispatch**.

- **An active internet connection** on both devices.

---

## How it works

Instead of starting a new session for each task, you have a single persistent thread with Claude. This thread doesn't reset. Claude retains context from previous tasks, so you can pick up where you left off.

Message Claude from your phone on the way to work, then follow up from your desktop when you sit down. It's the same conversation, same context, wherever you reach it.

When you assign a task, Claude figures out what kind of work is needed and spins up the right session. Development tasks run in Claude Code; knowledge work runs in Cowork. These sessions appear in their respective sidebars. You can click into any session for details, or wait for the result in the thread.

Claude messages you the outcome (a spreadsheet, a memo, a comparison table, a pull request) rather than showing you every step of the process. You'll get a push notification on your phone when a task is done or when Claude needs your go-ahead.

---

## What you can do

From your phone, you can hand Claude tasks that use everything on your desktop, including things you can't open on your phone. For example:

- Ask Claude to pull data from a local spreadsheet and compile a summary report.

- Have Claude search your Slack messages and email, then draft a briefing document.

- Request a formatted presentation built from files in your Google Drive.

- Tell Claude to organize or process files in a specific folder on your computer.

Claude uses the same connectors, plugins, and file access you've already configured in Cowork. You don't need to set anything up separately for mobile.

### Retrieve files and outputs

When Claude finishes a task that produces a file, you can access it directly from mobile or find it on your desktop at the location Claude specifies.

### Memory

Claude remembers what you've worked on and learns how you work. Context carries across sessions, so you don't have to re-explain your preferences, your projects, or how you like things done.

You control what Claude remembers. You can view, edit, and delete your memory at any time.

### Scheduled tasks

You can set up tasks that Claude runs automatically on a schedule. Tell Claude once to check your email every morning, pull your metrics every week, or compile a Friday report, and it handles it from there without being asked again.

For more on setting up and managing scheduled tasks, see **[Schedule recurring tasks in Cowork](https://support.claude.com/en/articles/13854387-schedule-recurring-tasks-in-cowork)**.

### Computer use

Claude can use the apps on your computer to complete tasks you assign through Dispatch. If you ask Claude to update a spreadsheet in Excel, navigate an internal dashboard, or run your dev tools, Claude can work directly with those apps on your desktop.

For details on how computer use works, permissions, and safety guidance, see **[Let Claude use your computer in Cowork](https://support.claude.com/en/articles/14128542-computer-use-safety)**.

**Note:** Computer use isn't available in the Linux beta. On a Linux desktop, Dispatch still works with your files, connectors, and plugins, but it can't drive desktop apps through computer use.

---

## Safety considerations

From your phone, you can now access everything on your desktop through Claude—including files, connectors, any plugins you've installed, and your apps through computer use.

Giving a mobile AI agent remote control of a desktop AI agent creates a chain where instructions from your phone can trigger real actions on your computer: reading, moving, or deleting local files, interacting with connected services, controlling your browser, and using your desktop apps. This is powerful, but it also means mistakes (or malicious content the model encounters along the way) can have real consequences. A manipulated instruction, an unexpected command, or a phishing link opened in your browser could cascade into actions that are difficult or impossible to undo.

While you use Dispatch, make sure you:

- Trust every app and service in the chain

- Understand what files and accounts are accessible

- Know how to quickly disconnect or revoke access

Only connect these agents if you're comfortable with what they *could* do, not just what you intend them to do.

For additional safety guidance, see **[Use Cowork safely](https://support.claude.com/en/articles/13364135-use-cowork-safely)**.

---

## Current limitations

The following limitations apply:

- **Your desktop must be active.** Dispatch works with the local files and apps on your desktop computer, so your computer needs to be awake and the Claude Desktop app open while Claude works. If you want Claude to keep working while your computer is off, start a cloud session instead. See **[Use Claude Cowork on web, desktop, and mobile](https://support.claude.com/en/articles/15520349)**.

- **Computer use has different safety properties than other Cowork tools.** Claude clicks, types, and navigates your screen directly rather than going through connectors or permission-gated file access. For details, see **[Let Claude use your computer in Cowork](https://support.claude.com/en/articles/14128542-computer-use-safety)**.

- **One continuous thread.** There's no way to start a new thread or manage multiple threads. All messages live in a single conversation.

- **On Linux, tasks that rely on computer use aren't available**, since computer use isn't part of the Linux beta. File, connector, and plugin tasks work as normal.