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

# Organize work with projects

> Group folders, instructions, and context into a Cowork project so Claude starts each session with the right setup.

A Cowork project collects everything Claude needs for a recurring area of work: the local folders to read and write, standing instructions, useful links, and a dedicated memory store. When you start a session inside a project, Claude is already set up with that context.

Projects live on your computer. They aren't synced to the cloud or shared with other people.

## What a project holds

Each project bundles the following, and you can change any of it after creation.

| Item | Purpose |
| - | - |
| Description | What the project is for |
| Folders | One or more local folders Claude can read and write inside this project's sessions |
| Instructions | Standing guidance applied to every session in the project |
| Links | Reference URLs (documents, dashboards, repositories) Claude can consult |
| Projects from Chat | Projects you made in Chat (claude.ai) whose knowledge this Cowork project can draw on |
| Memory | A project-scoped memory store that persists across sessions |

## Create a project

Open **Projects** in the left navigation and choose the **+** button to start. You're offered three starting points.

**1. Choose a starting point**

Select **Start from scratch** to create an empty project with a new folder,
**Import a project** to bring an existing claude.ai project into Cowork, or
**Use an existing folder** to point at a folder you already work from.

**2. Name and describe it**

Give the project a name and a short description so you can tell it apart in
the sidebar.

**3. Add folders and instructions**

Attach the local folders Claude should have access to, and write any
standing instructions you want applied to every session.

You can attach more folders, links, or projects from Chat at any time from the project's settings.

If your organization deploys Claude Desktop with its own model provider, it can add ready-made projects to your list. Your copy is yours to change, archive, or delete, and a deleted one doesn't come back. Changes that your organization makes later reach your copy only while you haven't changed its name, description, or instructions.

If a project that you import has the same name as one of yours, you can choose **Merge into existing**. Its sessions then move into your project, and its description, if it came with one, goes below yours. A ready-made project from your organization keeps its own description.

## Work inside a project

Select a project in the sidebar to start a new Cowork session with that project's folders mounted and instructions applied. Files Claude creates land in the project's folders; what Claude learns during the session is saved to the project's memory for next time.

If your organization deploys Claude Desktop with its own model provider, a project remembers the model that you pick in it. Tasks that you start on the project's page start on that model, and your other tasks and chats keep theirs.

If your organization deploys Claude Desktop with its own model provider, Claude can read two more kinds of memory. In a project, it can read what it remembers about you, and in your chats and tasks outside projects, it can read your projects' memory. This sharing is on for every project until you turn it off, including the projects you already have. Claude can't change either memory from there. Claude saves what you tell it rather than its own findings. It's told to save private details, such as your health, your pay, or a card number, only when you ask it to. It also updates a private detail that it already has when you tell it that the detail has changed. If you ask Claude to forget something, it can permanently delete the memory that holds it. In a project, it can delete only from that project's memory. To keep a project's memory apart, open **Memory** on the project's page and turn off **Use account memory**. If your organization has turned on the project coordinator, the switch is in the project's settings, under **Memory**.

If your organization deploys Claude Desktop with its own model provider, Claude can link to your earlier chats. In a chat or task on your computer, ask for a link to a chat that Claude found, and select the link to open that chat.

If your organization deploys Claude Desktop with its own model provider and has turned on the project coordinator, you can comment on a page of a PDF, Word document, or PowerPoint presentation that Claude made in a thread: open the file, click the page where you want a change, and describe the change. A Word document opens as its text: to comment on a page, select **Layout** first. To see what Claude changed in the project's folders, type `/diff` in the thread. When Claude adds to the index of the project's memory or changes it there, the thread says **Updated project memory**. Select it to see what changed. When you have opened a web page from the project's **Files** or from Claude's message and Claude changes it, the new version shows by itself. If you have clicked in the page, it stays as it is, since it may hold something you typed, and the file may be marked **Out of date**. Once Claude is done or waits for your answer, the new version shows after you click or type in the message box. If you typed something in the page, the old version stays instead, with what you typed. In both cases, you can choose **Reload** at any time to see the new version. What you did in the page is then lost.

If your organization deploys Claude Desktop with its own model provider and hasn't turned on the project coordinator, **Files** in a project on your computer shows the pages of Word, Excel, and PowerPoint files once Claude's workspace is set up there.

If your organization deploys Claude Desktop with its own model provider, a chat in a project can read the files in the project's folders. To view a file that Claude read, select it. It opens beside the chat. If your organization has turned on the project coordinator, Claude can also search the web, open web pages, and use your organization's connectors in the project's own chat, under the same settings as in a task. The project's list of scheduled tasks says whether a one-time task's run failed, is still running, or waits for you. With the project coordinator, it also says this about the last run of a repeating task that is on.

