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

On your own computer, Claude can use Python and R with common packages. R downloads the first time you use it, and Claude can install other Python, conda, CRAN, and Bioconductor packages your task needs. Bioconductor data packages, such as GO.db, don't work there yet. Code there can download packages when the same setting is on.

To let code in the [virtual machine](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-your-own-computer) reach another website, add it in [**Settings > Capabilities**](https://claude.ai/settings/capabilities), then start a new chat. On Team and Enterprise plans, an Owner adds it in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities). Adding sites needs Claude desktop app version 19.9903.1 or later. In a chat, **Any website** and **All domains** let the virtual machine reach only package sites, so list the sites you need instead. In a Cowork task, they open other sites too.

If you [run code directly on Windows](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#run-code-directly-on-windows), Claude can run R scripts with the R you've installed. Conda packages and Claude Science's built-in R don't work yet, and malicious code could reach other websites.

Claude Science doesn't work in Incognito chats.

## Use a package mirror

In the [virtual machine on your own computer](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-your-own-computer), Claude can install Python and conda packages from your organization's mirror. This needs Claude desktop app version 19.9903.1 or later. For a mirror whose name ends in `.lan`, `.internal`, `.local`, or `.home.arpa`, or points to a private network address, use version 19.28495 or later. With version 19.39161 or later, code you [run directly on Windows](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#run-code-directly-on-windows) can use a Python mirror that needs no login.

1. Save the mirror's addresses:
   * **Pro, Max, and Ultra**: in the Claude desktop app, go to **Settings > Capabilities** and fill in **Package mirror**.
   * **Team and Enterprise**: an Owner goes to [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities) and, under **Code execution**, selects **Add** next to **Organization package mirrors**.
2. In **Settings > Capabilities**, turn on **Use the internet while making files** (in some accounts, **Allow network egress**). If allowed sites are set to **None**, add the mirror's host. On Team and Enterprise plans, an Owner does this in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities).
3. If the mirror needs a login, each person adds their own. In the Claude desktop app, go to **Settings > Capabilities**. Under **Package mirror**, select **Add** next to **Your login**, and save your username and password or token. To use a file instead, add the line `machine MIRROR_HOST login USERNAME password TOKEN` to `.claude-science/conda/.netrc` in your home folder. Create the file if needed, and make it readable only by you.
4. Restart the Claude desktop app on each computer.

In the virtual machine, installs fail when the saved mirror can't be reached, for example when you're off your organization's VPN.

On a [server, lab machine, or cluster](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-a-server-lab-machine-or-cluster), Claude installs from the HTTPS mirror named in that machine's `PIP_INDEX_URL`, `pip.conf`, or `.condarc`. If the mirror needs a login, add it to `.netrc` in your home folder there.

Machines you [connect with remote control](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#connect-with-remote-control) can use the mirror an Owner saved if they don't have their own. When you connect, the terminal names the mirror and shows where to save your login. Packages may still come from public sites, for example if the machine's own mirror isn't reachable when Claude Science starts.

## Data between steps

While Claude works, your data stays loaded from one step to the next. Build on earlier results or try new ideas without waiting for large files to load again. When a chat is idle, data loaded in memory may be cleared, and Claude can load it again. Data stays loaded longer when code runs on your own computer.
