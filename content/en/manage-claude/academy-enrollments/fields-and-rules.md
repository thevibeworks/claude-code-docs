---
title: Claude Academy enrollment fields and rules
url: https://platform.claude.com/docs/en/manage-claude/academy-enrollments/fields-and-rules
description: What each field of an enrollment holds, which enrollments the Admin API lists, what a request can set, and how to fix errors.
---

This page lists the fields, rules, and errors that apply when you [read Claude Academy enrollments with the Admin API](https://platform.claude.com/docs/en/manage-claude/academy-enrollments).

## Enrollment fields

This is an enrollment in a course that the member hasn’t completed:

```json Enrollment
{
  "type": "academy_enrollment",
  "id": "acen_01JABCDEFGHXYZ",
  "actor": {
    "type": "user_actor",
    "user_id": "user_01J3K4L5M6N7P8",
    "email_address": "sam@example.com"
  },
  "course_id": "acco_tk9do23ky8ac",
  "course_title": "Claude Code 101",
  "status": {
    "type": "in_progress"
  },
  "created_at": "2026-10-03T16:20:00Z",
  "updated_at": "2026-10-04T09:12:30.500000Z",
  "badge_issued_at": null
}
```

An enrollment has these fields. Times are in UTC.

| Field | Description |
| ----- | ----- |
| `type` | `academy_enrollment` |
| `id` | The enrollment’s ID. A member has at most one enrollment in each course. |
| `actor.type` | `user_actor`, for a member. Anthropic can add types. |
| `actor.user_id` | For `user_actor` only: the member’s user ID, which [List members](https://platform.claude.com/docs/en/manage-claude/user-management#list-members) also returns |
| `actor.email_address` | For `user_actor` only: the member’s verified email address, or `null` if they have none |
| `course_id` | The course’s ID |
| `course_title` | The course’s title in English, or `null` if the course isn’t offered to your organization |
| `status.type` | How far the member got. See [Enrollment statuses](https://platform.claude.com/docs/en/manage-claude/academy-enrollments/fields-and-rules#statuses). |
| `status.completed_at` | When the member completed the course, or `null` if the date isn’t known. Only a `completed` status has this field. |
| `created_at` | When the member first enrolled. An enrollment that came from Skilljar, the former course site, has the date from there. |
| `updated_at` | When Claude Academy recorded the enrollment, when its status or badge last changed, or when the member [moved it to your organization](https://platform.claude.com/docs/en/manage-claude/academy-enrollments/fields-and-rules#listed-enrollments), whichever is latest |
| `badge_issued_at` | When the member got the course’s badge, or `null` if they don’t have it |

Enrollments don’t include scores, quiz attempts, time spent, or progress through a course’s lessons. Don’t use `updated_at` (csharp, go: `UpdatedAt`; java: `updatedAt()`; php: `updatedAt`) to measure activity, because it doesn’t change as a member goes through lessons unless the status does.

## Enrollment statuses

These are the statuses. Anthropic can add others, so treat one that your code doesn’t recognize as not completed:

| `status.type` | The member |
| ----- | ----- |
| `enrolled` | Enrolled, and hasn’t started a lesson or taken a quiz on Claude Academy |
| `in_progress` | Started a lesson or took a quiz |
| `completed` | Completed the course. This status is final. |
| `withdrawn` | Withdrew from the course |

## Request parameters

`GET /v1/organizations/academy/enrollments` takes these parameters. All are optional.

| Parameter | Description |
| ----- | ----- |
| `order_by` | `created_at` (the default) or `updated_at` |
| `order` | `desc` (the default) or `asc` |
| `limit` | How many enrollments a page holds, from 1 to 1,000. The default is 20. |
| `page` | The `next_page` of the previous response. Send it with the same filters and order. On the last page, `next_page` is `null`. |
| `updated_at[gte]`, `updated_at[gt]` | A time to read from. These can also return enrollments that last changed slightly before it. |
| `updated_at[lte]`, `updated_at[lt]` | A time to read to |

The `updated_at` filters need `order_by=updated_at` and a time with a time zone, such as `2026-10-08T18:04:10Z`.

## Listed enrollments

The Admin API lists current members’ enrollments that count toward your organization. Whichever of these came first determines where an enrollment counts:

* **The member enrolled in the course on Claude Academy:** It counts toward the organization or personal account that they were signed in to then.
* **The member [brought the course over from Skilljar](https://academy.claude.com/help/faq#skilljar-progress):** It counts toward the organization or personal account that they were signed in to when they first brought courses over. If any of those courses counts toward your organization, courses that arrive from Skilljar later can too.

An enrollment that a member [moves from a personal account to your organization](https://academy.claude.com/help/faq#move-course-to-organization) counts toward your organization. An enrollment is deleted when the member deletes their Claude Academy data or their Claude account.

## Errors

Errors follow the format in [Claude API errors](https://platform.claude.com/docs/en/api/errors). These need a solution that’s particular to enrollments:

| Error | Cause | Solution |
| ----- | ----- | ----- |
| 400 `this endpoint is not supported for this organization type` | The key’s organization isn’t a Claude Enterprise organization. | Use a key from a Claude Enterprise organization. |
| 401 | The key isn’t an Enterprise Admin API key, it was disabled or deleted, or only part of it was sent. | Send the whole of an active Enterprise Admin API key. A Console Admin API key or a Developer API key doesn’t work. |
| 403 `Missing required scopes. Got: {scopes} Needed: {scopes}` | The key lacks the `read:academy` scope. | [Create a key](https://platform.claude.com/docs/en/manage-claude/academy-enrollments#before-you-begin) with that scope. |
| 404 | The key is for a [parent organization](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes#which-organizations-a-key-reaches). | Use a key created in claude.ai in the organization whose enrollments you want. |
| 404 | Your organization has HIPAA readiness enabled. | None. The endpoint isn’t available to your organization. |
| 429 | Your organization sent too many requests. This endpoint has a limit of its own besides the [Admin API’s rate limit](https://platform.claude.com/docs/en/manage-claude/user-management#rate-limits). | Wait the number of seconds in the `retry-after` header and try again. Send one request at a time. |

The two 404 errors are the same, so check both causes.
