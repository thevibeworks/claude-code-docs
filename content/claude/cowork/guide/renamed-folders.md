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

# Keep a folder connected after it's renamed or moved

> On macOS, Claude Desktop can find a connected folder at its new location and ask whether to keep it connected to your session.

When you connect a folder on your computer to a session that runs in the cloud, Claude reaches the folder by its location. If the folder is renamed or moved, Claude no longer finds it there. On a Mac with macOS 14 or later, Claude Desktop can find the folder at its new location and ask whether to keep it connected, so you don't have to connect it again. For cloud sessions that Anthropic hosts, the prompt is available in Claude Desktop 6.6395.0 or later. Where your organization hosts sessions on its own servers, it needs a newer version.

## Answer the prompt

The prompt appears in Claude Desktop when Claude next runs a shell command in a session that uses the folder. If your organization hosts sessions on its own servers, the prompt appears instead when Claude can't list, read, or save files in the folder. It shows the folder's new location first, then its old location. Check both before you answer.

* **Keep connected**: Claude can read and modify files at the new location, and run commands that access it, in the session that tried to use the folder. Permission to delete files doesn't carry over. Any other session that uses the folder isn't changed, and asks separately.
* **Not now**: that session won't use the folder until you connect it again. Claude Desktop can ask again after you restart it.

Claude can rename and move folders inside the folders you connect. If you didn't rename or move the folder yourself, and didn't ask Claude to, click **Not now**.

You answer by clicking a button. Pressing Return does nothing, and pressing Escape is the same as **Not now**. If you don't answer within 10 minutes, the prompt closes and the session stays without the folder.

If the Claude Desktop window is minimized or another folder prompt is open, the prompt doesn't appear. Claude Desktop tries again the next time that Claude needs the folder, after at least a minute.

## When Claude Desktop doesn't ask

Claude Desktop asks only when it can tell that the folder is the same one and can show both locations in full. In these cases it doesn't ask, and Claude can't reach the folder:

* You use Windows, Linux, or macOS 13 or earlier.
* You last connected the folder with a version of Claude Desktop that doesn't have this prompt, even if you've updated since.
* The folder moved to another drive or volume or to the Trash, or its drive is disconnected.
* The folder is on a network drive, or on a drive that isn't in a Mac format.
* You connected the folder through a symbolic link, or moved it into a protected folder or one your organization doesn't allow.
* Claude is running a scheduled task, or your organization deploys Claude Desktop with its own model provider and doesn't host sessions on its own servers.
* The folder's old or new location is very long, or has symbols, emoji, or many spaces in it.

To use the folder again, connect it to the session from its new location.

## Related

These pages cover related topics.

* [Organize work with projects](https://claude.com/docs/cowork/guide/projects.md) for the folders a task can read and write
* [Cowork overview](https://claude.com/docs/cowork/overview.md) for an introduction to Cowork
