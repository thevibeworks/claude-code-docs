# Set up browser use in Claude Cowork for Team and Enterprise plans

Claude can use the web in Claude Cowork in two ways: a browser built into the Claude Desktop app, or your users' own Chrome browser through the Claude in Chrome extension. This article explains the difference, how to enable each one for your organization, and what your users see when both are on.

## Availability

Browser controls for Cowork are available on Team and Enterprise plans. The built-in browser works in the Claude Desktop app on macOS, Windows, and Linux (beta). When the desktop app is online, it's also available in Cowork on web or mobile.

The new Claude experience, which combines chat and Cowork, is available on Pro, Max, and Ultra plans. On Team and Enterprise plans, it's available where **Chat and Cowork unified** is turned on. Organizations that don't have it on keep chat and Cowork as separate options, so this article still applies. Owners can learn more in the article that applies to your plan:

- **[Set up and manage the new unified Claude experience for your Team organization](https://support.claude.com/en/articles/18342806)**

- **[Set up and manage the new unified Claude experience for your Enterprise organization](https://support.claude.com/en/articles/17444462)**

## Two ways for Claude to use the web

- **Built-in browser.** Claude works in its own browser, which opens in the Claude side panel inside the Cowork desktop app. There's nothing to install. It's separate from users' own browsers, so Claude doesn't see their logins unless they choose to import them. It requires the desktop app to be open and online.

- **Claude in Chrome.** Claude works in the user's own Chrome browser through the Claude in Chrome extension, on the page they're already on, with the accounts they're already signed in to. Your users' browsers need the extension deployed or installed. Cowork sessions on web and mobile can also use Claude in Chrome when it's the user's preferred browser.

Both run the same safety layers: per-site permission prompts before Claude acts on a new site, a blocklist for high-risk sites, and safety checks on every action. Those automated checks can see the latest screenshot, and Anthropic can keep a copy of that screenshot in its record of the check. Both are also designed to hide some sensitive information users enter, such as passwords and credit card information, but detection won't catch everything. Learn more in **[Use the built-in browser in Claude Cowork](https://support.claude.com/en/articles/16607400)** and **[Use Claude in Chrome safely](https://support.claude.com/en/articles/12902428)**.

You can enable one, both, or neither.

## Enable or disable the built-in browser

- **Team plans:** On by default.

- **Enterprise plans:** On by default unless you've turned it off.

  - In organizations that have enabled HIPAA, the built-in browser stays off until an owner turns it on in **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**. With the **[HIPAA configuration applied to Claude Code (local mode) and Cowork (local mode)](https://support.claude.com/en/articles/17318731)**, the built-in browser isn't available, and no setting turns it on.

To turn the built-in browser on or off for your organization:

1. Sign in to Claude as an Owner or Primary Owner.

2. Navigate to **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**.

3. Find **Built-in browser** and turn it on or off.

When the built-in browser is off, users can't open it and Claude can't use it. This setting doesn't affect Claude in Chrome. It also covers the browser in Claude Code: while it's off, that browser on the latest desktop app opens only local development servers.

**Note:** On Enterprise plans, users aren't notified automatically when you turn the built-in browser on. You may want to communicate availability through your internal channels.

## Allow or block cookie import

Users can import cookies and site data from another browser on their computer, so sites open already signed in. Cookie import is on by default on Team and Enterprise plans. In organizations that have enabled HIPAA, it stays off until an owner turns it on.

To turn cookie import on or off:

1. Navigate to **[Organization settings > Capabilities](https://claude.ai/admin-settings/capabilities)**.

2. Under **Built-in browser**, turn **Import cookies from other browsers** on or off. This setting appears only while **Built-in browser** is on.

When it's off, users don't see any option to import cookies, and the desktop app refuses an import. They can still sign in to sites directly. Cookies and site data imported earlier stay until the user clears their browsing data or they expire. A change can take up to an hour to reach a desktop app that's already running.

If your organization has the Compliance API turned on, changes to this setting are recorded there as `built_in_browser_data_import_enabled`. They don't appear as their own event in the audit log export.

## Enable or disable Claude in Chrome

Claude in Chrome has its own toggle, next to the one for the built-in browser. Navigate to **[Organization settings > Capabilities](https://claude.ai/admin-settings/browser-extension)** and find **Claude in Chrome** under **Browser access**. It's on by default on Team plans. On Enterprise plans, it turns on by default unless you've already disabled it. In organizations that have enabled HIPAA, the Claude in Chrome extension stays off until an Owner or Primary Owner turns it on in **[Organization settings](https://claude.ai/admin-settings/browser-extension)**.

The site allowlist and blocklist apply to both the extension and the built-in browser, including the browser in Claude Code. To edit them, select "Manage site permissions" under **Browser access**. The same list governs both, so there's no separate list to maintain. For setup, deployment, and pilot guidance, see **[Claude in Chrome admin controls](https://support.claude.com/en/articles/13065128)**.

**Note:** If you don't find **Browser access**, your organization has the older layout. Select "Claude in Chrome" in the **Organization settings** menu instead. There, the toggle is labeled **Enable for your team**, and the site lists are under **Site permissions**.

## When both are enabled

If your organization has both the built-in browser and Claude in Chrome turned on, each user chooses which one Claude uses with the **Preferred browser** toggle in **[Settings > Cowork](https://claude.ai/settings/cowork)**. Users who already use Claude in Chrome keep it as their preferred browser. Users who don't have the extension get the built-in browser.

Claude uses the preferred browser for web tasks. If the preferred browser isn't available when a task needs one:

- If the user asked Claude to use a browser generally, Claude tells them their preferred browser is offline and continues with the other one.

- If the user asked for a specific browser by name, Claude tells them it's unavailable and asks before using the other one.

The preferred browser setting also applies to Cowork sessions on web and mobile. A session started on web or mobile uses the built-in browser when it's the user's preference and the desktop app is open and online. If Claude in Chrome is the preference, the session uses the extension. For web and mobile sessions to use Claude in Chrome, they must be connected to a desktop, but the app doesn't have to be open.