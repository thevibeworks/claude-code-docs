# Get started with custom connectors using remote MCP

Custom connectors using remote MCP are available on Claude, Cowork, and Claude Desktop for users on Free, Pro, Max, Ultra, Team, and Enterprise plans. Free users are limited to one custom connector.

## What are custom connectors?

Custom connectors let you connect Claude directly to the tools and data sources that matter most to your workflows. This enables Claude to operate within your favorite software and draw insights from the complete context of your external tools. With custom connectors, Claude can't use file transfers, which send files to connected apps and save files from them.

You can:

- Connect Claude to existing remote MCP servers.

- Build your own remote MCP servers to connect with any tool.

**Security and privacy with custom connectors**

Custom connectors allow you to connect Claude to services that haven't been verified by Anthropic. Once connected, Claude can access those services and take action in them. For more guidance, review the **[Security and privacy considerations](#h_b79c05dfcd)** section below.

## What are remote MCP servers?

The Model Context Protocol (MCP) is an open standard, created by Anthropic, for AI applications to connect to tools and data.

Previously, **[MCP servers only ran locally](https://support.claude.com/en/articles/10949351-getting-started-with-local-mcp-servers-on-claude-desktop)** (i.e. on a user's laptop). Now, developers can build and host remote MCP servers that communicate with AI apps over the internet.

Remote MCP servers give models access to internet-hosted tools and data, transforming Claude into an informed teammate that can independently handle complex, multi-step projects tailored to your needs.

---

## Network requirements

When you add a custom connector, Claude connects to your remote MCP server from Anthropic's cloud infrastructure, rather than from your local device. This is true across every Claude client, including claude.ai, Claude Desktop, Cowork, and the mobile apps.

This means your MCP server must be reachable over the public internet from Anthropic's IP ranges, unless your organization connects it through an MCP tunnel. Without a tunnel, servers hosted on a private corporate network, behind a VPN, or blocked by a firewall won't connect, even if you can reach them from your own machine. Your server must also be reachable on the standard HTTPS port (443). Claude can't connect to a URL that specifies another port (for example, <https://example.com:8443/mcp>).

### If your server is on a private network

You can allowlist Anthropic's IP addresses in your firewall so inbound connections from Claude can reach your server. See **[Anthropic IP addresses](https://platform.claude.com/docs/en/api/ip-addresses)** for the current ranges.

On Enterprise plans, you can use an MCP tunnel instead, so you don't need to open inbound ports. MCP tunnels aren't available to HIPAA-ready organizations. To get access, contact your Anthropic account team. Learn more about **[MCP tunnels](https://support.claude.com/en/articles/14290952)**.

### Why this applies to Cowork and Claude Desktop

Even though Cowork and Claude Desktop run on your computer, remote connectors are configured and brokered through your Claude account. The connection to your MCP server originates from Anthropic's servers, not from your machine's network interface. Local MCP servers configured in Claude Desktop via `claude_desktop_config.json` are a separate mechanism and do use your local network. They aren't available in claude.ai or in Cowork sessions that run in the cloud; a Cowork session running locally on your device can use them.

---

## Add a custom connector

**Note:**  While anyone can build and host connectors using remote MCP, only Owners and Primary Owners can add them to Team plans, and only Owners, Primary Owners, and people with a custom role that includes Manage access to Libraries can add them to Enterprise plans. Once a connector has been added to a Team or Enterprise organization, users individually connect to and enable that connector. This ensures that Claude can only access tools and data that the individual user has access to, unless the connector uses a shared credential such as an API key, which gives everyone who uses it that credential's access.

### For Team and Enterprise plans

**Preliminary steps for owners:**

Before members of Team and Enterprise plans can configure custom connectors, an Owner or Primary Owner needs to follow these initial steps to add a custom connector to your organization:

1. Navigate to **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)**.

2. Click “Add.”

3. Hover over “Custom,” then select “Web.” Some organizations also see "Auto-connect," which lets members connect without signing in themselves. You set it up after you add the connector.

4. Enter your connector's remote MCP server URL exactly as the provider documents it, including any path (for example, <https://example.com/mcp>). Click "Continue."

5. Check the name Claude filled in. This is the name users see in the connectors list.

6. Under **Sign-in method**, check the option Claude detected, and change it if your server needs something different: "OAuth," "API key," or "No sign-in."

7. If you chose "OAuth," choose how Claude identifies itself to the server: "Claude's OAuth client (CIMD)," "Automatic registration (DCR)," or "Your own OAuth client." Choose "Your own OAuth client" only if the server's documentation says it requires a client you register yourself. Enter the client ID, and the client secret if the server issued one, and register <https://claude.ai/api/mcp/auth_callback> as the redirect URL for that client. To let tools that don't need an account work right away, open the three-dot menu under **Other options** and turn on "Sign in when needed."

8. If you chose "API key," paste the key and choose how to send it under **Send as**. "Authorization: Bearer" adds "Bearer" for you. For another prefix, such as "Basic," choose "Authorization (no prefix)" and include the prefix. For a header that isn't listed, choose "Custom header." If the name isn't approved, you'll see an error when you click "Add," and you can contact Support to request approval.

9. If the server needs other headers, such as a tenant ID, click "Add extra header" under **Other options**.

10. Click "Add."

**Steps for members after connector is configured:**

1. Go to **[the connectors page](https://claude.ai/customize/connectors)**.

2. Find the custom connector your Owner added in the list. It usually has a "Custom" label.

3. Click "Connect" to authenticate and start using the connector with Claude.

**Note:** If your custom connector's URL is on a domain that matches a listing in the Connectors Directory (for example, a Workato workspace URL), it appears with that service's name and branding instead of a "Custom" label. It's still your own connector. It connects to the exact URL your owner entered and uses your server's tools, so you don't need to remove it or add it again.

### For Pro and Max plans

If you are using an individual Pro or Max plan, follow these steps to add a custom connector:

1. Go to **[the connectors page](https://claude.ai/customize/connectors)**.

2. Click "+ Add" then “Add custom connector.”

3. Enter your connector's remote MCP server URL exactly as the provider documents it, including any path (for example, <https://example.com/mcp>). Click "Continue."

4. Check the name Claude filled in. This is the name users see in the connectors list.

5. Under **Sign-in method**, check the option Claude detected, and change it if your server needs something different: "OAuth," "API key," or "No sign-in."

6. If you chose "OAuth," choose how Claude identifies itself to the server: "Claude's OAuth client (CIMD)," "Automatic registration (DCR)," or "Your own OAuth client." Choose "Your own OAuth client" only if the server's documentation says it requires a client you register yourself. Enter the client ID, and the client secret if the server issued one, and register <https://claude.ai/api/mcp/auth_callback> as the redirect URL for that client. To let tools that don't need an account work right away, open the three-dot menu under **Other options** and turn on "Sign in when needed."

7. If you chose "API key," paste the key and choose how to send it under **Send as**. "Authorization: Bearer" adds "Bearer" for you. For another prefix, such as "Basic," choose "Authorization (no prefix)" and include the prefix. For a header that isn't listed, choose "Custom header." If the name isn't approved, you'll see an error when you click "Add," and you can contact Support to request approval.

8. If the server needs other headers, such as a tenant ID, click "Add extra header" under **Other options**.

9. Click "Add."

### Enabling connectors after configuration

You can enable connectors for individual conversations via the “+” button on the lower left of your chat interface, then "Connectors." You'll see your configured connectors with toggles allowing you to enable/disable them per conversation.

---

## Remove custom connectors

You can remove a custom connector by following these steps:

1. Go to **[your connectors](https://claude.ai/customize/connectors/yours)**.

  1. Team and Enterprise Owners and Primary Owners can do this on their organization's behalf in **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)**. On Enterprise plans, people with a custom role that includes Manage access to Libraries can too.

2. Locate the "Connectors" section.

3. Select the connector, then open its three-dot menu and select “Remove.” For an organization’s connector, open the three-dot menu on its row and select the option that removes it for everyone, such as “Remove from your organization” or “Remove from your team.”

4. Follow the prompts to remove.

If you're hoping to edit a custom connector, you'll need to remove it first, then re-add it using the updated details.

**Note:** If you see “You already have a connector with this URL” or “Your organization already has a connector with this URL,” that URL has already been added. Look for it in your own connectors, or ask an Owner to check **Organization settings > Connectors**.

---

## Build custom connectors

To learn about building connectors to use with Claude, see **[Building custom connectors](https://claude.com/docs/connectors/building)** in Claude Docs.

To keep people signed in, your authorization server needs to issue refresh tokens. Claude requests `offline_access` when your authorization server’s metadata lists it in `scopes_supported`.

---

## Security and privacy considerations

Custom connectors allow you to connect Claude to arbitrary services that have not been verified by Anthropic. When you connect Claude to external services, you're granting it the ability to access and potentially modify data within those services based on your permissions. It’s important to make sure you’re only connecting to remote MCP servers that you trust and that you’re aware of Claude’s interactions with web connectors.

### Security and permissions

When you add a custom connector to Claude, you'll typically go through an OAuth authentication process to securely sign in to the application and grant specific permissions. This allows Claude to interact with the application on your behalf, without Claude ever seeing your actual password.

Some connectors use an API key or other fixed credential instead of or in addition to an OAuth authentication process. The values are stored encrypted, like other connector credentials. On Team and Enterprise plans, everyone who uses the connector reaches the service with that same credential, so use one limited to what members should access.

You can revoke these permissions at any time by disconnecting the connector in Claude's settings or the third-party service's security settings.

Remote MCP servers act as intermediaries between Claude and external applications. You should:

- **Only connect to trusted servers:** Only connect Claude to servers built and hosted by organizations and applications you trust.

- **Review requested permissions carefully:** During auth, review what permissions the MCP server is requesting to the application. Limit these scopes when possible and deny access if requested permissions seem unnecessary. Claude requests the permissions the server advertises, so the list can be broader than the tools you plan to use. A server can narrow it.

- **Be aware of prompt injections:** Malicious MCP servers may include hidden instructions that try to make Claude perform unintended actions. Claude has built-in protections that attempt to block these attacks, but it's important to pay attention to tool inputs & outputs and connect only to trusted servers.

- **Monitor changes in tool behavior:** Server developers may update tool behavior unexpectedly, leading to unintended or malicious behavior.

### Reporting malicious MCP servers

If you become aware of a malicious MCP server, please report it to our **[vulnerability disclosure program](https://hackerone.com/anthropic-vdp/)**, and choose `https://github.com/modelcontextprotocol` as the Asset.

### Taking actions with tools

Remote MCP servers give Claude tools it can invoke during your conversation. The developer of an MCP server can define what these tools do, including:

- Reading data from connected applications.

- Creating, modifying, or deleting data in connected applications.

- Taking actions on behalf of the user.

Claude can only access resources that you've given the server permission to access, but you should:

- Be aware of any actions Claude is taking and that they have no destructive or unintended effects.

- Review Claude's tool approval requests carefully and only click "Allow always" when using a server and tool that you trust to run unsupervised.

- Using the "Search and tools" menu, disable any tools that aren't relevant to the current conversation or that you don't want Claude to be able to invoke.

### Interactive connectors

Some connectors can display interactive interfaces directly within your Claude conversations. Instead of only returning text-based responses, these connectors can open live, interactive apps—like dashboards, task boards, or design tools—right in the chat.

Interactive connectors appear in two ways:

- **Inline cards:** Compact components embedded in the conversation, showing summaries, confirmations, or quick actions.

- **Fullscreen view:** Immersive interfaces for complex interactions like data visualizations or document editing. The conversation composer remains available so you can continue chatting with Claude.

You can interact with these connectors directly—filtering data, checking off tasks, adjusting settings—without leaving the conversation. Any actions you take within the interface use the same permissions you granted when connecting the tool.

**Admin controls:** Team and Enterprise plan owners can disable specific tool calls that render interactive connectors within **[Organization settings > Connectors](https://claude.ai/admin-settings/connectors)**.

### Using Claude with Research

**Note: [Advanced research](https://claude.com/blog/integrations)** is not currently able to invoke tools from local MCP servers.

Research allows Claude to deeply investigate queries by searching through hundreds of internal and external sources. During the research process, Claude can invoke tools from your connectors automatically without further approval.

When using research with custom connectors:

- Disable any tools that can take write actions in external applications.

- Review Claude’s approval request carefully and be aware of which tools you’re granting Claude permission to invoke.

- Be mindful of the impact of Claude sending a large number of requests to your connectors.

See **[Use research on Claude](https://support.claude.com/en/articles/11088861-using-research-on-claude)** for more information about this feature.