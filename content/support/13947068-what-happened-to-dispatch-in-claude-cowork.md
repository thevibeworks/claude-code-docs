# What happened to Dispatch in Claude Cowork

Dispatch was a limited beta feature that let you message Claude from your phone and have it work on your computer. Dispatch has been retired. This article explains how to keep your Dispatch memory and chats, what stopped, and where to work next.

## Keep your memory and chats

For at least 30 days after your notice appeared in Dispatch, you can copy your Dispatch data to a project, download it, or do both, depending on your plan and your organization's restrictions. Neither option changes or deletes the data in Dispatch, and your memory and chats don't move unless you choose to move them.

To copy or download Dispatch data:

1. Open Claude Desktop on the computer you used with Dispatch, and sign in to the same Claude account.

2. Go to **Settings > Desktop app** and find the **Dispatch is going away** card.

3. Click "Copy to project" or "Download files."

Both options keep the same three things: your Dispatch memory, your chat history, and a list of your scheduled tasks.

- **Copy to project (Pro, Max, and Ultra plans):** Creates a private project called "Claude Dispatch." This uploads the data from your computer to your Claude account. You don't need to have the new version of projects already. Copying turns it on for you, which can take a few minutes.

- **Download files (all plans, except organizations with the HIPAA configuration applied):** Saves a zip file to your Downloads folder.

On Team, Enterprise, and Free plans, and for accounts with zero data retention or other compliance restrictions, only "Download files" is available. Organizations with the HIPAA configuration applied can't use either option.

Both options stay in **Settings > Desktop app** for at least 30 days after your notice appears.

## What happens when you copy to a project

- **Memory:** Your preferences, your ongoing work, and the notes Claude kept are copied into the project's memory and its Library. A note over 100 KB goes to the Library only.

- **Chat history:** Your chat history is added to the project's Library as a file that Claude can read, so you can continue where you left off. Very long chats keep the newest messages, up to 20 MiB when you copy and 64 MiB when you download.

- **Scheduled tasks:** A file lists what each task does, when it runs, and which folders it uses. One-time tasks aren't listed. The file is only a list, so it doesn't run the tasks.

## Where your data stays

After these options are removed, the Dispatch files on your computer stay there, but you can't copy or download them from Claude Desktop.

To find them, open ~/Library/Application Support/Claude on macOS or ~/.config/Claude on Linux, and then open the local-agent-mode-sessions folder. On Windows, search for local-agent-mode-sessions. Inside that folder, open the folder named with your account ID, then the one named with your organization ID, then agent. Your memory notes are in memory, and your chat logs are raw files in folders that start with local_ditto_. Copy the files out instead of moving or deleting them. Your list of scheduled tasks usually isn't in this folder.

## What stops when Dispatch turns off

- You can't send messages to Dispatch or pair a new phone.

- Dispatch notifications stop.

- Scheduled tasks you created in Dispatch that are still on your computer stop running when Dispatch turns off for your account. Tasks that already moved to the cloud keep running, so check your scheduled tasks before you set one up again. Learn more in **[Schedule recurring tasks in Claude Cowork](https://support.claude.com/en/articles/13854387)**.

- Dispatch no longer appears in Claude Desktop or on the web.

- In Claude Mobile, the Dispatch tab becomes read-only if you have chat history. You can read past chats there for now, so save what you want to keep.

## Where to work next

- **Projects (beta):** The new version of projects is rolling out gradually. If you have it, start a project to continue your work. You can message Claude from your phone, and Claude can work with files on your computer while it's awake and connected. To use your files, connect a folder on your computer, then ask Claude to run a thread there. Learn more in **[What are projects?](https://support.claude.com/en/articles/9517075-what-are-projects#h_e9fb2a161e)**

- **Cowork in the cloud:** Start a task on the web, in Claude Desktop, or in Claude Mobile, and Claude keeps working even when your computer is off. Each task is its own session. Tasks that use files, apps, or a browser on your computer need Claude Desktop open. When you start a task in Claude Mobile, you can choose your computer under "Devices," and Claude asks before using a folder. Your computer must be awake with Claude Desktop open. On Team and Enterprise plans, Computer access (also called Remote control) must also be turned on for your organization. Organizations with the HIPAA configuration applied can't use Cowork in the cloud. Learn more in **[Use Claude Cowork on web, desktop, and mobile](https://support.claude.com/en/articles/15520349)**.

- **Claude Code:** Remote Control for Claude Code isn't affected by this change.

**Note:** Projects and Cowork don't match Dispatch feature for feature.