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

# Analytics at the tenant level

> See usage and estimated spend across your tenant by organization, member, product, or model, and download the figures as CSV files.

> **Who this is for:** Tenant administrators who report on usage and estimated spend across the organizations in their tenant. If you manage a single organization, see the [Analytics](https://claude.com/docs/government/org-admin/analytics.md) page in the organization admin portal instead.

The **Analytics** page in the tenant admin portal is in beta.

## Load usage across organizations

1. In the [tenant admin portal](https://claude.com/docs/government/tenant-admin/overview.md), go to **Analytics**. If you don't see the tab, contact your Anthropic representative. The page loads the last 30 days.
2. To change the days, set **First day** and **Last day**. Days are in UTC. The range must fall within the last 365 days, counting today, and can't start before July 1, 2026.
3. To leave an organization out of the figures and the CSV files, clear its checkbox in the **Organizations** list.
4. Under **Group by**, select **Organization**, **Product**, or **Model**. For a range of up to 31 days, you can also group by **Member**, combine groupings, and set **Each row covers** to **Per day**.
5. Click **Apply**.

## What tenant-level analytics figures cover

* **Estimated spend**: usage on [self-managed tiers](https://claude.com/docs/government/org-admin/seat-tiers.md#anthropic-managed-versus-self-managed-tiers), before any discount in your agreement. It's an [estimate](https://claude.com/docs/government/org-admin/analytics-api.md#what-the-estimated-cost-covers), not your invoice.
* **Requests and tokens**: usage on both Anthropic-managed and self-managed tiers.
* **Active users**: users whom Claude answered at least once in the range.
* **Members with usage**: users with any usage in the range. Opening Claude Desktop counts as usage.
* **Deactivated organizations**: listed with the others, and their usage counts in the totals.
* **Billing accounts**: the [billing account](https://claude.com/docs/government/overview.md#billing-accounts) that each organization uses today.
* **Time**: the figures include today's usage and run one to two hours behind. They can still rise later, so keep the files that you report from.

For the same UTC days, an organization's requests, tokens, and any estimated spend match its [Analytics API](https://claude.com/docs/government/org-admin/analytics-api.md) totals. The [Analytics](https://claude.com/docs/government/org-admin/analytics.md) page in the organization admin portal can show different figures, for the reasons in [When totals differ from the Analytics page](https://claude.com/docs/government/org-admin/analytics-api.md#when-totals-differ-from-the-analytics-page).

## Download tenant analytics as CSV files

[Load the days and organizations](#load-usage-across-organizations) that the files should cover, then click **Download CSV** and choose a file:

* **This table**, for ranges of up to 31 days: the table that you loaded, up to 50,000 rows. If the table has one row per organization, the menu leaves this file out, and **By organization** has the rows.
* **Totals**: one line for all of the selected organizations together.
* **By billing account**: a line for each [billing account](https://claude.com/docs/government/overview.md#billing-accounts) with a selected organization. The file is in the menu if your tenant's organizations use more than one billing account.
* **By organization**: a line for each selected organization, even one with no usage.
* **By organization, product, and model**: a line for each organization, product, and model with usage.

In the **By organization** and **By billing account** files, a user who moved between organizations can be counted in more than one line, so the columns that begin with `active_users` can't be added up. For a count without repeats, use `active_users_counted_once` in the **Totals** file.

`period_end_utc` is midnight after the last day that the line covers, or the hour that the figures run up to if that's earlier. In the **This table** file, it's always midnight.

Every file but **This table** has `spend_covers`, which says which requests `estimated_spend_usd_before_discounts` covers:

* `all_requests`: all of the line's requests.
* `self_managed_only`: the requests on self-managed tiers, not those counted in `anthropic_managed_tier_requests`.
* `none_all_anthropic_managed`: none. All of the line's requests ran on Anthropic-managed tiers, and the amount is empty.
* `no_usage`: the line has no requests.

In the **This table** file, `estimated_spend_usd` is the same estimate, with 0 for usage on Anthropic-managed tiers.

If a script reads the files, set it to expect UTF-8 with a byte order mark.
