---
title: Sessions
url: https://platform.claude.com/docs/en/api/compliance/apps/sessions
---

# Sessions

## Sessions › Local

### List local sessions

**GET** `/v1/compliance/apps/sessions/local`

List local sessions across the organizations the key may read.

Results are ordered by `created_at` descending. Pagination is
forward-only via `next_page`; there is no reverse cursor.

#### Query parameters

- `created_at: optional object`

  - `gt: optional string`

    Only return sessions whose first inference call is strictly after this time (RFC 3339; a UTC offset is required).

    format: date-time

  - `gte: optional string`

    Only return sessions whose first inference call is at or after this time (RFC 3339; a UTC offset is required).

    format: date-time

  - `lt: optional string`

    Only return sessions whose first inference call is strictly before this time (RFC 3339; a UTC offset is required).

    format: date-time

  - `lte: optional string`

    Only return sessions whose first inference call is at or before this time (RFC 3339; a UTC offset is required).

    format: date-time

- `limit: optional number`

  Maximum results (default: 100, max: 500)

  default: 100, minimum: 1, maximum: 500

- `page: optional string`

  Opaque pagination token from a previous response's `next_page` field. Pass this to retrieve the next page of results. Clients should treat this value as an opaque string and not attempt to parse or interpret its contents, as the format may change without notice.

- `updated_at: optional object`

  - `gte: optional string`

    Only return sessions whose last inference call is at or after this time (RFC 3339; a UTC offset is required). Combines with the `created_at` filters and does not change the ordering or pagination. Use it to poll for sessions that have been active since a previous pass — a session that becomes active later can only enter the result, never leave it.

    format: date-time

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

- `data: array of object`

  Page of local sessions, ordered by `created_at` descending; ties are broken by a fixed server-side order. `updated_at` never participates in the ordering; the `updated_at.gte` query parameter filters on it without changing the order or the pagination cursor.

  - `type: "compliance_local_session"`

    default: compliance_local_session

  - `id: string`

    Local session identifier, prefixed `clls_`. Unique within the parent organization. Treat as an opaque string; the format may change without notice.

  - `created_at: string`

    Timestamp of the session's first retained inference call (RFC 3339, UTC). When a session's activity spans the child organization's retention boundary, calls older than the boundary are no longer reflected, so this value is the timestamp of the earliest retained call: always strictly after the boundary, never the boundary itself.

    format: date-time

  - `organization_uuid: string`

    UUID of the child organization the session belongs to

  - `product_surface: string or null`

    The product the session ran in: `cowork` (Cowork in Claude Desktop on the user's machine); `claude_code` (Claude Code); `claude_science` (Claude Science); `claude_in_chrome` (the Claude in Chrome browser extension's built-in chat); `office_agents/excel`, `office_agents/powerpoint`, `office_agents/word` or `office_agents/outlook` (Claude for Microsoft 365, by app); `office_agents/google_docs`, `office_agents/google_sheets` or `office_agents/google_slides` (the Claude add-ins for Google Docs, Google Sheets, and Google Slides, by app); or `office_agents` alone (Claude for Microsoft 365 or one of the Google add-ins, app not identified). New values appear as coverage expands; treat unrecognized values as opaque. `null` when the surface was not recorded.

  - `tags: map[string]`

    The tags that the session's latest retained inference call was sent with, as each tag key's text mapped to its value's text. A tag change shows after the session's next call. Empty when that call had no tags, such as one made in a project, or when the organization's tags aren't served.

  - `truncated: boolean`

    True when the session has more inference calls than the service can return for one session (100,000). The messages endpoint then returns only the session's earliest calls, up to that many, and ends before the session does; `updated_at` is a lower bound on the latest call and can differ between the list and retrieve endpoints. False for every session within that bound.

    default: false

  - `updated_at: string`

    Timestamp of the session's last retained inference call (RFC 3339, UTC). Always at or after `created_at`. When a session's activity spans the child organization's retention boundary, calls older than the boundary are no longer reflected — but because retention removes only the oldest calls, this value (unlike `created_at`) is unaffected until the entire session has aged out. On the list endpoint this value is a lower bound: for a session still active at a page boundary or the upper end of a `created_at` window it can momentarily lag the session's true last activity. Retrieving the session, or its messages, always reflects the exact latest retained call.

    format: date-time

  - `user: object`

    The authenticated user at the time of the session. Always set; `user.id` is always populated. `user.email_address` is null when the user's account has been deleted or the user is no longer a member of an organization the key may read.

    - `id: string`

      User identifier (tagged ID, prefixed `user_`). Always set, so attribution survives after the user's account is deleted or the user leaves the organizations the key may read.

    - `email_address: string or null`

      User's email address. Null when the user's account has been deleted or the user is no longer a member of an organization the key may read. The messages endpoint does not resolve email addresses; this field is always null there.

  - `workspace_id: string or null`

    Workspace identifier (tagged ID, prefixed `wrkspc_`). Null for sessions not attributed to a workspace.

