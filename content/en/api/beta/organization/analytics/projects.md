---
title: Projects
url: https://platform.claude.com/docs/en/api/beta/organization/analytics/projects
---

# Projects

## Get Project Usage

**GET** `/v1/organizations/analytics/projects`

Get per-project activity for a given day, with cursor-based pagination.

Returns activity metrics for each project in the new projects experience,
sorted by project ID. Classic projects are reported by
`/apps/chat/projects` instead. Use `group_by[]` to break projects out per
member or per RBAC group, and `filter[]` to scope results; the parameter
descriptions list the supported dimensions. Available to organizations on
a Claude Enterprise plan. Requires an API key with the `read:analytics`
scope.

### Query parameters

- `date: optional string`

  UTC date in YYYY-MM-DD format. The day to get project activity for. Data is typically available with a 1-day lag (varies by query; the error for a too-recent date names the latest available day) and may be revised by a few percent over the following days. No earlier than 2026-01-01.

  format: date

- `ending_date: optional string`

  UTC date in YYYY-MM-DD format. End of the date range (exclusive); only valid with `starting_date`. Data is typically available with a 1-day lag (varies by query; the error for a too-recent date names the latest available day), so this can be at most today — which is also the default when omitted, resolved once when the first page is served and reused for the rest of the pagination sequence. At most 366 days after `starting_date`.

  format: date

- `"filter[]": optional array of string`

  Filters as `dimension:value`, e.g. `filter[]=rbac_group_id:{id}`. Repeat the param for OR within a dimension and across dimensions for AND. Supported dimensions on this endpoint: `project_id`, `rbac_group_id`, `user_id`. Value forms: `project_id` takes a tagged project id (`chan_...`); `rbac_group_id` takes the tagged id (`rbac_group_...`, as emitted in responses and by the spend-limits API) or a bare group UUID, and matches users who held the group at any point during each covered UTC day (time-of-usage attribution); `user_id` takes a tagged user id (`user_...`), as emitted in responses. An unsupported dimension returns 400. At most 100 entries.

  maxItems: 100

- `"group_by[]": optional array of BetaAnalyticsSessionProjectGroupBy`

  Dimensions to break results out by (e.g. `group_by[]=user_id`). Supported on this endpoint: `rbac_group_id`, `user_id`. Grouped rows carry the requested dimension values as additional fields and paginate like ungrouped responses via `next_page`; an unsupported dimension returns 400. `rbac_group_id` attributes a user to every group they held at any point during each covered UTC day, so grouped rows are not an exclusive partition and can sum above org-level totals. At most 100 entries.

  maxItems: 100

  - `"rbac_group_id"`

  - `"user_id"`

- `limit: optional number`

  Number of results per page (1-1000, default 100).

  minimum: 1, maximum: 1000

- `order: optional BetaAnalyticsOrder`

  Sort direction: `asc` or `desc`. Defaults to `asc` for the endpoint's sort column and to `desc` when `order_by` names a metric (a top-N ranking). Applies to `order_by`, or to the endpoint's default sort field when `order_by` is omitted.

  - `"asc"`

  - `"desc"`

- `order_by: optional string`

  Sort field. Supported on this endpoint: `project_id`, `attributed_list_price`, `estimated_overage_spend`. An unsupported value returns 400. The default is `project_id`. Sending it, or `order` without `order_by`, returns 400 if the request also has `group_by[]` or a filter on `rbac_group_id` or `user_id`. `attributed_list_price` and `estimated_overage_spend` can be used only with `starting_date`.

- `page: optional string`

  Opaque cursor from a previous response's `next_page` field.

- `starting_date: optional string`

  UTC date in YYYY-MM-DD format. Start of a date range (inclusive). Enables rollup mode: one row per entity aggregated over the whole range — addable counters are summed across days, and a distinct count is never summed where summing could double-count (a field's range value is recomputed exactly over the window, approximate via HLL with typical error under 2%, null, or — for the creation-event counts, whose per-day values cannot overlap — a per-day sum that is itself exact; each field's own description says which). Use either `date` or `starting_date`, not both. Data is typically available with a 1-day lag (varies by query; the error for a too-recent date names the latest available day) and may be revised by a few percent over the following days. No earlier than 2026-01-01.

  format: date

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

### Returns

