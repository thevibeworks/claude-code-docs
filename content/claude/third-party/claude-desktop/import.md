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

# Import history from claude.ai

> Bring conversations, projects, and local tasks and Code sessions into Claude Desktop on 3P from a claude.ai workspace or an earlier install

Import brings a copy of your claude.ai conversations and projects into Claude Desktop on third-party (3P), along with any tasks and Code sessions already on this machine from an earlier install. Everything goes into the local session store described in [User identity and local data](https://claude.com/docs/third-party/claude-desktop/data-storage.md), so you can pick up work you started on claude.ai and continue it with your organization's own inference provider.

Each import is a one-time copy. New activity on claude.ai after you import does not appear in Claude Desktop unless you import again, and importing from claude.ai again does not create duplicates.

Sessions from an earlier third-party configuration on this computer can also be [imported automatically](#automatic-import-of-earlier-third-party-sessions).

> [!NOTE]
>
> To take your Claude Desktop data to a new device, see [Move to a new device](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md).

## Before you open the import wizard

* Your administrator has turned import on by setting [`claudeAiImport`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport) with `enabled` set to `true` in the managed configuration. The import wizard is off by default. Until then, Settings has no **Import & export** page, or the page has no **Import…** button and reports that import is turned off.
* If your administrator lists the claude.ai organizations you may import from, with `allowedOrganizationUuids` under [`claudeAiImport`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport), you can import only by signing in to claude.ai, and only from a listed organization. A sign-in to any other organization or to a personal account is refused, and the wizard's options to import from a file or from earlier sessions on this computer are turned off.
* Claude Desktop is installed and running in third-party mode. See [Installation and setup](https://claude.com/docs/third-party/claude-desktop/installation.md).
* To bring history over from a claude.ai Team or Enterprise workspace, an owner of that workspace has [enabled member data export](#enable-member-data-export-admins), which isn't possible in a HIPAA-ready organization. Personal claude.ai accounts can always export.

Neither `enabled` nor `allowedOrganizationUuids` affects the [automatic import of earlier third-party sessions](#automatic-import-of-earlier-third-party-sessions).

### Enable member data export (admins)

On Team and Enterprise workspaces, member data export is off by default.

> [!NOTE]
>
> In a [HIPAA-ready organization](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans), member data export can't be turned on. Both ways to import claude.ai chats and projects in [step 1 of the import wizard](#step-1-claude-ai-chats-and-projects) need member data export, so neither works for members of that organization. If [`allowedOrganizationUuids`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport) isn't set, they can still import tasks and Code sessions already on their computer in [step 2](#step-2-local-tasks-and-code-sessions).

To enable member data export, a workspace owner goes to [**Organization settings > Data and privacy**](https://claude.ai/admin-settings/data-privacy-controls) on claude.ai and turns on the **Allow members to export their own data** toggle. If you're a workspace owner and that page doesn't show the toggle, you can't turn on member data export yourself, so [contact Anthropic support](https://support.claude.com/en/articles/9015913-how-to-get-support).

![claude.ai organization settings, Data and privacy page, with the Allow members to export their own data toggle turned on and a confirmation toast reading Member data export enabled.](https://mintcdn.com/claude-ai/HpR2FaaZXZXkiUcV/images/third-party/import/import-admin-toggle.png?fit=max\&auto=format\&n=HpR2FaaZXZXkiUcV\&q=85\&s=f1f4696a2124cd36ee9a7366cb1c4772)

The member data export toggle in claude.ai organization settings. Only workspace owners see this control.

Members of the workspace can then export their own conversations. The toggle does not expose one member's data to another; each member can download only their own history.

If your claude.ai organization uses customer-managed encryption keys, its members can't import with **Sign in to claude.ai**. Some of these organizations can still export from claude.ai, and their members can then choose the downloaded file in the wizard. That works only if [`allowedOrganizationUuids`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport) isn't set, because the setting turns the file option off.

## Open the import wizard

In Claude Desktop, go to **Settings > Import & export** and click **Import…** to open the **Import from Claude** wizard.

If Claude Desktop finds earlier Claude sessions on this computer that you haven't imported, a new chat or task shows a **Pick up where you left off** prompt. **Start import** on the prompt opens **Settings > Import & export**. Your administrator can hide the prompt by setting `bannerBehavior` to `off` under [`claudeAiImport`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport).

The wizard has three steps: **Chats** (your claude.ai export), **Claude & Code** (local sessions on this machine), and **Review**. Skip any step you don't need. A fourth step, **Duplicates**, appears after the import only when an imported project has the same name as one you already have. See [If a project already exists](#if-a-project-already-exists).

## Step 1: claude.ai chats and projects

You can pull your claude.ai history straight into the wizard by signing in, or download it from claude.ai yourself and choose the file.

> [tab] Sign in to claude.ai (recommended)
>
> Click **Sign in to claude.ai…**. Your browser opens to claude.ai; sign in if prompted, choose your organization if you belong to more than one, and click **Authorize**.
>
> ![claude.ai organization selector titled Select organization, listing one organization.](https://mintcdn.com/claude-ai/HpR2FaaZXZXkiUcV/images/third-party/import/import-consent-org.png?fit=max\&auto=format\&n=HpR2FaaZXZXkiUcV\&q=85\&s=1657a03028a7ceb3d173e71ba27f591d)
>
> The organization selector, shown if your claude.ai account belongs to more than one workspace.
>
> ![claude.ai authorization card reading Claude Desktop Import would like to connect to your Claude chat account, with an Authorize button.](https://mintcdn.com/claude-ai/HpR2FaaZXZXkiUcV/images/third-party/import/import-consent-authorize.png?fit=max\&auto=format\&n=HpR2FaaZXZXkiUcV\&q=85\&s=55be3501d41c9e61b49154db66b71d5b)
>
> The authorization prompt. The only permission granted is a one-time export of your own data.
>
> Back in Claude Desktop, click **Fetch export**. The wizard requests an export from claude.ai, downloads it, and shows what it found.
>
> ![Import from Claude wizard step 1 showing a claude.ai export row with the account email and a summary of 7 chats and 1 project.](https://mintcdn.com/claude-ai/BX7ZzaXUd3XElYSd/images/third-party/import/import-signed-in.png?fit=max\&auto=format\&n=BX7ZzaXUd3XElYSd\&q=85\&s=63ca00602494cd1b0cf2b4219ce26851)
>
> The wizard after the export finishes downloading.

> [tab] Choose a downloaded file
>
> On claude.ai, go to **Settings > Privacy > Export data** and click **Export**. If you don't see **Export data**, ask a workspace owner to [enable member data export](#enable-member-data-export-admins).
>
> ![claude.ai settings Privacy page with the Export data subpage open, showing an Export button and a note that a download link will be sent by email.](https://mintcdn.com/claude-ai/HpR2FaaZXZXkiUcV/images/third-party/import/import-web-export.png?fit=max\&auto=format\&n=HpR2FaaZXZXkiUcV\&q=85\&s=1ed4aa5a08469420020d3ff83579c0de)
>
> The Export data page in claude.ai personal settings.
>
> claude.ai emails you a download link when the export is ready. The link expires after 24 hours.
>
> ![Email from Claude titled Your data is ready for download with a Download data button.](https://mintcdn.com/claude-ai/HpR2FaaZXZXkiUcV/images/third-party/import/import-email.png?fit=max\&auto=format\&n=HpR2FaaZXZXkiUcV\&q=85\&s=cf883e9c401401686568c77cb6ac45c1)
>
> The export-ready email.
>
> Download the `.zip` file, then in the import wizard click **Choose file…** and select it. If the export came as more than one `.zip` file, download them all and select them together.

Click **Continue**, or **Skip this step** if you only want to bring in local sessions.

## Step 2: local tasks and Code sessions

The wizard scans this machine for tasks and Code sessions from an earlier Claude Desktop install and lists what it finds. Choose how far back to include, and add any other folder that holds sessions (for example, a backup or a folder copied from another machine). On Windows, the folder has to be on a local disk. The wizard can't import one from a network share or a mapped network drive, so copy it to the computer first.

From a folder that you add, the wizard imports only sessions, their output files, and project names. If you copy only the [application-data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) from another device, the wizard doesn't import that device's Code sessions. To move Code sessions, attached files, memory, project files, and your other data from another device, [export your data on that device](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#move-data-with-an-export) instead.

![Import from Claude wizard step 2, listing 5 local sessions and an option to add another location.](https://mintcdn.com/claude-ai/BX7ZzaXUd3XElYSd/images/third-party/import/import-local-sessions.png?fit=max\&auto=format\&n=BX7ZzaXUd3XElYSd\&q=85\&s=4a0e136bd989d59007b1e9857ef87c0b)

Local sessions found on this machine.

Sessions are copied, not moved. Your original history stays where it is.

If you add the same folder again, the wizard skips the sessions it marks as already imported and copies the rest. A session that changed after you imported it is copied again as a separate session, and a project can arrive a second time with a number after its name, such as **Northwind (1)**. On Claude Desktop versions before 3.1623.0, the wizard copies every session again.

## Step 3: review and import

The **Review** step summarizes what will be added. Click **Import** to copy everything into your local session store.

To undo an import, go to **Settings > Import & export** and click **Remove** next to it under **Import history**. **Remove** can't be undone. It deletes the sessions that the import brought and anything that you added to those sessions since. It can also delete the projects that the import made, and [the designs and slide decks that it brought](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#remove-the-whole-earlier-import-instead).

## What a claude.ai import includes

For an export file from another device, see [What a Claude Desktop export moves](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#what-a-claude-desktop-export-moves).

* **Your data only.** An export contains your own conversations, projects, and memory. Other workspace members' content is not included.
* **Chats and projects come over.** Each imported project appears on the **Projects** page. If the project has custom instructions, Claude Desktop shows them on [the project's page](#open-the-page-of-a-project) for you to review and accept before they take effect. In Chat, Claude can't read a folder that the import put on a project until you [add the folder to the project again](#make-an-imported-project-folder-readable-in-chat).
* **Memory comes over if you choose it.** In Claude Desktop 20.10192.0 or later, if the export contains memory, the wizard's **Review** step has the **Bring Claude’s memory too** checkbox. The checkbox starts out selected if you signed in to claude.ai, and cleared if you chose a file. Select it only for an export that you made yourself, because Claude uses the imported memory right away in your chats, tasks, and scheduled tasks. The import doesn't replace the notes that you already have. If you remove the import later, the imported memory stays. To get rid of it, [delete the notes](https://claude.com/docs/third-party/claude-desktop/data-storage.md#memory-controls-for-users) before you remove the import, because the app no longer shows the notes of a project that the removal deletes. Where your administrator has turned memory off, the import doesn't bring any.
* **Artifacts come over as files.** For artifacts Claude created in a conversation, and files Claude wrote with its file-creation tool, the import saves the final version as one of the imported conversation's output files. Earlier versions aren't kept. Past a size limit, the rest of a conversation's artifact content isn't imported, and the conversation says so.
* **Project knowledge files and conversation attachments do not.** A member's own export never includes the contents of files uploaded to a project's knowledge or attached to a conversation. This is a security policy on claude.ai, and it applies to both the **Sign in to claude.ai** and **Choose a downloaded file** paths. Imported chats keep the messages that referenced an attachment, but not the file itself. The only export that includes file contents is an organization-level export, which only a workspace owner can request.

## Work with imported chats and projects

Imported chats appear in the sidebar, and imported projects appear on the **Projects** page.

### Continue an imported conversation

Open any imported conversation from the sidebar and keep chatting. The reply comes from your configured inference provider, not from claude.ai.

For some imported sessions, Claude Desktop asks you to confirm the first time you send a message:

* A session that you started under this app's earlier third-party configuration on this computer continues with no prompt, or shows a **Continue this conversation?** prompt. If a prompt appears, click **Continue**.
* Any other imported conversation or session shows a **Resume imported session?** prompt. Click **Trust and resume** to continue.

![A yellow Resume imported session card offering Go back and Trust and resume buttons.](https://mintcdn.com/claude-ai/BX7ZzaXUd3XElYSd/images/third-party/import/import-trust-resume.png?fit=max\&auto=format\&n=BX7ZzaXUd3XElYSd\&q=85\&s=97bee00a567ea3ca6f515396ef9f1ade)

The trust prompt shown the first time you resume a conversation imported from claude.ai.

### Open the page of a project

A project's page lists the project's tasks and chats, and has the **Instructions**, **Memory**, **Scheduled**, and **Folder** rows. In Claude Desktop 20.3155.0 or later, the page also has a **Files** row, where you can add files to the project. To open the page, go to the **Projects** page:

* **The project's card has a Folders and tasks link under it**: click the link. The card itself opens the project's chat
* **The card has no such link**: click the card

Before Claude Desktop 19.9903.0, the page has **Context** and **Memory** headings in place of the rows. The project's folders are listed under **Context**, and the **+** next to **Context** does what **Add** next to **Folder** does.

### Make an imported project folder readable in Chat

When an import brings over a project, it puts a folder on the project. In Chat, Claude can't read that folder until you add it to the project again. Add the folder once for each imported project.

1. Open [the imported project's page](#open-the-page-of-a-project).
2. Next to **Folder**, click **Add**. If the menu shows **Choose a folder**, select it. Under **Recent**, find the project's folder, which is dimmed and can't be selected, and note the path shown under its name.
3. Select **Choose a different folder**. In the folder dialog, go to the path you noted and select the project's folder.
4. Start a new conversation in the project. In the new conversation, Claude can read the files in the folder.

Importing the project again doesn't make its folder readable. If you remove the import under **Import history** in **Settings > Import & export**, or delete the project, and then import from claude.ai again, the new project uses the same folder. Add the folder to the new project again.

Your administrator can also limit which folders Claude reads. See [Project folders in Chat](https://claude.com/docs/third-party/claude-desktop/chat.md#project-folders-in-chat).

### If a project already exists

When an imported project has the same name as a project already in Claude Desktop, you have two choices for each duplicate. Make them in the wizard's **Duplicates** step, which comes after the import finishes.

* **Merge into existing** moves the imported chats and sessions into your existing project and removes the duplicate.
* **Keep separate** leaves both projects in place. The imported one keeps a numbered name, such as **Northwind (1)**, and Claude Desktop stops offering to merge it.

![Import from Claude wizard step 4, Duplicates, headed These projects already exist, listing five Northwind projects each with Merge into existing and Keep separate buttons and a Continue button.](https://mintcdn.com/claude-ai/BX7ZzaXUd3XElYSd/images/third-party/import/import-duplicates.png?fit=max\&auto=format\&n=BX7ZzaXUd3XElYSd\&q=85\&s=617c9e89bfcaad8e12d292e646bebdcb)

The Duplicates step, listing imported projects that match ones you already have.

The **Projects** page offers **Merge into existing** and **Keep separate** in a row under the duplicate project's card and at the top of the duplicate project's own page. Use them if the wizard didn't show you the **Duplicates** step, or if you closed the wizard before choosing.

A merge handles the rest of the duplicate as follows:

* **Folders**: folders that you attached to the duplicate move too, if they're outside the **Projects** folder of your [Claude files folder](https://claude.com/docs/third-party/claude-desktop/data-storage.md#data-shared-with-standard-claude-desktop).
* **Instructions**: the imported project's instructions are shown in your existing project for you to review and accept. In Claude Desktop 20.10192.0 or later, this also happens if your existing project has instructions of its own. Claude keeps following your project's own instructions, and follows the imported ones only after you accept them. To accept them, go to the notice on the project's page and click **Use as is**, or click **Review instructions** to edit and save them. Until then, a project that has a [project chat](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-chats) opens without its project chat. Before Claude Desktop 20.10192.0, if your existing project has instructions of its own, the merge deletes the imported ones.
* **Memory**: the merge copies the duplicate's [memory notes](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-memory) into your existing project, where new tasks and scheduled tasks use them right away. If both projects have a note with the same file name, your existing project keeps its own note. In Claude Desktop 20.12914.0 or later, the duplicate's note comes over too, under a new name such as `contact-2.md`. On Claude Desktop versions before 6.6395.0, or when the disk is nearly full, the merge doesn't copy the notes. Notes that the merge doesn't copy stay on the computer, but the app doesn't show them. Ask your administrator to restore them.
* **Files**: the files that the import brought for the duplicate stay in its folder, which is in `~/Claude/Projects` by default. The folder has the project's name. If a folder with that name already exists, the import adds a number such as `(1)`. In Claude Desktop 20.10192.0 or later, the merge adds that folder to your existing project if the folder holds files. Before that version, the merge doesn't add the folder. To add it yourself, open [your existing project's page](#open-the-page-of-a-project). Next to **Folder**, click **Add**, and select the duplicate's folder under **Recent**. If the menu shows **Choose a folder** in place of **Recent**, select **Choose a folder** first. If the menu doesn't list the duplicate's folder, select **Choose a different folder**. In Claude Desktop 20.3155.0 or later, the folder with the files that you added to the duplicate yourself, under **Files** on its page, does move to your existing project.
* **Later imports**: later imports from the same source go into the existing project as well, except from a folder you added, where Claude Desktop asks again. For a [Claude Desktop export](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#move-data-with-an-export), Claude Desktop also asks again unless you click **Import as my own** each time. After a merge, later imports don't bring files for the duplicate.

## Automatic import of earlier third-party sessions

Claude Desktop can automatically copy into your history the chats, tasks, and Code sessions it stored on this computer under an earlier third-party configuration. In an organization managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), this automatic copy is on unless it's turned off in your organization's settings. In any other deployment it runs only if your administrator turns it on.

The copy runs once on each computer, in the background shortly after the app starts, and the sessions then appear in the sidebar. Your original sessions stay where they were, and sessions you already imported under the new configuration are skipped.

Use the [import wizard](#open-the-import-wizard) for your claude.ai conversations and projects, and for any local sessions the automatic copy left out.

### What to check after the automatic copy

Along with the sessions, Claude Desktop 5.11492.0 or later brings your projects, live artifacts, and the other items under [What is migrated](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#what-is-migrated). [Earlier versions bring less](#if-the-automatic-copy-ran-on-an-earlier-version). Check these items:

* **Projects**: in Claude Desktop 20.12914.0 or later, new tasks use the instructions of a copied project right away, unless the project was already on this computer. An earlier version, and a project that an earlier version copied, wait until you accept the instructions. A project's links aren't copied. Add them again.
* **Memory and instructions**: the copy brings your memory, unless you paused it, and your global instructions. New tasks use them right away. Instructions you already set under the new configuration are kept.
* **Scheduled tasks**: each stays on or off as it was. A task arrives with **Default model**. Set the model again. A task that ran on **Auto** or in bypass permissions mode arrives on **Auto** if the app offers that mode. Any other task arrives without its permission mode. Until you set the mode again, a run waits for you each time it needs an approval.
* **Uploaded plugins**: the copy brings plugins you uploaded, unless your administrator has turned off plugin uploads ([`userPluginUploadsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginuploadsenabled)). Each stays on or off as it was.
* **Your organization's optional plugins**: the ones you had turned on are turned on again, if they come from your organization's plugins directory or from a marketplace hosted at the address of its gateway or bootstrap server. With Claude Desktop 2.42304.0 or later, plugins from other marketplaces, such as a git repository, are turned on again too, if your administrator offers the marketplace from the same repository or URL as before.
* **Designs and slide decks**: with Claude Desktop 7.37095.0 or later, the copy brings the [designs and decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md) you made. They appear under **Artifacts** if your administrator has turned on Design and Slides. On a computer where the copy already ran, the app brings them the first time it starts on 7.37095.0 or later, if the automatic copy is still on.

The copy doesn't bring connector sign-ins, files you attached to Code sessions, or **Always allow** choices. It also doesn't bring app preferences such as the model, per-tool permissions, and notifications. With Claude Desktop 20.12914.0 or later, tools and connectors that you turned off stay off, and tools that you set to ask keep that setting, unless the connector has another name in your organization's configuration. Set everything else up again as you need it, along with the items under [What is not migrated](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#what-is-not-migrated).

### Remove the automatic copy

The copy is listed under **Import history** in **Settings > Import & export**, where the **Remove** button deletes the copied sessions and the projects copied with them. The app doesn't copy them again later.

Copied scheduled tasks, live artifacts, designs, and slide decks stay. A scheduled task in the Claude tab that belonged to a removed project keeps running without that project's description and memory, and the task's page has an **Unlink** button.

### If the automatic copy ran on an earlier version

If the copy ran on a Claude Desktop version before 5.11492.0, it left out some items or brought them differently. An update doesn't change what already arrived. An update can [bring some of the missing items](https://claude.com/docs/third-party/claude-desktop/admin-console-migration.md#devices-that-migrated-on-an-earlier-release).

> [accordion] Items to check
>
> * **Items that never arrived**: the first time the app starts on 5.1231.0 or later, it brings the sidebar pins of your projects and custom groups of your sessions. If the automatic copy is still on, the app also brings earlier versions of your live artifacts and, if you had no earlier sessions, your projects, scheduled tasks, and instructions.
> * **Project descriptions**: if a description is missing, enter it again on the project's page
> * **Folders**: if a task's folder isn't connected, connect it again. If a project's folder is empty, [add the original folder again](#add-the-original-folder-to-a-copied-project).
> * **Projects and scheduled tasks that appear twice**: archive the projects, and delete the scheduled tasks, that you don't need
> * **Permission mode of scheduled tasks**: set the mode again. Until you do, every task waits for your approvals.
> * **Files you attached to sessions**: attach them again
> * **Data that you had imported from a Claude Desktop export or a folder**: if the automatic copy is still on, Claude Desktop 5.11492.0 or later brings the projects and scheduled tasks of an export that you imported with **Import as my own**. The tasks arrive turned off, so turn on the tasks you want. For sessions that are still missing, use [step 2 of the import wizard](#step-2-local-tasks-and-code-sessions).

> [accordion] Add the original folder to a copied project
>
> To check a copied project, open [the copied project's page](#open-the-page-of-a-project) and click the **Folder** row. In the **Folder** dialog, click the project's folder to expand it. If the folder shows **Empty folder**, the copy didn't keep the original folder. The original folder and its files stay where they were. Close the dialog, then add the original folder once for each copied project whose folder shows **Empty folder**.
>
> 1. Open [the copied project's page](#open-the-page-of-a-project).
> 2. Next to **Folder**, click **Add**, then select **Choose a different folder**. If the menu shows **Choose a folder** instead, select that first. In the folder dialog, select the project's original folder.
> 3. Click the **Folder** row. The **Folder** dialog lists both folders, which can have the same name. Click each folder to expand it. Click the **x** on the row of the one that shows **Empty folder**.
>
> New tasks in the project now work in the original folder. Sessions that were copied with the project still use the empty folder. Start a new task to work with your files.

## Move your data to another device

To take your work to a new device, follow [Move to a new device](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md):

* **On the old device**: check [what an export moves](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#what-a-claude-desktop-export-moves), then [export your data](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#export-your-data-from-the-old-device)
* **On the new device**: [import your data](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#import-your-data-on-the-new-device), [turn on plugins, skills, and scheduled tasks](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#turn-on-imported-plugins-skills-and-scheduled-tasks), and [set up local MCP servers](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#set-up-imported-local-mcp-servers)
* **If the move goes wrong**: [find the message or problem](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#problems-when-you-move-to-another-device), or [get files that an earlier export left out](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#get-files-that-an-earlier-export-left-out)

## Troubleshoot an import or export

For an export file from another device, see [Problems when you move to another device](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md#problems-when-you-move-to-another-device).

Claude Desktop runs each claude.ai import through the Claude CLI binary, the [helper program](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#endpoint-security-software) that also runs your conversations. Unless your organization deploys the [offline installer](https://claude.com/docs/third-party/claude-desktop/offline-installation.md), Claude Desktop downloads the version of the binary that it needs, separately from the app, when you start a new conversation or task. If this computer doesn't have that version when you click **Import**, Claude Desktop 4.23118.0 or later tries to download it first, and the wizard shows **Downloading the program that converts your chats…** while you wait.

### The import can’t start until a one-time download finishes

The wizard shows this message when this computer has no version of the Claude CLI binary that can import a claude.ai export, and the download isn't finished. If you sign in to fetch the export, the message can appear right after you click **Fetch export**, under **Couldn’t fetch your export**. A running download continues after the message appears. Running the import again retries a failed download. Wait a few minutes, then run the import again.

If the message comes back, ask your administrator to follow [Workspace or Claude CLI fails to download](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#workspace-or-claude-cli-fails-to-download) and to leave any earlier version of the binary in place.

### Import failed with a code under the message

When an import fails and the wizard has no specific message for the cause, it shows a code, such as `IMPORTER_EXIT`, with **Import failed**, **Your claude.ai export didn’t import**, or **Couldn’t import this export**. If you can import only by signing in, the message asks you to sign in and fetch the export again. Your claude.ai export can still be valid.

1. If you import with **Choose file…**, use each `.zip` file as you downloaded it, not renamed or compressed again. On Windows, keep each file's full path under 260 characters, for example by moving it to your Downloads folder.
2. If you signed in to fetch the export and the wizard still shows **Import**, click it again without closing the wizard. Closing the wizard deletes the fetched export. There's a limit on how often you can fetch an export. In any other case, run the import again from **Settings > Import & export**.
3. If the import still fails, go to **Help > Troubleshooting > Generate Diagnostic Report** before you quit Claude Desktop, and click **Export to file**. Review [what the report contains](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#generate-a-diagnostic-report), then send your administrator the report's `.zip` file and the code, if the wizard shows one. Your administrator can pass them to your Anthropic representative.

### That doesn’t look like a claude.ai export

Choose the `.zip` file of your [claude.ai export](#step-1-claude-ai-chats-and-projects) as you downloaded it. If the export came as more than one `.zip` file, choose all of them together.

On Claude Desktop versions before 4.23118.0, the message can also appear after you click **Import** on the **Review** step, and your claude.ai export can still be valid. [Have the app download the current Claude CLI binary](#importing-a-claude-ai-export-needs-a-newer-version-of-this-app), then import the export again. If you got the export by signing in, fetch it again first, because closing the wizard deletes it.

### Importing a claude.ai export needs a newer version of this app

Only Claude Desktop versions before 4.23118.0 show this message, and you don't need to update or reinstall the app. Close the wizard, send any message in a new conversation or task, and wait for Claude's reply. The reply can be slow while Claude Desktop downloads the current version of the Claude CLI binary. Then open the import wizard again.

If the message is still there, ask your administrator to follow [Workspace or Claude CLI fails to download](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#workspace-or-claude-cli-fails-to-download) and to leave the earlier version of the binary in place, because your conversations run on it until the download succeeds.
