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

# Local Microsoft 365 connector

> Set up the Microsoft 365 connector built into Claude Desktop on 3P, which calls Microsoft directly from each user's device, and troubleshoot sign-in.

The local connector is a Microsoft 365 server that Claude Desktop runs as a local process on each user's device. The user signs in to Microsoft Entra on the device, and the server calls Microsoft Graph directly from the device. No Microsoft 365 data or tokens pass through Anthropic's infrastructure.

What Claude reads becomes part of the conversation, which goes to your inference provider. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider).

The server is part of the app, so nothing else needs to be installed on the device, and it activates only from managed configuration; users cannot add it themselves. To compare the local and remote connectors, see [Choose a connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365.md#choose-a-connector).

## Set up the local connector

**1. Register a public client app for local mode**

> [!WARNING]
>
> Do not reuse the desktop client app you registered for the remote connector. That app is consented only for the connector's own scope, so its tokens can reach nothing but the connector service. The local-mode app needs Microsoft Graph permissions directly, and adding those to the remote connector app's client ID would let any token issued for that client ID read Microsoft 365 data directly, tenant-wide. Register a separate app dedicated to local mode.

1. In **Entra admin center → App registrations → New registration**, set **Name** to `Claude Desktop M365 Local` (or your preferred name) and set **Supported account types** to *Accounts in this organizational directory only*.
2. Under **Authentication**, add the redirect URIs:
   * **For browser sign-in**: open the **Redirect URI configuration** tab and select **Add redirect URI** (on older versions of the portal, **+ Add a platform**). Choose the **Mobile and desktop applications** card (the Windows, UWP, and Console card, not the iOS / macOS card). Leave the suggested redirect URIs unchecked, enter `http://localhost` in the **Custom redirect URIs** box, and select **Configure**. During browser sign-in, Microsoft Entra redirects to a listener on the device itself, so the response never leaves the machine.
   * **For brokered sign-in on managed devices**: also add the broker redirect URI for each operating system that you deploy to, listed under [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application). On the **Mobile and desktop applications** section that now appears, select **Edit** (on older versions of the portal, use the **Add URI** row), add the URI, and select **Save** at the top. Microsoft Entra may then display the `msauth` URI under a separate **iOS / macOS** section. That placement is expected.
3. Under **Authentication**, set **Allow public client flows** to **Yes**, and select **Save**. The control is on the **Settings** tab under **Web and SPA settings** (on older versions of the portal, under **Advanced settings**). With it set to No, brokered silent token acquisition fails with `AADSTS7000218`.

   To prevent device-code phishing, apply a tenant Conditional Access policy that blocks the device-code authentication flow. Scope the policy to All resources, not to this registration.
4. Under **API permissions → Add a permission → Microsoft Graph → Delegated permissions**, add the scopes the connector will request, then select **Grant admin consent for \{your organization}**. The [default scopes](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#configure-scopes) are `User.Read`, `Mail.Read`, `Mail.Read.Shared`, `Calendars.Read`, `Calendars.Read.Shared`, `Files.Read.All`, `Sites.Read.All`, `Chat.Read`, `OnlineMeetings.Read`, and `offline_access`.
5. Note the **Application (client) ID** and **Directory (tenant) ID** from the overview page.

**2. Configure Claude Desktop**

Add a server in the admin console or in the app:

* **[Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md)**: go to **Organization settings > Desktop 3P > Connectors**. Under **Managed MCP servers**, select **Add**.
* **[In-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md)**: open **Connectors** and select **Add server**.

Choose **Microsoft 365** under **Built-in servers**, and enter these values:

| Field | Value |
| - | - |
| Tenant ID | Your Directory (tenant) ID |
| Client ID | The Application (client) ID from step 1 |
| Azure cloud | `global` (default), `us-gov-high`, or `us-gov-dod` |
| Access | Leave empty for standard read access, or list scopes explicitly (see [Configure scopes](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#configure-scopes)) |
| Sensitivity labels | Leave empty, or list the labels to block (see [Block content by sensitivity label](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#block-content-by-sensitivity-label)) |

In the admin console, select **Save changes**, which deploys the configuration. In the configuration window, select **Test this connection** to verify that the server starts and lists its tools, select **Save Changes**, then deploy the configuration through your device-management tool. In Claude Desktop 20.3155.0 or later, you can also select **Test permissions** in the configuration window and sign in to Microsoft. The test lists each permission that isn't approved yet, with the tools that can't work without it. In Claude Desktop 20.10192.0 or later, the test also works on a device that gets the entry from the Enterprise Admin Console or your device management. If you open Microsoft's approval page from the link in the test's result and then return to the window, the window checks the permissions again by itself.

If you manage configuration through JSON or a plist directly, add an entry to [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) with the `server` field set to `microsoft365`:

```json theme={null}
{
  "name": "Microsoft 365",
  "server": "microsoft365",
  "tenantId": "DIRECTORY_TENANT_ID",
  "clientId": "APPLICATION_CLIENT_ID_FROM_STEP_1"
}
```

For the optional fields, see [Local connector fields](#local-connector-fields).

**3. Allow the required network hosts for local mode**

The local connector calls Microsoft directly from the device, so in addition to the [base egress hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md), devices need outbound HTTPS access to:

| Host | Purpose |
| - | - |
| `login.microsoftonline.com` | Microsoft Entra sign-in |
| `graph.microsoft.com` | Microsoft Graph data APIs |
| Your tenant's SharePoint and OneDrive hosts | Downloads of OneDrive and SharePoint files |
| `*.svc.ms` | PDF versions of Office documents, such as Word and PowerPoint files |

For a PDF version, the connector follows a Microsoft Graph redirect to a host that Microsoft chooses. On a commercial tenant, that host is under `*.svc.ms`. Allow `*.svc.ms` on every cloud, because Microsoft lists `*.svc.ms` with the SharePoint and OneDrive endpoints for [commercial and GCC](https://learn.microsoft.com/en-us/microsoft-365/enterprise/urls-and-ip-address-ranges), [GCC High](https://learn.microsoft.com/en-us/microsoft-365/enterprise/microsoft-365-u-s-government-gcc-high-endpoints), and [DoD](https://learn.microsoft.com/en-us/microsoft-365/enterprise/microsoft-365-u-s-government-dod-endpoints) tenants.

GCC High and DoD deployments use `login.microsoftonline.us` and `graph.microsoft.us` (or `dod-graph.microsoft.us` for `us-gov-dod`) instead of `login.microsoftonline.com` and `graph.microsoft.com`, matching the `azureCloud` setting. For a Microsoft 365 GCC tenant, leave `azureCloud` at `global`. No egress to any Anthropic host is needed for Microsoft 365 data with the local connector.

### Local connector fields

The local connector's entry in `managedMcpServers` takes these fields:

| Field | Required | Description |
| - | - | - |
| `name` | Yes | Unique display name, shown to users in connector settings. |
| `server` | Yes | Must be `microsoft365`. An entry that mixes `server` with `url`, `transport`, or `command` is rejected. |
| `clientId` | Yes | The Application (client) ID of the local-mode app from [step 1](#set-up-the-local-connector). |
| `tenantId` | Yes | Your Directory (tenant) ID. |
| `azureCloud` | No | `global` (default), `us-gov-high`, or `us-gov-dod`. Selects the Microsoft Entra and Microsoft Graph hosts for GCC High and DoD. |
| `continuousAccessEvaluation` | No | `enabled` (default) or `disabled`. How long the connector's Microsoft Graph tokens live and how fast you can revoke them. See [Token lifetime and revocation](#token-lifetime-and-revocation). |
| `scope` | No | Space-separated delegated Graph scopes to request instead of the default read set. The app rejects an entry that has a `scopes` array, so write the scopes as one string. See [Configure scopes](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#configure-scopes). |
| `sensitivityLabels` | No | The Microsoft Purview sensitivity labels that the connector blocks. See [Block content by sensitivity label](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#block-content-by-sensitivity-label). |
| `toolPolicy` | No | Per-tool approval locks, the same as for any managed server. See [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers). |

## How users sign in

After the configuration is deployed, the connector appears on the **Plugins** page in Claude Desktop, under **From your organization**. Sign-in starts when the user selects **Add** there.

On Windows and macOS, sign-in goes through the [OS identity broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md) when the device is set up for it. Brokered sign-in shows a system account picker, and its tokens carry the device identity claim that device-based Conditional Access policies (such as *Require compliant device*) evaluate.

When the broker is unavailable, sign-in opens the system browser instead. Device-based policies block a browser sign-in unless the [browser itself provides the device identity](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#why-use-the-broker).

### Set up brokered sign-in

Make sure that each device meets the requirements under [Prepare devices](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#prepare-devices), and that the local-mode app has the broker redirect URI for each operating system you deploy to, listed under [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application). If the app registration also lists `msauth.com.anthropic.claudefordesktop.helper://auth`, remove that entry. Claude Desktop does not use it.

The [`microsoftAuthBroker`](https://claude.com/docs/third-party/claude-desktop/configuration#microsoftauthbroker) configuration key controls whether sign-in uses the broker or the browser:

* **`auto` (default)**: uses the broker where it is available and the browser otherwise.
* **`disabled`**: always uses the browser.
* **`required`**: makes sign-in fail when the broker is unavailable instead of opening the browser, so the refresh token stays held by the broker. Set `required` only after every device that receives the configuration is on Claude Desktop 1.49585.0 or later, because earlier versions read `required` as `disabled` and fall back to browser-only sign-in. Linux has no broker, so `required` is not supported there.

To have the sign-in use the work account already signed in to Windows, without the account picker, set [`microsoftAuthDefaultAccount`](https://claude.com/docs/third-party/claude-desktop/configuration#microsoftauthdefaultaccount) to `enabled`. See the key's reference entry for the requirements and the cases where users still get the picker.

### When brokered sign-in fails

With `microsoftAuthBroker` at `auto`, if a brokered attempt fails with an error that the broker cannot recover from, the connector falls back to the system browser and stays on the browser flow until Claude Desktop restarts. On tenants that require a compliant device, tool calls then fail with `AADSTS53003`, unless the browser itself carries the device identity. Fix the broker requirement that caused the fallback, then restart the app.

The connector's log file records a fallback as a `local_auth_broker_fallback` event. A user canceling the broker dialog doesn't trigger the fallback. Other cases differ by operating system:

* **On macOS**: the connector also falls back if the broker rejects the app's sign-in request. A fallback most often comes from a missing broker redirect URI or a missing Extensible SSO configuration profile.
* **On Windows**: a missing broker redirect URI does not trigger the fallback. The broker shows Entra error `AADSTS50011` in its own sign-in dialog, and closing that dialog counts as canceling, so every sign-in attempt ends at the same error until you register the broker redirect URI. Setting `microsoftAuthBroker` to `disabled` uses the browser instead, but device-based Conditional Access policies block those tokens unless the browser provides the device identity.

## Token storage and sign-out

The connector's Entra tokens are stored on the device, encrypted by Claude Desktop using the operating system's secure storage. Each configured entry has its own token store, and tokens persist across app restarts so users are not asked to sign in again each session.

Selecting **Disconnect** in the menu on the connector's row signs the user out and deletes its stored tokens. Where the user signed in through the broker, the device's work or school account itself is managed by the operating system and remains after Disconnect. In that case, to end the user's sign-in, remove the account in Windows Settings (**Accounts → Access work or school**) or macOS Company Portal, or revoke the user's sessions in Entra.

### Token lifetime and revocation

The entry's `continuousAccessEvaluation` field sets how long Microsoft Graph tokens live and how fast you can revoke them:

* **`enabled` (default)**: the connector requests Continuous Access Evaluation-capable Microsoft Graph tokens, which live up to about 28 hours. These tokens stop working within minutes after an administrator revokes the user's sessions or disables the account in Entra. Where your tenant enforces an IP named-location or Global Secure Access compliant-network Conditional Access policy, they also stop working when they are used from outside that network.
* **`disabled`**: the connector keeps standard one-hour tokens. Revocation takes effect once the current one-hour access token expires.

The field requires Claude Desktop 1.49585.0 or later. Earlier versions ignore the field and request standard one-hour tokens, so revocation takes effect once the current token expires.

A change to the field applies to tokens issued after the connector next starts, and users sign in again. Before Claude Desktop 4.29.0, users don't sign in again, and an already-issued token stays in use until it expires (select **Disconnect**, then **Connect**, to sign in again immediately).

## Audit local connector tool calls

Claude Desktop records each approved tool call to the local Microsoft 365 connector as a `builtin_m365_call` event, and sends it to your [OTLP collector](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md) under the `service.name` value `claude-desktop`.

To receive the event, set [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) to `info` or `debug` (the default is `error`), then in your collector keep the log records whose body is `builtin_m365_call`. Each record identifies the user as described under [User attribution](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#user-attribution).

Whatever [`otlpContentCapture`](https://claude.com/docs/third-party/claude-desktop/telemetry-export#content-capture) is set to, the event carries the tool's name but not its arguments or the text of its result. The event's attributes include:

* **`m365_tool`**: the tool's name, such as `outlook_email_search`
* **`status`**: `ok`, `error`, or `cancelled`, or, when no tool ran, `user_disconnected` (the user isn't signed in to the connector) or `respawn_failed` (the app couldn't start or reach the connector)
* **`is_write`**: `false` when the app confirms that the tool only reads, otherwise `true`

Because `true` doesn't prove a write, compare `m365_tool` with the [read and search tools](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#read-and-search-tools), and count every other tool as a write.

A call that the user declines produces no `builtin_m365_call` event. It appears in the session's telemetry as a [`tool_decision`](https://claude.com/docs/cowork/monitoring#tool-decision-event) event with `decision` set to `reject`.

## Troubleshoot the local connector

The connector writes its sign-in and Microsoft Graph errors to its own log file in the Claude Desktop logs directory (`~/Library/Logs/Claude-3p/` on macOS, `%LOCALAPPDATA%\Claude-3p\logs\` on Windows, `~/.config/Claude-3p/logs/` on Linux), named `mcp-server-office365-builtin.log`. Configuration parsing and connection lifecycle messages appear in `main.log` in the same directory.

### Sign-in errors

Step numbers refer to [Set up the local connector](#set-up-the-local-connector).

| Symptom | Cause | Fix |
| - | - | - |
| Sign-in opens the browser on a managed device where the broker was expected | macOS: Company Portal is not installed, the SSO configuration profile is not deployed, or the broker redirect URI is not registered. Windows: the device is not Entra-joined or Entra-registered, or `microsoftAuthBroker` is set to `disabled` | Re-check the requirements under [Set up brokered sign-in](#set-up-brokered-sign-in) |
| `AADSTS50011` redirect mismatch | The redirect URI named in the error message (`http://localhost` for browser sign-in, or the platform's broker redirect URI for brokered sign-in) is missing from the local-mode app registration, was entered with a different value, or was added under *Web* instead of *Mobile and desktop applications* | Add or correct that URI under *Mobile and desktop applications* (step 1.2) |
| `AADSTS900971` no reply address provided | The macOS broker redirect URI is not registered on the local-mode app | Register `msauth.com.anthropic.claudefordesktop://auth` as described in step 1.2 (after you save, it appears under the **iOS / macOS** section) |
| `AADSTS65001` admin consent required | Graph delegated permissions were not admin-consented | Re-check step 1.4 |
| `AADSTS53003` blocked by Conditional Access | A device-compliance policy is evaluating a sign-in that carries no device claim | Meet the brokered sign-in requirements for the platform, then restart Claude Desktop |
| `AADSTS7000218` request body must contain client\_assertion or client\_secret | **Allow public client flows** is set to No on the local-mode app registration, so brokered token requests are classified as confidential | Set **Allow public client flows** to **Yes** (step 1.3) |

### Connector and tool errors

If a sensitivity label list blocks too much or too little, see [Troubleshoot label blocking](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#troubleshoot-label-blocking).

| Symptom | Cause | Fix |
| - | - | - |
| Connector missing from settings | The entry was rejected during configuration parsing: an unrecognized scope name in `scope`, a missing `tenantId` or `clientId`, a [`sensitivityLabels` list](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions#block-content-by-sensitivity-label) that isn't valid, or a `url`, `transport`, or `command` field mixed into the entry. If an entry with an invalid label list was the only entry in `managedMcpServers`, the app also blocks the tools of every plugin's MCP servers until you fix it. | Check the app's main log for a line naming the dropped entry |
| Tools return a permission error or Graph `403` | A scope the tool needs is not consented on the app registration, or is excluded by an explicit `scope` list | Add the scope in both places and grant admin consent |
| Claude can't read Word or PowerPoint files, but search, mail, calendar, and Teams work | A firewall or proxy blocks the host that serves the PDF version of the file | Allow `*.svc.ms`, which the network hosts step of [Set up the local connector](#set-up-the-local-connector) lists. If Claude still can't read the files, find the blocked host in the firewall's or proxy's log and allow that host |
| Write tools are missing or fail | The matching write scope is not listed in the entry's `scope` field | Add the scope to the entry and consent it on the app registration (see [Grant write scopes](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#grant-write-scopes)) |