- `data: array of BetaAnalyticsSessionProjectActivity`

  - `attributed_list_price: string or null`

    List-price (rate-card) value of the requests sessions made in this project, as a decimal string in the minor unit of `currency`. Undiscounted, and it does not tie to billed spend. Null under the same conditions as `estimated_overage_spend`.

  - `created_at: string or null`

    Project creation timestamp in RFC 3339 format. Null if no creation was recorded.

    format: date-time

  - `created_by: BetaAnalyticsProjectCreatorActor or null`

    User who created the project. Null if no creation was recorded, or if the creator's account no longer exists.

    - `type: "user_actor"`

      Actor type. Always `user_actor`.

      default: user_actor

    - `email_address: string`

      Email address of the user

    - `user_id: string`

      Tagged user identifier (e.g. `user_...`)

  - `currency: string or null`

    Currency for this row's monetary fields (`estimated_overage_spend` and `attributed_list_price`), as an uppercase ISO-4217 code. Always "USD" when either amount is populated; null whenever both amounts are null.

  - `distinct_session_count: number or null`

    Number of sessions (the project chat or a thread) that made at least one request to Claude. A failed or cancelled request counts only if its list price is above zero. Null on aggregated rows where a distinct count cannot be computed.

  - `distinct_user_count: number`

    Number of distinct users with activity in the project on the requested day, or, in date-range mode, over the requested window — recomputed as an exact distinct count over the window's per-member daily rows, never a sum of per-day values. A user has activity if they sent a message, or if a session or routine they started made a request to Claude. A failed or cancelled request counts only if its list price is above zero.

  - `estimated_overage_spend: string or null`

    Estimated overage spend attributed to this project, as a decimal string in the minor unit of `currency` (cents for USD): an allocation of each member's daily post-discount, pre-credit metered overage spend on each product these sessions billed under, across that member's projects, in proportion to the list price of the requests their sessions made in each. Usage outside a project is not represented. An estimate, not a billing number. Null when spend reporting is not enabled for this organization or spend data is temporarily unavailable. Date-range rollup mode returns the window's sum.

  - `message_count: number`

    Number of messages users sent in the project on the requested day

  - `project_id: string`

    Tagged project identifier (e.g. `chan_...`)

  - `project_name: string or null`

    Name a member gave the project. Null when there is no name to show: the project has no name, is private, is deleted, or cannot be resolved.

  - `project_status: BetaAnalyticsSessionProjectStatus or null`

    State of the project now, not on the requested day. `active` or `archived`, or null when the project is deleted or cannot be resolved. More values may be added.

    - `"active"`

    - `"archived"`

  - `product: optional string or null`

    Product the project's usage bills under for its whole life, set when the project is created: `claude_code` or `chat_cowork_unified` (Chat and Cowork unified). Omitted when the product is not known. More values may be added. Not a `group_by[]` or `filter[]` dimension here.

  - `rbac_group_id: optional string or null`

    Tagged RBAC group identifier (`rbac_group_...`), matching the spend-limits API spelling. Present only when the request grouped by `rbac_group_id`.

  - `rbac_group_name: optional string or null`

    Resolved RBAC group display name, alongside `rbac_group_id` when name resolution is available. Null if the group has been deleted or its name could not be resolved; `rbac_group_id` remains the stable key.

  - `user_id: optional string or null`

    Tagged user identifier (e.g. `user_...`). Present only when the request grouped by `user_id`.

- `next_page: string or null`

  Opaque cursor for the next page, or null if no more results

### Example

```bash
curl https://api.anthropic.com/v1/organizations/analytics/projects \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "data": [
    {
      "attributed_list_price": "attributed_list_price",
      "created_at": "2019-12-27T18:11:19.117Z",
      "created_by": {
        "email_address": "email_address",
        "type": "user_actor",
        "user_id": "user_id"
      },
      "currency": "currency",
      "distinct_session_count": 0,
      "distinct_user_count": 0,
      "estimated_overage_spend": "estimated_overage_spend",
      "message_count": 0,
      "project_id": "project_id",
      "project_name": "project_name",
      "project_status": "active",
      "product": "product",
      "rbac_group_id": "rbac_group_id",
      "rbac_group_name": "rbac_group_name",
      "user_id": "user_id"
    }
  ],
  "next_page": "next_page"
}
```
