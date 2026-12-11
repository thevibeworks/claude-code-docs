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

# Connect to Microsoft 365

> Give Claude access to your organization's Outlook, OneDrive, SharePoint, and Teams data through a connector you register in your own Microsoft Entra tenant.

> [!NOTE]
>
> The remote connector is hosted by Anthropic. Data in transit passes through Anthropic's infrastructure, which is based in the United States. Anthropic does not collect or store any data that transits through the server. To keep all Microsoft 365 traffic between the user's device and Microsoft instead, use the [local connector](#local-connector).

When Claude Desktop is deployed on third-party inference, Claude can read your organization's Microsoft 365 data (Outlook mail and calendar, OneDrive, SharePoint, and Teams) through a connector registered in your own Microsoft Entra tenant. Two connectors are available: a [remote connector](#remote-connector) hosted by Anthropic, and a [local connector](#local-connector) built into the desktop app.

## Choose a connector

Both connectors read and search Outlook, OneDrive, SharePoint, and Teams. They differ in data path and authentication. Only the local connector works with SharePoint lists, sharing links, HTML pages on SharePoint sites, and OneNote. Write actions (sending mail, managing drafts and calendar events, working with files, and sending Teams messages) depend on the write scopes approved in Microsoft Entra.

| | Remote connector | Local connector |
| - | - | - |
| Microsoft 365 data path | Transits Anthropic's infrastructure (no storage) | Stays between the user's device and Microsoft |
| App registrations you own | One desktop client app, plus tenant consent to Anthropic's connector app | One dedicated public client app |
| Token exchange | On-behalf-of exchange in Anthropic's infrastructure | Tokens acquired and stored on the device |
| Allowlisting with Anthropic | Required (two to three business days) | Not needed |
| Device egress | `login.microsoftonline.com` and the connector host | `login.microsoftonline.com`, `graph.microsoft.com`, your tenant's SharePoint and OneDrive hosts, and `*.svc.ms` |
| Device-based Conditional Access | Not supported (the server-side exchange has no device identity) | Supported on managed Windows and Mac devices through brokered sign-in |
| Write actions | Available with [write scopes on the Anthropic connector app](#control-write-actions-on-the-remote-connector) | Available with [write scopes](#grant-write-scopes) |
| US Government clouds | Separate connector deployment; contact your Anthropic representative | Built in; set `azureCloud` for GCC High and DoD |
| Blocking by Microsoft Purview sensitivity label | Follows the labels that a Claude Enterprise organization blocks for your tenant. The label list on this page doesn't apply. See [Block files and email from Claude by sensitivity label](https://support.claude.com/en/articles/18549037) | [List the labels to block](#block-content-by-sensitivity-label) in the connector's configuration |

## Remote connector

The desktop app authenticates with an app registration you create in your own Microsoft Entra tenant, and Anthropic's Microsoft 365 connector service performs the Microsoft Graph calls on the signed-in user's behalf.

Anthropic's connector service receives the desktop's delegated access token on each request and exchanges it on-behalf-of the user for a short-lived Graph token. Neither token is persisted server-side beyond the request, and Anthropic never holds your tenant's client secrets or the user's refresh token (the refresh token stays encrypted on the user's device).

Setup requires a Global Administrator or Cloud Application Administrator in your Entra tenant.

The hosted Microsoft 365 server has not been evaluated for HIPAA compliance. If your organization follows HIPAA compliance, use the [local connector](#local-connector) instead.

### How the connection works

Three applications participate in the sign-in chain.

| Application | Owner | Purpose |
| - | - | - |
| Desktop client app | You (registered in your tenant) | What Claude Desktop signs in as. Public client, PKCE, no secret. |
| Anthropic connector app | Anthropic (multi-tenant) | Receives the desktop's token and calls Microsoft Graph on the user's behalf. |
| Microsoft Graph | Microsoft | The Microsoft 365 data APIs. |

### Set up the remote connector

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

Create the public client that Claude Desktop will sign in as.

1. In **Entra admin center → App registrations → New registration**, set **Name** to `Claude Desktop` (or your preferred name), set **Supported account types** to *Accounts in this organizational directory only*, and add a **Redirect URI** of platform *Mobile and desktop applications* with the value `http://127.0.0.1/callback`.
2. Select **Register**, then note the **Application (client) ID** and **Directory (tenant) ID** shown on the overview page.
3. Under **API permissions → Add a permission → APIs my organization uses**, search for `Anthropic` (or paste the connector app ID from step 1), select **Delegated permissions → access\_as\_user**, then **Add permissions**.
4. Select **Grant admin consent for \{your organization}**.

**3. Send Anthropic your IDs**

Anthropic maintains an allowlist of tenant and client IDs that may call the connector service. Email your Anthropic representative, or open a support ticket, with your Directory (tenant) ID and the Application (client) ID from step 2. Allowlisting is typically completed within two to three business days.

Until the allowlist is updated, sign-in will succeed but the connector returns *Client application is not authorized for this resource*.

**4. Configure Claude Desktop**

In the Claude Desktop [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), open **Connectors**, select **Add server → Microsoft 365**, and enter the values below.

| Field | Value |
| - | - |
| Client ID | The Application (client) ID from step 2 |
| Tenant ID | Your Directory (tenant) ID |
| Scope | `api://07c030f6-5743-41b7-ba00-0a6e85f37c17/access_as_user offline_access` |

Select **Save**, then deploy the configuration through your device-management tool as usual.

If you manage configuration through JSON or a plist directly instead of the in-app configuration window, add the following entry to [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers).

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

### Sign in as a user

After the configuration is deployed, each user opens **Plugins > Your plugins > Show all** in Claude Desktop and selects **Connect** next to Microsoft 365. Their browser opens to your tenant's sign-in page; once they consent, the connector is ready to use in conversations.

### Allow the required network hosts

In addition to the [base egress hosts](https://claude.com/docs/third-party/claude-desktop/telemetry.md#required-egress-paths), Claude Desktop needs outbound HTTPS access to the hosts below. The connector service itself calls `graph.microsoft.com` from Anthropic's infrastructure, so user devices do not need egress to Graph.

| Host | Purpose |
| - | - |
| `login.microsoftonline.com` | Microsoft Entra sign-in |
| `microsoft365.mcp.claude.com` | The connector service (substitute your deployment's hostname) |

If your firewall or secure web gateway filters traffic by application, also allow Model Context Protocol (MCP) traffic to the connector service's host. Such equipment can classify the connection as MCP traffic and block it even when the host is allowed.

### Control write actions on the remote connector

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

#### Revoke write scopes on the remote connector

Revoking a write scope for the tenant turns off the matching write actions for remote connector users and for claude.ai users in the same tenant. Requires the Cloud Application Administrator or Application Administrator role in Microsoft Entra.

1. In the [Microsoft Entra admin center](https://entra.microsoft.com), go to **Enterprise applications** and remove the application type filter next to the search box.
2. Search for **M365 MCP Server for Claude** and open it.
3. Go to **Permissions** and open the **Admin consent** tab, which shows the permissions approved for the whole tenant. If no write scope is listed, none is approved for the tenant.
4. For each write scope in the Microsoft Graph list, select the scope, select **…**, select **Revoke permission**, and confirm. The scope disappears from the tab.
5. Open the **User consent** tab, which shows the permissions granted to individual users. The admin center can't revoke these grants. To remove a write scope listed here, use Microsoft Graph or PowerShell as described in Microsoft's [Review permissions granted to enterprise applications](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/manage-application-permissions).
6. If your tenant allows user consent, [require assignment on the connector app](#require-assignment-on-the-connector-app) so that only an administrator can approve its permissions.

Write tools still appear in Claude Desktop after the scopes are revoked, and calls to them fail. To remove the tools from sessions, also [block them in Claude Desktop](#block-remote-connector-write-tools-in-claude-desktop).

#### Limit remote connector write actions to specific users

Microsoft Entra can record consent for a single user instead of the whole tenant. Keep the read scopes approved for the tenant, and grant the write scopes only to the users who need them. Requires at least the Cloud Application Administrator role in Microsoft Entra.

1. Follow [Revoke write scopes on the remote connector](#revoke-write-scopes-on-the-remote-connector) so that no write scope is approved for the tenant.
2. For each user, follow Microsoft's [Grant consent on behalf of a single user](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/grant-consent-single-user) procedure. Use `07c030f6-5743-41b7-ba00-0a6e85f37c17` as the client application, Microsoft Graph as the resource, and the write scopes the user needs as the permissions.
3. If a user already has a grant for the connector app on the **User consent** tab, update that grant. Microsoft's script creates a new grant and assumes none exists.

Keep the limit in place after you create the grants:

* **Fix a failed write action with a per-user grant**: add the missing scope to that user's grant. The admin consent link and the **Grant admin consent for \{your organization}** button on the **M365 MCP Server for Claude** app's **Permissions** page approve the write scopes for every user, even when a permission error points you to them.
* **Revoke again after tenant-wide consent**: if you use the admin consent link or the **Grant admin consent for \{your organization}** button to approve a permission that Anthropic adds later, repeat [Revoke write scopes on the remote connector](#revoke-write-scopes-on-the-remote-connector) afterward.
* **Use a script to change who has write actions**: each grant covers one user and can't target a group. Create a grant when a user gains write actions, and delete it with Microsoft Graph or PowerShell when they lose them.

#### Require assignment on the connector app

When an app requires assignment, Microsoft Entra accepts only administrator consent for its permissions, even if your tenant's user consent settings would otherwise let users consent for themselves. Only assigned users can get a token for the app, so assign people before you turn the setting on.

1. In the [Microsoft Entra admin center](https://entra.microsoft.com), go to **Enterprise applications** and open **M365 MCP Server for Claude**.
2. Under **Users and groups**, add every user or group that uses the connector in Claude Desktop or claude.ai, including people who only read.
3. Go to **Properties** and set **Assignment required?** to **Yes**.

If people in your tenant also use the connector in claude.ai, make the same change on the **M365 MCP Client for Claude** app, as described in [Set up the Microsoft 365 connector](https://support.claude.com/en/articles/12542951-set-up-the-microsoft-365-connector).

#### Block remote connector write tools in Claude Desktop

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

### Troubleshoot sign-in errors

These errors can appear during setup. If the connection fails with no Microsoft sign-in page, or `main.log` shows `Unexpected content type: text/html`, see [MCP server sign-in](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md#troubleshoot-sign-in).

| Error | Cause | Fix |
| - | - | - |
| `AADSTS50011` redirect mismatch | Redirect URI is not exactly `http://127.0.0.1/callback`, or was registered under *Web* instead of *Mobile and desktop applications* | Re-check step 2.1 |
| `AADSTS50194` multi-tenant required | Tenant ID is missing from the configuration | Add Tenant ID in step 4 |
| `AADSTS65001` admin consent required | Step 1 was not completed, or step 2.4 was skipped | Complete admin consent |
| `Client application is not authorized for this resource` | Anthropic allowlist not yet updated | Wait for confirmation from step 3 |

## Local connector

Claude Desktop includes a built-in copy of the Microsoft 365 server. As an alternative to the remote connector, you can configure the app to run that server as a local process on each user's machine: the user signs in to Microsoft Entra on the device, and the server calls Microsoft Graph directly from the device. No Microsoft 365 data or tokens pass through Anthropic's infrastructure.

To choose between the two connectors, see the [comparison table](#choose-a-connector).

### Set up the local connector

**1. Register a public client app for local mode**

> [!WARNING]
>
> Do not reuse the desktop client app you registered for the remote connector. That app is consented only for the connector's own scope, so its tokens can reach nothing but the connector service. The local-mode app needs Microsoft Graph permissions directly, and adding those to the remote connector app's client ID would let any token issued for that client ID read Microsoft 365 data directly, tenant-wide. Register a separate app dedicated to local mode.

1. In **Entra admin center → App registrations → New registration**, set **Name** to `Claude Desktop M365 Local` (or your preferred name) and set **Supported account types** to *Accounts in this organizational directory only*.
2. Under **Authentication**, open the **Redirect URI configuration** tab and select **Add redirect URI** (on older versions of the portal, select **+ Add a platform** instead). Choose the **Mobile and desktop applications** card (the Windows, UWP, and Console card, not the iOS / macOS card, which takes a bundle ID rather than a redirect URI). Leave the suggested redirect URIs unchecked, enter `http://localhost` in the **Custom redirect URIs** box, and select **Configure**. This is the standard loopback redirect for desktop apps: during browser sign-in, Microsoft Entra redirects to a listener on the device itself, so the response never leaves the machine. For brokered sign-in on managed devices, also add the broker redirect URI for each operating system that you deploy to, listed under [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application) on the OS identity broker page. Add it to the same platform by selecting **Edit** on the **Mobile and desktop applications** section that appears on the Authentication page, rather than adding another platform, and select **Save** at the top when you finish (on older versions of the portal, add the broker URI via the **Add URI** row inside the platform section instead). After you save, Microsoft Entra may display the `msauth` URI under a separate **iOS / macOS** section. That placement is expected.
3. Under **Authentication**, set **Allow public client flows** to **Yes**, and select **Save**. The control is on the **Settings** tab under **Web and SPA settings** (on older versions of the portal, under **Advanced settings**). With it set to No, brokered silent token acquisition fails with `AADSTS7000218`. To prevent device-code phishing, apply a tenant Conditional Access policy that blocks the device-code authentication flow. Scope the policy to All resources, not to this registration.
4. Under **API permissions → Add a permission → Microsoft Graph → Delegated permissions**, add the scopes the connector will request (the default set is listed under [Configure scopes](#configure-scopes)), then select **Grant admin consent for \{your organization}**.
5. Note the **Application (client) ID** and **Directory (tenant) ID** from the overview page.

**2. Configure Claude Desktop**

In the Claude Desktop [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), open **Connectors**, select **Add server**, and choose **Microsoft 365** under the **Built-in** group. Enter the values below, then select **Test this connection** to verify that the server starts and lists its tools, and select **Save**.

| Field | Value |
| - | - |
| Tenant ID | Your Directory (tenant) ID |
| Client ID | The Application (client) ID from step 1 |
| Azure cloud | `global` (default), `us-gov-high`, or `us-gov-dod` |
| Access | Leave empty for standard read access, or list scopes explicitly (see [Configure scopes](#configure-scopes)) |
| Sensitivity labels | Leave empty, or list the labels to block (see [Block content by sensitivity label](#block-content-by-sensitivity-label)) |

If you manage configuration through JSON or a plist directly, add an entry to [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) with the `server` field set to `microsoft365`:

```json theme={null}
{
  "name": "Microsoft 365",
  "server": "microsoft365",
  "tenantId": "DIRECTORY_TENANT_ID",
  "clientId": "APPLICATION_CLIENT_ID_FROM_STEP_1"
}
```

| Field | Required | Description |
| - | - | - |
| `name` | Yes | Unique display name, shown to users in connector settings. |
| `server` | Yes | Must be `microsoft365`. An entry that mixes `server` with `url`, `transport`, or `command` is rejected. |
| `clientId` | Yes | The Application (client) ID of the local-mode app from step 1. |
| `tenantId` | Yes | Your Directory (tenant) ID. |
| `azureCloud` | No | `global` (default), `us-gov-high`, or `us-gov-dod`. Selects the Microsoft Entra and Microsoft Graph hosts for GCC High and DoD. |
| `continuousAccessEvaluation` | No | `enabled` (default) or `disabled`. When enabled, the connector requests Continuous Access Evaluation-capable Microsoft Graph tokens, which live up to about 28 hours. These tokens stop working within minutes after an administrator revokes the user's sessions or disables the account in Entra. Where your tenant enforces an IP named-location or Global Secure Access compliant-network Conditional Access policy, they also stop working when they are used from outside that network. `disabled` keeps standard one-hour tokens. A change applies to tokens issued after the connector next starts, and an already-issued token stays in use until it expires (select **Disconnect**, then **Connect**, to sign in again immediately). Requires Claude Desktop 1.49585.0 or later; earlier versions ignore the field and request standard one-hour tokens. |
| `scope` | No | Space-separated delegated Graph scopes to request instead of the default read set. The app rejects an entry that has a `scopes` array, so write the scopes as one string. See [Configure scopes](#configure-scopes). |
| `sensitivityLabels` | No | The Microsoft Purview sensitivity labels that the connector blocks. See [Block content by sensitivity label](#block-content-by-sensitivity-label). |
| `toolPolicy` | No | Per-tool approval locks, the same as for any managed server. See [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers). |

The server is part of the app, so nothing else needs to be installed on the device, and it activates only from managed configuration; users cannot add it themselves. Deploy the configuration through your device-management tool as usual.

**3. Allow the required network hosts for local mode**

The local connector calls Microsoft directly from the device, so in addition to the [base egress hosts](https://claude.com/docs/third-party/claude-desktop/telemetry.md#required-egress-paths), devices need outbound HTTPS access to:

| Host | Purpose |
| - | - |
| `login.microsoftonline.com` | Microsoft Entra sign-in |
| `graph.microsoft.com` | Microsoft Graph data APIs |
| Your tenant's SharePoint and OneDrive hosts | Downloads of OneDrive and SharePoint files |
| `*.svc.ms` | PDF versions of Office documents, such as Word and PowerPoint files |

To read Office documents, such as Word and PowerPoint files, the connector asks Microsoft Graph for a PDF version and follows the redirect Graph returns. Microsoft chooses the host in that redirect. On a commercial tenant, that host is under `*.svc.ms`. Allow `*.svc.ms` on every cloud, because Microsoft lists `*.svc.ms` with the SharePoint and OneDrive endpoints for [commercial and GCC](https://learn.microsoft.com/en-us/microsoft-365/enterprise/urls-and-ip-address-ranges), [GCC High](https://learn.microsoft.com/en-us/microsoft-365/enterprise/microsoft-365-u-s-government-gcc-high-endpoints), and [DoD](https://learn.microsoft.com/en-us/microsoft-365/enterprise/microsoft-365-u-s-government-dod-endpoints) tenants. If Claude still can't read these files, see [Troubleshoot the local connector](#troubleshoot-the-local-connector).

GCC High and DoD deployments use `login.microsoftonline.us` and `graph.microsoft.us` (or `dod-graph.microsoft.us` for `us-gov-dod`) instead of `login.microsoftonline.com` and `graph.microsoft.com`, matching the `azureCloud` setting. For a Microsoft 365 GCC tenant, leave `azureCloud` at `global`. No egress to any Anthropic host is needed for Microsoft 365 data with the local connector.

### Configure scopes

With no `scope` field, the connector requests the standard read set at sign-in:

| Scope | Purpose |
| - | - |
| `User.Read` | Read the signed-in user's profile |
| `Mail.Read`, `Mail.Read.Shared` | Read mail in the user's and shared mailboxes |
| `Calendars.Read`, `Calendars.Read.Shared` | Read events in the user's and shared calendars, and find meeting times |
| `Files.Read.All` | Read files the user can access in OneDrive and SharePoint |
| `Sites.Read.All` | Read SharePoint site content the user can access |
| `Chat.Read` | Read Teams chat messages the user can access |
| `OnlineMeetings.Read` | Read the user's online meetings |
| `offline_access` | Refresh tokens without re-prompting |

To request a different set, list scopes in the entry's `scope` field. The connector then requests exactly that list (plus `User.Read` and `offline_access`, which are always included). Use the list to request fewer read scopes, to add the optional read scopes, or to add [write scopes](#grant-write-scopes). Whatever you list must also be consented on the app registration from step 1; keep the two lists in sync.

Nine optional read scopes are not in the standard set:

* `ChannelMessage.Read.All` enables Teams message search (`chat_message_search`), including searches of 1:1 and group chats, and lets Claude list a channel's messages (`teams_list_channel_messages`). Requires tenant-admin consent.
* `OnlineMeetingTranscript.Read.All` enables reading meeting transcripts. Requires tenant-admin consent.
* `MailboxSettings.Read` lets the connector read the user's mailbox time zone so that dates in requests follow the user's local time rather than UTC.
* `People.Read` enables people search (`search_people`), which resolves a name to a user before starting a Teams chat. The results include each person's phone numbers, department, office, and company.
* `User.Read.All` adds each person's manager to the results of `search_people`, and has no effect without `People.Read`. Requires tenant-admin consent.
* `Notes.Read` lets Claude list the OneNote notebooks, sections, and pages in the user's own OneDrive (`onenote_list_notebooks`, `onenote_list_pages`) and read a page (`read_resource`). `Notes.Read.All` does the same for the notebooks of a team, a SharePoint site, or another user, where the user can open them. Claude finds a page by its notebook, section, title, and date, because OneNote has no search over page text. OneNote isn't available where `azureCloud` is `us-gov-high` or `us-gov-dod`. If the entry has a [`sensitivityLabels` list](#block-content-by-sensitivity-label), the connector refuses every OneNote page.
* `Team.ReadBasic.All` and `Channel.ReadBasic.All` let Claude list the user's teams and their channels (`teams_list_teams`, `teams_list_channels`), which Claude uses to find the team and channel IDs that the channel-message tools take.

Until `ChannelMessage.Read.All` is granted, Teams message search returns an error with an admin consent link, including for 1:1 and group chats. Claude can still list chats (`teams_list_chats`) and read their messages (`read_resource`) with `Chat.Read`. Until `OnlineMeetingTranscript.Read.All` is granted, transcript requests return a permission error.

Grant admin consent for `ChannelMessage.Read.All`, `OnlineMeetingTranscript.Read.All`, `User.Read.All`, or a OneNote scope in Microsoft Entra before you list it in `scope`. While the connector requests one of these scopes without consent, Microsoft Entra refuses the whole token request (`AADSTS65001`) instead of leaving that scope out. If the entry has no `scope` field yet, list the standard read scopes as well, because `scope` replaces them.

The `scope` field accepts only scopes the connector can use. An entry containing an unrecognized scope name is rejected as a whole at configuration load, with an error in the app's main log listing the valid names, and the connector does not appear. `User.Read.All` and the four OneNote scopes (`Notes.Read`, `Notes.Read.All`, `Notes.ReadWrite`, `Notes.ReadWrite.All`) require Claude Desktop 19.9903.0 or later. An earlier version rejects the whole entry, so add these scopes once every device has updated.

> [!NOTE]
>
> Narrowing or removing `scope` shrinks what the connector requests at the next sign-in, but it does not narrow the tokens that the registration can already obtain: Microsoft Entra issues tokens carrying every scope previously consented for the app, regardless of what is requested. To revoke access, remove the consent in Entra under **Enterprise applications → your app → Permissions**.

The connector provides these read and search tools:

| Tool | What it does |
| - | - |
| `outlook_email_search` | Search Outlook mail |
| `outlook_calendar_search` | Search calendar events |
| `find_meeting_availability` | Find free meeting times |
| `outlook_find_available_time` | Find open time slots for a meeting between the user and specific participants |
| `chat_message_search` | Search Teams messages in 1:1 chats, group chats, and channels (needs `ChannelMessage.Read.All` as well as `Chat.Read`) |
| `sharepoint_search`, `sharepoint_folder_search` | Search SharePoint and OneDrive |
| `sharepoint_get_lists`, `sharepoint_get_list_items` | Find the lists and the pages library of a SharePoint site, and read a list's items |
| `sharepoint_list_sharing_links` | List the sharing links that a file has: what each link allows, who it works for, and when it expires. The tool doesn't return a link's address |
| `onenote_list_notebooks`, `onenote_list_pages` | List OneNote notebooks with their sections, and the pages of a section (need `Notes.Read` or `Notes.Read.All`) |
| `read_resource` | Fetch a specific item, such as a message, event, file, or OneNote page |
| `teams_list_chats` | List the user's Teams chats and their members, to find a chat to read or post in |
| `get_me` | Return the signed-in user's own profile |
| `get_granted_scopes` | List the scopes that Microsoft Entra grants the connector for the signed-in user |
| `search_people` | Search for people by name or email address, with their contact details (needs `People.Read`) |
| `teams_list_teams`, `teams_list_channels` | List the user's teams and a team's channels (need `Team.ReadBasic.All` and `Channel.ReadBasic.All`) |
| `teams_list_channel_messages` | List a channel's messages, or the replies in one conversation (needs `ChannelMessage.Read.All`) |

### Grant write scopes

With only read scopes granted, the connector is read-only. To let Claude take actions in Microsoft 365, grant write scopes: add them to the entry's `scope` field and consent them on the app registration from step 1. Each write tool appears only when its scope is in the entry's list, so granting a subset of the write scopes exposes a matching subset of the tools, and removing the write scopes from the list returns the connector to read-only.

| Scope | What it enables |
| - | - |
| `Mail.Send` | Send mail, send drafts, and forward mail |
| `Mail.ReadWrite` | Create, update, and delete drafts; trash, untrash, and delete messages; apply and remove categories on messages |
| `Calendars.ReadWrite` | Create, update, delete, and respond to calendar events |
| `Files.ReadWrite.All` | Create, update, rename, move, copy, and delete files and folders the user can edit in OneDrive and SharePoint. Make a sharing link for a file. With `Sites.Read.All`, publish an HTML page on a SharePoint site and change the page later |
| `Sites.ReadWrite.All` | Create, update, and delete items in SharePoint lists |
| `Notes.ReadWrite`, `Notes.ReadWrite.All` | Create, update, and delete OneNote pages: `Notes.ReadWrite` in the user's own notebooks, and `Notes.ReadWrite.All` in the notebooks of a team, a SharePoint site, or another user |
| `MailboxSettings.ReadWrite` | Create and delete mail filters, manage categories, and configure automatic replies |
| `ChatMessage.Send` | Post messages in existing Teams chats |
| `ChannelMessage.Send` | Post and reply to messages in Teams channels |
| `Chat.Create` | Start 1:1 and group Teams chats |

Sending drafts and forwarding mail also require a mail read scope (one of `Mail.Read`, `Mail.ReadWrite`, or `Mail.Read.Shared`) for the pre-send checks; the standard read set already includes one.

A sharing link (`sharepoint_create_sharing_link`) works only for people in your organization, after they sign in. The link is view-only unless the user asks for an edit link. Microsoft 365 refuses a link that your tenant's or the site's sharing settings don't allow. To publish an HTML page, Claude saves the file in the site's pages library with `sharepoint_upload_file` or `sharepoint_update_file`, so your `toolPolicy` for those two tools also decides whether Claude asks before it publishes. The site's owner may first have to allow HTML files in that library.

By default, each call that Claude makes to a write tool needs approval. Administrators can change a tool's approval state with [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers).

In Claude Desktop 19.9903.0 or later, Claude saves a file from the device to SharePoint or OneDrive by giving `sharepoint_upload_file` or `sharepoint_update_file` the file's path, and Claude Desktop sends the file's content. The file can be up to 7 MB. Claude can name a file in the session's folders, and in Cowork also a file that the user attached. Claude Desktop refuses to send this way a file whose name marks it as a credential file, such as `.env`, or a file that a `Read` deny rule covers. The check covers only this way of saving: Claude can still put content that it has read into the call. If your `toolPolicy` sets one of the two tools to `"allow"`, Claude saves the file without asking the user in Chat and Cowork, and can replace a shared file with content that Claude hasn't read. Code sessions on an SSH host or in WSL don't send files this way.

Claude Desktop 19.9903.0 adds write tools under scopes that your entry may already list: `sharepoint_create_sharing_link` under `Files.ReadWrite.All`, and `sharepoint_create_list_item`, `sharepoint_update_list_item`, and `sharepoint_delete_list_item` under `Sites.ReadWrite.All`. The tools appear when a device updates. If the entry's `toolPolicy` sets `"*"` to `"allow"`, Claude calls them without asking the user in Chat and Cowork. To keep a tool off, set it to `"blocked"` before devices update. Publishing a page has no tool of its own. An `"allow"` for `sharepoint_upload_file` or `sharepoint_update_file`, by name or by `"*"`, also lets Claude publish without asking. To have Claude ask first, set both tools to `"ask"`. To stop publishing and keep saving files, set `sharepoint_get_lists` to `"blocked"`, which also takes away the SharePoint list tools.

The send tools are `outlook_send_mail`, `outlook_send_draft`, `outlook_forward_mail`, `outlook_create_event`, `outlook_update_event`, `teams_send_chat_message`, `teams_send_channel_message`, `teams_reply_channel_message`. In Claude Desktop 18.57950.1 or later, these rules decide whether an `allow` for a send tool takes effect:

* **An `allow` that names the tool exactly**: in Chat and Cowork, Claude calls the tool without asking the user. In Code, Claude's calls to the tool then go by the user's permission mode and approvals, as for a tool with no `toolPolicy` entry. The `allow` counts only if it comes from device management (on Windows, machine policy under `HKLM` and not user policy under `HKCU`), from a bootstrap server that device management names, or from the Enterprise Admin Console
* **An `allow` for `"*"` or for a wildcard such as `outlook_*`**: resolves to `ask` for the send tools, so each call needs approval

An `allow` that you set earlier takes effect when a device updates. To keep the approval on each call, set the tool to `ask` before devices update.

### Block content by sensitivity label

You can keep Claude from reading or changing content that carries certain Microsoft Purview sensitivity labels. You add the labels to the local connector's configuration. The connector then checks the label of a file or email before the connector gives the item to Claude or changes the item, and blocks the request if the label is on your list.

The connector blocks this content when it carries a listed label:

* **Files**: Word, Excel, PowerPoint, PDF, and MP4 files in SharePoint and OneDrive. The connector identifies the file type by its extension.
* **Email**: Outlook email, including drafts. When an email is blocked, so are its attachments.
* **Attachments**: a Word, Excel, PowerPoint, or PDF attachment that carries a listed label itself, even if its email doesn't. Attachments in the older `.doc`, `.xls`, and `.ppt` formats aren't checked for a label of their own.

Once you set a list, the connector also blocks all OneNote, Loop, and Whiteboard items, and any item it checks whose label it can't read, such as a password-encrypted file. Results of a file search or a whole-mailbox search also stop showing text excerpts. With or without a list, the connector refuses to overwrite a Word, Excel, PowerPoint, PDF, or MP4 file that Microsoft reports as labeled, because replacing the content could remove the label.

#### Set up the label list

Update Claude Desktop first. Files are checked starting with version 2.37337.1, and email starting with version 5.1231.0. Versions before 2.37337.1 ignore the list. Devices on the [`staggered` release channel](https://claude.com/docs/third-party/claude-desktop/installation#updates) get releases later.

> [!WARNING]
>
> If a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) serves your Claude Desktop settings, upgrade every gateway replica to Claude Code v2.1.321 or later before you add `sensitivityLabels`. An earlier gateway won't start if the field is there. In the gateway's policy, write `managedMcpServers` as a YAML list, not as one quoted string. If more than one policy has a Microsoft 365 entry, add the labels to each.

**1. Find the label GUIDs**

You list each label by its GUID, not its name. Connect to [Security & Compliance PowerShell](https://learn.microsoft.com/en-us/powershell/exchange/connect-to-scc-powershell) and run this command:

```powershell theme={null}
Get-Label | Format-Table DisplayName, Name, Guid
```

Listing a parent label doesn't block its sublabels, so list each sublabel you want blocked.

**2. Add the labels to the connector's entry**

In the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) or the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#what-you-can-configure), go to **Connectors** and open your Microsoft 365 server. Under **Sensitivity labels**, click **Add** for each label. Paste the GUID into **Label GUID**, and make sure that **Effect** is set to `block`.

If you write the JSON, plist, or registry value yourself, add `sensitivityLabels` inside the Microsoft 365 entry in `managedMcpServers`:

```json theme={null}
{
  "name": "Microsoft 365",
  "server": "microsoft365",
  "tenantId": "DIRECTORY_TENANT_ID",
  "clientId": "APPLICATION_CLIENT_ID",
  "sensitivityLabels": [
    { "labelId": "LABEL_GUID_1", "effect": "block" },
    { "labelId": "LABEL_GUID_2", "effect": "block" }
  ]
}
```

You can list up to 48 labels. With a label list, the entry's `tenantId` must be your tenant's GUID, not `common`, `organizations`, or `consumers`. If you have more than one local Microsoft 365 entry, add the list to each, because a list covers only its own entry.

**3. Restart and test**

The list takes effect when Claude Desktop restarts. On one device, ask Claude to read a file that carries a listed label and a file that doesn't. If the list works, Claude can't read the first file but can read the second. The connector's log, `mcp-server-office365-builtin.log`, also has a line with `"event":"local_label_policy_loaded"`, where `"labelCount"` is the number of labels you listed.

If the list isn't valid, the connector stays turned off until you fix it. If the list is in the wrong place or its field name is misspelled, nothing is blocked and managed devices show no error. In both cases, `main.log` says what is wrong. See [Troubleshoot the local connector](#troubleshoot-the-local-connector).

#### What label blocking doesn't cover

The list doesn't block the following:

* **Other file types**: such as text files, images, and archives, whether they're in SharePoint or OneDrive or attached to an email that isn't blocked
* **Other Microsoft 365 content**: Teams messages, SharePoint site pages and list items, meeting transcripts, and calendar events. A calendar event isn't blocked even when its invitation is blocked as an email.
* **Quoted email**: a reply or forward that quotes a blocked email, unless it carries a listed label itself
* **Names**: Claude can still see file and attachment names in listings, the names of OneNote notebooks and sections, and file names and email headers, such as the subject and sender, in search results
* **Files inside a folder**: when Claude moves, copies, or deletes a folder, the files inside aren't checked
* **Other routes to Claude**: files users upload, folders on the device, and other connectors
* **The remote Microsoft 365 connector**: if a Claude Enterprise organization has connected your tenant, a remote connector entry follows the labels that organization blocks. See [Block files and email from Claude by sensitivity label](https://support.claude.com/en/articles/18549037)
* **Claude for Excel, PowerPoint, Word, and Outlook**: see [Block documents and email by sensitivity label](https://claude.com/docs/office-agents/sensitivity-labels.md)
* **Devices without a device-management profile**: the user can edit the configuration and remove the list

When enabled, Claude is restricted from reaching files with specific Purview labels, even if the user has access to them normally. Not all files or surfaces are covered, so this setting should not replace your organization's own access controls.

### How users sign in

After the configuration is deployed, the connector appears in **Plugins > Your plugins > Show all** in Claude Desktop. Sign-in starts when the user selects **Connect**.

On both Windows and macOS, sign-in goes through the device's native authentication broker when the device is set up for it: a system account-picker dialog appears instead of the browser, and the issued tokens carry the device identity claim that device-based Conditional Access policies (such as *Require compliant device*) evaluate. When the broker is unavailable, sign-in opens the system browser instead.

The [`microsoftAuthBroker`](https://claude.com/docs/third-party/claude-desktop/configuration#microsoftauthbroker) configuration key controls whether sign-in uses the broker or the browser. `auto` (the default) uses the broker where it is available and the browser otherwise, `disabled` always uses the browser, and `required` makes sign-in fail when the broker is unavailable instead of opening the browser, so the refresh token stays held by the broker. Set `required` only after every device that receives the configuration is on Claude Desktop 1.49585.0 or later, because earlier versions read `required` as `disabled` and fall back to browser-only sign-in. Linux has no broker, so `required` is not supported there.

Browser sign-in works on tenants without device-based Conditional Access policies. Browser sign-in satisfies device policies only when the browser itself carries the device identity, as described under [Why use the broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#why-use-the-broker) on the OS identity broker page.

> [accordion] Requirements for brokered sign-in on Windows
>
> Make sure that each device meets the Windows requirements under [Prepare devices](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#prepare-devices) on the OS identity broker page, and that the local-mode app has the Windows broker redirect URI that is listed under [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application) on the same page.
>
> If a brokered attempt fails with an error the broker cannot recover from, the connector falls back to the system browser automatically.
>
> A missing broker redirect URI does not trigger the fallback on Windows. The broker shows Entra error `AADSTS50011` in its own sign-in dialog, and closing that dialog counts as canceling, so every sign-in attempt ends at the same error until you register the broker redirect URI. To have users sign in through the browser instead of the broker, set [`microsoftAuthBroker`](https://claude.com/docs/third-party/claude-desktop/configuration#microsoftauthbroker) to `disabled` in the managed configuration. Tokens from browser sign-in carry no device identity claim unless the browser itself provides one, so device-based Conditional Access policies block them.
>
> To have **Connect** sign in with the work account already signed in to Windows, without the account picker, set [`microsoftAuthDefaultAccount`](https://claude.com/docs/third-party/claude-desktop/configuration#microsoftauthdefaultaccount) to `enabled`. See the key's reference entry for the requirements and the cases where users still get the picker.

> [accordion] Requirements for brokered sign-in on macOS
>
> Make sure that each Mac meets the macOS requirements under [Prepare devices](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#prepare-devices) on the OS identity broker page, and that the local-mode app has the macOS broker redirect URI that is listed under [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application) on the same page.
>
> If the app registration also lists `msauth.com.anthropic.claudefordesktop.helper://auth`, remove that entry. Claude Desktop does not use it.
>
> If the broker rejects the app's sign-in request, or a brokered attempt fails with an error the broker cannot recover from, the connector falls back to the system browser automatically. A fallback most often comes from a missing broker redirect URI or a missing Extensible SSO configuration profile.

After a brokered attempt falls back to the system browser, the connector stays on the browser flow until Claude Desktop restarts. On tenants that require a compliant device, tool calls then fail with `AADSTS53003`, unless the browser itself carries the device identity. Fix the broker requirement that caused the fallback, then restart the app. A fallback is recorded in the connector's log file as a `local_auth_broker_fallback` event. A user canceling the broker dialog doesn't trigger the fallback.

### Token storage and sign-out

The connector's Entra tokens are stored on the device, encrypted by Claude Desktop using the operating system's secure storage. Each configured entry has its own token store, and tokens persist across app restarts so users are not asked to sign in again each session.

Selecting **Disconnect** in the menu on the connector's row signs the user out and deletes its stored tokens. Where the user signed in through the broker, the device's work or school account itself is managed by the operating system and remains after Disconnect. In that case, to end access entirely, remove the account in Windows Settings (**Accounts → Access work or school**) or macOS Company Portal, or revoke the user's sessions in Entra. With `continuousAccessEvaluation` at its default of `enabled` on Claude Desktop 1.49585.0 or later, Microsoft Graph rejects the connector's current access token within minutes of the revocation. With `continuousAccessEvaluation` set to `disabled`, or on earlier app versions, revocation takes effect once the current one-hour access token expires.

### Audit local connector tool calls

Claude Desktop records each approved tool call to the local Microsoft 365 connector as a `builtin_m365_call` event, and sends it to your [OTLP collector](https://claude.com/docs/third-party/claude-desktop/telemetry.md#sending-telemetry-to-your-own-collector) under the `service.name` value `claude-desktop`. To receive the event, set [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) to `info` or `debug` (the default is `error`), then in your collector keep the log records whose body is `builtin_m365_call`. Each record identifies the user as described under [User attribution](https://claude.com/docs/third-party/claude-desktop/telemetry.md#user-attribution).

Whatever [`otlpContentCapture`](https://claude.com/docs/third-party/claude-desktop/telemetry#content-capture) is set to, the event carries the tool's name but not its arguments or the text of its result. The event's attributes include:

* **`m365_tool`**: the tool's name, such as `outlook_email_search`
* **`status`**: `ok`, `error`, or `cancelled`, or, when no tool ran, `user_disconnected` (the user isn't signed in to the connector) or `respawn_failed` (the app couldn't start or reach the connector)
* **`is_write`**: `false` when the app confirms that the tool only reads, otherwise `true`

Because `true` doesn't prove a write, compare `m365_tool` with the read and search tools listed under [Configure scopes](#configure-scopes), and count every other tool as a write.

A call that the user declines produces no `builtin_m365_call` event. It appears in the session's telemetry as a [`tool_decision`](https://claude.com/docs/cowork/monitoring#tool-decision-event) event with `decision` set to `reject`.

### Troubleshoot the local connector

| Symptom | Cause | Fix |
| - | - | - |
| Connector missing from settings | The entry was rejected during configuration parsing: an unrecognized scope name in `scope`, a missing `tenantId` or `clientId`, a [`sensitivityLabels` list](#block-content-by-sensitivity-label) that isn't valid, or a `url`, `transport`, or `command` field mixed into the entry. If an entry with an invalid label list was the only entry in `managedMcpServers`, the app also blocks the tools of every plugin's MCP servers until you fix it. | Check the app's main log for a line naming the dropped entry |
| Sign-in opens the browser on a managed device where the broker was expected | macOS: Company Portal is not installed, the SSO configuration profile is not deployed, or the broker redirect URI is not registered. Windows: the device is not Entra-joined or Entra-registered, or `microsoftAuthBroker` is set to `disabled` | Re-check the requirements under [How users sign in](#how-users-sign-in) |
| `AADSTS50011` redirect mismatch | The redirect URI named in the error message (`http://localhost` for browser sign-in, or the platform's broker redirect URI for brokered sign-in) is missing from the local-mode app registration, was entered with a different value, or was added under *Web* instead of *Mobile and desktop applications* | Add or correct that URI under *Mobile and desktop applications* (step 1.2) |
| `AADSTS900971` no reply address provided | The macOS broker redirect URI is not registered on the local-mode app | Register `msauth.com.anthropic.claudefordesktop://auth` as described in step 1.2 (after you save, it appears under the **iOS / macOS** section) |
| `AADSTS65001` admin consent required | Graph delegated permissions were not admin-consented | Re-check step 1.4 |
| `AADSTS53003` blocked by Conditional Access | A device-compliance policy is evaluating a sign-in that carries no device claim | Meet the brokered sign-in requirements for the platform, then restart Claude Desktop |
| `AADSTS7000218` request body must contain client\_assertion or client\_secret | **Allow public client flows** is set to No on the local-mode app registration, so brokered token requests are classified as confidential | Set **Allow public client flows** to **Yes** (step 1.3) |
| Tools return a permission error or Graph `403` | A scope the tool needs is not consented on the app registration, or is excluded by an explicit `scope` list | Add the scope in both places and grant admin consent |
| Claude can't read Word or PowerPoint files, but search, mail, calendar, and Teams work | A firewall or proxy blocks the host that serves the PDF version of the file | Allow `*.svc.ms`, which the network hosts step of [Set up the local connector](#set-up-the-local-connector) lists. If Claude still can't read the files, find the blocked host in the firewall's or proxy's log and allow that host |
| Claude reads content that carries a listed sensitivity label | The list is inside `toolPolicy`, on another kind of entry, or under a misspelled field name. Or the device runs an earlier Claude Desktop version. Or Microsoft reported no label, or a different label, for the item. | Look in `main.log` for a line that names the list's field as you spelled it. Then find the `read_sensitivity_labels_observed` line (files) or the `mail_sensitivity_label_checked` line (email) in the connector's log, and compare its `observedLabelIds` with your list. If a file shows no label, check that [sensitivity labels are enabled for SharePoint and OneDrive files](https://learn.microsoft.com/en-us/purview/sensitivity-labels-sharepoint-onedrive-files). |
| Claude can't read content that carries no listed sensitivity label | The connector couldn't read the item's label | Find the `read_blocked_by_sensitivity_label` line (files) or the `mail_blocked_by_sensitivity_label` line (email) in the connector's log. Its `code` names the cause. |
| Write tools are missing or fail | The matching write scope is not listed in the entry's `scope` field | Add the scope to the entry and consent it on the app registration (see [Grant write scopes](#grant-write-scopes)) |

The connector writes its sign-in and Microsoft Graph errors to its own log file in the Claude Desktop logs directory (`~/Library/Logs/Claude-3p/` on macOS, `%LOCALAPPDATA%\Claude-3p\logs\` on Windows, `~/.config/Claude-3p/logs/` on Linux), named `mcp-server-office365-builtin.log`. Configuration parsing and connection lifecycle messages appear in `main.log` in the same directory.
