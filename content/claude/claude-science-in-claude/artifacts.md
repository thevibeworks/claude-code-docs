> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Artifacts in Claude Science in Claude

> See what Claude makes in Claude Science in Claude, and how to ask how a result was made.

In Claude Science in Claude, the results of an analysis are files, such as figures and tables, that Claude sends you in the chat.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **Artifacts in the Claude Science desktop app**: see [Artifacts](https://claude.com/docs/claude-science/artifacts.md)
> * **Artifacts in Claude in general**: see [What are artifacts and how do I use them?](https://support.claude.com/en/articles/17153992)

## Get your results

Claude saves each figure as one file, usually a PNG, and each table as a CSV file. If you need a figure as SVG or PDF, ask for it. Claude sends you each finished file in the chat.

On a computer, select a file to open it beside your conversation. If a file type has no preview, you can download it.

## Comment on a result

On a computer, open a figure or table, click the part you want to ask about or change, and write a comment. Select **Send** to send it to Claude now, or **Queue** to collect several comments and send them together.

## Get a report or export an analysis

Ask Claude for a report of your analysis, with numbers footnoted to their sources. You can ask for it as a Word file. To hand an analysis to a colleague, ask Claude to export it. The export has a summary, the notebook, the package list, and the results, but not your input data files.

## Edit a LaTeX document

On a computer, open a `.tex` file that Claude sent you to see its **Source**, and its **PDF** if Claude compiled one. To change it, select **Edit**, make your changes, then select **Done**. Claude saves the file and compiles a new PDF. If Claude made the file on [your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md), **Done** only saves it, so ask Claude to compile it.

## See how a result was made

Open a figure, table, or other scientific result and select **Details** to see how it was made. You can see its version, when it was made, the code behind it, and the packages that code used, so you can check the work or reproduce it.

After Claude has run code with Claude Science, select **Notebook** (the book icon) at the top of the chat to see that code step by step, with its results and figures. You can't edit or run code there, but you can download it as a Jupyter notebook. In a long chat, the earliest steps may be missing.

Ask Claude how it made a number or a figure, and check any result you rely on. After Claude has run code with Claude Science, you can also run the Reviewer from the chat's activity panel to have Claude check its work.

## Share results with teammates

On Team and Enterprise plans, you can [share a chat](https://support.claude.com/en/articles/16762496) with people in your organization. On a computer, they can explore results such as figures, tables, and protein structures in interactive viewers. They don't need to add the **Claude Science** plugin, as long as your organization makes it available to them.