In the same organizations, a task on your computer that you start from **New** with a project selected can use the project's files and its folders on your computer. It doesn't get a folder on a network drive (on a Mac, on any other disk), one that is reached through a symbolic link, one that came with an import or that you added in an older version of Claude Desktop until you add it again, or one that doesn't answer in a second or two. The app tells Claude which folders are missing, unless your first message is a command such as `/compact`. If a link or another app has opened New at a project's folder since you started Claude, if a link gave words of your message, or if the folder is one that you have to add again, the task gets that folder and the project's files alone. If two projects share a first folder, it gets the folder alone, and Claude isn't told. To use another folder, add it to the task, or start the task from the project's page. If you remove a folder from the project, scheduled tasks that Claude has set up in the project stop using it too. If it was the first folder of the task, the scheduled task goes on using it. In these organizations, a task that you move into a project can use the files you added to the project, but not the folders you connected to it. It keeps that access if you move it out again.

If your organization deploys Claude Desktop with its own model provider and has set up the GitHub connector, a project can have files from a GitHub repository. On the project's page, add files, choose **GitHub**, and pick a repository, a branch, and the files. Claude Desktop copies the text files among them to your computer. The copies don't update by themselves: choose **Sync now** to get the newest version. If your organization has turned on the project coordinator, projects have neither **GitHub** nor **Sync now**. If you or Claude changed a copy, it stays in the project as a file of its own, and **Sync now** puts the repository's version beside it. If you disconnect GitHub, your organization turns it off, or your GitHub account can no longer open the repository, the copies are removed the next time you open the project's page or Claude starts work in the project. They come back once Claude can open the repository with your account again. If Claude Desktop can't reach GitHub, or its sign-in there has ended, the copies stay. If you export your work, or if your organization changes the organization ID that it sets for the app, the copies come along. In the new place they're ordinary files, and Claude Desktop doesn't ask GitHub about them. To get newer versions there, add the repository again. They come beside the earlier copies. If your work is imported to your organization's server, the copies that nobody has changed go there as ordinary files. Without an import they stay on your computer, and Claude Desktop doesn't say so. A repository's copies stay on your computer if not all of them fit, if you've shared the project there, or if Claude Desktop signs in to the server with a shared key and not as you. Claude Desktop then names the repository. If your organization's server offers the repository under **GitHub** in projects, add it there. Otherwise, upload the files you need. If you add a repository on the server whose copies already went there, delete those copies from the project, because **Sync now** doesn't update them.

A project folder that is reached through a symbolic link isn't mounted if the link sits inside another of the project's folders, or inside a folder that a Cowork task on your task list uses, and leads outside that folder. The session starts without it and the app tells you. Replace it in the project with the actual folder you want.

Cowork can't read or change certain protected folders, even when they are inside a connected folder. Examples are `~/.ssh` and some folders that other apps start programs from. You can't add a protected folder to a session either.

You can't make hard links in a folder connected to a Cowork session, so `ln` without `-s`, `cp -l`, and `git clone --local` fail there. Copy the file instead, and clone without `--local`. `cp -a`, `rsync -H`, and `mv` from outside the folder report an error on a folder that holds hard-linked files, and the copy has only one name of each hard-linked file. Extracting an archive that holds hard links does the same. Use `cp -r`, or `rsync` without `-H`.

When you drag files or folders into a project, individual files are copied into the project's first folder and folders are mounted as additional project folders. A copied file never replaces a file that is already in that folder. A file or folder that is already inside one of the project's folders stays where it is and isn't copied or mounted. If the first folder already has a file with the same name, the copy is saved with a number added to its name, such as `notes (1).txt` for `notes.txt`. If that name and every numbered name up to `notes (19).txt` are already taken, the file isn't copied. If some files or folders can't be added, the app names up to three and counts the rest. If one is a `\\server\share` path, none are added. Claude reads individual files up to 50 MB.

Cowork asks for your permission each time you open a Microsoft Office or OpenDocument file that can contain macros, such as a `.docm`, `.xls`, or `.odt` file. For other files, Cowork asks at most once per task, the first time you open the file in another app.

## Add folders and files from Google Drive

If your organization deploys Claude Desktop with its own model provider, has turned on the project coordinator, and has set up the Google Drive connector, you can add folders and files from Google Drive to a project on your computer. Open **Context** on the project's page, select **+**, and choose **Add a Google Drive folder** or **Add a Google Drive file**. You can also add a folder when you create the project. The project keeps a link to each, not a copy, and Claude opens them with Google Drive.

## Let Claude ask and change settings

If your organization deploys Claude Desktop with its own model provider and has turned on the project coordinator, Claude can put a choice to you as a card in the project. Select an option to answer, or reply in the chat. The first answer counts. Work that doesn't depend on your answer goes on meanwhile.

