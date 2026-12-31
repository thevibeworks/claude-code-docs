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

# Remote Microsoft 365 connector

> Set up the Microsoft 365 connector that Anthropic hosts for Claude Desktop on 3P, and control who can take write actions through it.

The remote connector gives Claude access to your organization's Outlook, OneDrive, SharePoint, and Teams data. To compare the remote and local connectors, see [Choose a connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365.md#choose-a-connector).

> [!NOTE]
>
> The remote connector is hosted by Anthropic. Data in transit passes through Anthropic's infrastructure, which is based in the United States. Anthropic does not collect or store any data that transits through the server. To keep all Microsoft 365 traffic between the user's device and Microsoft instead, use the [local connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md).
>
> What Claude reads becomes part of the conversation, which goes to your inference provider. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider).
>
> The hosted Microsoft 365 server has not been evaluated for HIPAA compliance. If your organization follows HIPAA compliance, use the [local connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md) instead. Anthropic's [BAA](https://claude.com/docs/third-party/claude-desktop/overview.md#hipaa) doesn't cover Claude Desktop on Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed), even with HIPAA readiness enabled. Keep PHI out of sessions that use these providers.

## Set up the remote connector

Setup requires a Global Administrator or Cloud Application Administrator in your Entra tenant.

**1. Consent the Anthropic connector app into your tenant**

A tenant administrator must consent to Anthropic's multi-tenant connector app once for the organization. This creates a service principal in your tenant; no secret is exchanged.

Open the following URL after replacing `YOUR_TENANT_ID` with the Directory (tenant) ID shown in **Entra admin center → Overview**.

```text theme={null}
https://login.microsoftonline.com/YOUR_TENANT_ID/adminconsent?client_id=07c030f6-5743-41b7-ba00-0a6e85f37c17
```

The consent screen lists the delegated Microsoft Graph permissions the connector requests. The read permissions include:

| Scope | Purpose |
| - | - |
| `User.Read` | Read the signed-in user's profile |
| `Mail.Read`, `Mail.Read.Shared` | Read mail in the user's and shared mailboxes |
| `Calendars.Read`, `Calendars.Read.Shared` | Read events in the user's and shared calendars |
| `Files.Read.All` | Read files the user can access in OneDrive and SharePoint |
| `Sites.Read.All` | Read SharePoint site content the user can access |
| `Chat.Read`, `ChatMessage.Read` | Read Teams chat messages the user can access |
| `offline_access` | Allow the desktop to refresh its token without re-prompting |

