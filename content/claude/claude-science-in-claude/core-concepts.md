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

# Core concepts in Claude Science in Claude

> Understand how plugins, files, code, and permissions work together in Claude Science in Claude.

Claude Science in Claude adds plugins and interactive viewers to Claude. In a chat, Claude writes and runs code to analyze your data, and you explore the results in the viewers.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **You use the Claude Science desktop app**: see its [core concepts](https://claude.com/docs/claude-science/core-concepts.md)
> * **You're moving from the Claude Science desktop app**: see the [Claude Science migration FAQ](https://claude.com/docs/claude-science/migration-faq.md) for dates and how to add your app work to Claude

## How plugins work

A [plugin](https://claude.com/docs/plugins/overview.md) packages skills, connectors, and commands so that you add them to Claude as one unit. On a Pro, Max, or Ultra plan, you choose which sets of Claude Science plugins to add. On Team and Enterprise plans, an Owner turns on Claude Science in Claude.

[Connectors and skills](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md) lists each Claude Science plugin and what it covers, and [Get started](https://claude.com/docs/claude-science-in-claude/get-started.md) shows how to add them.

## How your files are stored

Attach the files you want Claude to use, and Claude sends you the figures, tables, and other files it makes. Anthropic stores these files on its servers with your chat.

* **Encryption**: Anthropic [encrypts your files in transit and at rest](https://trust.anthropic.com/faq).
* **Who can see them**: your files aren't shared with other members unless you [share them](https://support.claude.com/en/articles/10593882-share-and-unshare-chats).
* **Team and Enterprise plans**: your files are stored in your organization's account and kept under its [retention policy](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data). Your organization may be able to access them through [data exports](https://support.claude.com/en/articles/13346720-export-your-organization-s-data).
* **Your own compute**: if you [connect a server, lab machine, or cluster](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-a-server-lab-machine-or-cluster), code can use files where they are. Your chat saves what Claude reads or copies from that machine, along with what the code prints and figures and previews of new files.

## How Claude runs code

Claude runs code in the cloud by default, or on [your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md): your computer, or a server, lab machine, or cluster that you connect. To see how a number or figure was made, ask Claude. After code runs, use the Reviewer in the chat's activity panel to check Claude's claims and figures against the code and its output. Claude can make mistakes. Check any result yourself before you rely on it.

For the languages and packages Claude can use, and how long your data stays loaded between steps, see [Tools and environments](https://claude.com/docs/claude-science-in-claude/tools-and-environments.md).

## When Claude shows a plan

Before long work, or when a choice is yours to make, Claude may show you a plan. You can ask for a plan first, or to skip it. Approve the plan to let Claude start, tell Claude what to change, or edit the plan yourself.

## Permission settings

A permission setting in the message box controls how independently Claude works:

* **Auto**: Claude keeps working without stopping to ask about each step, and [automated safety checks](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork#h_c274f6c9b5) run before it takes most actions.
* **Manual**: Claude asks before using new tools or opening new sites.

The setting applies to the whole conversation, and you can change it at any time. For more, see [Claude Cowork and chat are one Claude](https://support.claude.com/en/articles/16761823).