You can also ask Claude in the project's chat to change the project's instructions or the model that new threads start with. Open threads that follow that model switch too. Claude doesn't pick a model that Claude Desktop knows can't run Auto mode, such as Claude Haiku 4.5. While this chat is in Auto mode, it doesn't pick one that Claude Desktop can't recognize either. You can pick any model in the project's settings. Unless Auto mode is on, Claude shows you each change and saves it once you allow it.

In a thread, you can ask Claude to use another model for that thread. Claude doesn't switch to a model that Claude Desktop knows can't run Auto mode, such as Claude Haiku 4.5. While the thread is in Auto mode, it doesn't switch to a model that Claude Desktop can't recognize either. You can pick any model in the thread yourself.

When a thread asks you something in its reply, you can answer in the project's chat. Claude passes your answer on. If Claude has nothing to add, a line below your answer shows which thread is at work on it. If you edit a message that Claude has already answered and the edit changes nothing, such as a typo, Claude might not reply again. If the message started a thread that is resolved now and whose work was stopped before it was done, your edit waits and goes to the thread with the next message there.

When Claude drafts a message for you on a card, select **Not now** to put the draft aside. With your next message Claude is told not to send it unless you ask for that.

If Claude stops replying in the project's chat, open the project's settings, choose **Advanced**, and then choose **Restart** next to **Restart Claude**. Claude begins a new conversation and sees which steps it had already taken, so that it doesn't repeat them.

When a thread makes or changes a document that lives elsewhere, such as a Google Doc, you get a card with a link to it. The document is also listed under **Context**.

After a thread's report, Claude in the project's chat can go on by itself: it starts the next thread or writes to one that is there. It doesn't ask you first, unless your organization has turned off Auto mode. Each thread asks you about its own steps as its permission mode says.

If your organization has set up the GitHub connector, a thread follows the pull requests that it opened. When a reviewer comments, a check fails, or the pull request is merged or closed, Claude goes on with the work in that thread while Claude Desktop is open, and can push changes without asking you first if the thread's permission mode lets it. To follow a pull request only when you ask, open **Settings**, choose **Claude Code**, and turn off **Auto-fix pull requests**. If you've never used that switch, it can show as off while threads follow their pull requests. Then turn it on and off again. If your organization is set up for HIPAA, threads follow only once you've turned the switch on, or when you ask. If your organization has turned off the Code tab, there's no such switch, but you can ask Claude in the thread to stop. Pull requests that a thread already follows stay followed until you ask Claude to stop. After you press **Stop** in a thread, news of them waits until you or the project's chat writes in that thread again. **Stop** in the project's chat does the same for each thread that began with a message of yours. After you delete a message in a thread, news waits until you write a message there yourself.

When you reach a spend limit that your organization set in its Claude apps gateway, a card in the chat says so, and a notice above the message box lets you ask for more.

When a thread's work is done, Claude marks the thread as resolved. You can reopen it from its menu, and it opens by itself when there is something new in it.

When a thread needs your approval, its card in the project says what Claude wants to do, and you can answer there. A few requests open the task first, because only the task's own card shows everything that you would allow. An example is a request for an artifact that can use your connectors without asking.

## Delete a thread

If your organization deploys Claude Desktop with its own model provider and has turned on the project coordinator, a project has threads. When you delete a thread from its menu in the project, the files that Claude made in it stay with the project, in a folder named after the thread. A file that is already there with the same content isn't added twice, and any other file with a taken name gets a number, such as `costs 2.xlsx`. If the project can't keep the files, for example because one can't be read, the app asks you again before it deletes them with the thread. Some files, such as hidden ones, are renamed in the project, and links to other files are left out. The app tells you after the delete if that happened. If one of the thread's files is open in another program, the delete can fail after the files were kept, and then you don't get that notice.

When you delete a thread from anywhere else, such as **Recents**, the files that Claude saved outside your folders are deleted with it. The app tells you so before it deletes them. **Free up space** in Settings deletes threads too. In most cases, it first keeps their files with the project, and it leaves a thread alone if its files can't be kept just then. It doesn't tell you if some files were left out. While the project coordinator is off or can't run, for example because your organization has turned projects off, it deletes the files with the thread. So copy the files you need first.

## Start from Claude's suggestions

If your organization deploys Claude Desktop with its own model provider and has turned on the project coordinator, Claude writes first in your first project's chat, unless you write before it does. If the project has a goal, files from your computer, or a linked folder, Claude reads the files, and then suggests up to four pieces of work or asks what it needs to know. If it still has only a name a few seconds later, Claude asks what you'd like to start with. To start a thread on a suggestion, select it. Claude starts none of them by itself. In any project, you can also ask Claude to suggest what to start.