- `next_page: string or null`

  Opaque pagination cursor (prefixed `page_`) for the next page. Null when there is no further page. Treat as an opaque string; the format may change without notice.

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/apps/sessions/local \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

```json
{
  "data": [
    {
      "type": "compliance_local_session",
      "id": "clls_eyJ2IjoxLCJvIjoiOWEx…",
      "organization_uuid": "9a1e0000-0000-0000-0000-000000000000",
      "workspace_id": "wrkspc_01SvYKoWVRVHoEbwESNvzYdR",
      "user": {
        "id": "user_01GpKpLmNoPqRsTuVwXyZaBc",
        "email_address": "engineer@example.com"
      },
      "product_surface": "cowork",
      "created_at": "2026-07-09T14:02:11Z",
      "updated_at": "2026-07-09T15:47:33Z"
    }
  ]
}
```

### Retrieve a local session

**GET** `/v1/compliance/apps/sessions/local/{local_session_id}`

Retrieve one local session.

The response is the same session object the list endpoint returns,
with `user.email_address` resolved the same way. Retention is
enforced when the response is served: a session whose every
inference call has aged out returns 404.

#### Path parameters

- `local_session_id: string`

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

- `type: "compliance_local_session"`

  default: compliance_local_session

- `id: string`

  Local session identifier, prefixed `clls_`. Unique within the parent organization. Treat as an opaque string; the format may change without notice.

- `created_at: string`

  Timestamp of the session's first retained inference call (RFC 3339, UTC). When a session's activity spans the child organization's retention boundary, calls older than the boundary are no longer reflected, so this value is the timestamp of the earliest retained call: always strictly after the boundary, never the boundary itself.

  format: date-time

- `organization_uuid: string`

  UUID of the child organization the session belongs to

- `product_surface: string or null`

  The product the session ran in: `cowork` (Cowork in Claude Desktop on the user's machine); `claude_code` (Claude Code); `claude_science` (Claude Science); `claude_in_chrome` (the Claude in Chrome browser extension's built-in chat); `office_agents/excel`, `office_agents/powerpoint`, `office_agents/word` or `office_agents/outlook` (Claude for Microsoft 365, by app); `office_agents/google_docs`, `office_agents/google_sheets` or `office_agents/google_slides` (the Claude add-ins for Google Docs, Google Sheets, and Google Slides, by app); or `office_agents` alone (Claude for Microsoft 365 or one of the Google add-ins, app not identified). New values appear as coverage expands; treat unrecognized values as opaque. `null` when the surface was not recorded.

- `tags: map[string]`

  The tags that the session's latest retained inference call was sent with, as each tag key's text mapped to its value's text. A tag change shows after the session's next call. Empty when that call had no tags, such as one made in a project, or when the organization's tags aren't served.

