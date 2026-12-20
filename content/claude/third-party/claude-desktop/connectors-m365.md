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
>
> What Claude reads becomes part of the conversation, which goes to your inference provider. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider).

When Claude Desktop is deployed on third-party inference, Claude can read your organization's Microsoft 365 data (Outlook mail and calendar, OneDrive, SharePoint, and Teams) through a connector registered in your own Microsoft Entra tenant. Two connectors are available: a [remote connector](#remote-connector) hosted by Anthropic, and a [local connector](#local-connector) built into the desktop app.

![Diagram of two data paths. With the remote connector, Claude Desktop on the user's device calls a connector service in Anthropic's infrastructure, and that service calls Microsoft 365. With the local connector, Claude Desktop calls Microsoft 365 directly from the device.](https://mintcdn.com/claude-ai/b1TtG5z6RSJKgCt_/images/third-party/diagrams/m365-data-paths.svg?fit=max\&auto=format\&n=b1TtG5z6RSJKgCt_\&q=85\&s=83129311b6075d797cdfd85c69f0c470)

## Choose a connector

Only the local connector works with SharePoint lists, sharing links, HTML pages on SharePoint sites, and OneNote. Write actions (sending mail, managing drafts and calendar events, working with files, and sending Teams messages) depend on the write scopes approved in Microsoft Entra.

| | Remote connector | Local connector |
| - | - | - |
| Microsoft 365 data path | Transits Anthropic's infrastructure (no storage) | Stays between the user's device and Microsoft |
| App registrations you own | One desktop client app, plus tenant consent to Anthropic's connector app | One dedicated public client app |
| Token exchange | On-behalf-of exchange in Anthropic's infrastructure | Tokens acquired and stored on the device |
| Allowlisting with Anthropic | Required (two to three business days) | Not needed |
| Device egress | `login.microsoftonline.com` and the connector host | `login.microsoftonline.com`, `graph.microsoft.com`, your tenant's SharePoint and OneDrive hosts, and `*.svc.ms` |
| Device-based Conditional Access | Not supported (the server-side exchange has no device identity) | Supported on managed Windows and Mac devices through brokered sign-in |
| Write actions | Available with [write scopes on the Anthropic connector app](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md#control-write-actions-on-the-remote-connector) | Available with [write scopes](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#grant-write-scopes) |
| US Government clouds | Separate connector deployment; contact your Anthropic representative | Built in; set `azureCloud` for GCC High and DoD |
| Blocking by Microsoft Purview sensitivity label | Follows the labels that a Claude Enterprise organization blocks for your tenant. The local connector's label list doesn't apply. See [Block files and email from Claude by sensitivity label](https://support.claude.com/en/articles/18549037) | [List the labels to block](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#block-content-by-sensitivity-label) in the connector's configuration |

## Remote connector

> [!NOTE]
>
> The hosted Microsoft 365 server has not been evaluated for HIPAA compliance. If your organization follows HIPAA compliance, use the [local connector](#local-connector) instead. Anthropic's [BAA](https://claude.com/docs/third-party/claude-desktop/overview.md#hipaa) doesn't cover Claude Desktop on Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed), even with HIPAA readiness enabled. Keep PHI out of sessions that use these providers.

To use the remote connector:

* [Set up the remote connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md#set-up-the-remote-connector), [allow its network hosts](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md#allow-the-required-network-hosts), and [have users sign in](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md#sign-in-as-a-user)
* [Control write actions](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md#control-write-actions-on-the-remote-connector) in Microsoft Entra or with `toolPolicy`
* Review [how the connector handles tokens](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md#how-the-connection-works)
* [Troubleshoot sign-in errors](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md#troubleshoot-sign-in-errors)

## Local connector

The local connector runs on each user's device. No Microsoft 365 data or tokens pass through Anthropic's infrastructure. What Claude reads becomes part of the conversation, which goes to your inference provider. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider).

To use the local connector:

* [Set up the local connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#set-up-the-local-connector) with your `tenantId` and `clientId`
* Choose what Claude can [read](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#configure-scopes) and [write](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#grant-write-scopes) with `scope` and `toolPolicy`
* [Block content by sensitivity label](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#block-content-by-sensitivity-label) with `sensitivityLabels`
* Choose [how users sign in](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#how-users-sign-in) with `microsoftAuthBroker`
* Review [token storage and sign-out](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#token-storage-and-sign-out), including `continuousAccessEvaluation`
* [Audit tool calls](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#audit-local-connector-tool-calls)
* [Troubleshoot the local connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#troubleshoot-the-local-connector)