## Pause a project

If your organization deploys Claude Desktop with its own model provider and has turned on the project coordinator, you can pause a project. Open the project's settings, choose **Advanced**, and then choose **Pause project**. Claude stops its work in the project, and its scheduled tasks and reminders wait. When you choose **Resume**, a one-time task whose time passed more than a day ago is turned off instead of running late. A reminder that Claude set in a thread still comes, late. A message that you sent from the project's page goes to Claude when you choose **Resume**. The project tells you about any other message that Claude didn't get, so that you can send it again. Until you send it again, delete it, or write something else, reminders that Claude had already set for itself in that thread wait. One that you asked for waits a day. If Claude in the project's chat was writing to a thread just as you paused the project, Claude learns after **Resume** that its message didn't arrive, and can send it again.

## Get a reminder in the same conversation

If your organization deploys Claude Desktop with its own model provider, you can ask Claude in a task or in a project's thread to remind you of something or to check something later, such as "Remind me at 3 PM to call Dana." At that time, Claude continues in the same conversation. Claude can also set a reminder for itself there, for example to check whether a download has finished. If your organization has turned on the project coordinator, you can also set a reminder from a thread's menu. Claude then reminds you in the project's chat, and its message stands in a box.

A reminder in a task on your computer comes only while Claude Desktop is open. If the app is closed when a reminder is due, the reminder comes after you open the app again. If Claude is waiting for you in that conversation when a reminder is due, for example for an answer to its question, the reminder waits too. If you asked for the reminder yourself, Claude Desktop shows a notification. The reminder comes after you respond to Claude in that conversation. If you archive the task or thread before then, Claude Desktop turns the reminder off. While your organization has scheduled tasks turned off, no reminder comes but one that you set from a thread's menu.

A reminder stays with its task on your computer. An export of your work doesn't include it, and it doesn't come along if your organization moves your work to its own server. Claude Desktop then names the reminders that you asked for, in a notice after the move or on the last screen of an import or export, so that you can ask Claude to set them again. If the app copies your tasks because your organization's ID changed, a reminder in a copy waits until you've sent a message there.

## Cowork projects and claude.ai projects

A Cowork project is not the same thing as a project on claude.ai. They're stored separately and have different capabilities.

| | Cowork project | claude.ai project |
| - | - | - |
| Lives | On your computer only | In your Claude account |
| Holds local folders | Yes | No |
| Shareable with teammates | No | Yes, on Team and Enterprise |

You can link a claude.ai project into a Cowork project so Cowork sessions can draw on its knowledge. Linking doesn't merge them; the claude.ai project stays where it is.

## Archive a project

Archiving removes the project from your list and deletes its metadata (name, instructions, links, memory). It does not touch the local folders you attached; your files stay exactly where they are on disk.

To archive, open the project's menu in the sidebar and choose **Archive**.

If your organization deploys Claude Desktop with its own model provider, archiving keeps the project's name, instructions, links, and memory. To bring the project back, open the **Archived** tab on the Projects page and choose **Unarchive**. If your organization has turned on the project coordinator, you can read the chats and tasks of an archived project, but not continue them until you unarchive it. This also applies to projects that you archived in an earlier version.

## How long a project's chats and tasks stay

If your organization deploys Claude Desktop with its own model provider, it can set a period after which Claude Desktop deletes old chats and tasks. The chats and tasks of a project stay until nobody has used the project for that long. Claude Desktop then deletes them, together with the files that Claude saved in them outside your folders. Artifacts that Claude made in a task stay, and so do a chat's artifacts that you used within that time. While a scheduled task's run is overdue or still going, or after the last run of a scheduled task that is on failed or started without one of its folders, a chat's artifacts stay up to 30 days longer. This doesn't apply to a task in a paused project. Claude Desktop keeps the project with its other files, instructions, and memory. A scheduled task that is on also keeps the project's chats and tasks, unless your organization has turned off scheduled tasks. A reminder that is still to come in one of its tasks or threads keeps them too. The task's own past runs go one by one, by their age, unless the project coordinator is on and can run on your computer.

## Change the storage folder

When you change the storage folder in Settings, Claude Desktop copies your files to the folder you choose. The old folder keeps its files, and projects with a folder there keep using it, so don't delete it while you need them.

If the folder you choose already has a different file with the same name, Claude Desktop moves that file to a subfolder whose name starts with `Replaced files`. Check that subfolder for edits you want to keep before you delete it. Versions released before December 17, 2026 may overwrite the file instead, so choose an empty folder with those versions.

## Related

* [Install plugins](https://claude.com/docs/cowork/guide/plugins.md) to extend what Claude can do in a project's sessions
* [Cowork overview](https://claude.com/docs/cowork/overview.md) for how projects relate to sessions
