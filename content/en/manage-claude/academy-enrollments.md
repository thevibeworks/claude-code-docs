---
title: Read Claude Academy enrollments with the Admin API
url: https://platform.claude.com/docs/en/manage-claude/academy-enrollments
description: List which members of your Claude Enterprise organization took which Claude Academy courses. Read what changed since your last run.
---

[Claude Academy](https://academy.claude.com) is Anthropic’s site of courses on using Claude. An enrollment is one member’s record in one course. The Admin API lists your organization’s enrollments, so that your own systems can show who took which course and who completed it.

## When to use the enrollments endpoint

Use the enrollments endpoint when you:

* Want your learning management system to show the Claude Academy courses that members completed
* Want to match completed courses with your own list of teams or departments
* Want to recognize members who earn a badge

To see your organization’s report without writing code, [find **Org reports** in Claude Academy](https://academy.claude.com/help/faq#org-reports-access).

The enrollments endpoint is available only to Claude Enterprise organizations. It isn’t available to those with HIPAA readiness enabled.

## Before you begin

You need:

* **An Enterprise Admin API key** with the [`read:academy` scope](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes#admin-api-claude-academy-enrollments). Ask your organization’s [primary owner](https://platform.claude.com/docs/en/manage-claude/user-management#organization-roles) to [create one in claude.ai](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-enterprise-organization). You can’t add the scope to an existing key, and the key reads only the organization that it’s created in.

Anyone who has the key can read your members’ email addresses and course records, so store it in a secrets manager. The samples read it from the `ANTHROPIC_API_KEY` environment variable.

## List enrollments

This request lists enrollments, starting with the one that changed longest ago. In this order, your next run can start at the last enrollment that you read, and [read only what changed](https://platform.claude.com/docs/en/manage-claude/academy-enrollments#read-changes):

<CodeGroup>
  ```bash cURL
  # Returns one page. For the next page, send the same request with `page` set to the response's `next_page`. On the last page, `next_page` is `null`.
  curl --fail-with-body -sS -G \
    "https://api.anthropic.com/v1/organizations/academy/enrollments" \
    -d "order_by=updated_at" \
    -d "order=asc" \
    -d "limit=1000" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```
</CodeGroup>

```json Response
{
  "data": [
    {
      "type": "academy_enrollment",
      "id": "acen_01HXYZABCDEFGH",
      "actor": {
        "type": "user_actor",
        "user_id": "user_01J3K4L5M6N7P8",
        "email_address": "sam@example.com"
      },
      "course_id": "acco_tk9do23ky8ac",
      "course_title": "Claude Code 101",
      "status": {
        "type": "completed",
        "completed_at": "2026-10-08T18:04:00Z"
      },
      "created_at": "2026-10-03T16:20:00Z",
      "updated_at": "2026-10-08T18:04:10.250000Z",
      "badge_issued_at": "2026-10-08T18:04:10Z"
    }
  ],
  "next_page": null
}
```

For what each field holds, see [Enrollment fields](https://platform.claude.com/docs/en/manage-claude/academy-enrollments/fields-and-rules#fields). Anthropic can add types of actor, so check that `actor.type` is `user_actor` before you read the actor’s other fields.

If `data` is empty, no enrollments [count toward your organization](https://platform.claude.com/docs/en/manage-claude/academy-enrollments/fields-and-rules#listed-enrollments).

## Check completions and badges

In each enrollment, check what you want to know:

* **Whether the member completed the course:** Check that `status.type` is `completed`. Don’t check the badge instead, because some courses have no badge, and a badge can be deleted or revoked.
* **Whether and when the member got the course’s badge:** Read `badge_issued_at`.

## Read only what changed

On each later run, filter by the largest `updated_at` that you’ve read so far. This request lists the enrollments that changed since then:

<CodeGroup>
  ```bash cURL
  # Returns one page. For the next page, send the same request with `page` set to the response's `next_page`. On the last page, `next_page` is `null`.
  curl --fail-with-body -sS -G \
    "https://api.anthropic.com/v1/organizations/academy/enrollments" \
    -d "updated_at[gte]=2026-10-08T18:04:10.250000Z" \
    -d "order_by=updated_at" \
    -d "order=asc" \
    -d "limit=1000" \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2026-10-21"
  ```
</CodeGroup>

An enrollment keeps its `id` when it changes, so you can match it with what you read before.

The filter has these limits:

* It can also return enrollments that haven’t changed.
* It doesn’t report an enrollment that leaves the list, such as when a member leaves your organization or deletes their Claude Academy data.
* It might not return an enrollment when its member rejoins your organization, or when an email address or a course title changes.
