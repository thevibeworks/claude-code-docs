---
title: Enrollments
url: https://platform.claude.com/docs/en/api/beta/organization/academy/enrollments
---

# Enrollments

## List Academy Enrollments

**GET** `/v1/organizations/academy/enrollments`

List the Academy Enrollments of the organization's members. Each one shows a member's progress in one Claude Academy course.

The list includes only current members' enrollments that count toward the organization. An enrollment usually counts toward the organization that the member was signed in to when they enrolled. An enrollment can leave the list without notice, such as when a member leaves the organization or deletes their Claude Academy data.

**Accepted credentials:** an Admin API key with the `read:academy` scope.

This endpoint is available to Claude Enterprise organizations only. It is not available to Claude Platform (Claude Console) organizations, or to organizations with HIPAA readiness enabled.

### Query parameters

- `limit: optional number`

  Number of items to return per page.

  Defaults to `20`. Ranges from `1` to `1000`.

  default: 20, minimum: 1, maximum: 1000

- `order: optional "asc" or "desc"`

  Sort direction. Defaults to `desc`, newest first.

  default: desc

  - `"asc"`

  - `"desc"`

- `order_by: optional "created_at" or "updated_at"`

  Timestamp field to sort by. Defaults to `created_at`. Enrollments with the same timestamp are sorted by `id`.

  default: created_at

  - `"created_at"`

  - `"updated_at"`

- `page: optional string`

  Optionally set to the `next_page` token from the previous response.

  minLength: 1, maxLength: 1024

- `"updated_at[gt]": optional string`

  Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too. You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return enrollments updated slightly before the timestamp.

  format: date-time

- `"updated_at[gte]": optional string`

  Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too. You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return enrollments updated slightly before the timestamp.

  format: date-time

- `"updated_at[lt]": optional string`

  Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too. You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return enrollments updated slightly before the timestamp.

  format: date-time

- `"updated_at[lte]": optional string`

  Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too. You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return enrollments updated slightly before the timestamp.

  format: date-time

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  Optional header to specify the beta version(s) you want to use.

  - `string`

  - `"computer-use-2024-10-22"`

  - `"computer-use-2025-01-24"`

  - `"output-128k-2025-02-19"`

  - `"mcp-client-2025-04-04"`

  - `"mcp-client-2025-11-20"`

  - `"dev-full-thinking-2025-05-14"`

  - `"interleaved-thinking-2025-05-14"`

  - `"code-execution-2025-05-22"`

  - `"context-1m-2025-08-07"`

  - `"context-management-2025-06-27"`

  - `"model-context-window-exceeded-2025-08-26"`

  - `"fast-mode-2026-02-01"`

  - `"output-300k-2026-03-24"`

  - `"user-profiles-2026-03-24"`

  - `"user-profiles-2026-08-18"`

  - `"user-profiles-2026-09-04"`

  - `"advisor-tool-2026-03-01"`

  - `"managed-agents-2026-04-01"`

  - `"dreaming-2026-04-21"`

  - `"thinking-token-count-2026-05-13"`

  - `"server-side-fallback-2026-06-01"`

  - `"server-side-fallback-2026-07-01"`

  - `"fallback-credit-2026-06-01"`

  - `"fallback-credit-2026-07-01"`

  - `"agent-memory-2026-07-22"`

  - `"mid-conversation-tool-changes-2026-07-01"`

  - `"compact-2026-01-12"`

  - `"computer-use-2025-11-24"`

  - `"mcp-tunnels-2026-06-22"`

  - `"structured-outputs-2025-11-13"`

  - `"task-budgets-2026-03-13"`

  - `"thinking-display-updates-2026-08-18"`

  - `"mid-conversation-output-config-2026-07-01"`

  - `"thinking-binding-controls-2026-08-01"`

  - `"mid-conversation-system-clear-at-2026-08-21"`

  - `"compact-2026-09-04"`

  - `"inline-tools-2026-09-15"`

  - `"mcp-client-2026-09-15"`

  - `"ce-plugins-2026-09-01"`

  - `"spend-limit-reads-2026-09-26"`

  - `"telemetry-destinations-2026-08-11"`

  - `"webhooks-2026-10-07"`

  - `"admin-user-sign-out-2026-10-08"`

  - `"message-threads-2026-08-12"`

  - `"analytics-usage-cost-2026-08-24"`

  - `"experimental-claude-tag-2026-10-21"`

  - `"admin-ip-allowlist-2026-10-22"`

  - `"ce-claude-code-managed-settings-2026-10-06"`

  - `"ce-connectors-2026-09-16"`

  - `"ce-project-tags-2026-10-09"`

  - `"efs-2026-10-01"`

  - `"google-managed-data-controls-2026-09-01"`

  - `"mcp-client-2026-11-21"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"resumption-2026-10-08"`

  - `"thinking-display-titles-2026-12-01"`

  - `"user-profiles-billing-2026-10-01"`

