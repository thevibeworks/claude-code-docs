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

# Set up browser use for Team and Enterprise plans

> Choose which browsers Claude can use in your organization, control cookie import, and manage which sites are allowed.

You control how Claude browses the web in your organization. You can turn on the browser built into the desktop app, the Claude in Chrome extension, or both.

## Availability

Browser controls are available on [Team and Enterprise plans](https://claude.com/pricing). The built-in browser works in [Claude Desktop](https://claude.com/download) on macOS, Windows, and Linux (beta). When the desktop app is online, it's also available on web and mobile.

If your organization has **Chat and Cowork unified** turned on, check the setup article for your plan too: [Team](https://support.claude.com/en/articles/18342806) or [Enterprise](https://support.claude.com/en/articles/17444462).

## Compare the two browsers

| | Built-in browser | Claude in Chrome |
| - | - | - |
| **Where Claude works** | The side panel of the desktop app | The page users already have open in Chrome |
| **Accounts** | Ones users sign in to there, or import | Ones users are already signed in to |
| **Setup** | Nothing to install, but the desktop app needs to be open and online | Deploy or install the extension |

The built-in browser is separate from users' own browsers. In the built-in browser, Claude doesn't see logins from users' own browsers unless they choose to import them.

With either browser, web tasks consume more usage than regular chats.

## Approvals and safety

Both browsers run the same safety layers:

* In Manual, Claude asks before acting on a site for the first time, unless the user has already allowed it
* In Auto, automated safety checks run before most actions
* Some high-risk sites are blocked

Those automated checks can see the latest screenshot, and Anthropic can keep a copy of that screenshot in its record of the check. Both are also designed to hide some sensitive information users enter, such as passwords and credit card information, but detection won't catch everything. Check [Use the built-in browser](https://claude.com/docs/cowork/built-in-browser.md) and [Use Claude in Chrome safely](https://support.claude.com/en/articles/12902428) for details.

> [!NOTE]
>
> **Legacy:** For users whose message box shows **Chat** and **Cowork**, Manual is **Manually approve** and Auto is **Automatically approve**.

To stop users from choosing **Skip all approvals** for scheduled tasks and the built-in browser, go to [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities) and turn off the **Allow "Skip all approvals" mode** setting.

## Turn the built-in browser on or off

First, check whether the built-in browser is already on for your plan:

* **Team plans:** On by default.
* **Enterprise plans:** On by default unless you've turned it off.
  * In organizations that have enabled HIPAA, the built-in browser stays off until an owner turns it on in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities). Check [Unified Claude coverage for HIPAA customers](https://support.claude.com/en/articles/17318731) to see if your configuration includes it.

To change the setting for your organization:

1. Sign in to Claude as an Owner or Primary Owner.
2. Go to [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities).
3. Find **Built-in browser** and turn it on or off.

If you turn the built-in browser off, neither your users nor Claude can open it. Claude in Chrome isn't affected. On the latest desktop app, the browser in Claude Code then opens only local development servers.

> [!NOTE]
>
> On Enterprise plans, users aren't notified automatically when you turn the built-in browser on, so let them know through your internal channels.

Two Claude Code managed settings can also restrict or turn off the built-in browser. Check [how they apply to Cowork and chat](https://code.claude.com/docs/en/desktop#external-browsing-settings-also-apply-to-cowork-and-chat).

## Allow or block cookie import

Users can import cookies and site data from another browser on their computer, so sites open already signed in. Cookie import is on by default on Team and Enterprise plans. In organizations that have enabled HIPAA, it stays off until an owner turns it on.

To allow or block cookie import:

1. Go to [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities).
2. Under **Built-in browser**, turn **Import cookies from other browsers** on or off. This setting appears only while **Built-in browser** is on.

When it's off, users don't see any option to import cookies, and the desktop app refuses an import. They can still sign in to sites directly. Cookies and site data imported earlier stay until the user clears their browsing data or they expire. A change can take up to an hour to reach a desktop app that's already running.

If your organization has the Compliance API turned on, changes to this setting are recorded there as `built_in_browser_data_import_enabled`. They don't appear as their own event in the audit log export.

## Turn Claude in Chrome on or off

Claude in Chrome is on by default on Team plans. On Enterprise plans, it turns on by default unless you've already disabled it. In organizations that have enabled HIPAA, the Claude in Chrome extension stays off until an Owner or Primary Owner turns it on in **Organization settings**.

To change the setting for your organization:

1. Open the [Claude in Chrome settings](https://claude.ai/admin-settings/browser-extension). Depending on your layout, you'll land on **Organization settings > Claude in Chrome**, or on **Browser access** in **Organization settings > Capabilities**.
2. Turn Claude in Chrome on or off.

Your site allowlist and blocklist apply to both the extension and the built-in browser, including the browser in Claude Code. To edit them, select **Manage site permissions** under **Browser access**. If you don't see **Browser access**, the lists are in **Organization settings > Claude in Chrome**, under **Site permissions**. Check [Claude in Chrome admin controls](https://support.claude.com/en/articles/13065128) for setup, deployment, and pilot guidance.

> [!TIP]
>
> **Best practice:** For organizations handling sensitive data, we recommend a restrictive allowlist.

## Secure sign-in form

In the built-in browser and Claude in Chrome, Claude may ask users to enter their sign-in details in a secure sign-in form, including in scheduled tasks and on single sign-on pages. The form is designed to keep passwords out of the conversation with Claude, but it doesn't remove every risk. It has no setting of its own: if you turn a browser off, Claude can't request the form for that browser. For tasks started on claude.ai or in the Claude app, the form needs Claude Desktop on macOS or Windows.

The secure sign-in form and [sign-in codes](https://claude.com/docs/cowork/built-in-browser.md#sign-in-codes) aren't available in some organizations, including those that have enabled HIPAA, zero data retention, or customer-managed encryption keys.

## Allow or block finding sign-in codes

Users can have Claude find a one-time sign-in code in their connected apps, such as email, and offer it for them to approve. A code that Claude finds stays in the chat and in any compliance logs. This feature [isn't available in some organizations](#secure-sign-in-form).

* **Team plans:** On by default.
* **Enterprise plans:** Off by default. On January 19, 2027, it turns on by default where it's available, unless an owner has chosen to keep it off.

To choose whether Claude can find sign-in codes, go to [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities) and turn **One-time sign-in codes** on or off. The setting applies to everyone in your organization and also covers [passcodes](https://claude.com/docs/cowork/built-in-browser.md#pins-security-answers-api-keys-and-passcodes). When it's off, users can still type a sign-in code themselves, but Claude can't find a passcode for them to approve. A change can take up to an hour to reach a desktop app that's already running.

On Enterprise plans, to keep the setting off past January 19, 2027, go to [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities) before January 18. Under **One-time sign-in codes**, click **Keep disabled**, even though the setting already shows as off.

## Allow or block CAPTCHA attempts

The **CAPTCHAs and other human checks** setting lets users select **Let Claude try** when a site shows a CAPTCHA, for example in the built-in browser or Claude in Chrome. The setting is off by default on Team and Enterprise plans, and isn't available to organizations that have enabled HIPAA. While it's off, users can still complete a check themselves.

To turn it on, sign in as an Owner or Primary Owner, go to [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities), and turn on the **CAPTCHAs and other human checks** setting. On Enterprise plans, users with custom roles also need the capability of the same name. If a list of roles opens, review the selected ones, then click **Turn on**.

## Help users choose a browser

If you turn on both browsers, each user can choose which one Claude opens first. Users who already use Claude in Chrome keep it as their default, and everyone else starts with the built-in browser. To help your users change the default, share these steps:

1. Go to **Settings > Capabilities** and find **Where Claude works**. If you don't see that section, go to **Settings > General** and find **Tasks**.
2. Under **Preferred browser**, choose **Built-in browser** or **Chrome (Claude in Chrome)**.

> [!NOTE]
>
> **Legacy:** If the message box shows **Chat** and **Cowork**, find **Preferred browser** in **Settings > Cowork**.

If a user's preferred browser isn't available, Claude continues with the other one. If they asked for a browser by name, Claude asks before switching.

Users can also start browser tasks from the web or their phone. Check [Use the built-in browser](https://claude.com/docs/cowork/built-in-browser.md) for what needs to be open on their computer.
