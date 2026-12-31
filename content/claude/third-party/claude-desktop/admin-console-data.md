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

# Where your data goes with the admin console

> Review the main kinds of data in an Enterprise Admin Console deployment, whether Anthropic stores each one, and what stays on users' devices.

With the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), prompts, responses, and files go to your inference provider, as they do with MDM or a bootstrap server. Anthropic holds your user list and the settings you save. If you turn on usage analytics, Anthropic also holds token and session counts from your users' apps.

Users are provisioned a Claude account only to sign in and receive their settings. The app never sends Claude account credentials or tokens to your provider. Anthropic doesn't hold the tokens from your users' sign-ins to your provider.

## What Anthropic stores

These are the main kinds of data in an Enterprise Admin Console deployment, and whether Anthropic stores each one.

### Content and credentials

| Data | Does Anthropic store it? |
| - | - |
| Prompts, model responses, and tool inputs and outputs | **Depends on the provider.** They go to your inference provider, and tool calls go to the connectors you configure. If you configure the [remote Microsoft 365 connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365.md#remote-connector), which Anthropic hosts, the connector's tool inputs and outputs pass through Anthropic's infrastructure. For Microsoft Foundry, Anthropic operates the Claude models and handles conversation data as an independent processor for Microsoft. For Claude Platform on AWS and Claude Models on Google Cloud (Anthropic managed), conversations are sent to Anthropic. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider) for each provider's data path. |
| Conversation history, projects, memory, and uploaded files | **No.** They stay on the device. To take them to another device, see [Move a user to a new device](https://claude.com/docs/third-party/claude-desktop/move-to-new-device.md). What Claude reads becomes part of the conversation, which goes to your inference provider. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider). |
| Credentials for your inference provider and MCP servers, such as API keys, bearer tokens, and secrets | **No**, except the client secret of a Google Desktop-app OAuth client, which Google doesn't treat as confidential. You can enter one for [Google sign-in to your provider](https://claude.com/docs/third-party/claude-desktop/admin-console.md#choose-how-users-authenticate-to-your-provider) or for a [managed MCP server that signs in with Google](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md#where-the-client-secret-goes). Keep every other credential on users' devices. The console refuses to save any other credential that it recognizes. |
| Plugin and skill content | **No.** It stays in your own repositories or on devices. The console stores marketplace locations and installation settings, not content. What Claude reads becomes part of the conversation, which goes to your inference provider. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider). |
| OpenTelemetry export, if you configure a collector | **No.** It goes to your collector only. |

### Accounts and settings

| Data | Does Anthropic store it? |
| - | - |
| User accounts (name and work email), group membership, and administrator roles | **Yes.** Anthropic also stores each request to join your organization and each invitation, including the invited person's email address and role. |
| Sign-in records: browser sessions, sign-in attempts, and the tokens that Anthropic issues to users' apps at sign-in | **Yes.** Anthropic stores a hash of each session's secret and of each token, not the value itself. A record can include details such as the person's email address, IP address, user agent, location down to the city, sign-in method, and the time. |
| **Organization settings** other than the Claude Desktop configuration | **Yes.** Anthropic stores settings such as your organization's name and logo, allowed email domains, how people can join, your IP allowlist, session length, your help contact's name and email address, and single sign-on and SCIM connections. |
| The configuration your administrators save, organization-wide and per group | **Yes.** Anthropic delivers it to users' apps. The configuration has no field meant for a credential other than a Google Desktop-app OAuth client secret. The configuration also includes each request header value that you save, so [keep secrets out of request headers](https://claude.com/docs/third-party/claude-desktop/admin-console.md#keep-secrets-out-of-the-console). |
| API keys for your Claude organization, which you create under [**Organization settings > API**](https://claude.ai/admin-settings/api-access) | **Yes**, as a hash, not the key itself. Anthropic also stores each key's name and scopes, a hint made of the key's first and last few characters, and who created, disabled, or deleted the key and when. |

### Logs, telemetry, and analytics

| Data | Does Anthropic store it? |
| - | - |
| Your Claude organization's audit logs: events such as Claude sign-ins and sign-outs, invitations, role changes, and group changes | **Yes**, whether or not the [**Compliance API**](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#audit-administrator-changes) switch is on. An event can include details such as the names and email addresses of the people involved, and the IP address, device ID, and user agent of the person who acted. To export the logs, see [Export audit logs](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#export-audit-logs). |
| The Compliance API's Activity Feed: events such as Claude sign-ins, role changes, and saves of the Claude Desktop configuration and permission policies | **Yes**, for events that happen while the [**Compliance API**](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#audit-administrator-changes) switch is on. Turning the switch off doesn't delete events that Anthropic has already recorded. An event can include details such as the email addresses of the people involved, and the IP address and user agent of the person who acted. |
| Essential telemetry (crash and error reports) and non-essential telemetry (product analytics) from Claude Desktop | **Yes**, unless you turn them off on the **Telemetry & updates** page. In Claude Desktop 20.3155.0 or later, the app also sends no crash or error reports if your organization has [certain data terms](https://claude.com/docs/third-party/claude-desktop/telemetry.md#essential-telemetry), such as zero data retention. Neither kind of telemetry contains prompt or response content. [Telemetry categories](https://claude.com/docs/third-party/claude-desktop/telemetry.md#telemetry-categories) describes what each category contains. |
| Service logs for the console, Claude sign-in, and the requests that users' apps send to Anthropic | **Yes.** A log entry can include details such as organization and account IDs, IP address, user agent, the time, and the API route called and its result. Anthropic also keeps analytics of the console and Claude sign-in, such as pages that a person views and actions that they take. The telemetry switches on the **Telemetry & updates** page don't affect these logs or analytics. |
| Usage analytics: session, token, and estimated-cost counts per user, conversation, and model | **Yes**, if you turn on the **Report desktop usage to this organization** switch on the **Telemetry & updates** page. The switch is off by default. Users' apps report new counts only while the switch is on, and turning the switch off doesn't delete counts that Anthropic has already received. If an administrator [deletes the stored counts](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#stop-reporting-and-delete-usage-data), Anthropic keeps a record of the request. The counts contain no prompt, response, or file content. [Usage analytics](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#usage-analytics) lists exactly what each report contains. |
| Settings downloads by Claude Code outside Claude Desktop: the user's Claude account ID, the time, and the Claude Code version | **Yes**, while the **Report desktop usage to this organization** switch is on, for users whom you [allow to sign in from Claude Code](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#turn-on-sign-in-from-claude-code). The sign-in and the switch are off by default. Anthropic keeps each record for 365 days. [Claude Code settings downloads](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#claude-code-settings-downloads) lists what each record contains and how to delete the records. |
| Logs of [site safety check](https://claude.com/docs/third-party/claude-desktop/browser.md#site-safety-check) requests from Claude in Chrome and the built-in browser | **Yes.** The logs contain the user's account ID, IP address, the timestamp of the request, and the user's OS/Chrome version. When a checked site is on Anthropic's site safety list, Anthropic also keeps a separate record that includes the site's host name, with no account ID, organization ID, or IP address. |

### Support data

| Data | Does Anthropic store it? |
| - | - |
| Messages that your administrators or users send to Anthropic support from claude.ai | **Yes.** Anthropic and its support vendor store each conversation. A conversation can include the sender's name, email address, account ID, and role, and details of your organization such as its name and plan. |
| Details that Anthropic's support vendor receives whether or not anyone contacts support | **Yes.** Anthropic sends the vendor a record with details such as your organization's ID, name, plan, creation time, and a count of members and pending invitations. Anthropic sends the record when your organization is created and again at some later events, such as when a person accepts an invitation. When a person opens the user menu on claude.ai, the page loads the vendor's chat script. Through the script, the vendor receives details such as the person's name, email address, account ID, and role, and the organizations that the person belongs to. |

## What the app sends to Anthropic

The app contacts `api.anthropic.com` at every launch to check the user's sign-in and download the configuration. While the app runs, it contacts `api.anthropic.com` again every 10 minutes by default to check for configuration changes. The app contacts `claude.ai` when the user signs in, and the sign-in pages load scripts and browser checks from other [required hosts](https://claude.com/docs/third-party/claude-desktop/admin-console.md#required-hosts).

### Telemetry defaults

The [telemetry categories and keys](https://claude.com/docs/third-party/claude-desktop/telemetry.md#telemetry-categories) and the [egress hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md) apply unchanged. Essential and non-essential telemetry are on until you turn them off on the **Telemetry & updates** page. In Claude Desktop 20.3155.0 or later, your organization's [data terms](https://claude.com/docs/third-party/claude-desktop/telemetry.md#essential-telemetry) can also turn off essential telemetry. The app attributes crash reports and product analytics to your organization automatically, and also attributes product analytics to the signed-in user's Claude account. An OpenTelemetry collector that you configure on the same page must use an `https://` endpoint.

## Configuration kept on devices

From Claude Desktop 2.7032.0, each device keeps a copy of part of the last configuration it downloaded from the admin console. The app applies the copy at the next launch, before it has downloaded the current configuration. The copy holds the following:

* Your organization's ID and name
* The **Block essential telemetry** and **Block nonessential telemetry** switches
* The **Microsoft 365 native sign-in broker** and **Default Quick Entry shortcut** settings
* Some restrictions, such as **Block nonessential services** turned on or **Allow local MCP servers** turned off. From Claude Desktop 7.37095.0, those restrictions include **Block auto-updates** turned on.

The copy doesn't hold lists, such as the folders and network hosts the app may use, or whether the Claude and Code tabs are available. Signing out of Claude Desktop deletes the copy.

### Keep less on devices

To keep less on devices, open **Organization settings**, go to the **Telemetry & updates** page under **Desktop 3P**, and turn on the **Keep only your organization ID and restrictions on disk** switch. The copy then holds only your organization ID and restrictions. Releases before 2.7032.0 keep the whole configuration except secrets, and ignore the switch.

When you turn on the switch, a running app trims its copy at its next configuration check (every 10 minutes by default), without a relaunch. An app that isn't running trims its copy at the next launch that downloads the configuration. Turning on the switch has two effects for users:

* From the first launch after a device trims its copy, the app sends no crash reports to Anthropic, even while the **Block essential telemetry** switch is off. Error stack traces and performance timings still leave the device while the **Block essential telemetry** switch is off. An app that is already running keeps sending crash reports until it relaunches. For support, you then collect logs from affected devices yourself, as described under [Essential telemetry](https://claude.com/docs/third-party/claude-desktop/telemetry.md#essential-telemetry).
* The sign-in screen can't show your organization's name until the app has downloaded the configuration.

## Shared computers

Give each user their own computer login. Claude Desktop keeps conversation history for each computer login and organization, not for each Claude account, and **Log out** doesn't delete it. Members of your organization who share a computer login see each other's conversations. If people must share a login, ask each person to choose **Log out** from the account menu when they finish, so that the next person signs in with their own Claude account.
