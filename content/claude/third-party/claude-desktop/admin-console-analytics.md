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

# Admin console analytics and audit logs

> Turn on usage analytics to see each user's Claude Desktop sessions, tokens, and estimated cost, and keep an audit record of administrator changes.

In the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), you can see how much each user uses Claude Desktop and keep an [audit record of administrator changes](#audit-administrator-changes).

## Usage analytics

Usage analytics counts sessions and tokens in the Claude and Code tabs. It is off by default. If your organization is HIPAA-ready or has customer-managed encryption keys, you can't turn it on.

**1. Turn on reporting**

As an Owner or Primary Owner, go to **Organization settings > Desktop 3P > Telemetry & updates** and turn on the **Report desktop usage to this organization** switch. A running app starts reporting at its next configuration check (every 10 minutes by default).

**2. View usage**

Go to **Organization settings > Desktop 3P > Desktop usage**, or click **Analytics** in the user menu on claude.ai. Members with the Primary Owner, Owner, or Admin role can open the page. Members whose role from the **Admin roles** page includes the **Analytics** permission can also open the page.

### Read the Desktop usage page

The **Team** table has a row for each member who reported usage or [downloaded your settings in Claude Code](#claude-code-settings-downloads) in the period that you choose at the top of the page. The row shows their name, email, sessions, tokens, last active day, and last settings download.

* **Tokens**: totals leave out cached tokens, which your provider also bills
* **Cost**: when the period's reports include cost estimates, switch the page from **Tokens** to **Cost** to show estimated cost in US dollars. If you click a member's row to show only that member's usage, the page doesn't show cost.
* **CSV file**: click **Export** to download the input, output, and cached tokens and any estimated cost of each member who matches the table's search
* **Accuracy**: the counts are approximate. For example, an app that stops unexpectedly can lose its last few minutes of counts.
* **Dates**: days are in UTC, except the times of Claude Code settings downloads, which are in your browser's time zone
* **Code tab**: the page labels it **Claude Code**

### What a usage report contains

The app sends the counts to Anthropic every few minutes during use and when it quits. Anthropic stores the counts for your organization and ties each report to the user's Claude account.

Each report contains only the following:

| Data | Example |
| - | - |
| A session count: one for each conversation in the Claude or Code tab | `1` |
| Token counts for each conversation and model: input, output, cache read, and cache write | `1300` input tokens |
| An estimated cost in US dollars for each conversation and model. The app calculates the estimate on the device, at Anthropic list prices or at the rates you set under **Models** on the **Connection** page, and labels which it used (`list` or `managed`). A model ID that the app can't match to a Claude model (such as a gateway alias) has no estimate unless you [set a rate](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemodelpricing) for that exact ID | `0.0133`, `list` |
| The tab the activity happened in | `cowork` |
| The model identifier, exactly as your provider or configuration identifies the model. For Amazon Bedrock, the identifier can be an inference profile ARN, which includes your AWS region and account ID. Claude Desktop 1.52386.0 and later mask the account ID before sending. For Google Cloud, the identifier can be a resource path that includes your project ID | `claude-sonnet-5` |
| The date and time of the counted activity | `2026-08-27T21:00:01Z` |
| A random identifier for the conversation | `local_c34fa9b2-…` |
| A random identifier for the app installation. Crash reports and product analytics carry the same identifier | `49819623-…` |
| The app version, the operating system type and version, the processor architecture, and a fixed product label | `1.49585.0`, `darwin`, `24.6.0`, `arm64`, `claude-desktop` |

The reports never contain prompts, responses, file names or contents, tool names, tool inputs or outputs, folder or project names, connector names, or host names.

### Claude Code settings downloads

Usage analytics also shows, for each member, whether Claude Code outside Claude Desktop has downloaded your organization's settings. Claude Code in a terminal, an IDE, or a script downloads your settings at sign-in, at each start, and every hour while a session is open. While the **Report desktop usage to this organization** switch is on, Anthropic records these downloads for members whom you [allow to sign in from Claude Code](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#turn-on-sign-in-from-claude-code).

* **What each record contains**: the member's Claude account ID, your organization's ID and inference provider, the time, the Claude Code version, and fixed labels such as the product name and the plan type. A record doesn't identify the computer.
* **Where the records appear**: members who can open the **Desktop usage** page see the records in the **Claude Code in terminals and IDEs** column of the **Team** table and in the table's CSV file. The session and token counts on the **Desktop usage** page don't include Claude Code outside Claude Desktop.
* **What a download shows**: only that Claude Code received your settings, not that the settings apply on the member's computer or that a hook ran. To check your settings and hooks, see [Check that your settings apply](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#check-that-your-settings-apply).
* **How long Anthropic keeps a record**: 365 days
* **How to stop and delete the records**: see [Stop reporting and delete usage data](#stop-reporting-and-delete-usage-data)

### Stop reporting and delete usage data

Go to **Organization settings > Desktop 3P > Telemetry & updates**:

* **To stop reporting**: turn off the **Report desktop usage to this organization** switch. Users' apps stop reporting at their next configuration check and discard any counts they haven't sent, and Anthropic stops recording Claude Code settings downloads. Turning the switch off hides the counts on the **Desktop usage** page, but doesn't delete counts or records that Anthropic has already stored.
* **To delete stored counts and download records**: click **Delete** next to **Stored usage data**, and then click **Delete usage data**. Anthropic keeps a record of the request, with your organization's ID, the administrator's account ID, and the time.

If you remove a user from the organization, the **Desktop usage** page still includes the user's counts in your totals, and shows the counts without a name or email.

## Audit administrator changes

The Compliance API's [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) keeps an audit record of activity such as Claude sign-ins, a member's role change, and saves of the Claude Desktop configuration and permission policies. The **Compliance API** switch starts Compliance API recording in every organization under the same parent organization, so first check [what it captures](https://platform.claude.com/docs/en/manage-claude/compliance-faq#data-coverage-and-retention) in your other organizations.

1. As the Primary Owner, switch to your deployment's organization and go to [**Organization settings > API**](https://claude.ai/admin-settings/api-access).
2. Turn on the **Compliance API** switch.
3. [Create a key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access) with the `read:compliance_activities` scope.

### Export audit logs

A member with the Owner or Primary Owner role can export your organization's audit logs as a zipped CSV file of events, such as invitations, role changes, and group changes. You don't need to turn on the [**Compliance API**](#audit-administrator-changes) switch or create an API key.

1. Go to **Organization settings > Desktop 3P > Telemetry & updates** and click **Export logs** under **Compliance**.
2. Choose dates within the past 180 days, then click **Export**. You receive an email with a download link that expires after 24 hours.

> [!NOTE]
>
> The file leaves out some administrator changes, such as new API keys and saves of the Claude Desktop configuration and permission policies. The [Activity Feed](#audit-administrator-changes) records these changes, starting when the Primary Owner turns on the **Compliance API** switch.
