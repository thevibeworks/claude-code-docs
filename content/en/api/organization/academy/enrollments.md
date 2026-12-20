---
title: Enrollments
url: https://platform.claude.com/docs/en/api/organization/academy/enrollments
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

### Returns

- `data: array of AcademyEnrollment`

  - `type: "academy_enrollment"`

    default: academy_enrollment

  - `id: string`

    Tagged ID of the enrollment (`acen_` prefix).

  - `actor: AcademyEnrollmentActor`

    The member whose enrollment this is. Check `type` before reading the other fields, because other types can be added.

    - `AcademyEnrollmentUserActor object`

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

  - `status: AcademyEnrollmentStatus`

    How far the member got. Treat a `type` that you do not recognize as not completed.

    - `AcademyEnrollmentEnrolledStatus object`

      The member has enrolled.

      - `type: "enrolled"`

        default: enrolled

    - `AcademyEnrollmentInProgressStatus object`

      The member has started a lesson.

      - `type: "in_progress"`

        default: in_progress

    - `AcademyEnrollmentCompletedStatus object`

      The member has completed the course.

      - `type: "completed"`

        default: completed

      - `completed_at: string or null`

        RFC 3339 timestamp of when the member completed the course; null when the date is not known.

        format: date-time

    - `AcademyEnrollmentWithdrawnStatus object`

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

### Academy Enrollment

- `AcademyEnrollment object`

  One member's record in one Claude Academy course.

  - `type: "academy_enrollment"`

    default: academy_enrollment

  - `id: string`

    Tagged ID of the enrollment (`acen_` prefix).

  - `actor: AcademyEnrollmentActor`

    The member whose enrollment this is. Check `type` before reading the other fields, because other types can be added.

    - `AcademyEnrollmentUserActor object`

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

  - `status: AcademyEnrollmentStatus`

    How far the member got. Treat a `type` that you do not recognize as not completed.

    - `AcademyEnrollmentEnrolledStatus object`

      The member has enrolled.

      - `type: "enrolled"`

        default: enrolled

    - `AcademyEnrollmentInProgressStatus object`

      The member has started a lesson.

      - `type: "in_progress"`

        default: in_progress

    - `AcademyEnrollmentCompletedStatus object`

      The member has completed the course.

      - `type: "completed"`

        default: completed

      - `completed_at: string or null`

        RFC 3339 timestamp of when the member completed the course; null when the date is not known.

        format: date-time

    - `AcademyEnrollmentWithdrawnStatus object`

      The member has withdrawn from the course.

      - `type: "withdrawn"`

        default: withdrawn

  - `updated_at: string`

    RFC 3339 timestamp of the latest of: when Claude Academy recorded the enrollment, the last change to `status` or `badge_issued_at`, and when the member moved the enrollment to this organization.

    format: date-time

### Academy Enrollment Actor

- `AcademyEnrollmentActor = AcademyEnrollmentUserActor`

  - `AcademyEnrollmentUserActor object`

    The member whose enrollment this is.

    - `type: "user_actor"`

      default: user_actor

    - `email_address: string or null`

      The member's email address; null if they have no verified one.

    - `user_id: string`

      Tagged ID of the user (`user_` prefix).

### Academy Enrollment Completed Status

- `AcademyEnrollmentCompletedStatus object`

  The member has completed the course.

  - `type: "completed"`

    default: completed

  - `completed_at: string or null`

    RFC 3339 timestamp of when the member completed the course; null when the date is not known.

    format: date-time

### Academy Enrollment Enrolled Status

- `AcademyEnrollmentEnrolledStatus object`

  The member has enrolled.

  - `type: "enrolled"`

    default: enrolled

### Academy Enrollment In Progress Status

- `AcademyEnrollmentInProgressStatus object`

  The member has started a lesson.

  - `type: "in_progress"`

    default: in_progress

### Academy Enrollment Status

- `AcademyEnrollmentStatus = AcademyEnrollmentEnrolledStatus or AcademyEnrollmentInProgressStatus or AcademyEnrollmentCompletedStatus or AcademyEnrollmentWithdrawnStatus`

  - `AcademyEnrollmentEnrolledStatus object`

    The member has enrolled.

    - `type: "enrolled"`

      default: enrolled

  - `AcademyEnrollmentInProgressStatus object`

    The member has started a lesson.

    - `type: "in_progress"`

      default: in_progress

  - `AcademyEnrollmentCompletedStatus object`

    The member has completed the course.

    - `type: "completed"`

      default: completed

    - `completed_at: string or null`

      RFC 3339 timestamp of when the member completed the course; null when the date is not known.

      format: date-time

  - `AcademyEnrollmentWithdrawnStatus object`

    The member has withdrawn from the course.

    - `type: "withdrawn"`

      default: withdrawn

### Academy Enrollment User Actor

- `AcademyEnrollmentUserActor object`

  The member whose enrollment this is.

  - `type: "user_actor"`

    default: user_actor

  - `email_address: string or null`

    The member's email address; null if they have no verified one.

  - `user_id: string`

    Tagged ID of the user (`user_` prefix).

### Academy Enrollment Withdrawn Status

- `AcademyEnrollmentWithdrawnStatus object`

  The member has withdrawn from the course.

  - `type: "withdrawn"`

    default: withdrawn
