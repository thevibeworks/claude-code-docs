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

# Built-in browser and Claude in Chrome

> Configuring Claude in Chrome and the built-in browser in the Claude and Code tabs for Claude Desktop 3P

In Claude Desktop on third-party (3P), Claude can work with web pages in [tasks](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#what-users-see-with-unified-claude) and Code sessions through [Claude in Chrome](#claude-in-chrome) or through the [built-in browser](#built-in-browser). To learn how to use them, see [Use the built-in browser](https://support.claude.com/en/articles/16607400-use-the-built-in-browser-in-claude-cowork) and [Get started with Claude in Chrome](https://support.claude.com/en/articles/12012173-get-started-with-claude-in-chrome).

In Claude Desktop on 3P, Claude can [find sign-in codes](https://claude.com/docs/cowork/built-in-browser.md#sign-in-codes) only after you [turn that on](#let-claude-find-sign-in-codes). The [**Let Claude try** option for CAPTCHAs](https://claude.com/docs/cowork/built-in-browser.md#captchas-and-other-human-checks) isn't available.

## Claude in Chrome

[Claude in Chrome](https://claude.com/chrome) is Anthropic's browser extension. It lets Claude work in the user's own Google Chrome or Microsoft Edge, with the tabs and sign-ins the user already has there.

When Claude in Chrome is on, Claude can open and work in tabs in the user's browser during tasks and Code sessions. Model requests still go to your inference provider.

In Claude Desktop on 3P, Claude in Chrome is available only to organizations managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), because it relies on the work-account sign-in to Claude Desktop that only those organizations use. When the configuration comes from MDM, a local file, or a bootstrap server, use the [built-in browser](#built-in-browser) instead.

### Turn on Claude in Chrome

1. In **Organization settings** on claude.ai, open the **Claude in Chrome** page and turn on the **Enable for your team** switch.
2. On the same page, choose whether Claude in Chrome works on every site except the ones you block, or only on the sites you allow. Then add sites with the **Add websites** button. These site permissions are the same ones the built-in browser uses for your organization.
3. On the **Connectors** page under **Desktop 3P**, keep the **Allow local MCP servers** switch on. While that switch is off, Claude Desktop doesn't connect to Claude in Chrome.

### Set up Claude in Chrome on a device

Users install [Claude in Chrome](https://claude.com/chrome) from the Chrome Web Store in Google Chrome or Microsoft Edge on macOS or Windows, or you deploy the extension to them with Chrome's management policies, as described under [Permissions required to install Claude in Chrome](https://support.claude.com/en/articles/12012173-get-started-with-claude-in-chrome).

Each user signs in to the extension with the same work account they use in Claude Desktop. Claude Desktop then connects to the extension automatically, and Claude can use that browser in the user's tasks and Code sessions.

### Site approvals in Claude in Chrome

Outside **Auto mode** and bypass permissions mode, Claude asks the user to approve each site. In Claude Desktop 19.28495.1 or later, a task in **Auto mode** uses most sites without that question, as a Code session does. In every mode, Claude asks before each action on a site that Anthropic rates as high-risk, and can't use a site that you block.

In Claude Desktop 20.10192.0 or later, in a task in [**Skip all approvals**](https://claude.com/docs/third-party/claude-desktop/configuration.md#tasks-that-skip-all-approvals), Claude uses most sites without asking the user if both of these are true:

* [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) is `true`
* The task's model [supports Auto mode](https://code.claude.com/docs/en/permission-modes#eliminate-prompts-with-auto-mode)

Otherwise, Claude asks in such a task until February 16, 2027, when Claude Code's built-in safety check [ends for all organizations](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#keep-auto-mode-working-after-the-built-in-safety-check-ends). After that date, Claude uses most sites without asking. In Claude Desktop 20.3155, Claude asks unless the user turns on **Skip all approvals in Chrome**.

To keep the question for every site, turn off **Allow Auto mode** and turn on **Disable bypass permissions mode** on the **Capabilities** page, and in any [permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) that sets them. The safety classifier then no longer reviews Claude's actions on a site.

## Built-in browser

When the built-in browser is on, tasks and Code sessions show a **Browser** pane where users can open and sign in to any site. Except in an [SSH remote session](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) or a Code session in Windows Subsystem for Linux (WSL), Claude can use the pane to open pages, read them, click, type, fill in forms, take screenshots, and run JavaScript on a page.

### Turn on the built-in browser

The built-in browser is off by default. If you manage the app from the Enterprise Admin Console, [turn the browser on from the console](#manage-the-built-in-browser-from-the-enterprise-admin-console) instead of with these steps.

**1. Set the key**

Set [`builtinBrowserEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#builtinbrowserenabled) to `true` in your managed configuration. In the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), the setting is under **Built-in browser** in the **Capabilities** section.

If your devices use a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), set the key in the configuration the server returns, because a value set only on the device leaves the browser off.

**2. Allow the safety check host**

Allow `releases.claude.com` through your firewall for the [site safety check](#site-safety-check). If the app can't complete a check, users can keep browsing the site, but Claude can't read or act on it.

**3. Set limits, then restart the app**

Check [when Claude acts on a site without asking](#site-approvals-and-protections-in-the-built-in-browser), and [restrict sites](#restrict-which-sites-claude-can-open) if you need to. The browser turns on after Claude Desktop restarts.

### Site approvals and protections in the built-in browser

The session's permission mode decides whether Claude Desktop asks before Claude acts on a site:

* **Auto mode or bypass permissions mode, in a task or a Code session on the device**: Claude opens, reads, and acts on a site without a question, including pages behind the user's sign-in. [Turn Auto mode on or off](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#turn-auto-mode-on-or-off) says when a new Code session starts in **Auto mode**. Before Claude Desktop 19.28495.1, Claude Desktop asks in these two modes too
* **Any other mode**: Claude Desktop asks the user to approve the site. After a user approves a site, Claude can read and interact with its pages as the user sees them, including pages behind the user's sign-in on that site.
  * **Allow once** covers that page
  * **Always allow** saves the site on the device until the user revokes it in **Settings**
  * **Allow for this session** covers the site in that session for up to 24 hours. In Claude Desktop 19.28495.1 or later, in a Code session on the device, the question about most sites offers this choice in place of **Allow once**. Where [`mcpPersistentAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcppersistentalwaysallowenabled) is `false`, the question about a site offers **Allow once**

In **Auto mode** and bypass permissions mode, Claude Desktop still asks about these sites:

* **Financial sites**: a site on Anthropic's list of financial sites
* **Flagged sites**: a site that the [site safety check](#site-safety-check) flags for confirmation, unless you list the site in `builtinBrowserAllowedDomains` under the `block` policy
* **Private network**: a site on your private network, with [some exceptions](#flagged-sites-and-private-networks)

To limit the sites that Claude opens without a question, [restrict which sites Claude can open](#restrict-which-sites-claude-can-open). To keep the question for every site, set [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) to `false` and [`disableBypassPermissionsMode`](https://claude.com/docs/third-party/claude-desktop/configuration#disablebypasspermissionsmode) to `true`. With `autoModeEnabled` at `false`, the safety classifier no longer reviews Claude's actions on a site.

In tasks and Code sessions, Claude Desktop keeps the password, one-time code, card, and Social Security number fields that it recognizes out of Claude's screenshots and page reads. In a Code session, Claude still sees these fields on a `localhost` page and in a local file. Requires Claude Desktop 6.28899.2 or later in tasks. Requires Claude Desktop 18.35363.0 or later in Code sessions. A script that Claude runs on a page can still read such a field.

Where [**Auto mode**](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled) is available, its safety classifier reviews actions such as clicks, drags, and typing on a site in every permission mode, and can block them. After Claude Code's built-in safety check [ends](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#keep-auto-mode-working-after-the-built-in-safety-check-ends), this review changes in Claude Desktop 19.9903.1 or later:

* **In bypass permissions mode**: Claude's actions on a site run without a review. Claude Desktop doesn't ask for the user's approval in place of the review, even where Auto mode is turned off. To remove bypass permissions mode, set [`disableBypassPermissionsMode`](https://claude.com/docs/third-party/claude-desktop/configuration#disablebypasspermissionsmode) to `true`.
* **In Manual, Accept edits, and Auto mode**: where Auto mode is available, [your model provider does the review](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md). An action that doesn't get a review waits for the user's approval or doesn't run.

  If [`builtinBrowserDefaultDomainPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtinbrowserdefaultdomainpolicy) is `block`, some actions in **Manual** and **Accept edits** mode can run without a review on the sites listed in [`builtinBrowserAllowedDomains`](https://claude.com/docs/third-party/claude-desktop/configuration#builtinbrowseralloweddomains).

Pages load directly from the user's device, so your network's proxy, firewall, and DNS filtering apply to them. Sign-ins and cookies from the pane stay in the app's own browser storage on the device, separate from the user's other browsers. Tasks keep them until the user clicks **Clear browsing data** in the pane's menu.

In Claude Desktop 20.10192.0 or later, **Keep cookies** in the pane's menu is **Shared** by default for Code sessions. Code sessions then use the same saved sign-ins and cookies as tasks, and keep them after the app quits. A user who signed in to a website in a task is also signed in to that website in Code, and the other way round. Users can select another value:

* **Per session**: each Code session keeps its own sign-ins and cookies
* **Until quit**: the app clears the sign-ins and cookies of Code sessions when it quits. This value is the default in a [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans) organization on the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md). Before Claude Desktop 20.10192.0, it is the default for every user.

In Claude Desktop 20.3155.0 or later, the app also keeps the following on the device, encrypted, except in a [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans) organization on the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md):

* **Open tabs of a Code session**: the tabs come back when the user opens the session's pane again within 7 days. The app keeps them under the default **Keep cookies** setting, but not after the user selects **Until quit**.
* **Visited addresses**: while **Keep cookies** is **Shared**, the address box in **Code** suggests pages that the user visited in the last 30 days. If [`codeSessionRetentionDays`](https://claude.com/docs/third-party/claude-desktop/configuration#codesessionretentiondays) is shorter, the app deletes the addresses after that period.

The app deletes the saved tabs and addresses after you turn off the built-in browser. When a user signs out of Claude Desktop, and the app can't tell from the sign-in who the user is, for example with AWS SSO or an API key, the app deletes the saved tabs and addresses, and also the sign-ins and cookies from the pane.

### Secure sign-in form and CAPTCHA card

In Claude Desktop 20.3155.0 or later, Claude can show these in a task when a site needs the user:

* **[Secure sign-in form](https://claude.com/docs/cowork/built-in-browser.md#secure-sign-in-form)**: the user types a password or a one-time code for the site in the form, and Claude Desktop enters it on the site. The form is designed to keep what the user types out of the conversation with Claude, but it doesn't remove every risk: if a site shows what the user entered, Claude may be able to read it. Claude Desktop holds what the user types only in memory, and doesn't send it to Anthropic.
* **CAPTCHA card**: the card names the site that asks whether the user is human. The user selects **Go to the page** to complete the check, or **Dismiss** to have Claude leave the check alone.

The secure sign-in form needs Claude Desktop on macOS or Windows, and doesn't appear on every site. Where [`projectCoordinatorEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#projectcoordinatorenabled) is `true`, the form also doesn't appear in tasks that belong to a project. When the form doesn't appear, users sign in on the site in the **Browser** pane.

Neither the form nor the card has a setting of its own. Both come with the built-in browser. If Claude in Chrome is on too, Claude can also show the secure sign-in form for a site in the user's own browser, once the user's extension is a version that supports the form.

### Let Claude find sign-in codes

In Claude Desktop 20.10192.0 or later, you can let Claude look for a one-time sign-in code in the user's connected apps, such as email, and offer the code on the [secure sign-in form](#secure-sign-in-form-and-captcha-card). To turn this on, set [`builtinBrowserSignInCodesEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#builtinbrowsersignincodesenabled) to `true` beside `builtinBrowserEnabled`. Update your devices first, because an [earlier version doesn't recognize the key](https://claude.com/docs/third-party/claude-desktop/mdm.md#keys-that-an-earlier-version-does-not-recognize). The key isn't available in organizations managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md).

* **What the user does**: the form names where Claude found the code. The user selects **Fill in** to use the code, or **Type it instead**.
* **Where the code goes**: a code that Claude finds is part of the conversation, so the code goes to your inference provider and stays in the conversation's history on the device.
* **Where Claude offers no code**: on the sites of banks and payment services that Claude Desktop recognizes, on the sign-in pages of Google, Apple, Microsoft, Okta, Auth0, and GitHub, and in scheduled runs

### Let users import cookies from another browser

In Claude Desktop 20.12914.0 or later, you can let users copy cookies from Chrome, Edge, Brave, or Firefox into the built-in browser, so that websites open already signed in. To turn this on, set [`builtinBrowserDataImportEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#builtinbrowserdataimportenabled) to `true` beside `builtinBrowserEnabled`. The key is off until you set it, and isn't available in organizations managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md).

* **What the user does**: the user selects **Import cookies…** in the pane's menu, and chooses the browser and the websites. Every website is selected at first, also banks and email. From Chrome, Edge, and Brave, the websites' local storage is copied too, because some sites keep sign-ins there. On Windows, only Firefox's cookies can be imported.
* **What Claude can then do**: use those websites as the signed-in user, under your [site policy](#restrict-which-sites-claude-can-open) and the site safety check. A sign-in to your single sign-on can come along and open your other websites too. Sign-ins that would end when the other browser closes last 30 days here.
* **If you turn the key off later**: cookies that users imported stay until they expire or the user clicks **Clear browsing data**

### Restrict which sites Claude can open

[`builtinBrowserDefaultDomainPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtinbrowserdefaultdomainpolicy) decides whether Claude can open every site except the ones you block, or only the sites you allow. Under either value, a site that Anthropic's [site safety check](#site-safety-check) blocks stays blocked to Claude, even when `builtinBrowserAllowedDomains` lists it. The site policy and its lists don't apply to `localhost` or other loopback addresses.

| Value | Behavior |
| - | - |
| Unset or `allow` | Claude can open every site except the entries in [`builtinBrowserBlockedDomains`](https://claude.com/docs/third-party/claude-desktop/configuration#builtinbrowserblockeddomains) |
| `block` | Claude can open only the entries in [`builtinBrowserAllowedDomains`](https://claude.com/docs/third-party/claude-desktop/configuration#builtinbrowseralloweddomains), except the sites that `builtinBrowserBlockedDomains` lists |

This configuration lets Claude open only a documentation site and a wiki:

```json theme={null}
{
  "builtinBrowserEnabled": true,
  "builtinBrowserDefaultDomainPolicy": "block",
  "builtinBrowserAllowedDomains": ["docs.example.com", "wiki.example.com", "*.wiki.example.com"]
}
```

A [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) and the Linux managed file use this JSON. For a macOS profile or the Windows registry, see [Value types](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types).

To keep the default `allow` policy and block specific sites instead, list them in `builtinBrowserBlockedDomains`, for example `["example.com", "*.example.org"]`.

Write the lists by these rules:

* **Embedded pages**: if you use `block`, also list the sites that your allowed sites embed in a frame, such as a video player or a sign-in form, because a frame loads only from a site the policy allows
* **Images, styles, scripts, and data**: in Claude Desktop 20.3155.0 or later, a page in the pane loads these from any site that `builtinBrowserBlockedDomains` doesn't list, and the page's scripts can also send data to any such site. To limit both to hosts that you name, list the hosts in [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts). Under `block` in Claude Desktop 20.12914.0 or later, the sites that you allow then also stay open for both. Under the `allow` policy, and in earlier versions under `block` too, that list also limits the sites that Claude can open. In every case, it opens each listed host to Claude's shell commands and Web Fetch. Before Claude Desktop 20.3155.0, `block` loads images, styles, scripts, and data only from sites the policy allows, so also list the hosts that serve them in `builtinBrowserAllowedDomains` until your devices update
* **A site on both lists**: in Claude Desktop 19.9903.0 and later, a site in `builtinBrowserBlockedDomains` also stays blocked under `block`, even when an entry in `builtinBrowserAllowedDomains` covers it
* **Subdomains**: a hostname entry also covers its `www.` form but no other subdomain, and a `*.` wildcard covers every subdomain but not the bare domain
* **Public suffixes**: in `builtinBrowserAllowedDomains`, the app ignores a wildcard on a public suffix, such as `*.co.uk` or `*.github.io`, so list each site by its own hostname. The [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md#builtinbrowseralloweddomains) lists the full entry format.

The site policy restricts Claude, not the user. A user can still type a blocked site's address and open the page. The pane then shows the banner "This site is blocked by your organization's policy" and Claude's tools stay off on that page. Under `block`, frames on that page load only from the page's own site and from sites the policy allows, so parts of the page can be missing.

If [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts) lists specific hosts, it also limits the built-in browser. Under the default `allow` policy, Claude can open only sites on that list. Under `block`, in Claude Desktop 20.12914.0 or later, Claude can open every site in `builtinBrowserAllowedDomains`, even one that `allowedEgressHosts` leaves out. In earlier versions, a site must be on both lists. So before your devices update, remove each site that Claude must not open from `builtinBrowserAllowedDomains`, or add it to `builtinBrowserBlockedDomains`. The list also limits what pages load and send, as the rule on images, styles, scripts, and data above says. Claude Desktop doesn't check some connections that a page's scripts open, so enforce the limit at your firewall or proxy too. Entries that are [objects](https://claude.com/docs/third-party/claude-desktop/web-tools.md#open-public-pages-or-package-sites) don't count here: if every entry is an object, the list doesn't limit the built-in browser. To have such a list allow no site, also add the entry `"none.invalid"`. Under `block` in Claude Desktop 20.12914.0 or later, that entry doesn't close the sites in `builtinBrowserAllowedDomains`, so also empty that list. On a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway), and before Claude Desktop 19.28495.0, use the key's [earlier name](https://claude.com/docs/third-party/claude-desktop/configuration.md#earlier-names-of-six-keys), `coworkEgressAllowedHosts`, because an earlier version of Claude Desktop ignores the newer name and then doesn't limit the browser to your hosts.

#### Flagged sites and private networks

The site policy also governs sites that the site safety check flags for confirmation rather than blocks. Under the default `allow` policy, Claude asks the user before each of its actions on such a site. Under `block`, listing the site in `builtinBrowserAllowedDomains` lets Claude work with it without asking before each action.

For a site on your private network, Claude Desktop still asks before each action, with these exceptions:

* **Allowed sites**: unless [`mcpPersistentAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcppersistentalwaysallowenabled) is `false`, the user can stop these questions for that site, in Code sessions and in tasks that aren't threads of a project with a project chat, by adding the site under **Allowed sites** in **Settings > Desktop app** or **Settings > Code**.
* **Threads of a project with a [project chat](https://claude.com/docs/third-party/claude-desktop/data-storage.md#project-chats)**: in Claude Desktop 20.12914.0 or later, the user can choose **Allow for this session** for a site with a private IPv4 address, a single-label name, or a name that ends in `.local`, `.lan`, `.intranet`, or `.home.arpa`. Claude then uses that site in that thread without asking for up to 24 hours or until the app quits, also while nobody is there. Claude still asks before it runs a script that it wrote there, and on a page that embeds another site. This isn't offered where `mcpPersistentAlwaysAllowEnabled` is `false`.
* **Code sessions**: in Claude Desktop 19.28495.1 or later, a Code session on the device also stops asking about a site on your private network in two cases: after the user selects **Allow for this session**, and in bypass permissions mode. Both cases need an address that is a private IPv4 address, a single-label name such as `wiki`, or a name with an ending for local networks, such as `.local`, `.internal`, `.lan`, or `.intranet`. Neither case counts where `mcpPersistentAlwaysAllowEnabled` is `false`.
* **Always allow on the question**: in Claude Desktop 20.12914.0 or later, the question in a Code session on the device also offers **Always allow** for a site that has a public-looking name but leads only to private addresses, such as `staging.example.com`. After the user confirms the choice in a second window, Claude reads, clicks, and types on that site in Code sessions without asking, and in **Auto mode** also runs scripts there. The choice isn't offered, and an earlier choice doesn't count, where `mcpPersistentAlwaysAllowEnabled` or `autoModeEnabled` is `false`. It might not be available in organizations managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md).

In a scheduled task's run, only the exception for a Code session in bypass permissions mode applies, and only after the user starts the run with **Run now**, sends it a message, or answers any of its prompts.

### Manage the built-in browser from the Enterprise Admin Console

If you manage the app from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), you control the built-in browser from the console instead of with configuration keys:

1. In **Organization settings** on claude.ai, open the **Capabilities** page in the **Desktop 3P** section.
2. Under **Built-in browser**, turn on the **Allow the built-in browser** switch. The change takes effect when users restart Claude Desktop.
3. Allow `releases.claude.com` through your firewall for the [site safety check](#site-safety-check).
4. Under **Browser site permissions**, click **Manage site permissions** to choose whether Claude can act on every site except the ones you block, or only on the sites you allow, and add those sites in the same dialog. These are the same site permissions [Claude in Chrome](#claude-in-chrome) uses, and changes to them apply without a restart.

If Claude can act only on the sites you allow, review those sites before your devices update to Claude Desktop 20.12914.0 or later. From that version on, Claude can open them in the built-in browser even if your allowed egress hosts leave them out.

### File uploads from Code sessions

In Claude Desktop 19.39161.0 or later, Claude can upload a file from the device to a page in the built-in browser during a local Code session. If you use the Enterprise Admin Console, uploads might not be available to your users.

> [!WARNING]
>
> In **Auto mode** and bypass permissions mode, most uploads from the session's folders go ahead without the user's approval. In these modes, an upload from outside those folders needs the user's approval unless the safety classifier reviewed and allowed it.
>
> In every permission mode, most uploads from the session's folders to a `localhost` page go ahead without the user's approval.

You can limit uploads in these ways:

* **Which files**: set [`allowedWorkspaceFolders`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedworkspacefolders). Claude Desktop then refuses a file that is outside both the listed folders and the session's own folder, in every permission mode
* **Which sites**: [restrict which sites Claude can open](#restrict-which-sites-claude-can-open). The site lists don't limit uploads to `localhost`

## Site safety check

Claude in Chrome checks website addresses against Anthropic's site safety list, and the built-in browser checks public website addresses against that list. Anthropic retains basic Claude in Chrome safety check logs, containing the user's account ID, IP address, timestamp of the request, and their OS/Chrome version. These logs contain no URL, page content, or prompt content. For the built-in browser, the account ID is empty unless your organization uses the Enterprise Admin Console, because only a console-managed app sends the check as a signed-in user.

When a checked site is on Anthropic's site safety list, Anthropic also records the site's host name, its category on the list, whether the check was sent as a signed-in user, and the time. That record contains no account ID, organization ID, or IP address.
