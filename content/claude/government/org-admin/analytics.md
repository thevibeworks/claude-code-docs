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

# Analytics

> Review your organization's requests, tokens, spend, active users, top users, and credit balance over time, and download the data as CSV files for reporting.

> **Who this is for:** Organization owners who need to understand how their organization is using Claude and how quickly it is consuming credits.

The **Analytics** page shows requests, tokens, spend, top users, and credit balance over time across your organization. Usage figures on this page are compiled from the same metering that enforces your users' spend limits. On the **Overview** tab, times are shown in your browser's time zone.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **How close each user is to their 5-hour and 7-day limits**: use the **Usage** bars on the [Users](https://claude.com/docs/government/org-admin/users.md#reset-usage-limits) page
> * **Usage records sent to your own collector**: see [Compliance and telemetry](https://claude.com/docs/government/config/settings.md#compliance-and-telemetry)

## Managed and self-managed views

Outside the [**Breakdown**](#breakdown-by-member-product-or-model) tab, the page shows usage for one [kind of seat tier](https://claude.com/docs/government/org-admin/seat-tiers.md#anthropic-managed-versus-self-managed-tiers) at a time, in a view of its own: **Anthropic-managed tiers** or **Self-managed tiers**. Of the two, only **Self-managed tiers** shows spend figures and the credit panel.

## Credits (self-managed view only)

The credit panel appears if your organization manages its billing account or is the only organization on it. Tenant administrators see it either way. It displays the **Credits remaining** for the account your organization draws from, with [how much was used and how much expired](https://claude.com/docs/government/org-admin/billing.md#billing-account) under it. A **Low balance** badge appears as the balance runs low, and a **Depleted** badge replaces it when no credits remain. When credits expire within 30 days, the panel also shows [how much expires next and the last day you can use it](https://claude.com/docs/government/org-admin/billing.md#billing-account), in UTC.

The account's 7-day pace is the average daily spend of all its active organizations combined over the trailing 7 days. The panel's runway estimate tells you roughly how many days remain at that pace, taking into account any upcoming expiry that the panel shows. A runway that says "until your credits expire" means that your remaining credits will expire before you spend them all.

The **Credit burndown** chart plots your balance, with markers on the days credits were added and the days credits expired. It projects forward at the 7-day pace to the date you are estimated to reach \$0. The projection steps down on the last day you can use the credits shown as expiring, by the amount that would go unspent.

## Active users

The **Active users** section shows how many distinct people used Claude over fixed periods, as daily, weekly, and monthly active users. A user counts as **active** if Claude answered them at least once in the period.

## Usage

Everything below the **Usage** divider is scoped to a time window that you choose, from **24 hours** to **90 days**. The figures are requests, input tokens, output tokens, and, in the self-managed view, estimated spend. Estimated spend includes input stored or reused through prompt caching. Input tokens do not, so token counts alone understate cost.

* The **By product** table breaks usage down by which Claude product it came from (for example, Claude Desktop or Claude Code). Chat and Cowork activity in Claude Desktop is counted together in a single Claude Desktop row. Code sessions in Claude Desktop run on Claude Code, so they are counted in the Claude Code row along with any use of the standalone Claude Code command-line tool.
* The **By model** table lists each model used in the window.
* The **Top users** table lists the users with the most tokens in the window, and each user's figures combine their usage across all products. Up to 100 users are listed individually, and beyond that a note tells you how many more are not listed. Usage from before a person's move stays with the organization they left.

## CSV exports

Outside the [**Breakdown**](#breakdown-by-member-product-or-model) tab, the **Download** menu saves the page's usage and credit figures as CSV files. **All** downloads a ZIP archive of the current view, one CSV file per table. The other entries download one table each.

* **What an export covers.** Exports follow the view and the time window you have selected. The menu's **Summary** file has the usage totals for that window. Any credit figures in it are the account's latest, whichever window you select.
* **Credit files.** If you can see the credit panel, the menu also offers two files with their own date ranges. **Credit burndown** lists the account's daily spend for the last 30 days, or 90 days when you select the **90 days** window. **Credit top-ups** lists the credits added to the account.
* **Export context.** The ZIP archive includes an `export_info.csv` file recording the export's context, including when it was made, the organization, the view, the window and its date range, and the time zone the dates are in.
* **Per-user data.** The top users file lists the same users as the **Top users** table, up to 100, and adds each user's ID and account status to the columns shown on screen.

To read usage and estimated cost from a script, use the [Analytics API](https://claude.com/docs/government/org-admin/analytics-api.md). To list more than the top 100 users, use the [**Breakdown**](#breakdown-by-member-product-or-model) tab or the API.

## Breakdown by member, product, or model

The **Breakdown** tab, next to **Overview**, is in beta. It shows usage and [estimated spend](https://claude.com/docs/government/org-admin/analytics-api.md#what-the-estimated-cost-covers) by member, product, or model for days you choose, including days more than 90 days back. When you group by **Member**, the tab lists every member with usage.

1. Go to **Usage > Analytics** in the [organization admin portal](https://claude.com/docs/government/org-admin/overview.md#who-can-access-it) and select **Breakdown**.
2. Set **First day** and **Last day** to a range of up to 31 days.
3. Set **Group by**, **Each row covers**, and **Sort by**, and click **Apply**.

Unlike **Overview**, the **Breakdown** tab uses UTC days, and its figures run one to two hours behind. For the same days, its totals match the Analytics API. To see how both differ from **Overview**, read [When totals differ from the Analytics page](https://claude.com/docs/government/org-admin/analytics-api.md#when-totals-differ-from-the-analytics-page).

The **Members with usage** tile counts up to 10,000 members with any usage, including members who only opened Claude Desktop. [Active users](#active-users) leaves those members out, covers different periods, and shows one [kind of tier](#managed-and-self-managed-views) at a time, so the two counts can differ.

Click **Download CSV** to save the table, up to 50,000 rows.