- `truncated: boolean`

  True when the session has more inference calls than the service can return for one session (100,000). The messages endpoint then returns only the session's earliest calls, up to that many, and ends before the session does; `updated_at` is a lower bound on the latest call and can differ between the list and retrieve endpoints. False for every session within that bound.

  default: false

- `updated_at: string`

  Timestamp of the session's last retained inference call (RFC 3339, UTC). Always at or after `created_at`. When a session's activity spans the child organization's retention boundary, calls older than the boundary are no longer reflected — but because retention removes only the oldest calls, this value (unlike `created_at`) is unaffected until the entire session has aged out. On the list endpoint this value is a lower bound: for a session still active at a page boundary or the upper end of a `created_at` window it can momentarily lag the session's true last activity. Retrieving the session, or its messages, always reflects the exact latest retained call.

  format: date-time

- `user: object`

  The authenticated user at the time of the session. Always set; `user.id` is always populated. `user.email_address` is null when the user's account has been deleted or the user is no longer a member of an organization the key may read.

  - `id: string`

    User identifier (tagged ID, prefixed `user_`). Always set, so attribution survives after the user's account is deleted or the user leaves the organizations the key may read.

  - `email_address: string or null`

    User's email address. Null when the user's account has been deleted or the user is no longer a member of an organization the key may read. The messages endpoint does not resolve email addresses; this field is always null there.

- `workspace_id: string or null`

  Workspace identifier (tagged ID, prefixed `wrkspc_`). Null for sessions not attributed to a workspace.

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/apps/sessions/local/$LOCAL_SESSION_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

```json
{
  "type": "compliance_local_session",
  "id": "clls_eyJ2IjoxLCJvIjoiOWEx…",
  "organization_uuid": "9a1e0000-0000-0000-0000-000000000000",
  "workspace_id": "wrkspc_01SvYKoWVRVHoEbwESNvzYdR",
  "user": {
    "id": "user_01GpKpLmNoPqRsTuVwXyZaBc",
    "email_address": "engineer@example.com"
  },
  "product_surface": "cowork",
  "created_at": "2026-07-09T14:02:11Z",
  "updated_at": "2026-07-09T15:47:33Z"
}
```

## Sessions › Local › Messages

### Retrieve local session messages

**GET** `/v1/compliance/apps/sessions/local/{local_session_id}/messages`

Read one local session's transcript, oldest-first by default.

Retention is enforced read-side: turns at or before the child
organization's retention boundary are never returned; a session
that straddles the boundary carries one leading
`content_unavailable` placeholder (`reason: "retention_elapsed"`)
in their place. The boundary is pinned on the walk's first page and
honored for 24 hours: a cursor older than that is rejected with an
explicit 400; restart the walk to read under the current boundary.

On a very large session, some pages are too large to read and return a
400; retrying does not help. If the request used `order=desc`, read the
session oldest first from its first page instead (omit `order` and
`page`, then follow `next_page`). Rarely, an oldest-first page returns
this 400 too; contact Anthropic support and quote the `request-id`
response header.

#### Path parameters

- `local_session_id: string`

#### Query parameters

- `limit: optional number`

  Maximum results (default: 100, max: 1000)

  default: 100, minimum: 1, maximum: 1000

- `order: optional "asc" or "desc"`

  Sort direction. `asc` (oldest-first, default) or `desc`. On very large sessions some pages are too large to read and return a 400, far more often with `desc`; read those sessions with `asc`, starting again from the first page.

  default: asc

  - `"asc"`

  - `"desc"`

- `page: optional string`

  Opaque pagination token from a previous response's `next_page` field. Pass this to retrieve the next page of results. Clients should treat this value as an opaque string and not attempt to parse or interpret its contents, as the format may change without notice.

- `tool_result_max_bytes: optional number`

  Truncate each text item inside a tool result to at most this many bytes (cut on a code-point boundary). Pass `-1` to request the server maximum (approximately 1 MiB); larger values are clamped to it. `0` is not a valid value.

  default: 10000, minimum: -1, maximum: 2147483647

