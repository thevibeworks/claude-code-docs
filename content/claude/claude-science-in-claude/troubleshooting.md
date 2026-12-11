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

# Troubleshoot Claude Science in Claude

> Fix problems with finding, adding, or using Claude Science in Claude, and see how to contact support.

When Claude Science doesn't work, find the problem you have and try its fixes.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **You use the Claude Science desktop app**: see its [troubleshooting page](https://claude.com/docs/claude-science/troubleshooting.md)
> * **You're moving from the Claude Science desktop app**: see the [Claude Science migration FAQ](https://claude.com/docs/claude-science/migration-faq.md) for dates and how to add your app work to Claude

## When your projects from the Claude Science desktop app are missing

Projects from the Claude Science desktop app stay on the computer or server where you used the app, and appear in Claude only after you [add them](https://claude.ai/move-claude-science). See [Get your work after app access ends](https://claude.com/docs/claude-science/migration-faq.md#get-your-work-after-app-access-ends).

## When you can't find the Claude Science plugin

Try these in the Claude desktop app or on claude.ai:

* Reload the page. In the Claude desktop app, select **View > Reload**. Do this too after you turn on Claude Science in a browser.
* On a Pro, Max, or Ultra plan, go to [claude.ai/science](https://claude.ai/science) or, in the Claude desktop app, to **Settings > Capabilities > Claude Science**.
* Check that you're signed in to the account you want.

Claude Science needs a paid Claude plan. On a Team or Enterprise plan, ask an Owner whether Claude Science and **Artifacts** are on for your organization. Claude Science is in beta, and isn't available to some Team and Enterprise organizations yet.

## When adding the plugins doesn't work

Find what Claude shows you:

* **The setup window doesn't open, or a notice says that Claude Science couldn’t be turned on**: reload the page and try again.
* **Some plugins couldn’t be added**: go to [claude.ai/science](https://claude.ai/science) to check which plugins are on.
* **A plugin can’t currently be added here**: open Claude on your computer.
* **Claude Science needs to be set up first**: reload the page. Then add it at [claude.ai/science](https://claude.ai/science).

## When Claude doesn't use the plugins

Claude decides when to use the plugins. If it answers without them, try these:

* Name Claude Science in your message: "Use Claude Science to compare these two groups."
* If you added the **Claude Science** plugin, ask for it in a new chat. If you see **Science** when you select **+** in the message box, select it before you send your first message.
* Start a new chat that isn't Incognito. In an Incognito chat, Claude can't create files or run code. Do the same if Claude says that some of Claude Science isn't available in the chat.
* Claude Science doesn't work in the [new version of projects (beta)](https://support.claude.com/en/articles/9517075-what-are-projects#h_e9fb2a161e) yet. We're working on it. For now, start a new chat outside the project.
* On a Pro, Max, or Ultra plan, check that **Create and edit files** is on in **Settings > Capabilities**. In some accounts, it's called **Code execution and file creation**. On Team and Enterprise plans, an Owner controls this setting.

## When Claude can't reach a website or database

Some plugins look things up on public websites. If Claude can't reach a site that a plugin covers, add the plugin that covers the site. On Team and Enterprise plans, an Owner may need to add it first. [Connectors and skills](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md) shows what each one covers.

On a Pro, Max, or Ultra plan, also check both of these in **Settings > Capabilities**:

* **Use the internet while making files** (in some accounts, **Allow network egress**) is on.
* **Allow plugin-listed web requests** is on.

On Team and Enterprise plans, ask an Owner to check that the **Allow network egress** and **Allow plugin-listed web requests** toggles are on in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities). Searching scientific databases and other websites may not be available for your organization.

To let Claude reach a site that no plugin covers, on a Pro, Max, or Ultra plan look for allowed websites or allowed domains in **Settings > Capabilities**. On Team and Enterprise plans, ask an Owner.

Then ask again. If Claude still can't reach the site, wait a few minutes and start a new chat. Network settings in the Claude Science desktop app don't apply in Claude by themselves.

## When a service needs an API key

Saved credentials, like API keys and passwords, aren't available in Claude yet. Some services let you sign in through a connector instead.

## When your server, lab machine, or cluster doesn't connect

Try these fixes for [your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-a-server-lab-machine-or-cluster):

* **The machine isn't in the list, or stops responding**: run the **Add compute** command on it again. Check that you signed in there with the same Claude account and organization. Signing out of Claude Code doesn't change the account, so to switch accounts, add `--switch-account` to the end of the **Add compute** command.
* **Claude says the chat can't use the machine**: start a new chat on [claude.ai](https://claude.ai) in your browser.
* **You're connecting Windows Subsystem for Linux (WSL)**: remote control doesn't work there yet, so [connect over SSH](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#connect-to-wsl-on-windows) instead. For smaller jobs, use the [virtual machine on your PC](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-your-own-computer).
* **You need `sudo` and don't have it**: ask the machine's admin to run the line shown in the terminal. It installs bubblewrap, which sandboxes Claude's code. Then run the **Add compute** command again.
* **The machine is behind a firewall**: allow outbound HTTPS to `api.anthropic.com`, `platform.claude.com`, `claude.ai`, and `downloads.claude.ai`. To install packages, also allow `pypi.org`, `files.pythonhosted.org`, `conda.anaconda.org`, `github.com`, and `*.githubusercontent.com`. If the firewall can't allow these sites, [connect over SSH](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#connect-over-ssh) instead.
* **Your cluster doesn't let programs keep running on the login node**: start a job with `srun --pty bash -l`, and run the command there. The compute node needs internet access, and the connection ends when the job does.

## When a figure or table doesn't open

If a figure, table, or other preview stays blank or won't open, your network, VPN, or security software may be blocking `*.claudeusercontent.com`, which Claude uses to show previews. Ask your IT team to allow it, or try another network.

## When Claude asks for approval often

To have Claude ask less often, select **Auto** in the permission setting in the message box. Claude then keeps working without stopping to ask about each step, and automated safety checks run before it takes most actions. If your message box shows separate **Chat** and **Cowork** options, you don't have this setting yet. [Claude Cowork and chat are one Claude](https://support.claude.com/en/articles/16761823) explains it.

If you have a custom role on an Enterprise plan and a connector's approval prompt doesn't offer **Always allow**, ask an Owner to set that connector to **Always allow** for your role in [**Organization settings > Roles**](https://claude.ai/admin-settings/roles).

## When a message is flagged

If Claude switches models or pauses during a conversation, these Help Center articles say which kinds of requests can be flagged and what happens next:

* [Why Claude switched models in your conversation with Opus 5 or Opus 5.5](https://support.claude.com/en/articles/16049681)
* [Why Claude switched models in your conversation with Sonnet 5.5](https://support.claude.com/en/articles/17161993)
* [Why Claude switched models in your conversation with Fable models](https://support.claude.com/en/articles/15363606)

If your organization is in the [Life Sciences Verification Program](https://support.claude.com/en/articles/16975617) (beta) and your admin has assigned more than one use case for you, check that the use case selected matches your work. See [how to check or switch your use case](https://support.claude.com/en/articles/16975617).

## Get help

If this doesn't fix it, [contact support](https://support.claude.com/en/articles/9015913). Include what you asked and what Claude showed.
