---
title: List remote sessions
url: https://platform.claude.com/docs/en/api/compliance/apps/sessions/remote/list
---

# List remote sessions

**GET** `/v1/compliance/apps/sessions/remote`

List remote sessions (Cowork sessions that run in Anthropic-managed
cloud environments) across the organizations the key may read.

Each entry carries session metadata only; retrieve a session's
transcript from the messages endpoint. By default the list spans every
such organization; pass up to 500 `organization_ids[]` values to
narrow it. Pass 1 to 10 `user_ids[]` values to scope the
list to specific users: that filter matches the session's owning user,
so agent-owned sessions are excluded whenever it is set. Bound results
in time with the `created_at` range parameters (`created_at.gte`,
`created_at.gt`, `created_at.lt`, `created_at.lte`; RFC 3339). To list
the sessions with transcript activity since a time, use
`order_by=updated_at` with `updated_at.gte` or `updated_at.gt`.

Results are sorted newest first by `created_at`, or, with
`order_by=updated_at`, least recently active first, with at most `limit`
sessions per page (default 100, maximum 500). Pagination is
forward-only: pass the response's `next_page` value back as `page` to
retrieve the next page, and stop when `next_page` is null.

Returns 403 with the `error_code` `organization_compliance_restricted` in
`error.details` when an organization the request covers, or the key's own
organization, has compliance settings that do not allow its remote
sessions to be listed through the Compliance API. No sessions are
returned, and the error does not say which organization it is.

## Query parameters

- `created_at: optional object`

  - `gt: optional string`

    Filter remote sessions created after this time (RFC 3339 format). See `created_at.gte` for polling advice.

    format: date-time

  - `gte: optional string`

    Filter remote sessions created at or after this time (RFC 3339 format). A session can join the list some time after its `created_at`, behind sessions already returned, so when polling, start each window well before the previous poll began and deduplicate by `id`. An overlap does not cover every such session; omit the time filters to list those too.

    format: date-time

  - `lt: optional string`

    Filter remote sessions created before this time (RFC 3339 format)

    format: date-time

  - `lte: optional string`

    Filter remote sessions created at or before this time (RFC 3339 format)

    format: date-time

- `limit: optional number`

  Maximum results (default: 100, max: 500)

  default: 100, minimum: 1, maximum: 500

- `order_by: optional "created_at" or "updated_at"`

  Sort key. `created_at` (default) lists the newest sessions first. `updated_at` lists the least recently active first. It requires `updated_at.gte` or `updated_at.gt` on every page, within the last 30 days on the first, and allows no other filter except `organization_ids[]`.

  default: created_at

  - `"created_at"`

  - `"updated_at"`

- `"organization_ids[]": optional array of string`

  Filter to specific child organization identifiers. Omit to enumerate every child organization the key may read.

  maxItems: 500

- `page: optional string`

  Opaque pagination token from a previous response's `next_page` field. Pass this to retrieve the next page of results. Clients should treat this value as an opaque string and not attempt to parse or interpret its contents, as the format may change without notice.

- `"project_ids[]": optional array of string`

  Filter to the sessions of up to 10 projects. Takes only the ID of a project whose `is_coordinated` is true; any other project's ID is a 400. Also a 400 when the projects hold more than 5,000 sessions between them. Requires exactly one organization; cannot be combined with `user_ids[]`.

  maxItems: 10

- `updated_at: optional object`

  - `gt: optional string`

    Filter to sessions with transcript activity after this time, or shortly before it (RFC 3339 format). Requires `order_by=updated_at`.

    format: date-time

  - `gte: optional string`

    Filter to sessions with transcript activity at or after this time, or shortly before it (RFC 3339 format). Requires `order_by=updated_at`.

    format: date-time

- `"user_ids[]": optional array of string`

  Filter to sessions owned by specific users (max 10 per request). Agent-owned sessions are excluded when this filter is set.

  maxItems: 10

## Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

## Returns

