---
title: Rules and limits for reports by project and project tag
url: https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits
description: The parameters, limits, and rules for grouping and filtering usage and cost by project and project tag, including parent organizations and upgraded projects.
featureMetadata:
  status: beta
  betaHeader: analytics-usage-cost-2026-08-24
---

These rules and limits apply when you [report usage and cost by project and project tag](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags).

## Group and filter parameters

The [usage endpoint](https://platform.claude.com/docs/en/api/beta/organization/analytics/usage/list) and the [cost endpoint](https://platform.claude.com/docs/en/api/beta/organization/analytics/cost/list) both take these parameters.

<Warning>
  A project tag filter’s keys and values are part of the URL, so they can appear in request logs. See [how to keep a value out of the URL](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#project-tag-filters-in-request-logs).
</Warning>

Put your own tag key and value in place of `cost_code` and `CC-4410`, and keep `claude_project` as written:

| To get | Send |
| ----- | ----- |
| One row for each project | `group_by[]=claude_project_id` |
| One row for each value of the tag | `group_by[]=tags.claude_project[cost_code]` |
| Only the projects that you name | `claude_project_ids[]=claude_proj_...` |
| Only usage that has that value for the tag | `tags[claude_project][cost_code][]=CC-4410` |

These rules apply to the forms in the table:

* **Tag forms:** The two differ. A group-by value starts with `tags.`, and a filter starts with `tags[`.
* **Project IDs:** Use a report row’s `claude_project_id` (java: `claudeProjectId`; php: `claudeProjectID`; csharp, go: `ClaudeProjectID`), or [find a project’s ID](https://platform.claude.com/docs/en/manage-claude/project-tags#find-a-projects-id) in the project tags guide. For an [upgraded project](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#if-a-project-was-upgraded), add an entry for each of its IDs.
* **Special characters:** If a key or value has any, follow the [rules for keys and values](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#project-tag-keys-and-values).
* **Brackets in cURL:** Use the `-g` option so that cURL sends them as written.

The table shows the forms for a URL. The SDK and the `ant` CLI put the same forms in the URL from these parameters:

* **Group by project or project tag:** `group_by` (cli: `--group-by`; java, php: `groupBy`; csharp, go: `GroupBy`) takes the text after `group_by[]=`.
* **Filter by project:** `claude_project_ids` (cli: `--claude-project-id`; java: `claudeProjectIds`; php: `claudeProjectIDs`; csharp: `ClaudeProjectIds`; go: `ClaudeProjectIDs`) takes the IDs.
* **Filter by project tag:** `tags` (cli: `--tags`; csharp, go: `Tags`) nests each key and its values under `claude_project` (java, php: `claudeProject`; csharp, go: `ClaudeProject`). In JSON, that’s `{"claude_project": {"cost_code": ["CC-4410"]}}`.

## Project tag filters in request logs

To keep a filter’s value out of the URL and request logs, group by the tag within the [limits on grouping](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#limits-on-grouping) and use that value’s rows. Grouping still puts the tag’s key in the URL.

## Project tag keys and values

These rules apply to the keys and values in requests and in rows:

* **Case:** In a report request, values are case-sensitive, and keys aren’t.
* **Keys in rows:** Rows show a key as it’s stored, which can differ from the spelling that you sent. To read a value from a row in your code, use the key as it’s stored. If you have an Enterprise Admin API key with the `read:project_tags` scope, you can [list your tag keys](https://platform.claude.com/docs/en/manage-claude/project-tags#list-your-tag-keys) as they’re stored.
* **Filters with several values or keys:** Values for the same key combine with OR, and different keys combine with AND.
* **Values in a filter:** A request can filter by up to 20 tag values in total. A request with more returns a `400` error.
* **Special characters:** URL-encode a value that has spaces or other special characters, such as `+` or `&`. URL-encode a `+` or `=` in a key. Do this only in a URL that you write yourself. The SDK and the `ant` CLI encode values and keys for you.
* **Usage with no value for a tag:** To filter for it, add an empty entry: `tags[claude_project][cost_code][]=`. With the SDK or the `ant` CLI, pass an empty string as the value.
* **Keys that your organization hasn’t created:** In a filter, a value on such a key matches nothing, and an empty entry matches all usage.

## Limits on grouping by project or project tag

These limits apply to a request that groups by project, by project tag, or by both. They don’t apply to a request that only filters by project or project tag. For a report that includes chat and session tags, see [Limits on grouping by `tags.claude_apps`](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#limits-on-grouping-by-claude-apps).

The limits depend on whether the request also groups by another dimension, such as `model`. Every dimension counts as another dimension except `claude_project_id`, project tags, `cost_type`, and `token_type`.

| [Other dimensions in `group_by[]`](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api#how-results-are-shaped) | `time_bucket_width` | Longest range | Project tags in `group_by[]` |
| ----- | ----- | ----- | ----- |
| None | `1d` or not set | 31 days | Up to 5 |
| None | `1h` | 3 days | Up to 1 |
| None | `1m` | 6 hours | Up to 1 |
| One or more, such as `model` | `1d` or not set | 3 days | Up to 5 |
| One or more | `1h` or `1m` | Not supported | Not supported |

These rules also apply:

* **The API’s limit of five dimensions in `group_by` (curl: `group_by[]`; java, php: `groupBy`; csharp, go: `GroupBy`):** `claude_project_id` counts toward it, and project tags don’t.
* **End of the range:** `ending_at` (java, php: `endingAt`; csharp, go: `EndingAt`) is required if the request sets `time_bucket_width` (java, php: `timeBucketWidth`; csharp, go: `TimeBucketWidth`) or has another dimension.
* **`rbac_group_id`:** You can’t also group by it or filter with `rbac_group_ids` (curl: `rbac_group_ids[]`; java: `rbacGroupIds`; php: `rbacGroupIDs`; csharp: `RbacGroupIds`; go: `RBACGroupIDs`).

A request that breaks a limit returns a `400` error.

## Parent organization keys

A [parent organization’s key](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api#report-across-a-parent-organization) reports across its child organizations. With that key, these rules apply:

* **Project tags:** A request that groups or filters by project tag returns a `400` error because each organization has its own tags. Use each child organization’s Analytics API key instead.
* **Projects:** Grouping by `claude_project_id` and filtering by `claude_project_ids` (curl: `claude_project_ids[]`; java: `claudeProjectIds`; php: `claudeProjectIDs`; csharp: `ClaudeProjectIds`; go: `ClaudeProjectIDs`) work if every organization that the request reads has access to project tags. Otherwise, the request returns a `400` error. To leave out an organization without access, list the others in `organization_ids` (curl: `organization_ids[]`; java: `organizationIds`; php: `organizationIDs`; csharp: `OrganizationIds`; go: `OrganizationIDs`).
* **Limits:** Grouping by `claude_project_id` is also limited to the first row of the [limits table](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#limits-on-grouping).
* **Project names:** You can’t call [Get Chat Project Usage](https://platform.claude.com/docs/en/api/beta/organization/analytics/apps/chat/projects/list) or [Get Project Usage](https://platform.claude.com/docs/en/api/beta/organization/analytics/projects/list), so get names with each child organization’s Analytics API key.

## How usage is assigned to projects

Usage that’s assigned to a project when it occurs stays in that project. Some usage can have no project assigned when it occurs:

* Usage in some sessions, such as a Cowork session started on claude.ai or a chat in [Chat and Cowork unified](https://platform.claude.com/docs/en/manage-claude/analytics-api#how-metrics-are-defined). Chat and Cowork unified brings Cowork’s features into claude.ai chat.
* Usage from before a session was added to a project.

This unassigned usage stays in the rows with no project, unless it’s from before December 15, 2026 (UTC). Unassigned usage from before that date works this way:

* **Where it’s listed:** It can be listed under the project that its session had when the data was last calculated. This occurs only if that project’s ID starts with `claude_proj_`. Otherwise, it’s in the rows with no project.
* **How it can move:** A past month’s split by project can be calculated again. The usage can then move into a project for the first time, into another project, or into the rows with no project.
* **Its tag value:** After a move, its tag value becomes the one that its new project had when the usage occurred.

## Upgraded projects in reports

Upgrading a classic project, which bundles chats, creates a project with its own `chan_` ID. The classic project keeps its `claude_proj_` ID, so reports can list the project under both IDs. The project tags guide’s rules for [upgraded projects](https://platform.claude.com/docs/en/manage-claude/project-tags/project-ids#upgraded-projects) say when an upgrade copies tags and how to get the upgraded project’s ID.

In a report by project tag, an upgrade has these effects:

* **If the upgrade copied the classic project’s tags:** Both IDs’ usage is under the same tag value until a tag changes on one of them.
* **If it didn’t:** Usage under the `chan_` ID from before a tag is set on that ID has no tag value.

## Chat and session tags

To [include chat and session tags](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/chat-and-session-tags), put `claude_apps` in place of `claude_project` when you [group or filter by a tag](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#group-and-filter-parameters). For example, a filter in a URL is `tags[claude_apps][cost_code][]=CC-4410`. With the SDK or the `ant` CLI, the `tags` (cli: `--tags`; csharp, go: `Tags`) filter nests each key and its values under `claude_apps` (java, php: `claudeApps`; csharp, go: `ClaudeApps`).

The rules for [request logs](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#project-tag-filters-in-request-logs), [keys and values](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#project-tag-keys-and-values), and [parent organization keys](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#if-you-use-a-parent-organizations-key) apply to these tags too.

Members can add a tag to chats and sessions if its `allow_on_chats_and_sessions` (java, php: `allowOnChatsAndSessions`; csharp, go: `AllowOnChatsAndSessions`) is `true` in [List Project Tag Keys](https://platform.claude.com/docs/en/api/beta/organization/apps/project_tag_keys/list). That request takes an Enterprise Admin API key with the `read:project_tags` scope.

### Limits on grouping by `tags.claude_apps`

`tags.claude_apps[<key>]` has the [limits on grouping by project tag](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#limits-on-grouping), with these differences:

* **With `claude_project_id`:** `time_bucket_width` (java, php: `timeBucketWidth`; csharp, go: `TimeBucketWidth`) must be `1d` or not set.
* **With any other tag, project tags included:** The limits for grouping with another dimension apply, so the longest range is 3 days. Both kinds of tag count toward the limit of five tags, and neither counts toward the limit of five dimensions.
