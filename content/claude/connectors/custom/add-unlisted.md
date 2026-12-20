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

# Add a connector that isn't in the directory

> Connect Claude to an MCP server that isn't in the Connectors Directory, by its URL or as a local desktop extension.

You can connect Claude to a [Model Context Protocol (MCP)](https://claude.com/docs/connectors/building/mcp.md) server that isn't listed in the [Connectors Directory](https://claude.com/docs/connectors/directory.md). You add a remote server by its URL as a custom connector. In Claude Desktop, you can also use a desktop extension, which runs the server on your own computer.

This page is for people adding a connector to their own Claude and for Team and Enterprise Owners adding one for their organization.

> [!NOTE]
>
> * If you want a service that's already in the directory, see the [Connectors Directory](https://claude.com/docs/connectors/directory.md) and connect it from there
> * If you're building the server yourself, see [Build an MCP server for Claude](https://claude.com/docs/connectors/building/index.md)
> * If your server runs inside your private network, see [MCP tunnels](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/overview)

If you have a server URL, go to [Add a connector by URL](#add-a-connector-by-url). If you have a desktop extension, go to [Install a local connector in the desktop app](#install-a-local-connector-in-the-desktop-app).

## Choose a URL or a local install

A connector by URL suits internet-hosted services and public APIs. A desktop extension suits access to local files or tools, sensitive enterprise data, and work that needs offline capability.

| You have | Use | Works in |
| - | - | - |
| The URL of a remote MCP server | [Add a connector by URL](#add-a-connector-by-url) | [Free, Pro, Max, Ultra, Team, and Enterprise plans](https://claude.com/pricing) |
| A desktop extension | [Install a local connector in the desktop app](#install-a-local-connector-in-the-desktop-app) | The Claude desktop app, signed in to claude.ai |

## Add a connector by URL

You can add any third-party connector as a custom connector as long as you have the URL of its remote MCP server. On Team and Enterprise plans, an Owner adds the connector for the organization, and members then connect with their own account.

Claude connects to the server from Anthropic's infrastructure, so make sure that Claude can reach it from the public internet on port 443. If the server isn't open to the internet:

* **Server on your private network**: if you're on an Enterprise plan, see whether an [MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/overview) fits
* **Server behind a firewall**: allow the outbound ranges on Anthropic's [IP addresses](https://platform.claude.com/docs/en/api/ip-addresses) page

> [!WARNING]
>
> Custom connectors allow connections to unverified services. Claude can access and perform actions within these services, so review [Security and privacy](#security-and-privacy) before you add one.

### On a Team or Enterprise plan

An Owner adds the connector for the organization. On Enterprise plans, a member whose custom role includes managing the organization's libraries can add it too. If you're a member without one of those roles, you can't add a custom connector yourself, so ask an Owner to add it.

#### Add the connector for the organization

Adding the connector in organization settings makes it appear in [members' lists of connectors](https://claude.ai/customize/connectors/yours), labeled as custom. To add it:

**1. Open organization connectors**

Go to [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors).

**2. Add a custom connector**

Select **Add** or **Add connector**, then the option that adds a custom connector. If Claude asks for the connector type, choose **Web**.

**3. Enter the server URL**

Enter the remote MCP server URL. If the dialog shows **Continue**, click it.

**4. Check the name and the sign-in settings**

Check the connector's name, or enter one. Choose how people sign in, and enter any credentials the server needs. Keep any option marked **Detected** unless the server's documentation says otherwise. See [Choose authentication settings](#choose-authentication-settings).

**5. Add the connector**

Click **Add**.

#### Connect as a member

Once an Owner has added the connector, each member finds it in their connectors:

**1. Open your connectors**

Go to [your connectors](https://claude.ai/customize/connectors/yours).

**2. Find the custom connector**

Find the connector that's labeled as custom.

**3. Connect**

If the connector shows **Connect**, click it, and sign in if the server asks you to.

### On a Free, Pro, Max, or Ultra plan

You add custom connectors to your own account. On the Free plan, you can add one custom connector.

**1. Open the Connectors directory**

Go to the [Connectors directory](https://claude.ai/customize/connectors).

**2. Add a custom connector**

Select **Add**, then **Add custom connector**.

**3. Enter the server URL**

Enter the remote MCP server URL, and a name if the dialog asks for one. Then click **Continue**.

**4. Check the name and the sign-in settings**

If the dialog shows a **Name** field, check the name, or enter one. If Claude can read the server's settings, it selects them and marks the sign-in choice **Detected**. Keep those options unless the server's documentation says otherwise, and enter any credentials the server needs. To learn what each option does, see [Choose authentication settings](#choose-authentication-settings).

**5. Add the connector**

Click **Add**.

**6. Connect**

If the connector shows **Connect**, click it, and sign in if the server asks you to.

### Choose authentication settings

The **Add custom connector** dialog has more than one form, and the forms name some of these settings differently. Where this section gives two names, use the one that your dialog shows.

For the server URL, enter the HTTPS address where the server accepts MCP requests, for example `https://mcp.example.com/mcp`.

Choose how people connect to the server:

* **OAuth** or **Sign in now**: each user signs in through the server's OAuth flow before using the connector
* **Sign in when needed**: Claude connects without credentials and prompts users to sign in when the server asks. If you don't see it as a choice, choose **OAuth** and turn it on in the three-dot menu under **Other options**
* **API key**: everyone who uses the connector shares the key that you enter, and Claude stores it as the connector's credential. If the dialog doesn't offer **API key**, choose **No sign-in** and add the key under **Request headers**
* **No sign-in**: anyone with access to the server URL can use the connector
* **Auto-connect**: where the dialog offers it, members connect without signing in themselves. You [set it up](https://support.claude.com/en/articles/15537633-auto-connect-your-organization-s-apps-to-claude) after you add the connector

For **OAuth client**, choose how Claude identifies itself to the server's authorization server. You see this setting unless you choose **API key** or **No sign-in**. Keep the option that Claude selected unless the server's documentation says otherwise.

* **Claude's OAuth client (CIMD)** or **Use Claude's published identity**: the recommended option. The server reads Claude's client details from a Client ID Metadata Document that Anthropic hosts. You set nothing up, and the server must support this method
* **Automatic registration (DCR)** or **Register automatically**: Claude registers OAuth clients with the server as users connect, using Dynamic Client Registration. This works with most servers and adds client registrations over time
* **Your own OAuth client** or **Use your own OAuth client**: enter a client ID you registered with the server. Leave the secret blank unless your authorization server requires one. See [Authentication for connectors](https://claude.com/docs/connectors/building/authentication.md)

To send other fixed headers on every request, use **Add extra header** or **Request headers**, whichever the dialog shows. See [Authenticate with request headers](#authenticate-with-request-headers).

If the dialog has **Advanced > Transport**, change it only if the server's documentation says to. A URL ending in `/sse` selects the older SSE transport.

#### Add the GitHub MCP server

The settings that work for GitHub's remote MCP server depend on which of its URLs you enter:

* **Base URL `https://api.githubcopilot.com/mcp/`**: you don't register an OAuth client. People sign in to GitHub through a client that Anthropic has already registered with GitHub
* **A toolset or read-only URL**, such as `https://api.githubcopilot.com/mcp/x/issues` or a GitHub MCP server URL ending in `/readonly`: these URLs need a GitHub App that you register yourself, entered with both its client ID and its client secret
* **Read-only tools without a GitHub App**: enter the base URL, then add a request header. Choose **Custom header** and enter `X-MCP-Readonly` as the name and `true` as the value, as described in [Authenticate with request headers](#authenticate-with-request-headers). GitHub's server then limits the connector to its read-only tools for everyone who uses it

To register the GitHub App for a toolset or read-only URL:

1. In GitHub's developer settings for your account or organization, [register a GitHub App](https://docs.github.com/en/apps/creating-github-apps/registering-a-github-app/registering-a-github-app) with `https://claude.ai/api/mcp/auth_callback` as its callback URL.
2. Generate a client secret for the App, and copy it along with the client ID.
3. Install the GitHub App on each GitHub organization or account whose repositories people need to reach. Installing it on an organization needs the approval of one of that organization's admins.
4. In the **Add custom connector** dialog, under **OAuth client**, choose the option for your own OAuth client and enter both the client ID and the client secret. GitHub doesn't issue a token without the secret, so a connector with only a client ID fails when people sign in.

To stop Claude from using write tools on a GitHub connector that's already added, each person can set those tools to **Blocked** under [**Tool permissions**](https://claude.com/docs/connectors/getting-started.md#manage-or-disconnect-a-connector) on the connector's page.

### Authenticate with request headers

If your MCP server authenticates with an API key, bearer token, or other fixed credential instead of OAuth, add it to the **Add custom connector** dialog as a request header. Claude stores each header value securely, doesn't show it again after you save, and sends it on every request to your server. Request headers are available on Free, Pro, Max, Ultra, Team, and Enterprise plans.

To find where to add a request header, look at how the dialog asks you to choose a sign-in:

* **A Sign-in method menu**: to send a key, choose **API key**, enter the key, and under **Send as**, choose the header Claude sends it in. For any other header, click **Add extra header** under **Other options**
* **Sign-in or Authentication choices, with API key chosen**: enter the key and choose the header Claude sends it in. Add any other headers under **Additional headers**
* **Sign-in or Authentication choices, with another option chosen**: add headers under **Request headers**. If **API key** is one of the choices, choosing **No sign-in** hides the headers

In a dialog with Sign-in or Authentication choices, if you don't see **Additional headers** or **Request headers**, open **Advanced**.

Request headers suit services that take one fixed credential, such as an internal tool or a service account. On a Team or Enterprise plan, everyone in the organization uses that credential. If each person needs to sign in with their own account, use OAuth instead.

You can also use request headers in addition to OAuth, including OAuth with your own pre-registered client credentials. Claude sends the headers on every request alongside the OAuth bearer token. Use this to verify where a request came from, to pass additional client metadata, or to work with tunnels and gateways that need their own routing header. On an OAuth connection you can't configure `Authorization` as a request header, because OAuth uses that header.

#### Add a request header

A request header holds a fixed credential, such as an API key, that Claude stores and sends on every request to your server. To add one where the dialog shows **Request headers**:

**1. Open Request headers**

In the **Add custom connector** dialog, open **Request headers**.

**2. Choose the header name**

Select a header name from the list, or choose **Custom header** to enter a different name. The list offers standard authentication and routing header names such as `authorization`, `x-api-key`, and `x-auth-token`, which every connector can use.

**3. Enter the value**

Enter the header value exactly as your server expects to receive it.

**4. Mark it required or optional**

Choose whether the header is **Required**. When a required header has no stored value at connection time, the connection fails. When an optional header has no value, Claude omits it from the request.

**5. Add more headers and save**

Repeat for any additional headers your server needs, then click **Add**. You can add up to four headers.

Anthropic reviews and approves each custom header name before Claude sends it to a third-party server. This review prevents connector configuration from being used to send arbitrary header names. If you enter a header name that isn't approved, Claude rejects the save with an error. To request approval for a custom header name, contact [Claude support](https://support.claude.com/en/articles/9015913-how-to-get-support).

#### Enter the full header value

Under **Request headers**, Claude sends the value exactly as you enter it. It doesn't add an authentication scheme or any other prefix. For an `Authorization` header, include the scheme in the value, as this table shows.

| You enter | Claude sends |
| - | - |
| `Bearer your-token` | `Authorization: Bearer your-token` |
| `your-token` | `Authorization: your-token` |

Most servers that use bearer tokens reject a value without the `Bearer ` scheme. If your server's documentation shows `Authorization: Bearer YOUR_TOKEN`, enter `Bearer ` followed by your token, including the space. The same applies to Basic authentication, where you enter `Basic ` followed by the base64-encoded credentials. Where the dialog shows **Send as**, **Authorization: Bearer** adds the `Bearer ` scheme, so enter the key alone. For Basic, choose **Authorization (no prefix)**.

### Turn connectors on or off in a chat

You can turn each connector on or off from a conversation. Click the **+** button in your chat interface and find the connector under **Connectors** or **Plugins**, then turn its toggle on or off. Outside a project, turning a connector off also turns it off in your new chats until you turn it back on.

### Remove a connector

Where you remove a custom connector depends on your plan:

* **Free, Pro, Max, and Ultra**: you remove the connector from your own account in [your connectors](https://claude.ai/customize/connectors/yours)
* **Team and Enterprise**: an Owner removes the organization's connector in **Organization settings > Connectors**, which removes it for everyone in the organization. On Enterprise plans, a member whose custom role includes managing the organization's libraries can remove it too

To remove a connector from your own account on a Free, Pro, Max, or Ultra plan:

**1. Open your connectors**

Go to [your connectors](https://claude.ai/customize/connectors/yours).

**2. Open the connector's menu**

Select the connector, then open its three-dot menu.

**3. Remove the connector**

Select **Remove**, then confirm.

To remove the organization's connector on a Team or Enterprise plan:

**1. Open organization connectors**

Go to [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors).

**2. Open the connector's menu**

Open the three-dot menu on the connector's row.

**3. Remove the connector**

Select the option that removes the connector, such as **Remove from your team** or **Remove from your organization**, then confirm.

You can't change authentication settings after you add a connector. That covers OAuth credentials and request headers. To change them, or to change the connector's URL, remove the connector and add it again with the new details. Members who signed in then need to reconnect.

## Install a local connector in the desktop app

A desktop extension is a local MCP server packaged with MCPB (MCP Bundles) that runs on your device inside Claude Desktop. Use one when Claude needs local tools without an internet dependency, or a custom integration with an internal tool.

You can install a desktop extension in the Claude desktop app when you're signed in to claude.ai. Your organization can turn extensions off or limit which ones you can install. When extensions are turned off, **Extensions** doesn't appear in settings.

To install an extension you have as a `.mcpb` file:

**1. Open the Extensions page**

In the Claude desktop app, go to **Settings > Desktop app** and select **Manage** next to **Extensions**. If your **Settings** menu has an **Extensions** row, select that row instead.

**2. Drag in the file**

Drag the `.mcpb` file onto the page. Claude opens a preview of the extension.

**3. Install**

Select **Install**, then confirm.

The extension then appears in the list on the **Extensions** page.

### Get a desktop extension from your organization

On Team and Enterprise plans, your organization can upload its own desktop extensions and limit which ones you can install. To install one that your organization uploaded:

**1. Open the extension directory**

In the Claude desktop app, go to **Settings > Desktop app**, select **Manage** next to **Extensions**, and then select **Browse extensions**. If your **Settings** menu has an **Extensions** row, select that row instead of **Desktop app** and **Manage**.

**2. Select the extension**

Select the extension your organization uploaded.

**3. Install it**

Select **Install**, and then confirm.

If an extension on your **Extensions** page shows **Disabled** and **Not allowed in your current organization.**, Claude Desktop turned it off. Ask an Owner to allow it or, if you installed it from an `.mcpb` file, to upload it and add it to the allowlist so that you can install it from the directory.

> [!NOTE]
>
> If you manage extensions for your organization, see [Manage desktop extensions for your organization](https://claude.com/docs/connectors/custom/desktop-extensions-admin.md).

### Build and package a desktop extension

If you're authoring the extension, follow [Build a desktop extension with MCPB](https://claude.com/docs/connectors/building/mcpb.md) and the [MCPB documentation](https://github.com/modelcontextprotocol/mcpb). You build your MCP server, bundle it with MCPB, test it locally, and then deploy it to your organization.

## Security and privacy

Some connectors in the directory are verified by Anthropic and others are community connectors, as [connector verification](https://claude.com/docs/connectors/verification.md) explains. A connector you add yourself connects Claude to an unverified service.

### Connectors you add by URL

A remote MCP server gives Claude tools that can read data from applications, create, modify, or delete data, and take actions on your behalf. Before you connect to one, take these precautions:

* Only connect to servers from trusted organizations
* Carefully review requested permission scopes during authentication
* Be aware of prompt injection risks. Claude has built-in protections
* Monitor for unexpected changes in tool behavior

While you use the connector, take these precautions:

* Monitor Claude's actions for unintended effects
* Review tool approval requests carefully
* Only click **Always allow** for trusted servers
* Turn off connectors you aren't using with the toggles in the chat **+** menu
* Block individual tools you don't need by selecting the connector in [your connectors](https://claude.ai/customize/connectors/yours) and setting the tool's permission to **Blocked**

### Desktop extensions

A desktop extension runs locally with your user permissions:

* It can access only what you can access
* It transmits no data unless the extension is explicitly designed to
* Enterprise organizations get full audit capability
* Administrators can revoke it

### Report a malicious server

Report malicious MCP servers to [Anthropic's Bug Bounty Program](https://www.anthropic.com/responsible-disclosure-policy).

## Next steps

* [Build an MCP server for Claude](https://claude.com/docs/connectors/building/index.md): build your own remote MCP server for any tool
* [Connector verification](https://claude.com/docs/connectors/verification.md): which directory connectors Anthropic verifies and which are community connectors
* [MCP in Claude Code](https://code.claude.com/docs/en/mcp-quickstart): add the same server to Claude Code from the command line
