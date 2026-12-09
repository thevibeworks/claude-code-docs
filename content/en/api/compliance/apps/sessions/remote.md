---
title: Remote
url: https://platform.claude.com/docs/en/api/compliance/apps/sessions/remote
---

# Remote

## List remote sessions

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

### Query parameters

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

### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

### Returns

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

    The Claude product the session was created from. Currently `cowork_remote`, for Cowork sessions started on claude.ai web or mobile, `claude_tag`, for Claude Tag sessions started in Slack, and `claude_projects`, for the sessions of a project whose `is_coordinated` is true. More values will appear as other surfaces launch, so treat any unrecognized value as an unclassified surface rather than an error. Null for sessions created before this field was recorded, for surfaces that do not stamp it, and for unrecognized tag values.

  - `scheduled_task_id: string or null`

    ID of the scheduled task whose run started the session, prefixed `trig_`. The task may no longer exist. Null when no task is recorded, even if a task started or ran in the session.

  - `started_by_user: object or null`

    The user who initiated an agent-owned session (for example, by mentioning Claude in Slack or via a scheduled trigger). Null for user-owned sessions — where the session's `user` started it — and for agent sessions with no human initiator. For initiators no longer a member of an organization the key may read, the object is populated with `email_address` null.

    - `id: string`

      User identifier

    - `email_address: string or null`

      User's email address. Null when the user is no longer a member of an organization the key may read — `id` remains set so attribution is preserved. The messages endpoint does not resolve email addresses; this field is always null there.

  - `status: string`

    Session lifecycle state. One of `active`, `paused`, `archived`, or `failed` — the lifecycle states the owning product surface exposes — plus `pending`, a brief transient state that resolves before any transcript content exists. The list endpoint includes `pending`; the messages endpoint returns 404 for it. Deleted sessions are not returned on either endpoint. Treat unrecognized values as an unknown state rather than an error.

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

### Example

