# Claude in Chrome admin controls

This article explains how Team and Enterprise owners can manage Claude in Chrome for their organization. Claude in Chrome is a browser extension that allows Claude to read, click, and navigate websites on behalf of your users. As an owner, you control whether the extension is available for users to install and which sites they can access.

## Availability

Claude in Chrome admin controls are available for Team and Enterprise plans. The side panel runs as a Claude Cowork session on Pro, Max, Ultra, and Team plans. On Enterprise plans, it runs as a Cowork session once you've enabled it for your organization. See **[Enable the Cowork side panel](#h_bdb63199e1)** below. Where the Cowork side panel isn't enabled, users have the classic side panel, and your existing organization settings apply to it unchanged.

## Access Claude in Chrome settings

To manage Claude in Chrome settings for your organization:

1. Sign in to Claude with your Owner or Primary Owner account.

2. Navigate to **[Organization settings > Capabilities](https://claude.ai/admin-settings/browser-extension)** and scroll to **Browser access**.

**Note:** If you don't find **Browser access**, your organization has the older layout. Select "Claude in Chrome" in the **Organization settings** menu instead. There, the toggle is labeled **Enable for your team**, and the site lists are under **Site permissions**.

## Enable or disable the extension

**Important:** Before enabling Claude in Chrome for your organization, review **[Use Claude in Chrome safely](https://support.claude.com/en/articles/12902428)** to understand the risks of browser-based AI, including the prompt injection classifiers, the safeguards in place, and remaining risks.

Under **Browser access**, use the **Claude in Chrome** toggle to turn it on or off for your entire organization.

- **Team plans:** The extension is enabled by default. Disable it if you prefer users not to have access.

- **Enterprise plans:** The extension is on by default unless you've already disabled it. In organizations that have enabled HIPAA, the Claude in Chrome extension stays off until an Owner or Primary Owner turns it on.

Claude in Chrome and Claude Cowork are managed separately. Enabling Claude in Chrome for your organization lets users use the extension. Whether Claude can use it within Cowork is a separate capability setting, and users' browsers still need the extension deployed or installed. Cowork also has a browser built into the Claude Desktop app that doesn't require the extension; it's on by default on Enterprise plans and managed from **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**. You can enable Claude in Chrome, the built-in browser, both, or neither. For Cowork admin settings, see **[Use Claude Cowork on Team and Enterprise plans](https://support.claude.com/en/articles/13455879-use-claude-cowork-on-team-and-enterprise-plans)**.

**Note:** When you enable the extension for an Enterprise organization, users are not automatically notified. You may want to communicate availability through your internal channels.

## Configure site access

To open your allowlist and blocklist, navigate to **[Organization settings > Capabilities](https://claude.ai/admin-settings/browser-extension)** and, under **Browser access**, select "Manage site permissions." The **Site permissions** page opens. Use allowlists and blocklists to control which websites Claude can access when it's working in Claude in Chrome or the built-in browser in Claude Desktop, including the browser in Claude Code. The same list governs both, so there's no separate list to maintain for the built-in browser.

**Allowlist:** Specify which sites Claude is permitted to access by adding them to the allowlist.

**Blocklist:** Specify sites you don't want Claude to open or act on. This adds an extra layer of protection beyond **[Claude's default blocked categories](https://support.claude.com/en/articles/12902428-using-claude-for-chrome-safely#h_34f8d5ca87)**. Set **Default for all sites** to "Allow all sites" (Claude can use any site except those on your blocklist) or "Block all sites" (in the browser, Claude can use only the sites on your allowlist, though localhost and private IP addresses may still work). Anthropic's own safety rules can still block a site either way. A link, button, form, or script on an allowed page can still reach a site you've blocked.

**Subdomains and wildcards:** To cover a site and all its subdomains, add both example.com and *.example.com. The wildcard covers every subdomain, such as app.example.com, but not example.com itself. On the allowlist, wildcards for a whole domain ending, such as *.com, are ignored.

**Recommendation:** Start with a more restrictive allowlist for the security of your organization's data, then expand access over time as you become comfortable with the extension's behavior.

The list applies to your whole organization, and it also limits which sites Claude can use in the built-in browser. A change can take several minutes to apply. If you allow a site that was blocked, reload any page already open on it.

**Note:** The allowlist and blocklist govern what URLs Claude can navigate to and act on. If a user manually types a blocked URL into the built-in browser, the page still loads with a "This site is blocked by your organization's policy" banner and Claude's tools are disabled on that page.

## Control CAPTCHA attempts

Owners can choose whether users can let Claude try CAPTCHAs. It's off by default. Learn more in **[Set up browser use in Claude Cowork for Team and Enterprise plans](https://support.claude.com/en/articles/16635803-set-up-browser-use-in-claude-cowork-for-team-and-enterprise-plans)**.

## Enable the Cowork side panel

On Enterprise plans, the Claude in Chrome side panel can run as a Claude Cowork session once it’s enabled for your organization. Side panel sessions are saved to users' history, move with them across surfaces, and support their skills, plugins, and connectors. Until you enable it, users see the classic side panel.

With the HIPAA configuration applied to Claude Code (local mode) and Cowork (local mode), Cowork in the cloud isn't available, so users keep the classic side panel.

**To turn on the Cowork side panel for your organization:**

1. Enable Cowork in the cloud for your organization in **[Organization settings > Cowork](https://claude.ai/admin-settings/cowork)**. See **[Use Claude Cowork on Team and Enterprise plans](https://support.claude.com/en/articles/13455879)**.

2. Navigate to **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)** and, under **Browser access**, turn **Claude in Chrome** on.

3. Deploy the extension through your Chrome management tools, or have users install it from the **Chrome Web Store**.

If your organization already uses Claude in Chrome, users will see the Cowork side panel automatically once you enable Cowork in the cloud. Users don’t need to reinstall anything.

## Control password manager access

1Password for Claude lets macOS users complete tasks that require signing in, with 1Password filling the credential directly on the page so Claude never sees the password or one-time code. The integration is off by default for your organization.

Once enabled, eligible users will see the integration surfaced in Claude Desktop. Users also need the 1Password desktop app, the 1Password browser extension, Claude Desktop, and Claude in Chrome installed on a Mac. For setup details and requirements, see **[Get started with 1Password for Claude](https://support.claude.com/en/articles/15936181)**.

## Control one-time sign-in codes

Claude can look for a one-time sign-in code in a user's connected apps, such as email, and ask the user to approve it. To turn this on or off, navigate to **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)** and find **One-time sign-in codes**. The default depends on your plan.

Users can also enter passwords and codes themselves in a secure sign-in form, which doesn't have its own setting. Learn more about both in **[Set up browser use in Claude Cowork for Team and Enterprise plans](https://support.claude.com/en/articles/16635803)**.

## Manage user access on Claude Desktop

Users with both Claude in Chrome and Claude Desktop installed will now have the option to start a task on the desktop app and let it handle work in the browser without switching windows.

If you want to disable this for members of your organization, you can toggle the extension off entirely.

**Disable the Chrome extension in organization settings:**

1. Sign in to Claude with your Owner account.

2. Navigate to **[Organization settings > Capabilities](https://claude.ai/admin-settings/browser-extension)** and scroll to **Browser access**.

3. Turn **Claude in Chrome** off.

## Deployment options

Once enabled, users can access Claude in Chrome in two ways:

- **Self-service:** Users install the extension themselves from the **[Chrome Web Store](https://chromewebstore.google.com/detail/claude/fcoeoabgfenejglbffodgkkbkcdhcgfn)**.

- **Managed deployment:** Use your existing Chrome management tools (Google Workspace admin console or MDM) to deploy the extension to specific users or groups.

Most Enterprise organizations already have Chrome extension management in place. You can use these existing controls to limit which employees can install the extension during a pilot phase.

## Run a pilot

To test Claude in Chrome with a subset of users before broader rollout:

1. Enable the extension at the organization level.

2. Configure a restrictive allowlist limiting Claude to specific, trusted sites. The list applies to your whole organization, and it also limits which sites Claude can use in the built-in browser. A change can take several minutes to apply. If you allow a site that was blocked, reload any page already open on it.

3. Use your IT controls to limit which employees can install the extension.

4. Share **[Use Claude in Chrome safely](https://support.claude.com/en/articles/12902428)** with pilot users.

5. Gather feedback and expand access over time.

## How Claude in Chrome fits your existing controls

- **Role-based permissions:** Claude in Chrome has its own permission, separate from Claude Cowork. Two settings control Claude in Chrome: an organization-level toggle, and a per-role capability that admins can grant or withhold. That per-role capability applies to Enterprise organizations using custom roles. Claude in Chrome doesn't inherit a user's Cowork access.

- **Network controls:** Claude in Chrome sends its chat traffic through your existing Claude endpoints (`claude.ai`, `api.anthropic.com`, `platform.claude.com`), so any controls you've set on those apply here too. It also connects to the same bridge endpoint Claude Desktop uses (`wss://bridge.claudeusercontent.com`) and to standard telemetry services. In restrictive network environments, allow these connections. To limit which organization the extension can be used with, deploy the `forceLoginOrgUUID` Chrome enterprise policy.

- **Zero data retention (ZDR):** Not supported for Claude in Chrome, the same as Cowork.

## Educate your users

We recommend sharing these resources with users before they start using Claude in Chrome:

- **[Get started with Claude in Chrome](https://support.claude.com/en/articles/12012173-getting-started-with-claude-for-chrome)**: Installation and core capabilities

- **[Use Claude in Chrome safely](https://support.claude.com/en/articles/12902428)**: Risks and best practices

- **[Claude in Chrome permissions guide](https://support.claude.com/en/articles/12902446-claude-for-chrome-permissions-guide)**: How users control what Claude can access