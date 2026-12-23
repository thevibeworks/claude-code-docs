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

# Get started with Claude Science in Claude

> Add Claude Science in Claude to your account, attach a file, and run your first analysis in a chat.

Claude Science in Claude is a set of plugins and interactive viewers for analyzing data, searching the literature, and exploring your results in a chat. For who can use it, see [the overview](https://claude.com/docs/claude-science-in-claude/overview.md#who-can-use-claude-science-in-claude).

> [!NOTE]
>
> For the standalone Claude Science desktop app, including when access ends and how to move your work to Claude, see its [overview](https://claude.com/docs/claude-science/overview.md).

## Add Claude Science in Claude

On a Pro, Max, or Ultra plan, add the plugins at [claude.ai/science](https://claude.ai/science) on a computer. After you add them, you can use them on your phone or tablet, too.

On Team and Enterprise plans, an Owner turns on Claude Science in Claude first, in [**Organization settings > Claude Science**](https://claude.ai/admin-settings/claude-science). If an Owner hasn't already installed the plugins for you, add them at [claude.ai/science](https://claude.ai/science).

If your organization hasn't set up Claude Science and allows requests for it, select **Request access** at [claude.ai/science](https://claude.ai/science) to ask an Owner. On a Team plan, Claude may also offer **Request access** in a chat on your computer. Owners find your request on the [**Requests** tab](https://claude.ai/admin-settings/notifications?tab=requests) in **Organization settings**, under **Notifications** or **Home**.

**1. Open setup**

* **From claude.ai/science**: go to [claude.ai/science](https://claude.ai/science) and turn on Claude Science.
* **From a chat**: Claude may offer to set it up when your question suits it, or when you ask for it. If you selected **Not now** earlier, go to [claude.ai/science](https://claude.ai/science).

**2. Choose what to add**

Add one or both sets of plugins:

* **Claude Science: Research and analysis**: the **Claude Science** plugin, for any field of research. With its skills, you can analyze data, check papers, and make figures with Claude.
* **Claude Science: Life sciences**: plugins for genetics, proteins, drug research, and other life sciences fields. It also connects Claude to PubMed, bioRxiv, ChEMBL, Clinical Trials, and other research databases. You need Research and analysis to use it.

To see what each plugin covers, go to [Connectors and skills](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md).

**3. Check the settings**

* **Create and edit files** (in some accounts, **Code execution and file creation**): lets Claude run code. Claude Science can't run analyses or skills in chats without it.
* **Allow plugin-listed web requests**: lets Claude look things up on the websites that the plugins list. Without it, the plugins are limited.
* **Use the internet while making files**: lets Claude install packages. Claude also needs it to reach the websites that the plugins list.

**4. Start using the plugins**

Bring Claude a question from your research, or [run your first analysis](#run-your-first-analysis). If Claude can't reach a website or database yet, wait a few minutes and start a new chat. If it still can't, see [Troubleshooting](https://claude.com/docs/claude-science-in-claude/troubleshooting.md#when-claude-can%E2%80%99t-reach-a-website-or-database).

After you add the plugins, Claude Science works in chats on your phone, too. To explore results in interactive viewers, open the chat on a computer. To add or manage plugins later, go to [claude.ai/science](https://claude.ai/science) on a computer.

## Run your first analysis

To run an analysis, you need the **Claude Science: Research and analysis** set. To start without your own data, open an example session at [claude.ai/science](https://claude.ai/science) and send a message at the end to continue it in your own chat.

**1. Attach a file**

Start a new chat and [attach your data](https://support.claude.com/en/articles/8241126). To use a whole folder, open the Claude desktop app, select **+** in the message box, and then select **Add folder**.

**2. Ask your question**

Select **Science** in the message box's **+** menu or name Claude Science in your message, then ask about your file. This example asks Claude to compare two groups:

```text theme={null}
Use Claude Science to test whether the treated and control groups in this
file differ. Tell me which test you'd use and why before you run it, then
make a figure.
```

**3. Approve the code, if asked**

If Claude asks before it runs code, check the code and approve it. To have Claude ask less often, change the [permission setting](https://claude.com/docs/claude-science-in-claude/core-concepts.md#permission-settings) in the message box from **Manual** to **Auto**.

**4. Review your results**

Claude runs the analysis and sends you figures, tables, and other files in the chat. Open a figure or table, click the part you want to question or change, and [write a comment](https://claude.com/docs/claude-science-in-claude/artifacts.md#question-or-refine-a-result-with-claude) for Claude.

When a chat is idle, data loaded in memory may be cleared. Claude can load it again when you continue.

## Next steps

* [Core concepts in Claude Science in Claude](https://claude.com/docs/claude-science-in-claude/core-concepts.md)
* [Connectors and skills](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md), which lists what each plugin covers
* [How Claude Science in Claude compares](https://claude.com/docs/claude-science-in-claude/whats-different-in-claude.md), if you used the Claude Science desktop app
