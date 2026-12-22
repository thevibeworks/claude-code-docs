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

The [secure sign-in form](https://claude.com/docs/cowork/built-in-browser.md#secure-sign-in-form) and the option to have Claude [find sign-in codes](https://claude.com/docs/cowork/built-in-browser.md#sign-in-codes) aren't available in Claude Desktop on 3P.

The [**Let Claude try** option for CAPTCHAs](https://claude.com/docs/cowork/built-in-browser.md#captchas-and-other-human-checks) isn't available in Claude Desktop on 3P.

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

Pages load directly from the user's device, so your network's proxy, firewall, and DNS filtering apply to them. Sign-ins and cookies from the pane stay in the app's own browser storage on the device, separate from the user's other browsers. Tasks keep them until the user clicks **Clear browsing data** in the pane's menu. Code sessions clear them when the app quits, unless the user sets **Keep cookies** in the pane's menu to **Shared** or **Per session**.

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

* **Supporting hosts**: if you use `block`, also list the hosts that your allowed sites load scripts, images, and data from, because every page in the pane loads content only from sites the policy allows
* **A site on both lists**: in Claude Desktop 19.9903.0 and later, a site in `builtinBrowserBlockedDomains` also stays blocked under `block`, even when an entry in `builtinBrowserAllowedDomains` covers it
* **Subdomains**: a hostname entry also covers its `www.` form but no other subdomain, and a `*.` wildcard covers every subdomain but not the bare domain
* **Public suffixes**: in `builtinBrowserAllowedDomains`, the app ignores a wildcard on a public suffix, such as `*.co.uk` or `*.github.io`, so list each site by its own hostname. The [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md#builtinbrowseralloweddomains) lists the full entry format.

The site policy restricts Claude, not the user. A user can still type a blocked site's address and open the page. The pane then shows the banner "This site is blocked by your organization's policy" and Claude's tools stay off on that page. The page loads content only from its own site and from sites the policy allows, so under `block` it often renders incompletely.

If [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedegresshosts) lists specific hosts, Claude can open only sites on that list in the built-in browser, even when the browser's own site lists allow more. On a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway), and before Claude Desktop 19.28495.0, use the key's [earlier name](https://claude.com/docs/third-party/claude-desktop/configuration.md#earlier-names-of-six-keys), `coworkEgressAllowedHosts`, because an earlier version of Claude Desktop ignores the newer name and then doesn't limit the browser to your hosts.

#### Flagged sites and private networks

The site policy also governs sites that the site safety check flags for confirmation rather than blocks. Under the default `allow` policy, Claude asks the user before each of its actions on such a site. Under `block`, listing the site in `builtinBrowserAllowedDomains` lets Claude work with it without asking before each action.

For a site on your private network, Claude Desktop still asks before each action, with these exceptions:

* **Allowed sites**: unless [`mcpPersistentAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcppersistentalwaysallowenabled) is `false`, the user can stop these questions for that site, in tasks and Code sessions, by adding the site under **Allowed sites** in **Settings > Desktop app** or **Settings > Code**.
* **Code sessions**: in Claude Desktop 19.28495.1 or later, a Code session on the device also stops asking about a site on your private network in two cases: after the user selects **Allow for this session**, and in bypass permissions mode. Both cases need an address that is a private IPv4 address, a single-label name such as `wiki`, or a name with an ending for local networks, such as `.local`, `.internal`, `.lan`, or `.intranet`. Neither case counts where `mcpPersistentAlwaysAllowEnabled` is `false`.

In a scheduled task's run, only the exception for a Code session in bypass permissions mode applies, and only after the user starts the run with **Run now**, sends it a message, or answers any of its prompts.

### Manage the built-in browser from the Enterprise Admin Console

If you manage the app from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), you control the built-in browser from the console instead of with configuration keys:

1. In **Organization settings** on claude.ai, open the **Capabilities** page in the **Desktop 3P** section.
2. Under **Built-in browser**, turn on the **Allow the built-in browser** switch. The change takes effect when users restart Claude Desktop.
3. Allow `releases.claude.com` through your firewall for the [site safety check](#site-safety-check).
4. Under **Browser site permissions**, click **Manage site permissions** to choose whether Claude can act on every site except the ones you block, or only on the sites you allow, and add those sites in the same dialog. These are the same site permissions [Claude in Chrome](#claude-in-chrome) uses, and changes to them apply without a restart.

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
