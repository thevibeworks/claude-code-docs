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

# Tools and environments in Claude Science in Claude

> See which languages and packages Claude Science in Claude has, and what happens to data Claude has loaded.

With Claude Science, Claude runs code in Anthropic's cloud by default, or on [your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md): your computer, or a server, lab machine, or cluster that you connect.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **You use the Claude Science desktop app**: see its [tools and environments](https://claude.com/docs/claude-science/tools-and-environments.md)
> * **You're moving from the Claude Science desktop app**: see the [Claude Science migration FAQ](https://claude.com/docs/claude-science/migration-faq.md) for dates and how to add your app work to Claude

## Languages and packages

Claude writes and runs Python code, R code, and shell commands. In the cloud, NumPy, pandas, SciPy, Matplotlib, and other common scientific packages are ready to use. To check for a package, ask Claude in a chat. To use R or install more packages, turn on **Use the internet while making files** (in some accounts, **Allow network egress**). On Team and Enterprise plans, an Owner controls this setting.

On your own computer, Claude can use Python and R with common packages. R downloads the first time you use it, and Claude installs any other Python package your task needs. Code there can download Python packages but can't reach other websites, and steps that need conda or other R packages run in the cloud.

Claude Science doesn't work in Incognito chats.

## Data between steps

While Claude works, your data stays loaded from one step to the next. Build on earlier results or try new ideas without waiting for large files to load again. When a chat is idle, data loaded in memory may be cleared, and Claude can load it again. Data stays loaded longer when code runs on your own computer.
