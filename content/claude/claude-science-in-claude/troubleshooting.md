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

## When Claude can't find the code for a figure you moved

If you added your work from the Claude Science desktop app on or before December 16, 2026, some figures may be missing their scripts. You can add them unless you've since shared, upgraded, or archived the project. Quit the Claude Science app, reload [claude.ai/move-claude-science](https://claude.ai/move-claude-science), and add your work again. Then start a new chat in the project, and ask Claude to use the figure's saved script in "How this was made - more.txt".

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
* In the [new version of projects (beta)](https://support.claude.com/en/articles/9517075-what-are-projects#h_e9fb2a161e), Claude Science doesn't work in shared projects yet. Use a project that's private to you, or start a new chat outside the project.
* On a Pro, Max, or Ultra plan, check that **Create and edit files** is on in **Settings > Capabilities**. In some accounts, it's called **Code execution and file creation**. On Team and Enterprise plans, an Owner controls this setting.

## When Claude can't reach a website or database

If a lookup fails in the [new version of projects (beta)](https://support.claude.com/en/articles/9517075-what-are-projects#h_e9fb2a161e), such as one that needs your saved API key, start a new chat outside the project.

> [!NOTE]
>
> If the code runs on a machine you connected, see [Let code reach more websites](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#let-code-reach-more-websites).

Some plugins look things up on public websites. If Claude can't reach a site that a plugin covers, add the plugin that covers the site. On Team and Enterprise plans, an Owner may need to add it first. [Connectors and skills](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md) shows what each one covers.

If Claude can't search OpenAlex for papers, its site (`api.openalex.org`) may be [waiting to be allowed](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md#allow-a-new-site-from-a-plugin-update).

On a Pro, Max, or Ultra plan, also check these in [**Settings > Capabilities**](https://claude.ai/settings/capabilities):

* **Use the internet while making files** (in some accounts, **Allow network egress**) is on.
* **Allow plugin-listed web requests** is on.
* No new plugin site is waiting for you to allow it. If a notice says one is, select **Review…**, then select **Allow**.

On Team and Enterprise plans, ask an Owner to check that the **Allow network egress** and **Allow plugin-listed web requests** toggles are on in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities). If a plugin update added the site, an Owner may need to [allow it](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md#allow-a-new-site-from-a-plugin-update) there too. Searching scientific databases and other websites may not be available for your organization.

To let Claude reach a site that no plugin covers, on a Pro, Max, or Ultra plan look for allowed websites or allowed domains in **Settings > Capabilities**. On Team and Enterprise plans, ask an Owner.

Then ask again. If Claude still can't reach the site, wait a few minutes and start a new chat. Network settings in the Claude Science desktop app don't apply in Claude by themselves.

## When R shows an SSL connect error

If R on [your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md) fails with `SSL connect error`, the site may use outdated encryption that its admin needs to update. Until then, ask Claude to download the file with R's `curl` package, with `ssl_cipher_list` and `ssl_ec_curves` set to `"DEFAULT"`.

## When a service needs an API key

[Save an API key](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md#save-an-api-key-for-a-site) for a site listed in **Settings > Capabilities > Credentials**. Add the key there or on the card under Claude's reply, and keep it out of your messages.

* **The site didn't accept your saved key**: the key may have expired, or may not allow what Claude asked for. Select **Replace key** and paste a new one.
* **Claude didn't use your saved key**: start a new chat that isn't shared, connected to your own compute, or in the new version of projects (beta). In **Settings > Capabilities**, check that **Allow plugin-listed web requests** is on, and remove the site from your allowed websites. On Team and Enterprise plans, an Owner controls both. If **Credentials** shows **Needs update** next to the site, save the key again.
* **The site isn't listed**: add or turn on the plugin that covers the site. [Allow the site](https://claude.com/docs/claude-science-in-claude/connectors-and-skills.md#allow-a-new-site-from-a-plugin-update) if it's waiting after a plugin update, and remove it from your allowed websites. On Team and Enterprise plans, an Owner does both. If no plugin lists the site, you can't save a key for it. Some services let you sign in through a connector instead.
* **Your organization doesn't allow API keys for plugins**: ask an Owner to turn on the **API keys for plugins** toggle in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities).

Use a connector when the service has one, because it doesn't put a key where code can read it. If there's no connector and you accept the risk, Claude can use an API key from a file on [your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md). Claude asks first, then tells you how to save the key.

> [!WARNING]
>
> Keeping a key in a file isn't recommended. Any code that can read the file, including a malicious package, could send your key to any site it can reach. Use a key with limited access that you can revoke, and never paste it into the chat.

## When code doesn't run on your computer

If Claude can't run code on your own computer, look for a notice above the message box:

* **Can’t reach**, followed by your computer's name: check that the computer is awake and online, with the Claude desktop app open. A VPN or firewall can also block the connection. Then select **Try again**.
* **Code can’t run on this computer yet**, in the desktop app: select **See how to fix**. Depending on the cause, reinstall the app, update your operating system, or, on Windows, turn on **Virtual Machine Platform** in **Windows Features** and restart your computer. Code runs in the cloud until you fix it, if your organization allows that.

If the desktop app asks whether Claude can use your computer, select **Allow for 30 days** to run code there. If you declined earlier, turn on **Allow Claude access to this computer** in **Settings > Desktop app**.

If you don't see a notice, check the [setup steps for your computer](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-your-own-computer) and the [settings for Team and Enterprise plans](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#team-and-enterprise-plans).

## When code runs out of memory

If code in the virtual machine on your own computer fails with **Out of memory** or `failed: oom`, [raise the memory limit](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-your-own-computer), then ask Claude to try again.

If the desktop app shows **This analysis ran out of memory**, select the button that raises the limit, such as **Raise limit to 12 GB**, and follow the steps. Applying the new limit stops any running jobs.

## When your server, lab machine, or cluster doesn't connect

Try these fixes for [your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-a-server-lab-machine-or-cluster):

* **The machine isn't in the list, or stops responding**: run the **Add compute** command on it again. Check that you signed in there with the same Claude account and organization. Signing out of Claude Code doesn't change the account, so to switch accounts, add `--switch-account` to the end of the **Add compute** command.
* **Claude says the chat can't use the machine**: start a new chat on [claude.ai](https://claude.ai) in your browser.
* **You're connecting Windows Subsystem for Linux (WSL)**: run the **Add compute** command in the Ubuntu terminal, and leave it open. If that doesn't work, [connect over SSH](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#connect-to-wsl-on-windows) instead. For smaller jobs, use the [virtual machine on your PC](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-your-own-computer).
* **You need `sudo` and don't have it**: ask the machine's admin to run the line shown in the terminal. It installs bubblewrap, which sandboxes Claude's code. Then run the **Add compute** command again.
* **The machine is behind a firewall**: allow outbound HTTPS to `api.anthropic.com`, `platform.claude.com`, `claude.ai`, and `downloads.claude.ai`. To install packages, also allow `pypi.org`, `files.pythonhosted.org`, `conda.anaconda.org`, `cran.r-project.org`, `github.com`, and `*.githubusercontent.com`. If the firewall can't allow these sites, [connect over SSH](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#connect-over-ssh) instead.
* **Your cluster doesn't let programs keep running on the login node**: start a job with `srun --pty bash -l`, and run the command there. The compute node needs internet access, and the connection ends when the job does.

## When a clone, install, or workflow fails on a Mac

With **Run directly on this Mac** or remote control, code runs in a [sandbox](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-your-own-computer). To help protect your Mac, the sandbox blocks some file names that Mac apps use. If code fails with `Operation not permitted`, try these fixes:

* **`git clone` stops at a Mac app in the repository**: ask Claude to get the rest of the repository without the app.
* **`pip` can't install a package, such as PySide6**: ask Claude to add it with its packages tool.
* **Snakemake fails**: use a project folder whose name doesn't end in `.app`. If the workflow has a `resources` folder, change `shadow: "shallow"` to `shadow: "full"`.

## When a figure or table doesn't open

If a figure, table, or other preview stays blank or won't open, your network, VPN, or security software may be blocking `*.claudeusercontent.com`, which Claude uses to show previews. Ask your IT team to allow it, or try another network.

## When Claude asks for approval often

To have Claude ask less often, select **Auto** in the permission setting in the message box. Claude then keeps working without stopping to ask about each step, and [automated safety checks](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork#h_c274f6c9b5) run before it takes most actions. If your message box shows separate **Chat** and **Cowork** options, you don't have this setting yet. [Claude Cowork and chat are one Claude](https://support.claude.com/en/articles/16761823) explains it.

If you have a custom role on an Enterprise plan and a connector's approval prompt doesn't offer **Always allow**, ask an Owner to set that connector to **Always allow** for your role in [**Organization settings > Roles**](https://claude.ai/admin-settings/roles).

## When a message is flagged

If Claude switches models or pauses during a conversation, these Help Center articles say which kinds of requests can be flagged and what happens next:

* [Why Claude switched models in your conversation with Opus models](https://support.claude.com/en/articles/16049681)
* [Why Claude switched models in your conversation with Sonnet models](https://support.claude.com/en/articles/17161993)
* [Why Claude switched models in your conversation with Fable models](https://support.claude.com/en/articles/15363606)

If your organization is in the [Life Sciences Verification Program](https://support.claude.com/en/articles/16975617) (beta) and your admin has assigned more than one use case for you, check that the use case selected matches your work. See [how to check or switch your use case](https://support.claude.com/en/articles/16975617).

## Get help

If this doesn't fix it, [contact support](https://support.claude.com/en/articles/9015913). Include what you asked and what Claude showed.
