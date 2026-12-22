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

# Work with your team in Claude Science in Claude

> Share an analysis with teammates, write up results together, and build on shared projects, skills, and plugins in Claude Science in Claude.

With Claude Science in Claude, you can share an analysis, write up results together, and give your lab the same projects and skills to build on. On Team and Enterprise plans, an Owner controls which kinds of sharing are on.

> [!NOTE]
>
> For the standalone Claude Science desktop app, including when access ends and how to move your work to Claude, see its [overview](https://claude.com/docs/claude-science/overview.md).

## Share an analysis

Select **Share** at the top of a chat to [share a view-only snapshot](https://support.claude.com/en/articles/16762496) of it. Chats you added from the Claude Science desktop app can't be shared this way.

* **Teammates in your Team or Enterprise organization**: on a computer, they can explore figures, tables, protein structures, and other results in interactive viewers, except [animations](https://claude.com/docs/claude-science-in-claude/interactive-viewers.md#animate-your-data). They don't need to add the **Claude Science** plugin, as long as your organization makes it available to them. Treat files you attached as shared with them too. If they [continue the chat](#continue-a-shared-analysis), they keep a copy of its messages and files. A result's **Details** can also give them the names of its data files and the code Claude ran in the chat, including any keys or passwords typed into it.
* **People outside your organization, or anyone you share with from an individual plan**: they can read the messages, but can't open figures, tables, or other files.

On Team and Enterprise plans, sharing a chat in which Claude ran code needs all of these settings on in [**Organization settings > Data and privacy**](https://claude.ai/admin-settings/data-privacy-controls):

* **Share chats**
* **Share chats that use connectors**, even if the chat used no connector
* **Share cloud sessions**

To share a chat outside your organization, **Share chats externally** must also be on. It's off by default.

The interactive viewers also need **Artifacts** on in [**Organization settings > Artifacts**](https://claude.ai/admin-settings/artifacts).

## Continue a shared analysis

On Team and Enterprise plans without HIPAA compliance enabled, you can build on the results in a Claude Science chat that someone in your organization shared. Open the shared chat on a computer, then start your own chat in either way:

* **Continue the analysis**: select **Continue in your own chat** at the bottom, and tell Claude what to do next.
* **Ask about one result**: open a figure or table, click the part you want to ask about, and send a comment. The comment goes to Claude in your new chat.

Your chat keeps a copy of the shared messages and files, including files your teammate attached. Their chat doesn't change.

## Share a single result

You can share a link to a result, such as a figure, table, or protein structure, without sharing the chat. Open the result in your chat on a computer, select **Share** above it, and choose who can see it. Some results don't have a **Share** button, including SVG figures and, on individual plans, PDFs made with LaTeX.

The link shows a copy of the version you shared. To update that copy, open the newer version and select **Share** (or **Shared**) again. A shared notebook file includes its code, so check it for keys and passwords first.

## Write up results together

Ask Claude for a doc: "Turn these results into a Claude Doc I can share with my lab." Open the doc and select **Share** to invite people. In [Claude Docs](https://support.claude.com/en/articles/16923645), people with edit access can write at the same time, leave comments, and ask Claude for changes.

## Share a project

On Team and Enterprise plans, [share a project](https://support.claude.com/en/articles/9519189) so teammates can start their own Claude Science chats from the same files and instructions. Open the project and select **Share**. If you see a **Project coordinator** switch when you create a project to share, turn it off. Claude Science doesn't work with it in shared projects yet.

Projects you [added from the Claude Science desktop app](https://claude.ai/move-claude-science) can be shared the same way. Check a project's files first, because teammates can see them. The files include your chats' titles, code, and outputs, and any chats or project memories that came over as files.

## Share a pipeline as a skill or plugin

Save a pipeline as a [skill](https://claude.com/docs/skills/how-to.md), so everyone in your lab can run the same steps on their own data. To bundle several skills with the connectors they use, [make a plugin](https://claude.com/docs/plugins/create-with-claude.md). Sharing either one needs a Team or Enterprise plan.

1. In the chat where you ran the analysis, ask Claude: "Package this RNA-seq pipeline as a .skill file for my lab. Include the scripts, package versions, and quality control thresholds. Leave out data and keys."
2. Select **Save skill** on the `.skill` file that Claude sends.
3. In a new chat, test the skill on a dataset you know well.
4. Open the skill's menu in [your skills](https://claude.ai/customize/skills/yours), select **Share**, and add your teammates.

Teammates who turn the skill on can ask Claude to run it, and they get your updates. To run it on [their own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md), they need a copy of its scripts on that machine.

Share a plugin the same way, from [your plugins](https://claude.ai/customize/plugins/yours). This includes Specialists you [added from the Claude Science desktop app](https://claude.ai/move-claude-science), which come over as plugins.

## Give a member's skill or plugin to your whole organization

On Team and Enterprise plans, an Owner can add a member's skill or plugin for everyone, after that member publishes it:

1. In [**Organization settings > Policy**](https://claude.ai/admin-settings/skills?tab=policy), check that **Publishing** is set to **Open** or **Requires review**.
2. Ask the member to open their skill or plugin and select **Publish to org**.
3. If you require review, open their request in [**Organization settings > Requests**](https://claude.ai/admin-settings/skills?tab=requests), select **Approve**, and confirm.
4. In [**Organization settings > Plugins**](https://claude.ai/admin-settings/skills?tab=inventory), find the published copy, which is the one not marked **Member**. Open the menu at the end of its row and select **Default access**.
5. Choose **Added by default** to let members turn it off, or **Required** to keep it on.

> [!NOTE]
>
> If your settings have one **Plugins & skills** page, use its **Policy**, **Requests**, and **Inventory** tabs, and choose **Installed by default** or **Required**.

The member's later edits reach everyone only when they publish again. For custom roles and access by group on Enterprise plans, see [Manage plugins for your organization](https://claude.com/docs/plugins/admin.md).
