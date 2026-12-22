---
title: Analytics APIs
url: https://platform.claude.com/docs/en/manage-claude/analytics-api
description: Understand which analytics API and API key your organization needs, then provision access to Claude Code productivity metrics or Claude Enterprise engagement and adoption data.
---

Anthropic provides two product analytics APIs, and which one you use depends on which Claude product your organization manages:

* The **Claude Code Analytics API** reports daily Claude Code productivity metrics for organizations that use the Claude Platform. It is part of the [Admin API](https://platform.claude.com/docs/en/manage-claude/admin-api) and uses a Console Admin API key.
* The **Claude Enterprise Analytics API** reports organization-wide engagement, adoption, and cost data across Claude products (chat, projects, Claude Code, and more) for Claude Enterprise organizations. It uses an Analytics API key created in claude.ai.

The two APIs use different key types, created in different places by different roles. This page describes which API fits your organization and how to create the right key.

## Which API do you need?

| API | Key type | Created in | Who can create it | What it covers |
| ----- | ----- | ----- | ----- | ----- |
| **Claude Code Analytics API** | Console Admin API key | [Admin keys](https://platform.claude.com/keys/admin-keys) page in the Claude Console | Organization admin | Daily Claude Code metrics for each user: sessions, lines of code, commits, pull requests, tool acceptance, and estimated cost by model |
| **Claude Enterprise Analytics API** | Analytics API key | [API settings](https://claude.ai/admin-settings/api-access) page in claude.ai (**API** under **Organization settings**) | Primary owner | Organization-wide engagement and adoption (user activity, active-user summaries, project, skill, and connector usage), plus cost and usage reports |

The two key types differ in what they can call:

* A **Console Admin API key** (`sk-ant-admin01-...`) cannot call the Claude Enterprise Analytics API.
* An **Analytics API key** is an Enterprise Admin API key, created in claude.ai, with the `read:analytics` scope. Besides the Claude Enterprise Analytics API, it works with the [Usage and Cost Analytics API](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api). To call Admin API endpoints, such as those for members and invites, an Enterprise Admin API key needs other scopes. See the [Enterprise Admin API key scopes](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes) page.

The Claude Code Analytics API and the Claude Enterprise Analytics API both appear under the [Admin API reference](https://platform.claude.com/docs/en/api/beta/organization), but they are separate APIs. If your organization uses both the Claude Platform and Claude Enterprise, you can provision both keys and use each API for its own data.

<Note>
  Looking for token usage and cost data rather than product analytics? See the [Usage and Cost Analytics API](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api), which serves both Claude Console and Claude Enterprise organizations.
</Note>

If you want to view engagement and adoption data in the product rather than programmatically, use the [Analytics dashboard](https://claude.ai/analytics/activity) in claude.ai. For governance and auditing use cases (individual user actions, raw activity events, conversation content), see the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api).

## Get access to the Claude Code Analytics API

The Claude Code Analytics API is free for Claude Console organizations on the Claude API. Your organization needs [access to the Admin API](https://platform.claude.com/docs/en/manage-claude/admin-api#availability), and an organization admin creates the key.

<Steps>
  <Step title="Create a Console Admin API key">
    Follow the steps in [Create a key for a Claude Console organization](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-console-organization) on the Admin API keys and tokens page.
  </Step>

  <Step title="Call the API">
    Pass the key in the `x-api-key` header:

    ```bash
    curl "https://api.anthropic.com/v1/organizations/usage_report/claude_code?starting_at=2025-09-08" \
      -H "anthropic-version: 2026-10-21" \
      -H "x-api-key: $ANTHROPIC_ADMIN_KEY"
    ```
  </Step>
</Steps>

For the available metrics, request parameters, and response schema, see the [Claude Code Analytics API](https://platform.claude.com/docs/en/manage-claude/claude-code-analytics-api) guide and the [API reference](https://platform.claude.com/docs/en/api/beta/organization/usage_report/retrieve_claude_code).

## Get access to the Claude Enterprise Analytics API

The Claude Enterprise Analytics API is available to Claude Enterprise organizations. Engagement and adoption data is available on all Enterprise plans. The cost and usage endpoints apply to usage-based Enterprise plans; for seat-based Enterprise plans, they reflect usage credits only.

<Steps>
  <Step title="Sign in as the primary owner">
    Only the primary owner of the organization can turn on the Analytics API and create Analytics API keys.
  </Step>

  <Step title="Turn on the Analytics API and create a key">
    Go to the [API settings](https://claude.ai/admin-settings/api-access) page in claude.ai (**API** under **Organization settings**) and turn on the **Analytics API** toggle. Then, in the **Keys** section, click **Create key**, name the key, select the `read:analytics` scope, and click **Create**. Copy the displayed secret and store it in your secrets manager.
  </Step>

  <Step title="Call the API">
    In a cURL request, pass the key in the `x-api-key` header and include the `anthropic-version` header ([API versions](https://platform.claude.com/docs/en/api/versioning)). Endpoints live under `https://api.anthropic.com/v1/organizations/analytics/`. For request examples, parameters, and response schemas, see the [Claude Enterprise Analytics API reference](https://platform.claude.com/docs/en/api/beta/organization/analytics).
  </Step>
</Steps>

The Claude Enterprise Analytics API provides:

* **User activity:** per-user daily metrics across chat (conversations, messages, projects, files, artifacts), Claude Code (sessions, commits, pull requests, lines of code, tool actions), Chat and Cowork unified (chat activity and Cowork sessions), and other Claude products
* **Activity summaries:** organization-level daily, weekly, and monthly active users, seat counts, and pending invites
* **Project, skill, and connector usage:** adoption breakdowns for classic projects, the new projects experience, skills, and connectors
* **Cost and usage reports:** per-user and organization-level token usage and cost over time (usage-based Enterprise plans)

<Note>
  The cost and usage report endpoints under `/v1/organizations/analytics/` (`usage_report`, `cost_report`, `user_usage_report`, and `user_cost_report`) are legacy and remain supported. For new integrations, use the [Usage and Cost Analytics API](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api). To move an existing integration, see [Migrate from the Claude Enterprise usage and cost reports](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api#migrate-from-enterprise-analytics-reports). The other Claude Enterprise Analytics API endpoints are not legacy.
</Note>

For endpoint details, parameters, and response schemas, see the [Claude Enterprise Analytics API reference](https://platform.claude.com/docs/en/api/beta/organization/analytics). The following sections cover data freshness, metric definitions, and operational guidance that apply across those endpoints.

## Data availability and freshness

Claude Enterprise Analytics API data is available for dates on or after January 1, 2026.

**Engagement and adoption endpoints** (user activity, summaries, projects, skills, connectors) return a per-day snapshot for the date you specify. Data for a given day is typically available by about 13:00–13:30 UTC the following day (a 1-day lag). Until then, the most recent available day is usually 2 days before the current UTC date. Data arrives later on days when an upstream data pipeline runs late, and exact freshness varies by query. Rather than assuming a fixed time, check the error response: requesting a date that is not yet available returns a 400 error naming the most recent available day. If data is not available well past the typical lag, it usually indicates a data pipeline failure on Anthropic’s side; contact support if the gap persists.

**Cost and usage endpoints** follow a different freshness model. Data is typically available within 4 hours of the underlying usage but might take up to 24 hours. Values can change later, and there’s no fixed date after which a month’s values are final. See [Data freshness](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api#data-freshness).

<Note>
  Cost and usage responses include a `data_refreshed_at` timestamp. If you omit `ending_at`, it defaults to the earlier of the current time and 31 days after `starting_at`. That range can run past `data_refreshed_at`, and data after that time is incomplete. Earlier data might be too.
</Note>

## How metrics are defined

**Active users.** A user counts as active for a day if any of the following is true:

* They sent at least one chat message in Claude.
* They had at least one Claude Code session (local or remote) associated with your Claude Enterprise organization that included tool use or git activity.
* They had at least one Cowork session with tool use or message activity.

**Chat and Cowork unified.** Chat and Cowork unified brings Cowork’s features into claude.ai chat. Most activity in Chat and Cowork unified is reported under the `chat_cowork_unified` product value, not `chat` or `cowork`.

In user activity and in skill, connector, and plugin usage, this usage appears in the `chat_cowork_unified_metrics` object. In activity summaries, it is counted in `chat_cowork_unified_daily_active_user_count`, `chat_cowork_unified_weekly_active_user_count`, and `chat_cowork_unified_monthly_active_user_count`.

When a user starts using Chat and Cowork unified, their usage moves out of your chat and Cowork figures and into the Chat and Cowork unified figures. Usage from days before a user starts using Chat and Cowork unified stays under chat or Cowork. Organization-wide figures, such as total token usage, total cost, and overall active user counts, do not change. Cost and usage reports filtered by product leave Chat and Cowork unified usage out unless `products[]` includes `chat_cowork_unified`.

Some activity from users of Chat and Cowork unified, such as voice mode, can still be reported under chat or Cowork. A user’s activity can also be split between products on the day they start using Chat and Cowork unified. The same is true on the day it is turned off for them. How the activity splits is not guaranteed.

A user can appear in both the chat or Cowork counts and the Chat and Cowork unified counts. This can occur on a day when they use Chat and Cowork unified and some of their activity is still reported under chat or Cowork. Weekly and monthly counts can include them in both when the window has activity of both kinds, even on different days. For example, the window might cover days before and after they started using Chat and Cowork unified.

When you filter user activity by project, each day’s project activity is counted in one place only. The filter takes the IDs of classic projects only. An ID that starts with `chan_` returns a 400 error. If a user sent a chat message in Chat and Cowork unified that day, all their project activity is counted in `chat_cowork_unified_metrics.chat`. Otherwise, it is counted in `chat_metrics`.

**The new projects experience.** In the new projects experience, a project is one ongoing conversation in which Claude coordinates related work and starts a thread for each task. See [Let Claude coordinate ongoing work with Projects](https://code.claude.com/docs/en/claude-projects). These projects have their own endpoint, `/v1/organizations/analytics/projects`. The classic project usage endpoint, `/v1/organizations/analytics/apps/chat/projects`, reports classic projects only. A classic project bundles chats.

No project ID appears on both endpoints. To cover all of your organization’s project usage, call both. Usage in the new projects experience is not counted in your classic project figures, so those figures can drop as users start using it.

Upgrading a classic project archives it and creates a project in the new projects experience that has its own `chan_` ID. The upgraded project can then appear on both endpoints under two IDs, and no field links them. Its chats stay in the classic project.

On `/v1/organizations/analytics/projects`, `project_id` starts with `chan_` instead of `claude_proj_`, and `distinct_session_count` replaces `distinct_conversation_count`. Each row also has `project_status` (`active` or `archived`), which is `null` for a deleted project. `project_name` is `null` for a private project, a deleted project, or a project with no name. The endpoint takes the same query parameters as the classic project usage endpoint, and its `project_id` filter takes `chan_` IDs only.

**Per-product metric blocks.** Per-product metric objects (for example, Office Agent or Cowork metrics on a user-activity record) are always present on every record. Organizations without usage of that product see zero counts rather than a `null` object. The exception is Chat and Cowork unified: on deployments that do not offer it, its fields are left out of the response. Individual fields inside these objects can be `null`, which means the value is not available. For example, when you filter user activity by project, `distinct_skills_used_count` in `chat_metrics` is `null`. The [Claude Enterprise Analytics API reference](https://platform.claude.com/docs/en/api/beta/organization/analytics) shows which fields can be `null`.

**Connector names.** Connector names are normalized across sources. For example, `Atlassian MCP server`, `mcp-atlassian`, and `atlassian_MCP` all appear as `atlassian` in the connector usage endpoint.

## Working with the API

**Pagination cursors are bound to the query that issued them.** On the cost and usage endpoints, do not change query parameters mid-sequence: if you change `products[]`, `group_by[]`, `order_by`, the date range, or any filter and pass an old cursor, the request returns a 400 error. To change parameters, restart from the first page without a cursor.

**List parameters use bracket notation.** Repeat the parameter for each value, for example `products[]=chat&products[]=claude_code`.

**Amount fields are decimal strings in cents.** Currency amounts are returned as decimal strings such as `"41280.000000"` (which represents $412.80 USD). To convert to dollars, parse as a decimal and divide by 100. Avoid binary floating-point parsing for values that might exceed several million dollars.

**Some rows have no model.** When you group a cost or usage report by `model`, rows for usage or cost that isn’t attributed to a model have `model: null`. They can have `context_window: null` too. Examples are code execution and some flat fees. Before November 1, 2026 (UTC), some of these rows have `model: "no-model"` instead. Treat both values the same.

**Some rows have no product.** When you group a cost or usage report by `product`, rows for usage or cost that isn’t attributed to a known product have `product: null`. Some usage and cost from the most recent hours can be in these rows. That recent usage and cost also has no user, so `user_usage_report` and `user_cost_report` leave it out. A later data refresh assigns the product, and the user if there is one. When you request recent days again, replace your stored rows instead of merging them, so that you don’t count the same cost twice.

**Rate limits apply at the organization level**, not for each key, with a default of 60 requests per minute across all endpoints in this API. If that is not sufficient for your use case, contact your Anthropic account team to discuss adjusting the limit.

## Versioning

Send the `anthropic-version` header on every request; see [API versions](https://platform.claude.com/docs/en/api/versioning) for the available versions.

## Known limitations

### Claude Code through Amazon Bedrock

If your organization uses Claude Code through Amazon Bedrock, the Claude Enterprise Analytics API does not return Claude Code activity for that usage.

### Claude Code and Cowork with customer-managed encryption keys

If your organization uses [customer-managed encryption keys](https://platform.claude.com/docs/en/manage-claude/cmek), Anthropic leaves some details of Claude Code and Cowork use out of its usage analytics, to protect your data. As a result, do not use the following Claude Enterprise Analytics API numbers to measure how much your organization uses Claude Code or Cowork. They can be zero or lower than actual use:

* **Code changes:** In user activity, these fields in `claude_code_metrics.core_metrics` can be zero: `lines_of_code` (lines added and removed) and `commit_count`. The `pull_request_count` field can be lower than the real number of pull requests.
* **Skills started with a slash command:** If a user starts a skill in Claude Code or Cowork by typing a slash command, such as `/skill-name`, that use is not counted. This applies to skill usage, and to Cowork skill counts in user activity. Skills that Claude invokes without a slash command are still counted.

Connector numbers can also be low. See [Cowork connector calls in cloud sessions](https://platform.claude.com/docs/en/manage-claude/analytics-api#cowork-connector-calls-in-cloud-sessions).

For other analytics changes with customer-managed encryption keys, see [What CMEK covers on Claude Enterprise](https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-enterprise#turned-off-or-changed).

### Cowork connector calls in cloud sessions

Some Cowork sessions run in the cloud in Anthropic-managed environments instead of on the user’s machine. `connectors_used_count` in [user activity](https://platform.claude.com/docs/en/api/beta/organization/analytics/users/list) counts the successful connector calls made in those cloud sessions. For dates before November 9, 2026, it leaves out most of them. This applies to `connectors_used_count` in both `cowork_metrics` and `chat_cowork_unified_metrics.sessions`.

Earlier dates are not restated. If your organization runs Cowork sessions in the cloud, these counts rise on November 9, 2026, with no change in use. As a result, do not compare totals from before and after that date. The count for the most recent available day can also be low until the next day’s data arrives.

For dates before December 14, 2026, the following numbers leave out most connector use in cloud sessions:

* **Distinct connectors:** In user activity, this applies to `distinct_connectors_used_count` in the same two objects. A user can have connector calls and zero distinct connectors on the same day.
* **Connector usage:** In [connector usage](https://platform.claude.com/docs/en/api/beta/organization/analytics/connectors/list), this applies to `distinct_user_count` and `unclassified_call_count` for each connector.

These dates are not restated. If your organization runs Cowork sessions in the cloud, these numbers can rise on December 14 with no change in use. `read_call_count` and `write_call_count` can fall, because some calls move to `unclassified_call_count`. Do not compare totals from before and after that date.

Some numbers can be low on any date:

* **Restricted organizations:** The numbers in the preceding list can be low if your organization uses [customer-managed encryption keys](https://platform.claude.com/docs/en/manage-claude/cmek). The same applies under some other data-handling restrictions. To check whether one applies to your organization, ask your Anthropic account team.
* **Session counts:** In connector usage, `distinct_session_connector_used_count` can leave out many cloud sessions. This applies to `cowork_metrics` and `chat_cowork_unified_metrics.sessions`.

## Next steps

<CardGroup cols={2}>
  <Card title="Claude Code Analytics API" href="https://platform.claude.com/docs/en/manage-claude/claude-code-analytics-api">
    Track Claude Code sessions, code changes, and tool usage with a Console Admin API key.
  </Card>

  <Card title="Usage and Cost Analytics API" href="https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api">
    Track token usage and costs for your organization.
  </Card>

  <Card title="Claude Enterprise Analytics API reference" href="https://platform.claude.com/docs/en/api/beta/organization/analytics">
    Endpoint reference for engagement, adoption, and cost data.
  </Card>

  <Card title="Set up the Compliance API" href="https://platform.claude.com/docs/en/manage-claude/compliance-api-access">
    Audit and compliance data uses its own key types.
  </Card>
</CardGroup>
