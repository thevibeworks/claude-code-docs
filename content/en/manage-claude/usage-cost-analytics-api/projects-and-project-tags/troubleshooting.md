---
title: Troubleshoot reports by project and project tag
url: https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/troubleshooting
description: Fix errors from requests that group or filter by project or project tag, and find out why rows are null, changed, or don't add up.
featureMetadata:
  status: beta
  betaHeader: analytics-usage-cost-2026-08-24
---

This page lists the Usage and Cost Analytics API’s `400` errors for a [report by project and project tag](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags) and the rows that can look wrong.

## Start with the latest version

If you use the SDK or the `ant` CLI, make sure that you have the latest version. See [Client SDKs](https://platform.claude.com/docs/en/cli-sdks-libraries/overview#client-sdks) or [CLI installation](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart#installation).

## A request returns a `400` error

Find the cause that fits your request:

| Cause | Fix |
| ----- | ----- |
| Your organization doesn’t have access to project tags. | Check who has access in [Track spend by cost code with project tags](https://support.claude.com/en/articles/18251257-track-spend-by-cost-code-with-project-tags). |
| The request groups by a tag key that your organization hasn’t created. | Check the tag key against the tag’s name on the [tags page](https://claude.ai/admin-settings/tags) in claude.ai. |
| The request breaks a limit on grouping. The message states the limit. | Change the request to fit the [limits on grouping by project or project tag](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#limits-on-grouping). |
| The request filters by more than 20 tag values in total. | Send fewer values in each request. |
| The request groups or filters by project tag with a parent organization’s key. | Use each child organization’s Analytics API key instead. |
| The request groups or filters by project with a parent organization’s key, and an organization that it reads doesn’t have access to project tags. | List the other organizations in `organization_ids` (curl: `organization_ids[]`; java: `organizationIds`; php: `organizationIDs`; csharp: `OrganizationIds`; go: `OrganizationIDs`). The other [rules for parent organizations](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#if-you-use-a-parent-organizations-key) still apply. |

## Every row has no project or no tag value

Check these causes:

* **The request doesn’t group by that dimension:** `claude_project_id` (java: `claudeProjectId`; php: `claudeProjectID`; csharp, go: `ClaudeProjectID`) is `null` (python: `None`; ruby: `nil`; java: `Optional.empty()`; go: `""`) on every row unless you group by it. `tags` (csharp, go: `Tags`) is `null` (python: `None`; ruby, go: `nil`; java: `Optional.empty()`) on every row unless you group by a tag.
* **Your code reads the value with another spelling:** Use the [tag key as it’s stored](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#project-tag-keys-and-values), which is the spelling that rows show.

If neither cause fits, see [Some rows have no project or no tag value](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/troubleshooting#rows-with-no-project-or-tag-value).

## Some rows have no project or no tag value

If your report includes chat and session tags, see [A `tags.claude_apps` value is `null`](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/troubleshooting#claude-apps-value-is-null) instead.

These rows are expected. There are two kinds, and a report that’s grouped by both project and project tag shows them apart.

In that report, a row with no project ID has no tag value either. It holds this usage and cost:

* **Outside a project:** Usage outside a project, even if [its chat or session has a tag](https://support.claude.com/en/articles/18251257-track-spend-by-cost-code-with-project-tags#h_bad620a140).
* **Other products:** Usage from [products that don’t record a project](https://support.claude.com/en/articles/18251257-track-spend-by-cost-code-with-project-tags).
* **Before reporting by project:** Most usage from before reporting by project was available to your organization.
* **No project assigned at the time:** Some [usage that had no project assigned when it occurred](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#which-usage-can-change-projects), though its session has a project.
* **Projects that a person can’t open:** Some usage from Claude Code or Cowork on a person’s own computer, if it’s for a project that they can’t open. The project might be deleted, outside your organization, or another person’s private project.
* **Research:** Part of each claude.ai Research run’s cost. The chat’s own messages still count under its project.

A row with a project ID and no tag value holds usage in a project that had no value for the tag when the usage occurred. One example is an [upgraded project whose tags weren’t copied](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#if-a-project-was-upgraded).

To list only the rows that have no tag value, [filter for usage with no value](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#project-tag-keys-and-values).

## A tagged project shows the previous value or no value

If you changed the project tag recently, check the report again later. The project tags guide lists the other causes when [a report shows the previous value or no value](https://platform.claude.com/docs/en/manage-claude/project-tags/troubleshooting#report-shows-previous-value).

## The rows don’t add up to the total

The total comes from [the same request with its group-by values left out](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags#check-the-result). A difference in the last few decimal places is rounding. To find the cause of a larger one, check these in order:

1. Check that you added the rows with no project or no tag value.
2. Compare the `data_refreshed_at` (java, php: `dataRefreshedAt`; csharp, go: `DataRefreshedAt`) timestamps of the report and the total. Each response has one beside `data` (csharp, go: `Data`). If they differ, the data was refreshed between the requests, so send both again.
3. If they match, check that you read every page.
4. If you did, send both requests again, because results can change between pages.

The timestamp doesn’t show a change between pages. Every page of a report repeats the first page’s timestamp.

## A past month’s rows changed

Changes are expected, because no fixed date marks a month as final. Start with these causes. If your organization’s total changed too, the first one applies:

* **Usage and cost changed:** They can change later under the API’s [data freshness](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api#data-freshness) rules. A month can be incomplete even if its rows add up and `data_refreshed_at` (java, php: `dataRefreshedAt`; csharp, go: `DataRefreshedAt`) is after the month’s end.
* **Usage moved between projects:** Some usage from before December 15, 2026 (UTC) [can change projects](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#which-usage-can-change-projects). A move leaves your organization’s total unchanged.

## A project tag filter returns no rows or all usage

Check the filter’s value and tag key against the [rules for keys and values](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#project-tag-keys-and-values):

* **No rows:** Match the value’s case, because values are case-sensitive. A value on a tag key that your organization hasn’t created matches nothing.
* **All usage:** An empty entry on a tag key that your organization hasn’t created matches all usage.

## A project appears in more than one row

This is expected. Compare the rows’ IDs and tag values:

* **Same ID, same value:** The request sets `time_bucket_width` (java, php: `timeBucketWidth`; csharp, go: `TimeBucketWidth`) or groups by another dimension, so each period or combination gets its own row.
* **Same ID, different values:** The project’s tag value was set, changed, or removed during the range. Each value that has usage or cost gets its own row.
* **Different IDs:** The project [was upgraded](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#if-a-project-was-upgraded), so reports can list it under a `claude_proj_` ID and a `chan_` ID.

## A project has no name

Check the project’s ID:

* **IDs that start with `chan_`:** Call [Get Project Usage](https://platform.claude.com/docs/en/api/beta/organization/analytics/projects/list), not Get Chat Project Usage. Its `project_name` (java, php: `projectName`; csharp, go: `ProjectName`) is `null` (python: `None`; ruby: `nil`; java: `Optional.empty()`; go: `""`) for a private project, a deleted project, or a project with no name. You might not be able to match those IDs to names.
* **IDs that start with `claude_proj_`:** [Get Chat Project Usage](https://platform.claude.com/docs/en/api/beta/organization/analytics/apps/chat/projects/list) leaves out projects with no chat activity in the range from `starting_date` (java, php: `startingDate`; csharp, go: `StartingDate`) to `ending_date` (java, php: `endingDate`; csharp, go: `EndingDate`). If a project had chat activity outside the range, a wider range can return its name. The range can start as early as January 1, 2026.

## A `tags.claude_apps` value is `null`

If every row has no value, check that the request groups by `tags.claude_apps[<key>]` and that your code reads the value from `claude_apps` with the [tag key as it’s stored](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/rules-and-limits#project-tag-keys-and-values). Also check that the tag is [allowed on chats and sessions](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api/projects-and-project-tags/chat-and-session-tags#before-you-begin).

Rows with no value are expected, even if the tag is required. They hold this usage and cost:

* Usage in a project that had no value for the tag, even if its chat or session had one before moving there
* Usage in a chat or session that had no value for the tag, which includes every incognito chat
* Usage from [apps where members can’t set tags](https://support.claude.com/en/articles/18251257-track-spend-by-cost-code-with-project-tags)
* Usage that occurred in a project but has no project recorded
* Some usage in a tagged chat or session, because the app didn’t send the tag with it
* Part of each claude.ai Research run’s cost, even if the chat has a tag

## A `tags.claude_apps` value starts with `anthropic:unknown`

To find out who to ask for the right value, filter by the text that the row shows and group by `actor` in place of the tag. This text appears when a member’s Claude app sends a value that matches none of the tag’s values.
