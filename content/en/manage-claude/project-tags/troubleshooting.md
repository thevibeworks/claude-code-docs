---
title: Project tags troubleshooting
url: https://platform.claude.com/docs/en/manage-claude/project-tags/troubleshooting
description: Fix errors from the Admin API for project tags, and find out why a report shows usage under an unexpected value.
featureMetadata:
  status: beta
  betaHeader: ce-project-tags-2026-10-09
---

This page lists the errors that the Admin API returns for [project tags](https://platform.claude.com/docs/en/manage-claude/project-tags) and the unexpected results that you can see in reports.

## Every request returns a `404` error

[List your tag keys](https://platform.claude.com/docs/en/manage-claude/project-tags#list-your-tag-keys) with the same Admin API key and headers. A `404` error there means that the endpoints aren’t available to the request. Check these causes:

* **The beta header is missing:** Send it with every request. See [Before you begin](https://platform.claude.com/docs/en/manage-claude/project-tags#before-you-begin).
* **The Admin API key is for a parent organization:** Use one from the organization that holds the projects.
* **Your organization doesn’t have access:** See [Project tags availability](https://platform.claude.com/docs/en/manage-claude/project-tags#availability).

## A request for one project or tag key returns a `404` error

Check the ID, because the API can’t find that tag key or project. See [Which projects can have tags](https://platform.claude.com/docs/en/manage-claude/project-tags#which-projects-can-have-tags).

For a project created moments ago, a request can return a `404` error for a short time, so send it again. The SDK doesn’t retry it. Don’t retry any other `404` error for a project.

## A request returns a `400` or `403` error with an error code

Errors have the [standard error shape](https://platform.claude.com/docs/en/api/errors#error-shapes). Many `400` and `403` errors say what went wrong in `error.details.error_code`:

```json
{
  "type": "error",
  "error": {
    "type": "invalid_request_error",
    "message": "tags: every key must name a tag key defined in claude.ai's settings",
    "details": {
      "error_code": "unknown_tag_key"
    }
  },
  "request_id": "req_018EeWyXxfu5pfWkrYcMdjWG"
}
```

These are the `error_code` values that you’re most likely to get:

| `error_code` | Status | Meaning and what to do |
| ----- | ----- | ----- |
| `unknown_tag_key` | `400` | A name in `tags` isn’t one of your organization’s tag keys. [List your tag keys](https://platform.claude.com/docs/en/manage-claude/project-tags#list-your-tag-keys), and match `key` exactly. |
| `invalid_tag_value` | `400` | A value breaks one of the [rules for values](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#rules-for-tag-key-names-and-values). Send a value that follows them. |
| `tag_value_not_on_list` | `400` | The tag key takes only values on its list, and this value isn’t active there. Add it, or if it’s archived, have an owner restore it. |
| `tag_value_archived` | `400` | The tag key takes any value, but this value is archived on the list that it keeps. Use another value. |
| `tag_key_archived` | `400` | The tag key is archived. See [If a tag key or a value is archived](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#if-a-tag-key-or-a-value-is-archived). |
| `tag_key_not_list` | `400` | The tag key takes any value, so you can’t list its values or add to them. Set the value on a project without adding it. |
| `too_many_listed_tag_values` | `400` | The list is at its [limit on active values](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#limits). An owner can archive values in claude.ai. |
| `ip_not_in_allowed_range` | `403` | The request came from outside your organization’s [IP allowlist](https://platform.claude.com/docs/en/manage-claude/ip-allowlist#claude-enterprise). Send it from an allowed address. |

These errors don’t say which tag caused them. To find out, send the tags one at a time. Each request that the API accepts takes effect, so the project can end up with only some of the tags.

## A request returns a `400` or `403` error with no error code

Most other errors, `404` errors included, have no `details` object. For a `400` or `403` error, check these causes:

* **`400`:** The body or a query parameter is malformed, or the request breaks the [limit on tag keys](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#limits) in a request or tags on a project. An ID without a prefix that the endpoint expects, such as the ID in a classic project’s URL, also returns a `400` error.
* **`403`:** The Admin API key lacks the scope that the request needs.

## A request returns a `429` or `503` error

Retry these errors as follows:

* **`429` errors:** Wait for the number of seconds in the `retry-after` header, then send the request again.
* **`503` errors:** Send the request again. After a `503` error on a `POST` request, the change might already be in place, and a repeat leaves the same result.

## A report shows the previous value or no value

If you changed the project tag recently, check the report again later. See [When reports show a project tag](https://platform.claude.com/docs/en/manage-claude/project-tags/rules-and-limits#when-reports-show-a-tag). Otherwise, check these causes:

* **The usage came before the tag:** See [Set a project’s tags](https://platform.claude.com/docs/en/manage-claude/project-tags#set-a-projects-tags).
* **The usage has no project:** See [Project tags considerations](https://platform.claude.com/docs/en/manage-claude/project-tags#considerations).
* **The project was upgraded:** See [Upgraded projects](https://platform.claude.com/docs/en/manage-claude/project-tags/project-ids#upgraded-projects).