- `tool_use_input_max_bytes: optional number`

  Truncate each tool-use input to at most this many bytes (cut on a code-point boundary so the result is valid UTF-8). Pass `-1` to request the server maximum (approximately 1 MiB); larger values are clamped to it. `0` is not a valid value.

  default: 10000, minimum: -1, maximum: 2147483647

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

- `data: array of object`

  Transcript turns for this page, in call order: oldest call first by default, newest call first with `order=desc`. The messages of one call carry the call's timestamp and follow each other in transcript order; a page boundary can fall between them.

  - `type: "compliance_local_session_message"`

    default: compliance_local_session_message

  - `id: string`

    Message identifier, prefixed `clsm_`. Stable for as long as the message's turn is retained: identifiers of retained turns do not change as older turns age out of the organization's retention period. The `retention_elapsed` placeholder's identifier is distinct from every retained turn's and changes only when further turns age out.

  - `content: array of Text or ToolUse or ToolResult`

    Content blocks within the message, discriminated on `type` (`text` / `tool_use` / `tool_result`: the same discriminator values as the claude.ai chat-messages endpoint; the tool variants omit `integration_name` and `mcp_server_url`, and `text` carries `truncated`). Extended-thinking content is never included. The request's `system` field is never included; a presence-only marker message is emitted when it was set. The request's `tools[]` definitions are never included as transcript messages. Project-level instructions (such as CLAUDE.md files) appear in the message stream as a user-role context block and are included. Empty when `provenance.type` is `content_unavailable`.

    - `Text object`

      Text content block.

      - `type: "text"`

        default: text

      - `text: string`

        Text content from the user or the assistant

      - `truncated: boolean`

        True when `text` was shortened by the server's fixed per-string bound (approximately 1 MiB), or when ancillary content the block carried (such as citations) was omitted, or when this block stands in for a non-text block whose content is not shown, or when it is an explanatory marker the server inserted (its text enclosed in square brackets, e.g. prefacing client-asserted history). There is no request parameter that raises the per-string bound.

        default: false

    - `ToolUse object`

      Tool invocation requested by the assistant.

      - `type: "tool_use"`

        default: tool_use

      - `id: string or null`

        Tool-use ID, e.g. 'toolu_01AbC...'

      - `input: string`

        Arguments passed to the tool, as a JSON-encoded string. May be shortened (see the `truncated` field); a truncated value is cut mid-document and is not valid JSON.

      - `name: string`

        Name of the tool invoked

      - `truncated: boolean`

        True when `input` was shortened. Pass `tool_use_input_max_bytes=-1` to request the server maximum.

        default: false

    - `ToolResult object`

      Result returned by a tool invocation.

      - `type: "tool_result"`

        default: tool_result

      - `content: array of object`

        Text content returned by the tool. Non-text item types are omitted and signalled via `truncated` with an in-band item-count marker.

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

        True when one or more text items in `content` were shortened or non-text items were omitted. Pass `tool_result_max_bytes=-1` to request the server maximum.

        default: false

  - `created_at: string`

    When the message was recorded (RFC 3339, UTC)

    format: date-time

  - `model: string or null`

    The model that served this assistant turn, as reported in the `model` field of the underlying Messages API response. Null on user messages and on any assistant message whose `provenance` is set: client-asserted history and synthetic markers were not produced by a model during this session, and for unavailable content the serving model is not known.

  - `provenance: ContentUnavailable or ClientAsserted or SyntheticMarker or null`

    Where this turn's content came from, discriminated on `type`. Null (the common case) means verified content: on an assistant message, content Claude produced during this session; on a user message, content the client sent in a user turn, not necessarily written by a person. `content_unavailable`: the turn's content cannot be returned and `content` is empty; `reason` says why. `client_asserted`: assistant content the client supplied as conversation history; `content` shows what the model received but its authorship is not verified; never on user-role messages. `synthetic_marker`: a transcript marker the endpoint generated rather than content either party sent during the session. Both `client_asserted` and `synthetic_marker` can result from normal request or client processing, not only client modification. Callers should tolerate unrecognized `type` values.

    - `ContentUnavailable object`

      The turn's content cannot be returned; `content` is empty.

      - `type: "content_unavailable"`

        default: content_unavailable

      - `reason: string`

        Why this turn's content cannot be returned, e.g. `not_captured` (the content was not captured for compliance retrieval), `client_aborted` (the client closed the connection or cancelled the request before the response completed, so the response was not captured for this turn; any partial output already streamed to the client is not included; assistant-role turns only), `cmek_key_revoked` (the content is encrypted under the organization's customer-managed key and that key is unavailable), `retention_elapsed` (the content lies past the organization's retention boundary; on the placeholder standing in for every pre-boundary turn), or `oversize` (the message exceeds the server's per-message size bound even after per-block truncation). Callers should tolerate unrecognized values. `not_captured` is not proof that no record was stored: content withheld by the storage layer's fail-closed access policies carries the same reason and is deliberately indistinguishable from content that was never captured.

    - `ClientAsserted object`

      Assistant content the client supplied as conversation history
      rather than produced by Claude during this session. `content` shows
      what the model received but its authorship is not verified; this can
      result from normal request or client processing, not only client
      modification. Never on user-role messages.

      - `type: "client_asserted"`

        default: client_asserted

    - `SyntheticMarker object`

      A transcript marker generated by the endpoint rather than sent by
      either party during the session. Marker messages indicate that the
      prompt history diverged from what was captured, that the request's
      `system` field was present but is not shown, or that earlier turns
      that a request re-sent as history were withheld because they cannot
      be dated against the child organization's data-retention period
      (only for organizations with a finite retention period; the request's
      new user input after its last assistant turn is not affected). The
      marker's text names the cause. Markers that report a mismatch with
      captured history can result from normal request or client processing,
      not only client modification.

      - `type: "synthetic_marker"`

        default: synthetic_marker

  - `role: "assistant" or "user"`

    Message role (`user` or `assistant`)

    - `"assistant"`

    - `"user"`