The screen also lists the write permissions, such as `Mail.Send` and `Files.ReadWrite.All`. Accepting approves the whole list for every user in your tenant, which makes write actions available to every remote connector user. To keep the connector read-only or limit write actions to specific users, accept, then revoke the write scopes before you deploy the configuration in step 4. See [Control write actions on the remote connector](#control-write-actions-on-the-remote-connector).

Review the permissions and select **Accept**.

> [!NOTE]
>
> FedRAMP and GovCloud deployments use a different connector app ID and a
> different connector service hostname. Contact your Anthropic representative
> for the app ID to use in this URL and in the scope string in step 4, and for
> the connector URL to use in step 4.

**2. Register a desktop client app in your tenant**

Create the public client that Claude Desktop will sign in as. It uses PKCE and needs no secret.

1. In **Entra admin center → App registrations → New registration**, set **Name** to `Claude Desktop` (or your preferred name), set **Supported account types** to *Accounts in this organizational directory only*, and add a **Redirect URI** of platform *Mobile and desktop applications* with the value `http://127.0.0.1/callback`.
2. Select **Register**, then note the **Application (client) ID** and **Directory (tenant) ID** shown on the overview page.
3. Under **API permissions → Add a permission → APIs my organization uses**, search for `Anthropic` (or paste the connector app ID from step 1), select **Delegated permissions → access\_as\_user**, then **Add permissions**.
4. Select **Grant admin consent for \{your organization}**.

**3. Send Anthropic your IDs**

Anthropic maintains an allowlist of tenant and client IDs that may call the connector service. Email your Anthropic representative, or open a support ticket, with your Directory (tenant) ID and the Application (client) ID from step 2. Allowlisting is typically completed within two to three business days.

Until the allowlist is updated, sign-in will succeed but the connector returns *Client application is not authorized for this resource*.

**4. Configure Claude Desktop**

Add a server in the admin console or in the app:

* **[Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: go to **Organization settings > Desktop 3P > Connectors**. Under **Managed MCP servers**, select **Add**.
* **[In-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md)**: open **Connectors** and select **Add server**.

Choose **Microsoft 365** under **Remote templates**, and enter these values:

| Field | Value |
| - | - |
| Client ID | The Application (client) ID from step 2 |
| Tenant ID | Your Directory (tenant) ID |
| Scope | `api://07c030f6-5743-41b7-ba00-0a6e85f37c17/access_as_user offline_access` |

In the admin console, select **Save changes**, which deploys the configuration. In the configuration window, select **Save Changes**, then deploy the configuration through your device-management tool.

If you manage configuration through JSON or a plist directly, add the following entry to [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers).

```json theme={null}
{
  "name": "m365",
  "url": "https://microsoft365.mcp.claude.com/mcp",
  "transport": "http",
  "oauth": {
    "clientId": "APPLICATION_CLIENT_ID_FROM_STEP_2",
    "tenantId": "DIRECTORY_TENANT_ID",
    "scope": "api://07c030f6-5743-41b7-ba00-0a6e85f37c17/access_as_user offline_access"
  }
}
```

### Allow the required network hosts

In addition to the [base egress hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md), Claude Desktop needs outbound HTTPS access to these hosts:

| Host | Purpose |
| - | - |
| `login.microsoftonline.com` | Microsoft Entra sign-in |
| `microsoft365.mcp.claude.com` | The connector service (substitute your deployment's hostname) |

The connector service itself calls `graph.microsoft.com` from Anthropic's infrastructure, so user devices do not need egress to Graph.

If your firewall or secure web gateway filters traffic by application, also allow Model Context Protocol (MCP) traffic to the connector service's host. Such equipment can classify the connection as MCP traffic and block it even when the host is allowed.

### Sign in as a user

After the configuration is deployed, each user opens **Plugins** in Claude Desktop and selects **Add** next to Microsoft 365 under **From your organization**. Their browser opens to your tenant's sign-in page; once they consent, the connector is ready to use in conversations.

## Control write actions on the remote connector

Claude can take a write action for a user through the remote connector once the matching write scope is approved for that user on the Anthropic connector app. The Entra admin center lists that app under **Enterprise applications** as **M365 MCP Server for Claude**.

The write scopes are `Mail.Send`, `Mail.ReadWrite`, `MailboxSettings.ReadWrite`, `Calendars.ReadWrite`, `Files.ReadWrite.All`, `ChatMessage.Send`, `ChannelMessage.Send`, and `Chat.Create`. A tenant that approved the connector before Anthropic added the write scopes stays read-only until the write scopes are approved. To see which scopes your tenant has approved, open the app's **Permissions** page as described in [Revoke write scopes on the remote connector](#revoke-write-scopes-on-the-remote-connector).

These controls apply to the connector service at `microsoft365.mcp.claude.com`. For write actions on a FedRAMP or GovCloud deployment, contact your Anthropic representative.

> [!WARNING]
>
> The Microsoft 365 connector in claude.ai uses the same connector app. When an administrator approves the write scopes for the whole tenant, for either product, write actions become available to every remote connector user in that tenant. Both the admin consent link in [Set up the remote connector](#set-up-the-remote-connector) and **Grant admin consent for \{your organization}** on the **M365 MCP Server for Claude** app's **Permissions** page approve every permission the connector requests, including the write scopes.

Choose a control by who should have write actions:

| Who gets write actions | What you do | Where it's enforced |
| - | - | - |
| Every remote connector user | Open the [admin consent link](#set-up-the-remote-connector) and select **Accept** | Microsoft Entra |
| Specific users | Revoke the write scopes for the tenant, then [grant them user by user](#limit-remote-connector-write-actions-to-specific-users) | Microsoft Entra |
| Nobody | [Revoke the write scopes](#revoke-write-scopes-on-the-remote-connector) | Microsoft Entra |
| Users on devices you choose | [Block the write tools](#block-remote-connector-write-tools-in-claude-desktop) with `toolPolicy` on the other devices | Claude Desktop managed configuration |

### Revoke write scopes on the remote connector

Revoking a write scope for the tenant turns off the matching write actions for remote connector users and for claude.ai users in the same tenant. Requires the Cloud Application Administrator or Application Administrator role in Microsoft Entra.

1. In the [Microsoft Entra admin center](https://entra.microsoft.com), go to **Enterprise applications** and remove the application type filter next to the search box.
2. Search for **M365 MCP Server for Claude** and open it.
3. Go to **Permissions** and open the **Admin consent** tab, which shows the permissions approved for the whole tenant. If no write scope is listed, none is approved for the tenant.
4. For each write scope in the Microsoft Graph list, select the scope, select **…**, select **Revoke permission**, and confirm. The scope disappears from the tab.
5. Open the **User consent** tab, which shows the permissions granted to individual users. The admin center can't revoke these grants. To remove a write scope listed here, use Microsoft Graph or PowerShell as described in Microsoft's [Review permissions granted to enterprise applications](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/manage-application-permissions).
6. If your tenant allows user consent, [require assignment on the connector app](#require-assignment-on-the-connector-app) so that only an administrator can approve its permissions.

Write tools still appear in Claude Desktop after the scopes are revoked, and calls to them fail. To remove the tools from sessions, also [block them in Claude Desktop](#block-remote-connector-write-tools-in-claude-desktop).

### Limit remote connector write actions to specific users

Microsoft Entra can record consent for a single user instead of the whole tenant. Keep the read scopes approved for the tenant, and grant the write scopes only to the users who need them. Requires at least the Cloud Application Administrator role in Microsoft Entra.

1. Follow [Revoke write scopes on the remote connector](#revoke-write-scopes-on-the-remote-connector) so that no write scope is approved for the tenant.
2. For each user, follow Microsoft's [Grant consent on behalf of a single user](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/grant-consent-single-user) procedure. Use `07c030f6-5743-41b7-ba00-0a6e85f37c17` as the client application, Microsoft Graph as the resource, and the write scopes the user needs as the permissions.
3. If a user already has a grant for the connector app on the **User consent** tab, update that grant. Microsoft's script creates a new grant and assumes none exists.

Keep the limit in place after you create the grants:

* **Fix a failed write action with a per-user grant**: add the missing scope to that user's grant. The admin consent link and the **Grant admin consent for \{your organization}** button on the **M365 MCP Server for Claude** app's **Permissions** page approve the write scopes for every user, even when a permission error points you to them.
* **Revoke again after tenant-wide consent**: if you use the admin consent link or the **Grant admin consent for \{your organization}** button to approve a permission that Anthropic adds later, repeat [Revoke write scopes on the remote connector](#revoke-write-scopes-on-the-remote-connector) afterward.
* **Use a script to change who has write actions**: each grant covers one user and can't target a group. Create a grant when a user gains write actions, and delete it with Microsoft Graph or PowerShell when they lose them.

### Require assignment on the connector app

When an app requires assignment, Microsoft Entra accepts only administrator consent for its permissions, even if your tenant's user consent settings would otherwise let users consent for themselves. Only assigned users can get a token for the app, so assign people before you turn the setting on.

1. In the [Microsoft Entra admin center](https://entra.microsoft.com), go to **Enterprise applications** and open **M365 MCP Server for Claude**.
2. Under **Users and groups**, add every user or group that uses the connector in Claude Desktop or claude.ai, including people who only read.
3. Go to **Properties** and set **Assignment required?** to **Yes**.

If people in your tenant also use the connector in claude.ai, make the same change on the **M365 MCP Client for Claude** app, as described in [Set up the Microsoft 365 connector](https://support.claude.com/en/articles/12542951-set-up-the-microsoft-365-connector).

### Block remote connector write tools in Claude Desktop

Set each write tool to `"blocked"` in the `toolPolicy` of the `m365` entry in [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#tool-permissions-for-managed-mcp-servers). Find each write tool's name and the scope it needs in the [Microsoft 365 connector security guide](https://support.claude.com/en/articles/12684923-microsoft-365-connector-security-guide). For example, this entry blocks three of the write tools:

```json theme={null}
{
  "name": "m365",
  "url": "https://microsoft365.mcp.claude.com/mcp",
  "transport": "http",
  "oauth": {
    "clientId": "APPLICATION_CLIENT_ID_FROM_STEP_2",
    "tenantId": "DIRECTORY_TENANT_ID",
    "scope": "api://07c030f6-5743-41b7-ba00-0a6e85f37c17/access_as_user offline_access"
  },
  "toolPolicy": {
    "outlook_send_mail": "blocked",
    "outlook_create_event": "blocked",
    "sharepoint_upload_file": "blocked"
  }
}
```

Claude Desktop removes a blocked tool from Claude's session, and connector settings show the tool as blocked by your organization. To allow write tools for one group, deploy the entry without the blocks to that group's devices through your device-management tool.

A block doesn't change the scopes approved in Microsoft Entra. On a device without the block, the same user can still take write actions, so also use one of the Entra controls to limit the user's account.

## How the connection works

The desktop app authenticates with an app registration you create in your own Microsoft Entra tenant, and Anthropic's Microsoft 365 connector service performs the Microsoft Graph calls on the signed-in user's behalf.

Anthropic's connector service receives the desktop's delegated access token on each request and exchanges it on-behalf-of the user for a short-lived Graph token. Neither token is persisted server-side beyond the request, and Anthropic never holds your tenant's client secrets or the user's refresh token (the refresh token stays encrypted on the user's device).

## Troubleshoot sign-in errors

These errors can appear during [setup](#set-up-the-remote-connector). If the connection fails with no Microsoft sign-in page, or `main.log` shows `Unexpected content type: text/html`, see [MCP server sign-in](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md#troubleshoot-sign-in).

| Error | Cause | Fix |
| - | - | - |
| `AADSTS50011` redirect mismatch | Redirect URI is not exactly `http://127.0.0.1/callback`, or was registered under *Web* instead of *Mobile and desktop applications* | Re-check step 2.1 |
| `AADSTS50194` multi-tenant required | Tenant ID is missing from the configuration | Add Tenant ID in step 4 |
| `AADSTS65001` admin consent required | Step 1 was not completed, or step 2.4 was skipped | Complete admin consent |
| `Client application is not authorized for this resource` | Anthropic allowlist not yet updated | Wait for confirmation from step 3 |
