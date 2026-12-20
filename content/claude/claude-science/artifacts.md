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

# Artifacts in the Claude Science desktop app

> Artifacts in the Claude Science desktop app are files Claude saves into a project, such as figures and reports. Open, version, trace, and delete them.

> [!WARNING]
>
> Claude Science has moved from the standalone Claude Science desktop app into Claude. Access to the standalone app ended on December 16, 2026, except on Enterprise, where it ends on January 8, 2027. **Your saved work isn't deleted when access ends.** Add it to Claude at [claude.ai/move-claude-science](https://claude.ai/move-claude-science), or see the [migration FAQ](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

In the Claude Science desktop app, an artifact is a file Claude saves into the project: a figure, processed dataset, report, notebook, or other output. Artifacts are stored in the app's data folder, on the computer or server where you use the app, and persist until you delete them. Files Claude writes in a session's [workspace folder](https://claude.com/docs/claude-science/core-concepts.md#projects-and-sessions) are temporary. Claude Science clears that folder about 12 hours after Claude's last reply in the session, even if the session is still open. Each [delegated track](https://claude.com/docs/claude-science/core-concepts.md#delegation) has a workspace folder of its own, which is cleared about 6 hours after the track ends. To keep one of these files, ask Claude to save it as an artifact.

> [!NOTE]
>
> If you use artifacts in a claude.ai chat rather than the Claude Science app, see [What are artifacts and how do I use them?](https://support.claude.com/en/articles/17153992-what-are-artifacts-and-how-do-i-use-them) in the help center instead.

## Working with artifacts

Click a linked file or a figure in the conversation to open it in a tab beside the chat. Ctrl/Cmd-click opens it full screen. HTML artifacts have zoom controls, including fit to width; images zoom up to their native resolution. Open **Files** in the sidebar for a searchable grid of the project's artifacts. From an artifact's menu in **Files**, you can choose **Pin**, **Hide**, **Open in Artifact Viewer**, **View in context**, **Provenance**, **Copy link**, **Rename**, **Download**, **Export Metadata**, **Export to Cloud**, or **Delete**. Renaming doesn't break links. **Delete** removes all versions permanently.

Files you attach or drop into the composer, and images you paste into it, are listed under **Your uploads**.

To copy artifacts and chats outside the app, see [Download your work](#download-your-work).

## Versions

When Claude saves the same filename again in the same session, the artifact gains a new version.

When an artifact file is open, a version stepper and a diff toggle appear. In diff mode, you can choose which earlier version to compare against; the previous version is the default. Older versions are read-only; to restore one, ask Claude to save it again. Links Claude puts in the conversation point to the specific version that existed at the time.

## Download your work

After access to the app ends, you can't open your work in the app. Your work stays on the computer or server where you use the app. To add it to Claude, see [Migration FAQ](https://claude.com/docs/claude-science/migration-faq.md). To keep copies that you can open without the app, download them before access ends. Afterward, you can [copy saved files from the data folder](https://claude.com/docs/claude-science/migration-faq.md#how-do-i-get-my-files-without-the-app).

To download artifacts:

* **One file**: in **Files** in the sidebar, open the artifact's menu and choose **Download**. You can also copy files from the project's folder, which is inside the folder that **Settings > Storage > Data location** shows.
* **A project**: select the project's name, then **Download artifacts…**.
* **One session**: open the session, select **Session menu** (the three-dot button), then **Download artifacts**.

For a project or a session, check the artifacts you want and select the **Download** button. Hidden artifacts start unchecked. You get one zip:

* It has the newest version of each artifact you checked. To keep an older version, open the file, use the arrows next to the version number to go to it, and select **Download**.
* Chats, files you uploaded, comments, and provenance aren't in it. To keep the script or notebook behind an artifact, download it from the **Code** tab of [Provenance](#provenance).
* Some files that a program loads automatically are renamed to start with `_`, and `renamed_files.txt` lists them (version 0.1.73 and later).

To export a session's chat, open the session, select **Session menu** (the three-dot button), then **Export session**, and then **Download**. You get a JSON file that lists the session's artifacts without their files, so download those too. It can't be loaded into Claude Science on another computer.

## Provenance

Every artifact version records how it was made. Open **Provenance** from an artifact's menu to see five tabs:

* **Messages**: the conversation around the save.
* **Code**: a reproducible script, downloadable as a script or notebook.
* **Execution Log**: every command that ran.
* **Environment**: the environment name, language version, and every installed package with its version.
* **Review**: findings from [the reviewer](https://claude.com/docs/claude-science/the-reviewer.md).

The **Execution Log** is the authoritative record of what ran. If the **Code** tab and the log disagree, trust the log.

## Deleting artifacts

Deleting a session keeps its artifacts and their provenance. Deleting a project deletes all of its sessions, artifacts, and project-scoped memory.