- `next_page: string or null`

  Opaque pagination cursor (prefixed `page_`) for the next page. Null when there is no further page. Treat as an opaque string; the format may change without notice.

- `session: object`

  The local session the messages belong to. `user.email_address` is always null on this endpoint; the messages endpoint does not resolve email addresses.

  - `type: "compliance_local_session"`

    default: compliance_local_session

  - `id: string`

    Local session identifier, prefixed `clls_`. Unique within the parent organization. Treat as an opaque string; the format may change without notice.

  - `created_at: string`

    Timestamp of the session's first retained inference call (RFC 3339, UTC). When a session's activity spans the child organization's retention boundary, calls older than the boundary are no longer reflected, so this value is the timestamp of the earliest retained call: always strictly after the boundary, never the boundary itself.

    format: date-time

  - `organization_uuid: string`

    UUID of the child organization the session belongs to

  - `product_surface: string or null`

    The product the session ran in: `cowork` (Cowork in Claude Desktop on the user's machine); `claude_code` (Claude Code); `claude_science` (Claude Science); `claude_in_chrome` (the Claude in Chrome browser extension's built-in chat); `office_agents/excel`, `office_agents/powerpoint`, `office_agents/word` or `office_agents/outlook` (Claude for Microsoft 365, by app); `office_agents/google_docs`, `office_agents/google_sheets` or `office_agents/google_slides` (the Claude add-ins for Google Docs, Google Sheets, and Google Slides, by app); or `office_agents` alone (Claude for Microsoft 365 or one of the Google add-ins, app not identified). New values appear as coverage expands; treat unrecognized values as opaque. `null` when the surface was not recorded.

  - `tags: map[string]`

    The tags that the session's latest retained inference call was sent with, as each tag key's text mapped to its value's text. A tag change shows after the session's next call. Empty when that call had no tags, such as one made in a project, or when the organization's tags aren't served.

  - `truncated: boolean`

    True when the session has more inference calls than the service can return for one session (100,000). The messages endpoint then returns only the session's earliest calls, up to that many, and ends before the session does; `updated_at` is a lower bound on the latest call and can differ between the list and retrieve endpoints. False for every session within that bound.

    default: false

  - `updated_at: string`

    Timestamp of the session's last retained inference call (RFC 3339, UTC). Always at or after `created_at`. When a session's activity spans the child organization's retention boundary, calls older than the boundary are no longer reflected — but because retention removes only the oldest calls, this value (unlike `created_at`) is unaffected until the entire session has aged out. On the list endpoint this value is a lower bound: for a session still active at a page boundary or the upper end of a `created_at` window it can momentarily lag the session's true last activity. Retrieving the session, or its messages, always reflects the exact latest retained call.

    format: date-time

  - `user: object`

    The authenticated user at the time of the session. Always set; `user.id` is always populated. `user.email_address` is null when the user's account has been deleted or the user is no longer a member of an organization the key may read.

    - `id: string`

      User identifier (tagged ID, prefixed `user_`). Always set, so attribution survives after the user's account is deleted or the user leaves the organizations the key may read.

    - `email_address: string or null`

      User's email address. Null when the user's account has been deleted or the user is no longer a member of an organization the key may read. The messages endpoint does not resolve email addresses; this field is always null there.

  - `workspace_id: string or null`

    Workspace identifier (tagged ID, prefixed `wrkspc_`). Null for sessions not attributed to a workspace.

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/apps/sessions/local/$LOCAL_SESSION_ID/messages \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