### Returns

- `data: array of BetaAcademyEnrollment`

  - `type: "academy_enrollment"`

    default: academy_enrollment

  - `id: string`

    Tagged ID of the enrollment (`acen_` prefix).

  - `actor: BetaAcademyEnrollmentActor`

    The member whose enrollment this is. Check `type` before reading the other fields, because other types can be added.

    - `BetaAcademyEnrollmentUserActor object`

      The member whose enrollment this is.

      - `type: "user_actor"`

        default: user_actor

      - `email_address: string or null`

        The member's email address; null if they have no verified one.

      - `user_id: string`

        Tagged ID of the user (`user_` prefix).

  - `badge_issued_at: string or null`

    RFC 3339 timestamp of when the member's badge for the course was issued; null while the member has no badge.

    format: date-time

  - `course_id: string`

    ID of the course (`acco_` prefix).

  - `course_title: string or null`

    The course's current title, in English; null when the course is no longer offered to the organization.

  - `created_at: string`

    RFC 3339 timestamp of when the member first enrolled.

    format: date-time

  - `status: BetaAcademyEnrollmentStatus`

    How far the member got. Treat a `type` that you do not recognize as not completed.

    - `BetaAcademyEnrollmentEnrolledStatus object`

      The member has enrolled.

      - `type: "enrolled"`

        default: enrolled

    - `BetaAcademyEnrollmentInProgressStatus object`

      The member has started a lesson.

      - `type: "in_progress"`

        default: in_progress

    - `BetaAcademyEnrollmentCompletedStatus object`

      The member has completed the course.

      - `type: "completed"`

        default: completed

      - `completed_at: string or null`

        RFC 3339 timestamp of when the member completed the course; null when the date is not known.

        format: date-time

    - `BetaAcademyEnrollmentWithdrawnStatus object`

      The member has withdrawn from the course.

      - `type: "withdrawn"`

        default: withdrawn

  - `updated_at: string`

    RFC 3339 timestamp of the latest of: when Claude Academy recorded the enrollment, the last change to `status` or `badge_issued_at`, and when the member moved the enrollment to this organization.

    format: date-time

