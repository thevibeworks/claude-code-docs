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

# Use the built-in browser

> Hand off web work to Claude in a browser beside your conversation, choose between it and Chrome, and control which sites stay signed in.

The built-in browser lets you hand off the web part of a task without giving up your own tabs. It opens beside your conversation, where you can watch Claude visit pages, click, and fill in forms. Any account you sign in to there stays available for future tasks, so choose with care.

The built-in browser comes with [Claude Desktop](https://claude.com/download) for macOS, Windows, and Linux (beta). It's available on [Pro, Max, Ultra, Team, and Enterprise plans](https://claude.com/pricing), unless your organization's owner has turned it off. Keep the desktop app open and online while Claude browses, even if your task runs in the cloud.

## Hand off web work

In Claude Desktop, describe what you want from the web, and the browser opens for you. For example:

> *Compare delivery times on these three suppliers' sites and put them in a table.*

The finished table appears in your conversation.

While Claude works, you can follow along in the side panel or move on to something else. Links you select in the conversation open there too. You can also keep steering the task from the web or your phone.

## Choose where Claude browses

You can also have Claude work in your own Chrome browser, through an extension. Each option suits a different kind of work:

| | Built-in browser | Claude in Chrome |
| - | - | - |
| **Best for** | Work you want to hand off | A page you already have open |
| **Accounts** | Ones you sign in to there, or import | Ones you're already signed in to |
| **Setup** | None | [Install the extension](https://support.claude.com/en/articles/12012173) |

If you already use Claude in Chrome, it stays your default. Otherwise, the built-in browser is the default. To change the default at any time:

1. Go to **Settings > Capabilities** and find **Where Claude works**. If you don't see that section, go to **Settings > General** and find **Tasks**.
2. Under **Preferred browser**, choose **Built-in browser** or **Chrome (Claude in Chrome)**.

> [!NOTE]
>
> **Legacy:** If your message box shows **Chat** and **Cowork**, find **Preferred browser** in **Settings > Cowork**.

To use the other browser for a single task, ask for it by name. For example:

> *Use Claude in Chrome to summarize the report I have open.*

If that browser isn't available, Claude tells you and asks before switching. If you didn't name one, Claude continues with whichever browser is available.

On Team and Enterprise plans, an owner controls both options. If one is missing, ask your admin to check [Set up browser use](https://claude.com/docs/cowork/browser-setup.md) for the settings.

On Pro, Max, and Ultra plans, you may also have a cloud browser (beta). Check [Use the cloud browser in Claude](https://support.claude.com/en/articles/18442783) for how it works.

## Browse from web and mobile

You can start a task away from your desk if your preferred browser is ready:

* **Built-in browser**: Claude Desktop needs to be open and online on your computer.
* **Claude in Chrome, from the web**: Chrome needs to be open with the extension signed in. You don't need a connected computer, unless your organization requires trusted devices.
* **Claude in Chrome, from your phone**: your conversation needs a connected computer, but the desktop app doesn't have to be open.

> [!NOTE]
>
> **Legacy:** If your message box shows **Chat** and **Cowork**, using Claude in Chrome from the web also needs a connected computer.

## Sign in to sites

> [!NOTE]
>
> Anything you sign in to inside the built-in browser is available to Claude in future Cowork sessions on that computer. Be deliberate about which sites you sign in to, especially sites that handle money or personal information.
>
> To see how long Anthropic keeps your conversations, check the Privacy Center for [individual](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data) or [Team and Enterprise](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data) plans.

You can sign in to each site as you go, and your logins stay saved across sessions until you clear your browsing data or they expire. To start with sites you already use, import cookies from one of these browsers:

* **macOS and Linux (beta)**: Chrome, Edge, Brave, Chromium, or Firefox
* **Windows**: Firefox

Import isn't available from Safari. To bring your sites over:

1. The first time the built-in browser opens, find **Stay signed in to your sites** and select **Import cookies**. If you skip this prompt, open the browser panel's **⋮** menu and select **Import cookies**.
2. Choose a browser to import from.
3. Clear any site you don't want, then confirm. Every site starts selected, with banking, email, and sign-in providers labeled and listed first.

To sign out of your sites, open the same **⋮** menu and select **Clear browsing data**. You'll need to sign in to your sites again. The browser in Claude Code may be signed out too.

On Team and Enterprise plans, an owner can turn off cookie import. You won't see the option then, but you can still sign in to sites directly.

### Secure sign-in form

When a site asks you to sign in, Claude may show you a secure sign-in form. Check the site's address on the form, then enter your details or decline. The browser fills them in on the site, and the form is designed to keep your password out of your conversation with Claude. It doesn't remove every risk. For example, if a site shows what you entered, Claude may be able to read it.

Once you're signed in, Claude can act as you on that site. The form needs Claude Desktop on macOS or Windows, and isn't available on every site or in every organization. If it doesn't appear, sign in on the site yourself, and don't type your password into the chat.

## Sign-in codes

When a site asks for a one-time sign-in code, Claude can show you a secure sign-in form to type it into. The form is designed to keep a code you type out of your chat.

Claude can also find the code in your connected apps, such as email, and offer it for you to approve. Select **Fill in** to use it, or **Type it instead**. Claude sees a code that it finds, and that code stays in the chat. On some sites, you'll need to type the code yourself. Check the site named on the form, and only enter or approve a code you asked for.

Sign-in codes [aren't available in some organizations](https://claude.com/docs/cowork/browser-setup.md#secure-sign-in-form). On Team and Enterprise plans, an owner [controls whether Claude can find codes](https://claude.com/docs/cowork/browser-setup.md#allow-or-block-finding-sign-in-codes).

### PINs, security answers, API keys, and passcodes

Claude can also ask for a PIN, a security answer, or an API key in a secure form, which is designed to keep what you type out of your chat. If the site shows or keeps it on the page, Claude may be able to read it. The form isn't available on every site.

If a page asks for a shared passcode, such as one for an event, Claude can ask you for it or offer one it found. A passcode that Claude finds stays in the chat. Passcodes aren't available in every organization.

PINs, security answers, API keys, and passcodes need the latest version of Claude Desktop. On Team and Enterprise plans, the **One-time sign-in codes** setting must be on for Claude to offer a passcode it found.

## CAPTCHAs and other human checks

Claude is designed to ask you before it tries a CAPTCHA or other human check. In Claude Desktop, select **Let Claude try** to give permission, **Go to the page** to complete the check yourself, or **Dismiss** to have Claude leave it alone. Your permission covers one check on one site, for up to three minutes. **Let Claude try** isn't available on every site or in every task.

On Team and Enterprise plans, an owner has to allow **Let Claude try** first. If you complete a check yourself, tell Claude when you're done. You're responsible for following each site's terms, including any limits on automated access.

## What Claude can see

The built-in browser is separate from your own browser. In the built-in browser, Claude doesn't see logins from your own browser unless you choose to import them.

When you type into a page in the built-in browser, Claude is designed not to see:

* Passwords in password fields
* Credit card information
* One-time codes
* Other information we detect as sensitive, such as Social Security numbers

Detection won't catch everything. Other sensitive information you enter might enter Claude's context. Claude does see a [sign-in code that it finds](#sign-in-codes) in your connected apps.

> [!WARNING]
>
> Don't enter information in the browser that you don't want Claude to see.
>
> To help protect sensitive information:
>
> * Import cookies only for sites your tasks need
> * Handle payments, banking, and medical accounts yourself, in your own browser
> * Clear your browsing data after signing in to a site you don't want Claude to use again

## Approvals and safety

The permission setting in the message box switches between Auto and Manual. The built-in browser runs the same safeguards as Claude in Chrome:

* In Manual, Claude asks before acting on a site for the first time, unless you've already allowed it
* In Auto, automated safety checks run before most actions
* Some high-risk sites are blocked

To review the sites you've allowed, open the browser panel's **⋮** menu and select **Manage allowed sites**.

> [!NOTE]
>
> **Legacy:** If your message box shows **Chat** and **Cowork**, Manual is **Manually approve** and Auto is **Automatically approve**.

Any AI agent that acts in a browser can be targeted by prompt injection, where instructions hidden in a webpage try to redirect Claude. These safeguards reduce that risk but can't remove it. Start with sites you trust, stay close to tasks with real consequences, and stop the task if something looks off.

> [!WARNING]
>
> We strongly advise against using the built-in browser or Claude in Chrome to manage or take actions involving sensitive information, such as financial accounts, medical information, or other people's personal data.

## Next steps

* Check [Use Cowork safely](https://claude.com/docs/cowork/safety.md) to limit what Claude can reach
* Check [Use Claude in Chrome safely](https://support.claude.com/en/articles/12902428) before you hand off work in your own browser