```json
{
  "data": [
    {
      "id": "clsm_eyJ2IjoxLCJsIjoi…",
      "content": [
        {
          "text": "text",
          "truncated": true,
          "type": "text"
        }
      ],
      "created_at": "2025-03-12T18:22:41.123456Z",
      "model": "claude-opus-5",
      "provenance": null,
      "role": "assistant",
      "type": "compliance_local_session_message"
    }
  ],
  "next_page": "page_eyJ2IjoxLCJmIjoibSIs…",
  "session": {
    "id": "clls_eyJ2IjoxLCJvIjoiOWEx…",
    "created_at": "2025-03-12T18:22:41.123456Z",
    "organization_uuid": "a1b2c3d4-e5f6-4789-a012-3456789abcde",
    "product_surface": "cowork",
    "tags": {
      "foo": "string"
    },
    "truncated": true,
    "type": "compliance_local_session",
    "updated_at": "2025-03-12T18:22:41.123456Z",
    "user": {
      "id": "user_01WxYzAbCdEfGhJkMnPqRsTu",
      "email_address": "jane.doe@example.com"
    },
    "workspace_id": "wrkspc_01SvYKoWVRVHoEbwESNvzYdR"
  }
}
```

## Sessions › Remote

### List remote sessions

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

#### Query parameters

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

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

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

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/apps/sessions/remote \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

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

## Sessions › Remote › Messages

### Retrieve remote session messages

**GET** `/v1/compliance/apps/sessions/remote/{claude_remote_session_id}/messages`

Retrieve one remote session's transcript: user prompts, assistant
responses, and tool calls and results. Thinking blocks and images are
not included. Some notes for the assistant that Claude's apps add to a user's
message, without showing them to the user, are withheld: such a `text` block
is returned empty with `added_as_context: true`. Other added text is returned
in full.

For some products, a session is returned as the messages of the user's chat
instead. Message text that the product did not show the user is left out. See
`truncated` and `content_unavailable`. An entry can also stand for input
outside the chat, such as a task or a reaction. Of a voice call, only what was
saved to the chat is returned. Such a session can gain messages without its
`updated_at` changing, so read it again periodically.

