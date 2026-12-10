---
title: Project tag rules and limits
url: https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits
description: The endpoints, limits, and rules of the Admin API for project tags, including archiving and report timing.
featureMetadata:
  status: beta
  betaHeader: ce-project-tags-2026-10-09
---

This page lists the rules and limits that apply when you manage [project tags](https://platform.claude.com/docs/en/manage-claude/project-tags) through the Admin API.

## Other project tag endpoints

Besides the endpoints in the [project tags](https://platform.claude.com/docs/en/manage-claude/project-tags) samples, two more are under `https://api.anthropic.com/v1/organizations/apps`:

* **`GET /project_tag_keys/{project_tag_key_id}`:** Gets one tag key, archived or not, as the same object that `GET /project_tag_keys` returns.
* **`GET /project_tag_keys/{project_tag_key_id}/values`:** Lists the values on a tag key’s list, as the same objects that adding a value returns.

For each endpoint’s parameters and response, see **Apps** > **Project Tag Keys** and **Apps** > **Projects** > **Tags** in the [Admin API reference](https://platform.claude.com/docs/en/api/beta/organization).

## List parameters and pagination

The two list endpoints take these query parameters:

| Parameter | Lists | Default | What it does |
| ----- | ----- | ----- | ----- |
| `include_archived` | Both | `false` | Also returns archived tag keys or values |
| `prefix` | Values | None | Returns only values that start with these 1–256 characters, ignoring case |
| `limit` | Both | 20 | Sets the page size: 1–1,000 for tag keys, 1–100 for values |
| `page` | Both | None | Gets the next page: send the previous response’s `next_page`, which is `null` on the last page |

A `next_page` cursor works only with the query that returned it, so changing `include_archived` or `prefix` between pages returns a `400` error.

## Limits

Project tags have these limits:

| What | Limit |
| ----- | ----- |
| Active tag keys in an organization | 64 |
| Tags on a project after a request, including tags whose tag key is archived | 16 |
| Tag keys in one request to set tags, removals included | 64 |
| Active values on a tag key’s list | 250,000 |

## Rules for tag key names and values

These rules apply to the names and values that you send:

* **Exact match:** A name in `tags` must match a tag key’s `key` exactly, including case. The API compares values the same way. The same text in two Unicode forms counts as two values.

* **Characters:** A value must meet these rules:

  * It has 1–256 characters and can contain spaces and commas.
  * It can’t start or end with whitespace or start with `anthropic:`, ignoring case.
  * It can’t contain tabs, line breaks, other control characters, or invisible characters, such as zero-width spaces or the joiners inside combined emoji.

## If a tag key or a value is archived

Archiving changes no project: projects keep the tags that they have, and the API still returns them. What you can still do depends on what’s archived:

* **A value that a project already has:** Sending it again changes nothing and always succeeds, even if the tag key or the value is archived.
* **An archived tag key:** You can remove its value from a project. You can’t give a project a new value for it or add values to its list.
* **An archived value:** You can’t set it on a project that doesn’t already have it.
* **A tag key that was switched to any value:** It keeps its list, but the API doesn’t return that list. The values that are archived on the list stay refused.

## When reports show a project tag

A change can take some hours to reach reports. Until it does, reports can show later usage under the previous value or under no value. They usually correct this within 1 or 2 days.

## What an Admin API key can change

An Admin API key with the project tag scopes isn’t held to the limits that people have in claude.ai:

* **Projects that you can’t edit:** The Admin API key reads and sets tags on projects across its organization, private projects included, except [those that return a `404` error](https://platform.claude.com/docs/en/manage-claude/project-tags#which-projects-can-have-tags). In claude.ai, only people who can edit a project can set its tags.
* **Required tag keys:** The Admin API key can remove the value of a tag key that your organization requires on newly created projects. In claude.ai, people can change that value but not remove it. The API doesn’t say which tag keys are required.

An Admin API key with only `write:project_tags` still sees a project’s tags, because each request that sets or removes tags returns all of them.

## What stays in claude.ai

The Admin API can’t create tag keys or projects. An organization owner also does these tasks from the [tags page](https://claude.ai/admin-settings/tags) in claude.ai:

* Archive or restore a tag key
* Archive or restore a value on a tag key’s list
* Switch a tag key between **Predefined values only** and **Any value**
* Make a tag key required on newly created projects

## Rate limits

These endpoints count toward your organization’s [Admin API rate limit](https://platform.claude.com/docs/en/manage-claude/user-management#rate-limits). Each request names one project or adds one value, so allow for that limit when you plan a bulk job.

For which errors to send again, see [A request returns a `429` or `503` error](https://platform.claude.com/docs/en/manage-claude/project-tags/troubleshooting#retryable-errors). For a project created moments ago, see [A request for one project or tag key returns a `404` error](https://platform.claude.com/docs/en/manage-claude/project-tags/troubleshooting#one-request-returns-404).

## Activity Feed activities

Each request that changes something adds one activity to your organization’s [Compliance API Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed). Its `type` is `claude_project_tag_key_values_updated` when you add a value and `claude_project_tags_updated` when you set or remove tags. For their fields, see [Query compliance activities](https://platform.claude.com/docs/en/api/compliance/activities/list).

If a request returns a `503` error but did make the change, the Activity Feed might have no activity for it.

## Rules for code that calls these endpoints

Follow these rules in code that calls the project tag endpoints:

* List your tag keys at the start of a run. If that request returns a `404` error, stop the run (see [Every request returns a `404` error](https://platform.claude.com/docs/en/manage-claude/project-tags/troubleshooting#every-request-returns-404)).
* Don’t store `allow_any_value` between runs. An owner can switch it at any time.
* Treat a project ID as an opaque string, and send it unchanged.