- `data: array of object`

  - `id: string`

    Remote session identifier

  - `agent_id: string or null`

    Identifier of the automated agent that owns the session. Null for user-owned sessions. At most one of `user` and `agent_id` is set.

  - `claude_project_id: string or null`

    ID of the project the session is bound to, as the projects endpoints return it. Null when the session has no project binding.

  - `created_at: string`

    When the session was created (RFC 3339, UTC)

    format: date-time

  - `organization_uuid: string`

    UUID of the organization the session belongs to

  - `product_surface: string or null`

    The Claude product the session was created from. Currently `cowork_remote`, for Cowork sessions started on claude.ai web or mobile, `claude_tag`, for Claude Tag sessions started in Slack, `claude_in_slack_legacy`, for sessions of the earlier Claude in Slack app, and `claude_projects`, for the sessions of a project whose `is_coordinated` is true. More values will appear as other surfaces launch, so treat any unrecognized value as an unclassified surface rather than an error. Null for sessions created before this field was recorded, for surfaces that do not stamp it, and for unrecognized tag values.

  - `scheduled_task_id: string or null`

    ID of the scheduled task whose run started the session, prefixed `trig_`. The task may no longer exist. Null when no task is recorded, even if a task started or ran in the session.

  - `scheduled_task_trigger: "api" or "github_event" or "on_demand" or "scheduled" or null`

    What started the scheduled task's run that created the session: its schedule (`scheduled`), a GitHub event (`github_event`), a call to the task's endpoint (`api`) or a request to run it now (`on_demand`). More values may be added. Set only on sessions returned as the user's chat. Null when not known, and always on the list endpoint.

    - `"api"`

    - `"github_event"`

    - `"on_demand"`

    - `"scheduled"`

  - `slack: object or null`

    A Claude Tag session's Slack conversation: the thread, channel or direct message that the session serves now, or null while that is a thread with no first message yet; otherwise the most recent thread that it served; otherwise the whole channel that it was created for. A whole direct message is not named once its session stops serving it. Null for a session whose `product_surface` is not `claude_tag`, for every session while the list is not narrowed to the products that it serves, and where no conversation is recorded, so null does not show that the session served none. It can change, or become null, while the session exists, and that alone does not move `updated_at`. Always null on the messages endpoint.

    - `channel_id: string`

      Slack's identifier of the channel, e.g. `C0456EFGH`, or of the direct message, e.g. `D0789JKLM`.

    - `thread_id: string or null`

      Slack's identifier of the thread: the `ts` of its first message, e.g. `1700000000.000100`, which Slack and the Activity Feed name `thread_ts`. It is unique only within `channel_id`. Null when the conversation is a whole channel or direct message.

    - `workspace_id: string or null`

      Slack's identifier of the workspace, e.g. `T0123ABCD`, or of the Slack Enterprise Grid, e.g. `E0123ABCD`, where the conversation is recorded under the Grid and not one of its workspaces. Some older workspace identifiers also begin with `E`. Null when neither is recorded.

  - `started_by_user: object or null`

    The user who initiated an agent-owned session (for example, by mentioning Claude in Slack or via a scheduled trigger). Null for user-owned sessions — where the session's `user` started it — and for agent sessions with no human initiator. For initiators no longer a member of an organization the key may read, the object is populated with `email_address` null.

    - `id: string`

      User identifier

    - `email_address: string or null`

      User's email address. Null when the user is no longer a member of an organization the key may read — `id` remains set so attribution is preserved. The messages endpoint does not resolve email addresses; this field is always null there.

  - `status: string`

    Session lifecycle state. One of `active`, `paused`, `archived`, or `failed` — the lifecycle states the owning product surface exposes — plus `pending`, a brief transient state that resolves before any transcript content exists. The list endpoint includes `pending`; the messages endpoint returns 404 for it. Deleted sessions are not returned on either endpoint. Treat unrecognized values as an unknown state rather than an error.

  - `tags: map[string]`

    The tags set on the session itself, as each tag key's text mapped to its value's text. Empty when the session has no tags, while it is in a project, or when its tags aren't served. It can also be empty for a session stored under a customer-managed key, or if the organization's data is kept for a limited time, so empty doesn't always mean that the session has no tags.

  - `updated_at: string`

    When the session was last modified (RFC 3339, UTC)

    format: date-time

  - `user: object or null`

    The user who owns the session. Null for sessions owned by an automated agent rather than a user. At most one of `user` and `agent_id` is set. For users no longer a member of an organization the key may read, the object is populated with `email_address` null.

    - `id: string`

      User identifier

    - `email_address: string or null`

      User's email address. Null when the user is no longer a member of an organization the key may read — `id` remains set so attribution is preserved. The messages endpoint does not resolve email addresses; this field is always null there.

- `next_page: string or null`

  Opaque page token; pass as `page` to retrieve the next page. Null when no rows exist after this page. Treat this value as opaque; do not parse or store it long-term, as the format may change without notice.

## Example

```bash
curl https://api.anthropic.com/v1/compliance/apps/sessions/remote \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

### Response (200)

```json
{
  "data": [
    {
      "id": "cse_01A0000000000000000000000",
      "organization_uuid": "00000000-0000-0000-0000-000000000000",
      "user": {
        "id": "user_01A0000000000000000000000",
        "email_address": "user@example.com"
      },
      "status": "active",
      "created_at": "2026-01-02T03:04:05.000000Z",
      "updated_at": "2026-01-02T03:04:05.000000Z",
      "product_surface": "cowork_remote",
      "claude_project_id": "claude_proj_01Nm7PqRsTuVwXyZaBcDeFgH",
      "scheduled_task_id": "trig_01A0000000000000000000000"
    }
  ],
  "next_page": "page_AAE..."
}
```
