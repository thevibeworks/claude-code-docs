# Use connectors to extend Claude's capabilities

This guide explains how to enable and use connectors with Claude to enhance its capabilities.

Web connectors are available for all users on Claude, Cowork, Claude Desktop, and Claude Mobile (iOS and Android). They also work in Claude Duet, although some have limited features. Desktop extensions are available to all users on Claude Desktop.

**Note:** Plaid is part of Personal Finance and has its own requirements and limits. Learn more about how to **[use Personal Finance in Claude](https://support.claude.com/en/articles/18185620-use-personal-finance-with-claude)**.

## What are connectors?

Connectors let Claude access your apps and services, retrieve your data, and take actions within connected services. Claude inherits each person's permissions from the connected service. If someone can't access a specific file, channel, or record in the source system, the connector can't reach it from Claude either. Custom connectors that use a shared credential reach whatever that credential can access.

For example, you can connect Claude to Linear to create issues, to Slack to send messages, or to Google Drive to search your files. Connectors work across Claude, Claude Desktop, Claude Code, and the API (via the **[MCP Connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector)**). Setup details for individual pre-built connectors are in **[Claude Docs: Connectors](https://claude.com/docs/connectors/overview)**.

You can find available connectors in the **[Connectors Directory](https://claude.ai/connectors)**, where each connector has a page detailing its use cases, read/write capabilities, and availability. You can also add custom connectors or connect to any service that supports MCP.

## How Claude suggests connected apps

Once you've connected an app, Claude can bring it into a conversation on its own when it fits what you're asking for—you don't have to name it every time. For details on how that works, including what happens when more than one app could help, see **[How Claude suggests connected apps](https://support.claude.com/en/articles/14730684-how-claude-suggests-connected-apps)**.

## Browse available connectors

You can browse the Connectors Directory on Claude, Claude Desktop, and Claude for iOS/Android.

You can browse the directory from two areas:

**From a chat**

1. Click the "+" button in the lower left corner of your chat, or type "/" to open the menu.

2. Hover over “Connectors.”

3. Select “Manage connectors.”

4. Click the “+” button next to **Connectors**.

5. This opens a **Connectors** modal where you can see available connectors by category or scroll through the complete list.

**From settings**

1. Go to **[the connectors page](https://claude.ai/customize/connectors)**.

2. Click the “+” button next to **Connectors**.

3. Browse available connectors by category or scroll through the complete list.

---

## Connect a service to Claude

You can connect Claude to a new service on Claude, Claude Desktop, and Claude for iOS and Android. Installing connectors on mobile is currently in beta—Claude Desktop and web remain the primary path for custom connectors.

To connect a service from the directory:

1. Click on the connector you want to add.

2. Review the connector's description and capabilities.

3. Click “Connect” or “Install” to begin the setup process.

4. Follow the authentication prompts to grant Claude access to your account.

5. Configure any specific settings or permissions as needed.

If you see **No account needed**, you can create an account with the service as you connect it. Learn more about **[using your Claude account to sign in to other apps](https://support.claude.com/en/articles/19079089)**.

**Important:** When connecting to a service, you're granting Claude permission to access and potentially modify data within that service based on your account permissions. Only connect services you trust and need for your workflows.

---

## Connect a service on Team and Enterprise plans

Before members of Team and Enterprise plans can use a connector that isn't already enabled, an Owner or Primary Owner needs to enable it for the organization. Many new organizations start with some connectors already enabled, including Slack, Gmail, Google Calendar, and Google Drive. HIPAA-ready and K-12 education organizations don't start with these connectors. In November 2026, Anthropic added connectors to some existing Team organizations. To see which connectors your organization has, or to remove one, navigate to **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)**. Enabling a connector makes it available to your team, but it doesn't automatically grant anyone access. Each person still needs to authenticate individually before they can use it.

**Note:** With auto-connect, you authorize a connector once for your entire organization, and your team inherits access automatically on first login. Auto-connect is available for Team and Enterprise plans on Claude. Learn about **[authorizing MCP connectors for your entire organization](https://support.claude.com/en/articles/15537633)**.

1. Navigate to **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)**.

2. Click “Browse connectors” at the bottom of the page.

3. Select the connector from the list and click “Add to your team.”

4. Individual users can then authenticate with the connector to start using it with Claude.

Once enabled at the org level, individual users follow the same steps described above to connect and authenticate.

**Note:** On Enterprise plans, Owners and Primary Owners can prevent services on their verified domains from being connected to Claude accounts outside the organization. Learn more about **[restricting verified-domain connectors to your enterprise](https://support.claude.com/en/articles/15402193-restrict-verified-domain-connectors-to-your-enterprise)**.

### Let users request connectors

Users who can’t add connectors themselves can ask an owner to add one. They select "Request" on the connector’s page in the Connectors Directory.

On Team plans, connector requests are on by default. On Enterprise plans, they’re off by default, and nothing changes until an Owner turns them on:

1. Navigate to **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)**.

2. Turn on **Let members request connectors**.

Only Owners and Primary Owners can change this setting. Other admins can see it but can’t change it.

Requests appear on the **Requests** tab of **[Notifications](https://claude.ai/admin-settings/notifications?tab=requests)** in Organization settings. If there's a bell at the top of the page, select it, then **Requests**. If your organization has a **Home** page, they appear on its **Requests** tab instead. For each request, an Owner or Primary Owner can:

- Approve it, which adds the connector for your organization

- Decline it

- Decline it and block the connector, so no one else can request it until an owner adds it

A member usually can’t request a connector your organization has already added. They see a message saying it’s been added and that they can connect it themselves. If such a request does reach you, decline it: approving fails with "That connector is already installed."

### Restrict actions within connected services

Owners on Team and Enterprise plans can limit which actions a connected service can take across your organization. For example, you can allow a connector to read data from a service while preventing it from writing any changes back. This applies org-wide to everyone using the connector—individual users can't override it.

Common use cases:

- Allow Claude to search and summarize email, but prevent it from sending messages.

- Allow Claude to read files in Google Drive, but prevent it from creating or editing documents.

- Allow Claude to view Linear issues, but prevent it from creating new ones or changing status.

To configure action restrictions:

1. Navigate to **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors).**

2. Select the connector, then open its **Tools** tab. If you don't see any tools to set, connect the service to your own account first.

3. The permissions will be categorized by type (for example, read-only tools, write/delete tools).

4. For each permission category or individual permission, select Always allow, Always ask (previously Needs approval), or Blocked.

**Note:** Action restrictions work alongside source-system permissions. Even when you allow a write action in Claude, a person still needs the underlying permission in the source system to make that change. Restricting actions in Claude never grants more access than the source system permits—it only narrows it.

**Note:** On Enterprise plans, a member's custom role can also limit connector permissions. Claude applies the stricter of the role's permission and the setting you choose here, so "Always allow" doesn't raise members above a role set to "Always ask". Role limits apply only to members whose role is set to “Custom,” so an Owner or Admin testing with their own account may not see what those members see. Learn more about **[connector permissions in custom roles](https://support.claude.com/en/articles/13930452-manage-custom-roles-on-enterprise-plans#h_979e558d00)**.

### Turn on file transfers

On Team and Enterprise plans, file transfers with connectors are off until an Owner or Primary Owner turns them on:

1. Navigate to **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)**.

2. Under **File transfers**, turn on **File uploads to connectors**, **File downloads from connectors**, or both.

These settings don't cover files that a connector moves with its own tools, such as Google Drive, Gmail, or Microsoft 365. Learn more about **[managing file transfers on Team and Enterprise plans](https://support.claude.com/en/articles/18534325)**.

---

## Use connected services

Once you connect to a service on Claude or Claude Desktop, it will be available to use the next time you log in to your account on Claude for iOS or Android.

Once connected, services become available in your conversations:

1. Click the “+”  button in the lower left of the chat interface (you can also type “/” to open this menu).

2. Hover over “Connectors” to open the menu.

3. Enable the specific services you want Claude to use for that conversation by toggling them on. You can't turn off an app for just one Claude Duet chat.

4. Claude will now be able to use these services when relevant to your requests.

For example, after connecting Linear, you can ask Claude to "Create a new issue for the login bug" and Claude will use Linear to create the issue in your workspace.

Some connectors are interactive and can render live interfaces—like dashboards, task boards, and design tools—directly within your conversation. Look for the **Interactive** badge in the Connectors Directory to find connectors with this capability.

---

## Choose how connectors load in your conversation

When you add many connectors, Claude gives you control over how they load. You can find the **Tool access** setting by clicking the “+” button in the lower left corner of your chat, or typing “/” to open the menu. Hover over “Connectors,” then “Tool access” to choose your preferred mode. For most users, **Auto** (the default) works well. If you have 10 or more connectors active, consider switching to **On demand** to give your conversations more room.

Learn more about tool access modes: **[Manage Claude's tool access](https://support.claude.com/en/articles/13730515-manage-claude-s-tool-access)**.

---

## Manage your connectors

To manage your connected services:

1. Go to **[your connectors](https://claude.ai/customize/connectors/yours)**.

2. View all your connected services in the **Connectors** section.

3. Select a service to review its permissions or disconnect it. “Disconnect” is on the connector’s page or in its three-dot menu.

Disconnecting a service doesn't delete your account with it.

To have Claude ask before each use of a specific connector tool in chat and Cowork, see **[Have Claude always ask before using a connector tool](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork#h_b24dec5b5a)**.

---

## Custom connectors

Custom connectors using remote MCP are available on Claude, Cowork, and Claude Desktop for users on Free, Pro, Max, Ultra, Team, and Enterprise plans. Free users are limited to one custom connector.

In addition to directory connectors, you can add custom connectors:

1. Go to **[the connectors page](https://claude.ai/customize/connectors)**.

2. Click “Add.”

3. Hover over “Custom,” then select “Web.”

4. Enter a name for the connector. This is the name users see in the connectors list.

5. Add your connector's remote MCP server URL. Click “Continue.”

6. Review the authentication settings Claude detected, and change them if your server needs something different. Click “Continue.”

7. Under **Authentication**, choose how people connect to the server: “Sign in now,” “Sign in when needed,” or “No sign in.”

8. Under **OAuth client**, choose how Claude identifies itself to the server’s authorization server: “Use Claude’s published identity (Recommended),” “Register automatically,” or “Use your own OAuth client.” **Note:** You won’t see the **OAuth client** setting if you selected "No sign in" under **Authentication**.

9. Under **Request headers**, add fixed credentials such as API keys that Claude sends on every request if your MCP server authenticates with an API key, bearer token, or other fixed credential instead of OAuth. Learn how to **[authenticate with request headers](https://claude.com/docs/connectors/custom/add-unlisted#authenticate-with-request-headers).**

10. Click “Add,” then follow the same connection process as directory connectors.

Custom connectors connect to your MCP server from Anthropic's cloud, not from your local device. Your server must be reachable over the public internet, unless your organization connects it through an MCP tunnel. If it's behind a firewall or on a private network, see **[Get started with custom connectors using remote MCP](https://support.claude.com/en/articles/11175166)** for network requirements and private network options.

**Important:** Custom connectors allow you to connect Claude to services that haven't been verified by Anthropic. Only connect to servers from trusted organizations and review authentication permissions carefully.

---

## Security and privacy

All data transfers are encrypted. When using connectors, you can only sync content to Claude that you have permission to view in the original source.

Connected services process data on their own infrastructure, under their own terms, which may be located outside the United States. Settings that control where Claude's inference runs, like the US-only inference setting on Enterprise plans, don't change where third-party services operate.

When connecting to services from the directory, review what access the service is requesting during the connection process. Disconnect services you no longer need or use.

**For Team and Enterprise plans:**

- Access permissions are enforced at the user level. Users need to authenticate with the third-party service when first using the connector, even after an Owner or Primary Owner enables it, unless the connector uses a shared credential.

- If your organization turns off **Share chats that use connectors**, users can’t share chats that use connectors or synced content. This includes every chat in a project that has synced content.

---

## Troubleshoot connection issues

If you're having trouble connecting to a service, try these steps:

1. Check that you have a stable internet connection.

2. Verify you have an active account with the service.

3. Review any permissions or account type requirements for the service.

4. If a connector is connected but one of its tools fails, there’s no reference ID. Send Support the connector, the tool name, and the time it failed.

5. If authentication fails, disconnect the connector and connect it again, in a private window with other Claude tabs closed. If it still fails, remove Claude’s access in the service’s own settings and connect again. The service’s admin may also need to turn on access. If you contact Support, include the newest `ofid_` reference from the error, the connector name, and the time and timezone.

6. For connector-specific requirements and known issues (Slack, GitHub, Google Drive, Gmail, Google Calendar, Microsoft 365), see the connector's page in **[Claude Docs: Connectors](https://claude.com/docs/connectors/overview)**.

### See a message that says, "This corporate identity belongs to an Enterprise that manages access through their own Claude account"?

The service you're trying to connect uses an email address on a domain that an Enterprise organization has verified, and that organization restricts connections to its own Claude accounts only. To use this connection, sign in to your organization's Claude account and connect the service there. If you don't have a Claude account in that organization, contact your admin for access.

Admins can learn more about **[restricting verified-domain connectors to your Enterprise](https://support.claude.com/en/articles/15402193-restrict-verified-domain-connectors-to-your-enterprise)**.

### Custom connector not connecting or timing out?

Custom connectors (remote MCP servers) are reached from Anthropic's cloud infrastructure, not from your local machine. This is true even if you're using Cowork or Claude Desktop, which run locally on your computer. If your MCP server is behind a corporate firewall, on a private network, or not reachable over the public internet, the connection will fail unless it uses an MCP tunnel.

To resolve this, you can allowlist Anthropic's IP ranges in your firewall. On Enterprise plans, you can use an MCP tunnel instead. Learn more about **[MCP tunnels](https://support.claude.com/en/articles/14290952)**. For detailed guidance, see the network requirements section in **[Get started with custom connectors using remote MCP](https://support.claude.com/en/articles/11175166)**.