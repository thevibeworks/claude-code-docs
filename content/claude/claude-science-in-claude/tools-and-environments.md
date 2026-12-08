> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Tools and environments in Claude Science in Claude

> See which languages and packages Claude Science in Claude has, and what happens to data Claude has loaded.

In Claude Science in Claude, Claude runs code in the cloud by default, or on [your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md), such as an HPC cluster or your computer. For how this works in any chat, see [Create and edit files with Claude](https://support.claude.com/en/articles/12111783).

> [!NOTE]
>
> For the Claude Science desktop app, see its [tools and environments](https://claude.com/docs/claude-science/tools-and-environments.md).

## Languages and packages

Claude writes and runs code, such as Python and shell commands. In the cloud, common scientific packages are ready to use, such as NumPy, pandas, SciPy, and Matplotlib. To check for a package, ask Claude in a chat. Claude can install more Python packages if **Use the internet while making files** (in some accounts, **Allow network egress**) is on. On Team and Enterprise plans, an Owner controls this setting.

On your own computer, code can download Python packages and use R with common packages, but can't reach other websites. Some Python packages, like SciPy and scikit-learn, aren't preinstalled there, so ask Claude to install them by name. R downloads the first time you use it. Steps that need conda or other R packages run in the cloud.

Code doesn't run in Incognito chats.

## Data between steps

While Claude works, it keeps your data loaded from one step to the next, so you can build on earlier results and try new ideas without waiting for large files to load again. When a chat is idle, data loaded in memory may be cleared, and Claude can load it again. Data stays loaded longer when code runs on your own computer.