- `next_page: string or null`

  Token to provide in as `page` in the subsequent request to retrieve the next page of data.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/academy/enrollments \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "acen_01HXYZABCDEFGH",
      "actor": {
        "email_address": "user@example.com",
        "type": "user_actor",
        "user_id": "user_01WxYzAbCdEfGhJkMnPqRsTu"
      },
      "badge_issued_at": "2026-12-08T18:04:10Z",
      "course_id": "acco_tk9do23ky8ac",
      "course_title": "Claude Code 101",
      "created_at": "2026-12-03T16:20:00Z",
      "status": {
        "type": "enrolled"
      },
      "type": "academy_enrollment",
      "updated_at": "2026-12-08T18:04:10Z"
    }
  ],
  "next_page": "next_page"
}
```

## Domain types

### Beta Academy Enrollment

- `BetaAcademyEnrollment object`

  One member's record in one Claude Academy course.

  - `type: "academy_enrollment"`

    default: academy_enrollment

  - `id: string`

    Tagged ID of the enrollment (`acen_` prefix).

  - `actor: BetaAcademyEnrollmentActor`

    The member whose enrollment this is. Check `type` before reading the other fields, because other types can be added.

    - `BetaAcademyEnrollmentUserActor object`

      The member whose enrollment this is.

      - `type: "user_actor"`

        default: user_actor

      - `email_address: string or null`

        The member's email address; null if they have no verified one.

      - `user_id: string`

        Tagged ID of the user (`user_` prefix).

  - `badge_issued_at: string or null`

    RFC 3339 timestamp of when the member's badge for the course was issued; null while the member has no badge.

    format: date-time

  - `course_id: string`

    ID of the course (`acco_` prefix).

  - `course_title: string or null`

    The course's current title, in English; null when the course is no longer offered to the organization.

  - `created_at: string`

    RFC 3339 timestamp of when the member first enrolled.

    format: date-time

  - `status: BetaAcademyEnrollmentStatus`

    How far the member got. Treat a `type` that you do not recognize as not completed.

    - `BetaAcademyEnrollmentEnrolledStatus object`

      The member has enrolled.

      - `type: "enrolled"`

        default: enrolled

    - `BetaAcademyEnrollmentInProgressStatus object`

      The member has started a lesson.

      - `type: "in_progress"`

        default: in_progress

    - `BetaAcademyEnrollmentCompletedStatus object`

      The member has completed the course.

      - `type: "completed"`

        default: completed

      - `completed_at: string or null`

        RFC 3339 timestamp of when the member completed the course; null when the date is not known.

        format: date-time

    - `BetaAcademyEnrollmentWithdrawnStatus object`

      The member has withdrawn from the course.

      - `type: "withdrawn"`

        default: withdrawn

  - `updated_at: string`

    RFC 3339 timestamp of the latest of: when Claude Academy recorded the enrollment, the last change to `status` or `badge_issued_at`, and when the member moved the enrollment to this organization.

    format: date-time

### Beta Academy Enrollment Actor

- `BetaAcademyEnrollmentActor = BetaAcademyEnrollmentUserActor`

  - `BetaAcademyEnrollmentUserActor object`

    The member whose enrollment this is.

    - `type: "user_actor"`

      default: user_actor

    - `email_address: string or null`

      The member's email address; null if they have no verified one.

    - `user_id: string`

      Tagged ID of the user (`user_` prefix).

### Beta Academy Enrollment Completed Status

- `BetaAcademyEnrollmentCompletedStatus object`

  The member has completed the course.

  - `type: "completed"`

    default: completed

  - `completed_at: string or null`

    RFC 3339 timestamp of when the member completed the course; null when the date is not known.

    format: date-time

### Beta Academy Enrollment Enrolled Status

- `BetaAcademyEnrollmentEnrolledStatus object`

  The member has enrolled.

  - `type: "enrolled"`

    default: enrolled

### Beta Academy Enrollment In Progress Status

- `BetaAcademyEnrollmentInProgressStatus object`

  The member has started a lesson.

  - `type: "in_progress"`

    default: in_progress

### Beta Academy Enrollment Status

- `BetaAcademyEnrollmentStatus = BetaAcademyEnrollmentEnrolledStatus or BetaAcademyEnrollmentInProgressStatus or BetaAcademyEnrollmentCompletedStatus or BetaAcademyEnrollmentWithdrawnStatus`

  - `BetaAcademyEnrollmentEnrolledStatus object`

    The member has enrolled.

    - `type: "enrolled"`

      default: enrolled

  - `BetaAcademyEnrollmentInProgressStatus object`

    The member has started a lesson.

    - `type: "in_progress"`

      default: in_progress

  - `BetaAcademyEnrollmentCompletedStatus object`

    The member has completed the course.

    - `type: "completed"`

      default: completed

    - `completed_at: string or null`

      RFC 3339 timestamp of when the member completed the course; null when the date is not known.

      format: date-time

  - `BetaAcademyEnrollmentWithdrawnStatus object`

    The member has withdrawn from the course.

    - `type: "withdrawn"`

      default: withdrawn

### Beta Academy Enrollment User Actor

- `BetaAcademyEnrollmentUserActor object`

  The member whose enrollment this is.

  - `type: "user_actor"`

    default: user_actor

  - `email_address: string or null`

    The member's email address; null if they have no verified one.

  - `user_id: string`

    Tagged ID of the user (`user_` prefix).

### Beta Academy Enrollment Withdrawn Status

- `BetaAcademyEnrollmentWithdrawnStatus object`

  The member has withdrawn from the course.

  - `type: "withdrawn"`

    default: withdrawn