```bash
curl https://api.anthropic.com/v1/compliance/apps/sessions/remote \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

#### Response (200)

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

## Domain types

### Remote List Response

- `RemoteListResponse object`

  Metadata for one remote session, as returned in the list response
  and in the messages response's `session` field.

  Carries session attributes only, not transcript content. Use the
  messages endpoint to retrieve a session's transcript.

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

    The Claude product the session was created from. Currently `cowork_remote`, for Cowork sessions started on claude.ai web or mobile, `claude_tag`, for Claude Tag sessions started in Slack, and `claude_projects`, for the sessions of a project whose `is_coordinated` is true. More values will appear as other surfaces launch, so treat any unrecognized value as an unclassified surface rather than an error. Null for sessions created before this field was recorded, for surfaces that do not stamp it, and for unrecognized tag values.

  - `scheduled_task_id: string or null`

    ID of the scheduled task whose run started the session, prefixed `trig_`. The task may no longer exist. Null when no task is recorded, even if a task started or ran in the session.

  - `started_by_user: object or null`

    The user who initiated an agent-owned session (for example, by mentioning Claude in Slack or via a scheduled trigger). Null for user-owned sessions — where the session's `user` started it — and for agent sessions with no human initiator. For initiators no longer a member of an organization the key may read, the object is populated with `email_address` null.

    - `id: string`

      User identifier

    - `email_address: string or null`

      User's email address. Null when the user is no longer a member of an organization the key may read — `id` remains set so attribution is preserved. The messages endpoint does not resolve email addresses; this field is always null there.

  - `status: string`

    Session lifecycle state. One of `active`, `paused`, `archived`, or `failed` — the lifecycle states the owning product surface exposes — plus `pending`, a brief transient state that resolves before any transcript content exists. The list endpoint includes `pending`; the messages endpoint returns 404 for it. Deleted sessions are not returned on either endpoint. Treat unrecognized values as an unknown state rather than an error.

  - `updated_at: string`

    When the session was last modified (RFC 3339, UTC)

    format: date-time

  - `user: object or null`

    The user who owns the session. Null for sessions owned by an automated agent rather than a user. At most one of `user` and `agent_id` is set. For users no longer a member of an organization the key may read, the object is populated with `email_address` null.

    - `id: string`

      User identifier

    - `email_address: string or null`

      User's email address. Null when the user is no longer a member of an organization the key may read — `id` remains set so attribution is preserved. The messages endpoint does not resolve email addresses; this field is always null there.

## Remote › Messages

### Retrieve remote session messages

**GET** `/v1/compliance/apps/sessions/remote/{claude_remote_session_id}/messages`

Retrieve one remote session's transcript: user prompts, assistant
responses, and tool calls and results. Thinking blocks and images are
not included. Some notes for the assistant that Claude's apps add to a user's
message, without showing them to the user, are withheld: such a `text` block
is returned empty with `added_as_context: true`. Other added text is returned
in full.

Messages are returned oldest first by default; pass `order=desc` to
reverse. Pagination uses the same `page`/`next_page` scheme as the
list endpoint, with at most `limit` messages per page (default 100,
maximum 1000); keep paginating until `next_page` is null.
`tool_use_input_max_bytes` and `tool_result_max_bytes` cap how many
bytes of each tool-use input and each tool-result text item are
returned; a block shortened by either cap carries `truncated: true`.

The response embeds the session's metadata under `session` alongside
the paginated `data` array. On this endpoint `session.user.email_address`
and `session.started_by_user` are always null; read them from the list
endpoint instead.

Returns 404 while the session is still `pending`, for deleted sessions,
and for sessions outside the organizations the key may read. A
malformed session identifier returns 400.

Returns 403 with the `error_code` `organization_compliance_restricted` in
`error.details` when the session's organization, or the key's own
organization, has compliance settings that do not allow its remote
sessions to be read through the Compliance API. A retry does not help
until those settings change.

#### Path parameters

- `claude_remote_session_id: string`

  The remote session identifier (`cse_...`) to retrieve

#### Query parameters

- `limit: optional number`

  Maximum results (default: 100, max: 1000)

  default: 100, minimum: 1, maximum: 1000

- `order: optional "asc" or "desc"`

  Sort direction. `asc` (oldest-first) or `desc`.

  default: asc

  - `"asc"`

  - `"desc"`

- `page: optional string`

  Opaque pagination token from a previous response's `next_page` field. Pass this to retrieve the next page of results. Clients should treat this value as an opaque string and not attempt to parse or interpret its contents, as the format may change without notice.

- `tool_result_max_bytes: optional number`

  Truncate each text item inside a tool result to at most this many bytes (cut on a code-point boundary). Pass `-1` to request the server maximum. `0` is not a valid value.

  default: 10000, minimum: -1, maximum: 2147483647

- `tool_use_input_max_bytes: optional number`

  Truncate each tool-use input to at most this many bytes (cut on a code-point boundary so the result is valid UTF-8). Pass `-1` to request the server maximum. `0` is not a valid value.

  default: 10000, minimum: -1, maximum: 2147483647

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

- `data: array of object`

  Transcript turns for this page, ordered by transcript position. `created_at` is a commit timestamp and may tie or invert under concurrent writes; do not re-sort by it.

  - `id: string`

    Unique identifier for the message, e.g. `csev_abc123`

  - `content: array of Text or ToolUse or ToolResult`

    Content blocks within the message

    - `Text object`

      Text content block.

      - `type: "text"`

        default: text

      - `added_as_context: boolean`

        True when the server recognized this text block, by its exact wording, as a note that a Claude app adds to a user's message for the assistant, and withheld it: `text` is then empty. The match is on the text alone, so it does not prove that an app wrote the block. False does not mean that the user typed the text: other added text, including some of the apps' notes, is exported in full. Always false on assistant messages.

        default: false

      - `text: string`

        Text content from the user or the assistant. Empty when the text is withheld: see `added_as_context`.

      - `truncated: boolean`

        True when `text` exceeded the server-defined maximum (approximately 1 MiB) and was shortened, or is Claude Code's placeholder for content too large to store.

        default: false

    - `ToolUse object`

      Tool invocation requested by the assistant.

      - `type: "tool_use"`

        default: tool_use

      - `id: string or null`

        Tool-use ID, e.g. 'toolu_01AbC...'

      - `input: string`

        Arguments passed to the tool, as a JSON-encoded string. May be shortened — see the `truncated` field

      - `name: string`

        Name of the tool invoked

      - `truncated: boolean`

        True when `input` was shortened. Pass `tool_use_input_max_bytes=-1` to request full content, subject to the server-side maximum.

        default: false

    - `ToolResult object`

      Result returned by a tool invocation.

      - `type: "tool_result"`

        default: tool_result

      - `content: array of object`

        Text content returned by the tool. Non-text item types are omitted.

        - `type: "text"`

          default: text

        - `text: string`

          Text returned by the tool

      - `is_error: boolean`

        True when the tool reported an error

      - `name: string`

        Name of the tool that produced this result

      - `tool_use_id: string or null`

        ID of the tool_use block this result responds to

      - `truncated: boolean`

        True when one or more text items in `content` were shortened, or `content` is Claude Code's placeholder for content too large to store. Pass `tool_result_max_bytes=-1` to request the full content of shortened items, subject to the server-side maximum.

        default: false

  - `content_unavailable: boolean`

    True when the stored content could not be returned — it could not be decrypted, or it exceeded the server's per-event size bound. `content` is empty in that case; this distinguishes 'no content' from 'content withheld'. Also true on an entry that is not a message and stands in for stored records this endpoint does not return.

    default: false

  - `created_at: string`

    When the message was recorded (RFC 3339, UTC)

    format: date-time

  - `delivery: PollEvent or SessionNotice or QueuedNotification or Unknown or null`

    Set on a message the session received outside its own turns, except as noted below; null on every other entry. This is the attribution for a delivered message: key on these fields, not on the message's first text line, which is written for people reading the transcript. An entry that holds several events has one text block per event; `delivery` describes the first event that names a sender. A delivered message whose content is withheld for size keeps its `delivery`. If its content could not be read, a `poll_event` has `delivery` null; other types carry only `type`, with every other field null, or, if stored before 2026-08-17 UTC, may have `delivery` null. Every value was recorded by the server when it delivered the message, never taken from the message text. More types may be added; treat a `type` you do not recognize as `unknown`.

    - `PollEvent object`

      An event delivered to the session, with or without a Poll tool call: another
      person's Slack message, another bot's post, a wake-up, or an event from a
      source the session subscribed to.

      - `type: "poll_event"`

        default: poll_event

      - `authority: "human_other" or "human_principal" or "peer_agent" or "world_event" or null`

        How the session treats the event, as the server classed it. It does not say who sent the event: a Claude session's Slack post is `world_event`. The values are `human_principal` (a person the server trusts to direct the session on its user's behalf), `human_other` (a person not treated as directing the session for this event), `peer_agent` (treated as another agent) and `world_event` (treated as something the session observed rather than was sent). Null when the server recorded none, or a class this version of the API does not list.

        - `"human_other"`

        - `"human_principal"`

        - `"peer_agent"`

        - `"world_event"`

      - `event_kind: string or null`

        What kind of event was delivered, for example `slack_message`.

      - `sender: SlackUser or SlackBot or SubscribedSource or 2 more or null`

        Who sent the event. Null when the server recorded no single sender: for example a wake-up, reactions from several people, or some bot posts.

        - `SlackUser object`

          A Slack user account: usually a person, though an app's bot user has one too.
          On an edit or deletion, it is the message's author.

          - `type: "slack_user"`

            default: slack_user

          - `user_id: string`

            The account's Slack user ID.

        - `SlackBot object`

          A bot on Slack.

          - `type: "slack_bot"`

            default: slack_bot

          - `bot_id: string`

            Its Slack ID.

        - `SubscribedSource object`

          A source the session subscribed to.

          - `type: "subscribed_source"`

            default: subscribed_source

          - `name: string`

            The source's name.

        - `Server object`

          The server itself sent the event.

          - `type: "server"`

            default: server

        - `Unknown object`

          A sender this version of the API does not describe yet.

          - `type: "unknown"`

            default: unknown

      - `sent_at: string or null`

        When the event was sent (RFC 3339, as the server recorded it): when the Slack message was posted, or when an event from a subscribed source was delivered. Null when the server recorded no time.

    - `SessionNotice object`

      A notice from another remote session or from the server.

      - `type: "session_notice"`

        default: session_notice

      - `notice_class: string or null`

        What kind of notice it is, for example `session_message`.

      - `sender_session_id: string or null`

        The sending remote session's identifier, prefixed `cse_`. Null when the server recorded no sender or the recorded sender is not a session identifier.

    - `QueuedNotification object`

      A notification placed in the session's notification queue, such as a
      pull-request comment, whether or not the session has read it.

      - `type: "queued_notification"`

        default: queued_notification

      - `origin: string or null`

        Where the notification came from, for example `github_webhook`.

      - `queued_at: string or null`

        When the notification was queued (RFC 3339, as the server recorded it). Null when the server recorded no time.

    - `Unknown object`

      A message delivered in a way this version of the API does not describe yet.

      - `type: "unknown"`

        default: unknown

  - `role: "assistant" or "user"`

    Message role (`user` or `assistant`)

    - `"assistant"`

    - `"user"`

  - `sent_by_user_id: string or null`

    Identifier of the human account that sent this turn on an agent-owned session. Often null on user-owned sessions, and null there does not mean that the session's `user` sent the turn. Can also be null on an agent-owned session, where several people may take part, when the turn cannot be attributed to one human account (for example, no sender was recorded).

- `next_page: string or null`

  Opaque page token; pass as `page` to retrieve the next page. Null when no rows exist after this page. Treat this value as opaque; do not parse or store it long-term, as the format may change without notice.

- `session: object`

  Session metadata. `started_by_user`, `user.email_address`, and `claude_project_id` are always null on this endpoint; the messages endpoint resolves neither email addresses nor project bindings.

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

    The Claude product the session was created from. Currently `cowork_remote`, for Cowork sessions started on claude.ai web or mobile, `claude_tag`, for Claude Tag sessions started in Slack, and `claude_projects`, for the sessions of a project whose `is_coordinated` is true. More values will appear as other surfaces launch, so treat any unrecognized value as an unclassified surface rather than an error. Null for sessions created before this field was recorded, for surfaces that do not stamp it, and for unrecognized tag values.

  - `scheduled_task_id: string or null`

    ID of the scheduled task whose run started the session, prefixed `trig_`. The task may no longer exist. Null when no task is recorded, even if a task started or ran in the session.

  - `started_by_user: object or null`

    The user who initiated an agent-owned session (for example, by mentioning Claude in Slack or via a scheduled trigger). Null for user-owned sessions — where the session's `user` started it — and for agent sessions with no human initiator. For initiators no longer a member of an organization the key may read, the object is populated with `email_address` null.

    - `id: string`

      User identifier

    - `email_address: string or null`

      User's email address. Null when the user is no longer a member of an organization the key may read — `id` remains set so attribution is preserved. The messages endpoint does not resolve email addresses; this field is always null there.

  - `status: string`

    Session lifecycle state. One of `active`, `paused`, `archived`, or `failed` — the lifecycle states the owning product surface exposes — plus `pending`, a brief transient state that resolves before any transcript content exists. The list endpoint includes `pending`; the messages endpoint returns 404 for it. Deleted sessions are not returned on either endpoint. Treat unrecognized values as an unknown state rather than an error.

  - `updated_at: string`

    When the session was last modified (RFC 3339, UTC)

    format: date-time

  - `user: object or null`

    The user who owns the session. Null for sessions owned by an automated agent rather than a user. At most one of `user` and `agent_id` is set. For users no longer a member of an organization the key may read, the object is populated with `email_address` null.

    - `id: string`

      User identifier

    - `email_address: string or null`

      User's email address. Null when the user is no longer a member of an organization the key may read — `id` remains set so attribution is preserved. The messages endpoint does not resolve email addresses; this field is always null there.

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/apps/sessions/remote/$CLAUDE_REMOTE_SESSION_ID/messages \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

```json
{
  "data": [
    {
      "id": "id",
      "content": [
        {
          "added_as_context": true,
          "text": "text",
          "truncated": true,
          "type": "text"
        }
      ],
      "content_unavailable": true,
      "created_at": "2019-12-27T18:11:19.117Z",
      "delivery": {
        "authority": "human_other",
        "event_kind": "event_kind",
        "sender": {
          "type": "slack_user",
          "user_id": "user_id"
        },
        "sent_at": "sent_at",
        "type": "poll_event"
      },
      "role": "assistant",
      "sent_by_user_id": "sent_by_user_id"
    }
  ],
  "next_page": "next_page",
  "session": {
    "id": "id",
    "agent_id": "agent_id",
    "claude_project_id": "claude_project_id",
    "created_at": "2019-12-27T18:11:19.117Z",
    "organization_uuid": "organization_uuid",
    "product_surface": "product_surface",
    "scheduled_task_id": "scheduled_task_id",
    "started_by_user": {
      "id": "id",
      "email_address": "email_address"
    },
    "status": "status",
    "updated_at": "2019-12-27T18:11:19.117Z",
    "user": {
      "id": "id",
      "email_address": "email_address"
    }
  }
}
```
