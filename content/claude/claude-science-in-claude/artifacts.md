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

# Artifacts in Claude Science in Claude

> Open, comment on, and share your Claude Science results in Claude, and see how each result was made.

Artifacts are the figures, tables, and other files that Claude makes from your analysis and sends you in the chat. If you need a file in another format, ask for it.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **Artifacts in the Claude Science desktop app**: see [Artifacts](https://claude.com/docs/claude-science/artifacts.md)
> * **You're moving from the Claude Science desktop app**: see the [Claude Science migration FAQ](https://claude.com/docs/claude-science/migration-faq.md) for dates and how to add your app work to Claude
> * **Sharing results or writing them up together**: see [Work with your team](https://claude.com/docs/claude-science-in-claude/work-with-your-team.md)
> * **Artifacts in Claude in general**: see [What are artifacts and how do I use them?](https://support.claude.com/en/articles/17153992)

## Question or refine a result with Claude

Open a figure or table and click the part you want to ask about or change, or drag across an area of a figure. Then write a comment. Select **Send** to send it to Claude now, or **Queue** to collect several comments and send them together.

## Get a report or export an analysis

Ask Claude for a report of your analysis, with numbers footnoted to their sources. You can ask for it as a Word file. To hand an analysis to a colleague, ask Claude to export it. The export has a summary, the notebook, the package list, and the results, but not your input data files.

## Edit a LaTeX document

Open a `.tex` file that Claude sent you to see its **Source**, and its **PDF** if Claude compiled one. To change it, select **Edit**, make your changes, then select **Done**. Claude saves the file and compiles a new PDF. If Claude made the file on [your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md), **Done** saves your changes without compiling them, so ask Claude for a new PDF.

## See how a result was made

Open a figure, table, or other scientific result and select **Details** to see its version, when it was made, the code behind it, and the packages that code used.

After Claude has run code with Claude Science, select **Notebook** (the book icon) at the top of the chat to see that code step by step, with its results and figures. You can't edit or run code there, but you can download it as a Jupyter notebook.

To see how a number or figure was made, ask Claude. To have Claude check its work after it has run code with Claude Science, run the Reviewer from the chat's activity panel. Claude can make mistakes. Check any result yourself before you rely on it.

## Share results with teammates

When you [share a chat](https://support.claude.com/en/articles/16762496), teammates get a view-only copy of the conversation so far. To include newer messages, click **Share** in the chat, then click **Update**. On Team and Enterprise plans, people in your organization can explore figures, tables, protein structures, and other results in interactive viewers. They don't need to add the **Claude Science** plugin, as long as your organization makes it available to them. If they [continue the chat](https://claude.com/docs/claude-science-in-claude/work-with-your-team.md#continue-a-shared-analysis), they keep a copy of its messages and files.
