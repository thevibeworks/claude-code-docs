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

## Work inside a project

Select a project in the sidebar to start a new Cowork session with that project's folders mounted and instructions applied. Files Claude creates land in the project's folders; what Claude learns during the session is saved to the project's memory for next time.

If your organization deploys Claude Desktop with its own model provider, a chat in a project can read the files in the project's folders. To view a file that Claude read, select it. It opens beside the chat.

A project folder that is reached through a symbolic link isn't mounted if the link sits inside another of the project's folders, or inside a folder that a Cowork task on your task list uses, and leads outside that folder. The session starts without it and the app tells you. Replace it in the project with the actual folder you want.

Cowork can't read or change certain protected folders, even when they are inside a connected folder. Examples are `~/.ssh` and some folders that other apps start programs from. You can't add a protected folder to a session either.

You can't make hard links in a folder connected to a Cowork session, so `ln` without `-s`, `cp -l`, and `git clone --local` fail there. Copy the file instead, and clone without `--local`. `cp -a`, `rsync -H`, and `mv` from outside the folder report an error on a folder that holds hard-linked files, and the copy has only one name of each hard-linked file. Extracting an archive that holds hard links does the same. Use `cp -r`, or `rsync` without `-H`.

When you drag files or folders into a project, individual files are copied into the project's first folder and folders are mounted as additional project folders. A copied file never replaces a file that is already in that folder. A file or folder that is already inside one of the project's folders stays where it is and isn't copied or mounted. If the first folder already has a file with the same name, the copy is saved with a number added to its name, such as `notes (1).txt` for `notes.txt`. If that name and every numbered name up to `notes (19).txt` are already taken, the file isn't copied. If some files or folders can't be added, the app names up to three and counts the rest. If one is a `\\server\share` path, none are added. Claude reads individual files up to 50 MB.

Cowork asks for your permission each time you open a Microsoft Office or OpenDocument file that can contain macros, such as a `.docm`, `.xls`, or `.odt` file. For other files, Cowork asks at most once per task, the first time you open the file in another app.

## Pause a project

If your organization deploys Claude Desktop with its own model provider and has turned on the project coordinator, you can pause a project. Open the project's settings, choose **Advanced**, and then choose **Pause project**. Claude stops its work in the project, and its scheduled tasks wait. When you choose **Resume**, a one-time task whose time passed more than a day ago is turned off instead of running late. A message that you sent from the project's page goes to Claude when you choose **Resume**. The project tells you about any other message that Claude didn't get, so that you can send it again.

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

If your organization deploys Claude Desktop with its own model provider, archiving keeps the project's name, instructions, links, and memory. To bring the project back, open the **Archived** tab on the Projects page and choose **Unarchive**.

## Change the storage folder

When you change the storage folder in Settings, Claude Desktop copies your files to the folder you choose. The old folder keeps its files.

If the folder you choose already has a different file with the same name, Claude Desktop moves that file to a subfolder whose name starts with `Replaced files`. Check that subfolder for edits you want to keep before you delete it. Versions released before December 17, 2026 may overwrite the file instead, so choose an empty folder with those versions.

## Related

* [Install plugins](https://claude.com/docs/cowork/guide/plugins.md) to extend what Claude can do in a project's sessions
* [Cowork overview](https://claude.com/docs/cowork/overview.md) for how projects relate to sessions
