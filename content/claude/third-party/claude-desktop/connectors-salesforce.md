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

# Connect to Salesforce

> Give Claude access to your Salesforce org through Salesforce's plugin and hosted MCP server, set up in the Enterprise Admin Console or managed configuration.

The Salesforce plugin and Salesforce's hosted MCP server let Claude work with your organization's Salesforce records. The plugin's marketplace is one of the preconfigured [plugin marketplaces](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md) Claude Desktop offers.

## Set up Salesforce

> [!NOTE]
>
> If your org runs on Salesforce Government Cloud, confirm with Salesforce whether its hosted MCP servers are available there before you start.

**1. Prepare your Salesforce org**

A Salesforce admin does the following in your Salesforce org. In a production org, Salesforce requires usage-based billing first. A sandbox org doesn't need it.

1. Register Claude Desktop as an agent in Salesforce's Headless Toolkit App, following Salesforce's [Set Up Your Org](https://developer.salesforce.com/docs/platform/hosted-mcp-servers/guide/setup-overview.html) guide. Register it as an agent that runs on each user's local machine, not on a provider's server. In the **Redirect URL** field, enter `http://localhost:53280/callback`.
2. Copy the agent's **Consumer Key**. You enter it when you add the MCP server entry. An agent that runs on a local machine doesn't need the consumer secret.
3. Activate the **Salesforce** MCP server, following Salesforce's [Activate MCP Servers](https://developer.salesforce.com/docs/platform/hosted-mcp-servers/guide/activate-mcp-servers.html) guide.

**2. Add the Salesforce marketplace**

**In the Enterprise Admin Console.** Go to [claude.ai](https://claude.ai) → **Organization settings** and open the **Plugins** page under **Desktop 3P**. Under **Plugin marketplaces**, click **Add** and choose **Salesforce** under **From partners**. In the new entry, make sure that **Ref** is `claude-prod-ga`. Leave **Installation** empty and click **Save changes**.

**With MDM or a bootstrap server.** Add this entry to the [`allowedPluginMarketplaces`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmarketplaces) key of your managed configuration or bootstrap response:

```json theme={null}
{
  "source": "github",
  "repo": "salesforce/salesforce-skills",
  "ref": "claude-prod-ga"
}
```

Either way the marketplace stays **available**, and each user installs the plugin once, as described in step 4. To install the plugin on every device without user action instead, set the ref to a full 40-character commit SHA and the installation preference to `auto_install`. [Marketplace installation preferences](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md#marketplace-installation-preferences) explains why the SHA is required, and [Roll out marketplace updates](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md#roll-out-marketplace-updates) explains how to move to a newer release.

**3. Add the Salesforce MCP server**

**In the Enterprise Admin Console.** Go to [claude.ai](https://claude.ai) → **Organization settings** and open the **Connectors** page under **Desktop 3P**. Under **Managed MCP servers**, click **Add → Blank**, fill in the entry as below, and click **Save changes**. [Set up sign-in for managed MCP servers](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md) explains each **OAuth** field, and users' apps pick up console changes as described under [Configuration updates](https://claude.com/docs/third-party/claude-desktop/admin-console.md#configuration-updates).

| Field | Value |
| - | - |
| **Name** | `salesforce` |
| **Transport** | **Streamable HTTP** |
| **URL** | `https://api.salesforce.com/platform/mcp/v1/platform/headless` |
| **OAuth** | **Bring your own client** |
| **Client ID** | The Consumer Key from step 1 |
| **Authorization server** | `["https://login.salesforce.com"]` |
| **Callback host** | `localhost` |

**With MDM or a bootstrap server.** Add this entry to the [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) key of your managed configuration or bootstrap response:

```json theme={null}
{
  "name": "salesforce",
  "transport": "http",
  "url": "https://api.salesforce.com/platform/mcp/v1/platform/headless",
  "oauth": {
    "clientId": "YOUR_CONSUMER_KEY",
    "authorizationServer": ["https://login.salesforce.com"],
    "callbackHost": "localhost"
  }
}
```

Keep the name exactly as shown. The Salesforce plugin defines an MCP server with this name, and Claude Desktop matches your entry to that server by name and connects the server with your client ID. Without the entry, users get the plugin's skills but not its Salesforce tools.

Enter exactly one URL as the authorization server. To send users to your org's My Domain login page instead of the shared Salesforce login page, enter that URL, for example `["https://yourorg.my.salesforce.com"]`.

For a Salesforce sandbox org, complete step 1 in the sandbox and enter the sandbox's login URL as the authorization server, for example `["https://test.salesforce.com"]`. Set the URL to `https://api.salesforce.com/platform/mcp/v1/sandbox/platform/headless`.

Before Claude Desktop 20.12914.0, devices need Git installed to fetch the marketplace. On every version, they need outbound HTTPS access to `github.com`, `api.salesforce.com`, and your Salesforce login host.

**4. Have users install the plugin and connect**

Each user opens **Plugins** in Claude Desktop. In the section that has your marketplace's name, the user selects the Salesforce plugin and clicks **Add** to install it. The user then goes back to **Plugins**, clicks **Add** next to **salesforce** under **From your organization**, and signs in to Salesforce in the browser.

## Move from the Salesforce beta

If your MCP server entry's URL ends in `headless-360`, you set up Salesforce's beta. Salesforce retires that server on March 8, 2027. To move before then:

1. Complete all of step 1 of [Set up Salesforce](#set-up-salesforce). You get a new **Consumer Key**.
2. Change your marketplace entry and your MCP server entry, including any copies in a group's [permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies), to the values in steps 2 and 3.
3. Have each user install and connect the new Salesforce plugin. The beta's plugin stops working once you change the entries.
