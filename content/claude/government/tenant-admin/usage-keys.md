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

# Tenant usage keys

> Create a key that reads usage and estimated cost across organizations in your tenant through the Analytics API, as one total or by organization.

> **Who this is for:** Tenant administrators, and the teams who need usage and estimated cost for several organizations in their own tools. For a single organization's figures, see the [Analytics API](https://claude.com/docs/government/org-admin/analytics-api.md) page instead.

A tenant usage key lets a script read usage and estimated cost across organizations in your tenant through the [Analytics API](https://claude.com/docs/government/org-admin/analytics-api.md), as one total or by organization. It doesn't return members' names, email addresses, or IDs. It also doesn't return conversation content, files, or anything your users type into Claude. Tenant usage keys are in beta.

## Create a tenant usage key

1. In the [tenant admin portal](https://claude.com/docs/government/tenant-admin/overview.md), go to **Settings > Config**, expand **Tenant usage keys** under **Admin Console**, turn on its switch, and click **Save changes**. If you don't see the setting, contact your Anthropic representative.
2. Go to **Settings > Admin API keys**, and under **This key can read**, select **Usage and cost reports**.
3. Enter a name and click **Create key**.
4. Copy the key and store it somewhere safe before you click **Done**. The full key is shown only once.

[Rotate or revoke](https://claude.com/docs/government/org-admin/admin-api-keys.md#rotate-or-revoke-a-key) a key to replace or stop it. Turning off the **Tenant usage keys** setting for the tenant refuses these keys' requests without revoking the keys.

## Organizations that a tenant usage key reads

While **Tenant usage keys** is on for the tenant, a tenant usage key can read every organization in it that isn't excluded, whether active or deactivated. It can also read usage from before the setting was turned on.

Unless you [lock](https://claude.com/docs/government/config/overview.md#locks) **Tenant usage keys** on for the tenant, an organization is excluded when either of these is true on its own **Config** page:

* **Tenant usage keys** is saved as off.
* **Analytics API** is saved as off, the tenant hasn't locked it on, and **Tenant usage keys** isn't saved as on.

An **Analytics API** setting that's off only by default or from the tenant doesn't exclude an organization.

A request that covers an excluded organization returns a 400 error. To avoid the error:

* **Read the other organizations**: add `allow_excluded_organizations=true`, or list the organizations to read in `organization_ids[]`. With `organization_ids[]`, an organization that you don't name, such as one created later, is left out of the response without an error.
* **Read every organization**: on the [tenant Config page](https://claude.com/docs/government/tenant-admin/configuration.md), choose [**Must use this value**](https://claude.com/docs/government/config/overview.md#locks) for **Tenant usage keys** and save.

## Send a request with a tenant usage key

Send requests to the same paths and with the same headers as in [Send a request to the Analytics API](https://claude.com/docs/government/org-admin/analytics-api.md#send-a-request-to-the-analytics-api). The Analytics API's parameters work the same way, except for these:

* **Days**: set `starting_at`, and `ending_at` if you send it, to midnight UTC. Leave out `time_bucket_width` or set it to `1d`. Today (in UTC) is left out of a range that includes it. Yesterday can be read from 01:00 UTC today, and until then a range that covers it returns a 400 error.
* **Members**: `group_by[]=actor`, `actor_ids[]`, and `exclude_deleted_users` return a 400 error.

For figures by member or by hour, use an [organization's key](https://claude.com/docs/government/org-admin/analytics-api.md#get-access-to-the-analytics-api).

These parameters work only with a tenant usage key:

| Parameter | Description |
| - | - |
| `group_by[]=organization_id` | Splits the rows by organization. |
| `organization_ids[]` | Reads only these organizations, given by the `id` values in the response's `organizations`. Up to 100. |
| `allow_excluded_organizations` | `true` reads the other organizations when the request covers an [excluded](#organizations-that-a-tenant-usage-key-reads) one. |

This request returns the estimated cost of each organization for October:

```http theme={null}
GET https://<claude-for-government-host>/gateway-api/v1/organizations/analytics/cost?starting_at=2026-10-01T00:00:00Z&ending_at=2026-11-01T00:00:00Z&group_by[]=organization_id
x-api-key: <your-tenant-usage-key>
anthropic-beta: analytics-usage-cost-2026-08-24
```

For your full address and a sample curl command, go to **Settings > Admin API keys** in the tenant admin portal.

## Response fields for tenant usage keys

The [example request](#send-a-request-with-a-tenant-usage-key) returns a response like this one, shortened to one row, one organization, and three of the `group` fields:

```json theme={null}
{
  "data": [
    {
      "starting_at": "2026-10-01T00:00:00Z",
      "ending_at": "2026-11-01T00:00:00Z",
      "group": {
        "product": null,
        "model": null,
        "organization_id": "org_00000000-0000-0000-0000-000000000000"
      },
      "cost": {
        "currency": "USD",
        "amount": "43157.180000",
        "list_amount": "43157.180000",
        "requests": 4698
      }
    }
  ],
  "has_more": false,
  "next_page": null,
  "data_refreshed_at": "2026-11-07T00:00:00Z",
  "organizations": [
    {
      "id": "org_00000000-0000-0000-0000-000000000000",
      "name": "Field Services",
      "deactivated": false,
      "billing_account_id": "proc_00000000-0000-0000-0000-000000000000",
      "billing_account_name": "Operations",
      "included": true,
      "excluded_because": null
    }
  ]
}
```

`amount` is in US cents, and [leaves out usage on Anthropic-managed tiers](https://claude.com/docs/government/org-admin/analytics-api.md#what-the-estimated-cost-covers).

Besides the [Analytics API's response fields](https://claude.com/docs/government/org-admin/analytics-api.md#read-the-response), a response to a tenant usage key has these:

| Field | Description |
| - | - |
| `group.organization_id` | The organization, or `null` if you don't group by it. |
| `organizations` | Each organization that the request covers, including ones with no usage and excluded ones, with its `id`, `name`, and `deactivated` status. |
| `billing_account_id`, `billing_account_name` | In `organizations`, the [billing account](https://claude.com/docs/government/overview.md#billing-accounts) that the organization uses today. Earlier usage may have been billed to another account. |
| `included`, `excluded_because` | In `organizations`, `included` is `false` for an [excluded](#organizations-that-a-tenant-usage-key-reads) organization, and `excluded_because` names the setting that excluded it: `tenant_usage_keys_off` or `analytics_api_off`. An excluded organization's usage isn't in `data`, so a missing row doesn't mean zero for it. |

`data_refreshed_at` is a midnight UTC, or `null` when no day in the range can be read yet. Every day in your range is included once `data_refreshed_at` is at or after the `ending_at` that you sent. A day's figures can still rise after that, so keep a copy of the figures that you report.

## Rate limits for tenant usage keys

Send at most six requests per minute across your tenant usage keys, and at most two at the same time. Each page of results takes one request. A request over the rate limit returns a [429 error](https://claude.com/docs/government/org-admin/analytics-api.md#troubleshoot-errors).

## Troubleshoot tenant usage key errors

Requests with a tenant usage key can return these errors. For other errors, see [Troubleshoot errors](https://claude.com/docs/government/org-admin/analytics-api.md#troubleshoot-errors) on the Analytics API page.

| Status | Message or code | What to do |
| - | - | - |
| 400 | `tenant_usage_keys_disabled` | Turn on the **Tenant usage keys** setting, as in step 1 of [Create a tenant usage key](#create-a-tenant-usage-key). |
| 400 | `organization_excluded` or `all_organizations_excluded` | See [Organizations that a tenant usage key reads](#organizations-that-a-tenant-usage-key-reads). |
| 400 | `organization_ids[] may only contain this tenant's organizations` | Use the `id` values in the response's `organizations`. |
| 400 | `too_many_organizations` | The request covers more than 500 organizations. Name up to 100 in `organization_ids[]`. The **Organizations** page in the tenant admin portal shows each active organization's ID. |
| 400 | `whole_days_only` | Set `starting_at` and `ending_at` to midnight UTC, and leave out `time_bucket_width` or set it to `1d`. |
| 400 | `day_not_settled` | Send the request again after 01:00 UTC, or end the range before the day that the message names. |
| 400 | `<parameter> is not available to a tenant's key` | Leave out the parameter, or use an organization's key. |
| 401 | `invalid or revoked admin API key` | Check the key, or [create a new one](#create-a-tenant-usage-key). |
| 403 | `tenant_usage_keys_unavailable` | Anthropic has turned these keys off for your tenant. Contact your Anthropic representative. |
| 403 | `missing_scope` for `read:analytics` | [Create a key](#create-a-tenant-usage-key) with **Usage and cost reports** selected. |