Such a session can also hold the assistant's tool calls, whether or not the
user saw them. A call is an `assistant` entry with `tool_use` blocks, and has
the arguments that the assistant asked for, before any change by the user. Its
result is a `user` entry with `tool_result` blocks and `sent_by_user_id` null,
and can include sensitive data and other people's messages. A block whose
arguments or result are withheld has `truncated` true, and an `assistant`
entry with `content_unavailable` true can stand for withheld calls. Entries
with `role` `control` hold permission requests and answers. Calls and
approvals can be incomplete, and neither an `allow` nor a result proves that a
call ran.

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

  - `content: array of Text or ToolUse or ToolResult or Control`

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

        True when `text` exceeded the server-defined maximum (approximately 1 MiB) and was shortened, or is Claude Code's placeholder for content too large to store. On a session that is returned as the messages of the user's chat, also true when part of the message is left out: for example its files, the words before an edit, or wording that an app added for the assistant. In such a `user` message, a paragraph that is exactly `[…]` can stand for words left out. Not every omission has one, and a user can type one, so read this field, not the mark. False does not show that the text is all that the assistant received.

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

        True when `input` was shortened. Pass `tool_use_input_max_bytes=-1` to request full content, subject to the server-side maximum. Also true when the arguments are withheld, whatever limit the request sets.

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

        True when one or more text items in `content` were shortened, or `content` is Claude Code's placeholder for content too large to store. Pass `tool_result_max_bytes=-1` to request the full content of shortened items, subject to the server-side maximum. Also true when the result is withheld, whatever limit the request sets.

        default: false

    - `Control object`

      A control event in a remote session, such as a permission request for a tool
      call, an answer to one, or a request about a tool call on the user's own computer.
      Carries identifiers and decisions only, not the tool's input or output. More
      values may be added to `subtype`, `decided_by`, `scope`, `reason`,
      `approval_basis`, `caller_permission_mode` and `code`.

      - `type: "control"`

        default: control

      - `approval_basis: string or null`

        For `remote_tool_call`: how the request was allowed. `attested` (the server matched the call to an approval from the user's Claude app), `carried` (it was sent as allowed on another basis, which does not show whether a person approved the call) or `ask` (it was not sent as allowed, which includes a request to decline a call or to say what became of it). Null when the server sent the request as the session wrote it; `decision` and `caller_permission_mode` are then null too.

      - `caller_permission_mode: string or null`

        For `remote_tool_call`: the permission mode that the server sent with the request, e.g. `default`, `plan` or `acceptEdits`. It can differ from the session's own. A session that bypasses permissions shows `auto` or a stricter mode.

      - `code: string or null`

        For `remote_tool_result`: why the server refused the request. `no_approval` (it found no approval that matches), `policy_refused` (a policy, setting or limit does not allow it), `trusted_device_required` (it did not confirm that the session is on a trusted device), `unbound` (it did not confirm that the session has a linked computer), `tool_host_no_live_grant`, `bind_surface` or `not_served` (it could not send the request by this route, and the session can have another), `serving_disabled` (it was not sending requests at the time, or the request was canceled), or `invalid_request` or `unsupported_protocol` (it could not read the request).

      - `decided_by: "none" or "service" or "user" or null`

        For `permission_response`: who answered. `user` (sent from the session owner's signed-in Claude app, which does not show that a person was present), `service` (Anthropic decided) or `none` (nobody answered). Null when not known.

        - `"none"`

        - `"service"`

        - `"user"`

      - `decision: "allow" or "deny" or null`

        For `permission_response`: `allow` or `deny`, or null when the server cannot tell what the answer decided. For `remote_tool_call`: `allow` when the request was sent as allowed, `deny` when the session reported that the call was declined, and otherwise null. Null on other events.

        - `"allow"`

        - `"deny"`

      - `host: string or null`

        For `remote_tool_call` and `remote_tool_result`: the name of the computer that the call was for, as the session reported it, or `unknown` on a `remote_tool_result` whose request named none.

      - `input_sha256: string or null`

        For `remote_tool_call`: a SHA-256 hash of the arguments sent with the request, in hexadecimal. Equal arguments have equal hashes. A request to say what became of a call may not have that call's arguments.

      - `reason: "error" or "expired" or "no_user_present" or 3 more or null`

        For `permission_response`: why the call was denied. `expired` (nobody answered in time), `no_user_present` (nobody was there to ask), `error` (the request could not be shown or answered), `policy` (a rule or setting refused the call), `stopped` (the turn was stopped) or `other`. Null on an allow, and when not known.

        - `"error"`

        - `"expired"`

        - `"no_user_present"`

        - `"other"`

        - `"policy"`

        - `"stopped"`

      - `replay: boolean or null`

        True on a copy of an earlier event. Null otherwise, or when not known.

      - `request_id: string or null`

        Identifier shared by a request and its answers. Null when not known or withheld.

      - `scope: "always" or "once" or "other" or 2 more or null`

        For `permission_response`: how far an allow reaches. `once` (this call), `session` (later calls of the tool in this session), `site` (later calls for one website), `always` (the user's other sessions too) or `other` (more than this call, in another way). Null on a deny, and when not known.

        - `"always"`

        - `"once"`

        - `"other"`

        - `"session"`

        - `"site"`

      - `subtype: string`

        `permission_request` (a request for permission to call a tool), `permission_response` (an answer to one), `remote_tool_call` (the server sent the user's computer a request to make a tool call, to decline it, or to say what became of it) or `remote_tool_result` (the server refused such a request). A call can have several of the last two, and none shows whether the computer ran it. A block with another value can have further fields. Keep it rather than treating it as an error.

      - `tool_name: string or null`

        Name of the tool the event concerns. On a `remote_tool_call`, it is the name on the computer, which can differ from the `tool_use` block's `name`. Null when not known or withheld.

      - `tool_use_id: string or null`

        ID of the `tool_use` block this event concerns, e.g. 'toolu_01AbC...'. That block may not be returned. Null when not known or withheld.

      - `truncated: boolean`

        Always false. Every content block has this field.

        default: false

  - `content_unavailable: boolean`

    True when the stored content could not be returned — it could not be decrypted, or it exceeded the server's per-event size bound. `content` is empty in that case; this distinguishes 'no content' from 'content withheld'. Also true on an entry that is not a message and stands in for stored records this endpoint does not return, and, on a session that is returned as the messages of the user's chat, on a message whose text is withheld and on an entry that stands for withheld tool calls.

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

  - `role: "assistant" or "control" or "user"`

    Entry role: `user`, `assistant`, or `control` for a control event, such as a permission request, an answer to one, or a request about a tool call on the user's own computer. A `control` entry can hold other blocks too.

    - `"assistant"`

    - `"control"`

    - `"user"`

  - `sent_by_user_id: string or null`

    Identifier of the human account that sent this turn on an agent-owned session. Often null on user-owned sessions, and null there does not mean that the session's `user` sent the turn. Can also be null on an agent-owned session, where several people may take part, when the turn cannot be attributed to one human account (for example, no sender was recorded). On an entry for a permission request or answer, set only where `decided_by` is `user`.

- `next_page: string or null`

  Opaque page token; pass as `page` to retrieve the next page. Null when no rows exist after this page. Treat this value as opaque; do not parse or store it long-term, as the format may change without notice.

- `session: object`

  Session metadata. `started_by_user`, `user.email_address`, `claude_project_id`, and `slack` are always null on this endpoint.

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
    "scheduled_task_trigger": "api",
    "slack": {
      "channel_id": "channel_id",
      "thread_id": "thread_id",
      "workspace_id": "workspace_id"
    },
    "started_by_user": {
      "id": "id",
      "email_address": "email_address"
    },
    "status": "status",
    "tags": {
      "foo": "string"
    },
    "updated_at": "2019-12-27T18:11:19.117Z",
    "user": {
      "id": "id",
      "email_address": "email_address"
    }
  }
}
```
