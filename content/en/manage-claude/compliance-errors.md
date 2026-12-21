---
title: Handle Compliance API errors
url: https://platform.claude.com/docs/en/manage-claude/compliance-errors
description: Compliance API error responses by HTTP status code, with the cause and fix for each.
---

<Note>
  To enable the Compliance API, see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access).
</Note>

This page lists common Compliance API error responses by HTTP status code, with the cause and the fix for each.

The Compliance API returns errors in the standard format described in [Claude API errors](https://platform.claude.com/docs/en/api/errors): a non-2xx status code, a `request-id` response header, and a JSON body with an `error` object containing `type` and `message`. Include the `request-id` header value when you escalate to support.

```json
{
  "error": {
    "type": "permission_error",
    "message": "Missing required scopes. Got: ['read:compliance_activities'] Needed one of: ['read:compliance_user_data', 'read:org_audit']"
  }
}
```

On this page, local sessions run on users’ machines and remote sessions run in the cloud; see [Retrieve session transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-sessions).

Match on the HTTP status code and `error.type`, not on the message string. Messages are stable enough to copy into runbooks but might be reworded over time; the status codes and type values are part of the API contract. A few responses that share a status code and type are told apart by an error code in `error.details.error_code` when the response carries one, and otherwise by their message; each is called out where it applies.

The following table tells you whether to retry. Each section that follows shows the verbatim error body and the fix.

| Status | Retry? | When |
| ----- | ----- | ----- |
| [400 Bad Request](https://platform.claude.com/docs/en/manage-claude/compliance-errors#400-bad-request) | No | Fix the request, or enable the Compliance API if the message says it is not enabled, then resend. If `error.details.error_code` is `transcript_page_read_limit_exceeded` (the message says a page of a session’s transcript is too large to read), do not resend the same request; [Transcript page too large](https://platform.claude.com/docs/en/manage-claude/compliance-errors#transcript-page-too-large) says what to do instead. If that code is `api_key_not_restricted_to_organization`, create a new key, as [Key not restricted to the organization](https://platform.claude.com/docs/en/manage-claude/compliance-errors#key-not-restricted-to-the-organization) says. |
| [401 Unauthorized](https://platform.claude.com/docs/en/manage-claude/compliance-errors#401-unauthorized) | No | The key is not recognized, has been deactivated, or has expired; re-enable or replace it, then resend. |
| [403 Forbidden](https://platform.claude.com/docs/en/manage-claude/compliance-errors#403-forbidden) | No | Create a key that carries the missing scope or use the right key type, then resend. For a 403 from a project or file delete, see also [Delete refused by organization settings](https://platform.claude.com/docs/en/manage-claude/compliance-errors#delete-refused-by-organization-settings). |
| [404 Not Found](https://platform.claude.com/docs/en/manage-claude/compliance-errors#404-not-found) | Usually no | A message that names a resource usually means it was deleted or never existed; remove it from your queue. For the exceptions, see [404s that mean something else](https://platform.claude.com/docs/en/manage-claude/compliance-errors#404-not-found). |
| [409 Conflict](https://platform.claude.com/docs/en/manage-claude/compliance-errors#409-conflict) | No | The request conflicts with the resource’s current state; resolve the conflict (such as detaching child resources), then retry. |
| [429 Too Many Requests](https://platform.claude.com/docs/en/manage-claude/compliance-errors#429-too-many-requests) | Yes, after `retry-after` | Wait the seconds in `retry-after`, then retry; do not advance your cursor. |
| [500 Internal Server Error](https://platform.claude.com/docs/en/manage-claude/compliance-errors#500-internal-server-error) | Depends on `x-should-retry` | Check the `x-should-retry` response header before retrying. |
| [502, 503, 504, 529](https://platform.claude.com/docs/en/manage-claude/compliance-errors#500-internal-server-error) | Yes, with backoff | These errors are transient. Retry with exponential backoff, but not when `x-should-retry` is `false`. For the exceptions, see [Local sessions temporarily unavailable](https://platform.claude.com/docs/en/manage-claude/compliance-errors#local-sessions-temporarily-unavailable), [Delete not run](https://platform.claude.com/docs/en/manage-claude/compliance-errors#delete-not-run), and [Security posture errors](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/results-reference#handle-errors). |

## 400 Bad Request

The request was syntactically valid, but the server rejected a parameter or a header, or the Compliance API is not enabled for the organization. Fix the cause named in the message and resend. One 400 is different: [Transcript page too large](https://platform.claude.com/docs/en/manage-claude/compliance-errors#transcript-page-too-large). The local session messages endpoint can return it for a page of a very large session, even when every parameter is valid. The entry for that error says what to do instead of resending.

### Compliance API not enabled

**Type:** `invalid_request_error`

```text wrap
Compliance API is not enabled for this organization
```

**Cause:** The key is valid, but the Compliance API is not enabled for the organization or parent organization the key belongs to. Every endpoint returns this response until the API is enabled, and again if an administrator turns the API off.

The exception is a [linked Claude Console organization with Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#linked-organizations-with-efs). While its parent organization’s Compliance API is off, the endpoints listed there keep working for it.

**Fix:** Enable the Compliance API by following [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api), then resend the request.

### Key not restricted to the organization

**Type:** `invalid_request_error`

**Error code:** `api_key_not_restricted_to_organization`, returned in `error.details.error_code`

```text wrap
The Compliance API is on for this organization and off for its parent organization, and this key is not restricted to this organization. Create a new key restricted to this organization.
```

**Cause:** The key was created in a [linked Claude Console organization with Enterprise Frontier Safeguards](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#linked-organizations-with-efs) before the Compliance API turned on for that organization alone. Such a key can cover every organization under the parent.

**Fix:** [Create a new Console Admin API key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#create-an-admin-api-key) in that organization, then resend the request. The new key is restricted to that organization.

### Missing or invalid version header

**Type:** `invalid_request_error`

```text wrap
anthropic-version: header is required
```

```text wrap
anthropic-version: "2026-10" is not a valid version
```

**Cause:** The first message means that the request omits the `anthropic-version` header. Only some endpoints return this message, such as the [Security posture endpoint](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/results-reference#request). For what the other endpoints do, see [Versioning](https://platform.claude.com/docs/en/manage-claude/compliance-api#versioning). The second message means that the value is empty or is not an available version. Every endpoint returns this message, which repeats the value sent.

**Fix:** On every request, set `anthropic-version` to a version listed in [API versions](https://platform.claude.com/docs/en/api/versioning).

### Unknown query parameter

**Type:** `invalid_request_error`

```text wrap
Unknown query parameter: 'created_at[gte]'. Did you mean 'created_at.gte'?
```

**Cause:** The request included a query parameter that the endpoint does not define; the Compliance API rejects unrecognized parameters rather than ignoring them. The message names the parameter and, for near misses such as bracket notation in place of a dot or a missing `[]` suffix, suggests the defined name.

**Fix:** Use the parameter names shown on the endpoint’s [Compliance API reference](https://platform.claude.com/docs/en/api/compliance) page. Range filters use dot notation (for example, `created_at.gte`), array filters take a `[]` suffix (for example, `activity_types[]`), and the pagination parameters are `after_id`, `before_id`, or `page`, depending on the endpoint. The [Safety Cases API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api) is the exception: its range filters use brackets (for example, `updated_at[gte]`).

### Invalid parameter value

**Type:** `invalid_request_error`

```text wrap
limit: Input should be less than or equal to 1000
```

```text wrap
created_at.gte: Input should be a valid datetime or date, invalid character in year
```

```text wrap
activity_types[].0: Input is not one of the permitted values.
```

**Cause:** A query parameter’s value failed validation. The message starts with the parameter name (followed by the element’s position for an array parameter), then states the constraint that failed. Three common cases are shown: a `limit` above the endpoint’s maximum (the number in the message is that endpoint’s maximum), a `created_at.*` or `updated_at.*` value that cannot be parsed as a date or timestamp, and an `activity_types[]` value that is not a supported activity type.

**Fix:** Correct the parameter named in the message. Each list endpoint has its own `limit` range; see the parameter constraints on the corresponding [Compliance API reference](https://platform.claude.com/docs/en/api/compliance) page. Send timestamps in RFC 3339 format with an explicit UTC offset, for example, `2024-03-01T00:00:00Z` or `2024-03-01T00:00:00+00:00`; the local session list rejects a timestamp without an offset (`created_at.gte: Input should have timezone info`). For the supported `activity_types[]` values, see [Query compliance activities](https://platform.claude.com/docs/en/api/compliance/activities/list).

The local session list (`GET /v1/compliance/apps/sessions/local`) also returns a 400 `invalid_request_error` when you supply a lower bound (`created_at.gte` or `created_at.gt`) and an upper bound (`created_at.lt` or `created_at.lte`) and the upper bound is not after the lower bound. Equal bounds are allowed only for `created_at.gte` with `created_at.lte`. The message names the two parameters, for example:

```text wrap
created_at.lt must be strictly after created_at.gte.
```

```text wrap
created_at.lte must be at or after created_at.gte.
```

Send an upper bound later than the lower bound, or omit one of the bounds.

The session transcript endpoints (`GET /v1/compliance/apps/sessions/local/{session_id}/messages` and `GET /v1/compliance/apps/sessions/remote/{session_id}/messages`) validate their truncation parameters the same way: `tool_use_input_max_bytes` and `tool_result_max_bytes` each accept a positive byte count or `-1` (the server maximum), so a value such as `0` returns the same 400 `invalid_request_error`.

### Invalid pagination cursor

**Type:** `invalid_request_error`

```text wrap
Invalid activity_id format: 'activity_invalid123'
```

```text wrap
Invalid pagination cursor for 'after_id'
```

**Cause:** A pagination cursor could not be decoded. On the Activity Feed, an `after_id` or `before_id` value that is neither a cursor the API issued nor a well-formed activity ID returns the first body, which echoes the value sent. On the chat and chat message endpoints, an `after_id` or `before_id` value that cannot be decoded returns the second body, which names the parameter.

**Fix:** Treat pagination cursors as opaque strings. Always copy the `first_id` or `last_id` value returned by the previous page; stop when `has_more` is `false`. Do not construct cursors from object IDs.

The directory, project, and session endpoints (organizations, users, roles, role permissions, groups, group members, projects, project attachments, local and remote sessions, and session messages) paginate with an opaque `page` token rather than `after_id` and `before_id`. The same advice applies: pass the `next_page` value from the previous response unchanged, and stop when `has_more` is `false` (or, on the session endpoints, which return no `has_more`, when `next_page` is `null`). A malformed `page` token returns the same 400 `invalid_request_error` as a malformed `after_id` or `before_id`, with a message specific to the endpoint.

The two paginated local session endpoints (the list and the messages endpoint) return the following 400 `invalid_request_error` for any `page` value they cannot decode. Examples include a token truncated or altered after you stored it, and one issued by a different endpoint or under a different parent organization. On the local session messages endpoint (`GET /v1/compliance/apps/sessions/local/{session_id}/messages`), each `page` cursor is also bound to the session and `order` it was issued for, so a cursor issued for a different session or sort order returns the same body:

```text wrap
The page parameter is not a valid cursor for this request.
```

Cursors on the messages endpoint also expire 24 hours after the walk (one pass through the pages) began. An expired cursor returns:

```text wrap
The page cursor has expired. Restart the walk without a page parameter; results will reflect the current retention boundary.
```

For the first body, resend the unmodified `next_page` value from the previous response to the endpoint and session that issued it. For an expired cursor, restart without a `page` parameter; the new walk reflects the retention boundary in effect when it starts, so messages that aged out of the retention period in the meantime are no longer returned (see [Retrieve a local session transcript](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-a-local-session-transcript)).

### Invalid project filter

**Type:** `invalid_request_error`

```text wrap
project_ids[] holds a value that is not a valid project id.
```

```text wrap
project_ids[] does not take this kind of project yet. Each session names its project in claude_project_id.
```

```text wrap
project_ids[] cannot be combined with user_ids[].
```

```text wrap
project_ids[] requires exactly one organization_ids[] value.
```

```text wrap
The projects in project_ids[] have too many sessions to list by project. Send fewer projects, or list without project_ids[]: each session names its project in claude_project_id.
```

**Cause:** `GET /v1/compliance/apps/sessions/remote` was called with a `project_ids[]` filter that it cannot apply. The second body means that a value is the ID of a classic project. The filter takes only the IDs of projects in the new projects experience. The last body means that the named projects together hold more than 5,000 sessions. When the request names one project, the second sentence of that body starts with `List without project_ids[]`.

**Fix:** Follow the rules in [List a project’s sessions](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#list-a-projects-sessions). Two of the bodies have their own fix:

* For the second body, list without the filter. Match on each session’s `claude_project_id`.
* For the last body, do the same, or send fewer projects.

The list without the filter leaves out some sessions, as that section explains.

### Invalid remote session order or filter

**Type:** `invalid_request_error`

```text wrap
order_by=updated_at requires updated_at.gte or updated_at.gt, and allows no other filter except organization_ids[].
```

```text wrap
With order_by=updated_at, updated_at.gte or updated_at.gt must be within the last 30 days. To read older sessions, use order_by=created_at.
```

```text wrap
updated_at filters require order_by=updated_at, which takes updated_at.gte and updated_at.gt.
```

**Cause:** `GET /v1/compliance/apps/sessions/remote` was called with a filter that its `order_by` value does not allow. Or it was called with `order_by=updated_at` and no `updated_at.gte` or `updated_at.gt`, or with a first-page bound more than 30 days ago.

**Fix:** Follow the rules in [Poll for sessions with new activity](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#poll-for-sessions-with-new-activity). To read older sessions, list in the default order. Upper bounds (`updated_at.lt` and `updated_at.lte`) are not available.

### Invalid file ID

**Type:** `invalid_request_error`

```text wrap
Invalid claude_gen_file_id format: 'claude_file_01Qm7RzKdTgWnYbVx3HcLpE5'
```

```text wrap
Invalid claude_file_id format: 'claude_gen_file_01TbR8wAcCeFhJkLnPqStUvX'
```

**Cause:** The ID in the path is not in the form the endpoint accepts. The generated-file endpoints (`/v1/compliance/apps/chats/generated-files/*`) accept only `claude_gen_file_...` IDs and return the first body for any other value. The file endpoints (`/v1/compliance/apps/chats/files/*`) accept only `claude_file_...` IDs and the `claude_proj_file_...` IDs of files in the new projects experience, and return the second body for any other value. The `generated_files` array on a chat message can hold both `claude_gen_file_...` and `claude_file_...` IDs.

**Fix:** Choose the endpoint by the ID’s prefix, not by the array the ID came from; see [Retrieve files and artifacts](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#retrieve-files-and-artifacts). If the prefix already matches the endpoint, the ID was truncated or altered; copy it again from the response that returned it.

### Transcript page too large

**Type:** `invalid_request_error`

**Error code:** `transcript_page_read_limit_exceeded`, returned in `error.details.error_code`

```text wrap
This page of the session's transcript is too large to read, and retrying will not help. If you are reading newest first (order=desc), read this session oldest first instead: omit the order and page parameters, then follow next_page.
```

**Cause:** `GET /v1/compliance/apps/sessions/local/{session_id}/messages` can return this error for a page of a very large session. Only this endpoint returns this error. It shares the `invalid_request_error` type with the other 400s, so identify it by its error code, not by the message text, which might be reworded.

**Fix:** Do not retry the request. If it used `order=desc`, read that session oldest first instead:

* Restart the session’s walk (one pass through its pages; see [Retrieve a local session transcript](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-a-local-session-transcript)) without `order` (or with `order=asc`) and without `page`, and follow `next_page` until it is `null`. Messages you already stored from the newest-first read keep the same `id`, so deduplicate on `id`.
* Set your client’s request timeout to at least 5 minutes for this walk.
* Lowering `limit` is not a reliable way to avoid this error.

If an oldest-first request returns this error, do not retry it either. Keep the pages you have already read, record the session as incomplete, continue with the rest of your export, and contact your Anthropic representative with the `request-id` response header.

## 401 Unauthorized

The request carried a Compliance Access Key (`sk-ant-api01-...`) or Admin API key (`sk-ant-admin01-...`) that does not authenticate. A request that carries no key, or a key of another type, returns a 404 ([Request not authenticated](https://platform.claude.com/docs/en/manage-claude/compliance-errors#request-not-authenticated)) instead on every endpoint except organization settings and Security posture. A valid key with the wrong scopes returns [403 Forbidden](https://platform.claude.com/docs/en/manage-claude/compliance-errors#403-forbidden).

A flagged message read that sends an access token needs no key. It returns a 401 error when the token is invalid, expired, or revoked. For the fix, see [A message read returns a 401 error](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api-troubleshooting#read-401).

### Invalid, deactivated, or expired API key

**Type:** `authentication_error`

```text wrap
API key is invalid.
```

```text wrap
API key has been deactivated.
```

```text wrap
API key has expired.
```

**Cause:** `API key is invalid.` means the value sent does not match a usable key, for example because it was truncated or altered when it was stored. `API key has been deactivated.` means the key has been disabled or deleted. `API key has expired.` means a Console Admin API key’s expiration date has passed; Compliance Access Keys are not created with one.

**Fix:** Handle each message as follows:

* For `API key is invalid.`, compare the value your client sends with the secret you stored when you created the key. The full secret is shown only once, so if your stored copy is wrong, create a new key.
* For `API key has been deactivated.`, re-enable the key if it was only disabled. Re-enable a Compliance Access Key on the [API settings](https://claude.ai/admin-settings/api-access) page in claude.ai (**API** under **Organization settings**). Re-enable a Console Admin API key on the [Admin keys](https://platform.claude.com/keys/admin-keys) page (`platform.claude.com/keys/admin-keys`) in the Claude Console. If your parent organization is enrolled in [Centralized Management](https://support.claude.com/en/articles/18232924-get-started-with-centralized-management), a parent organization owner re-enables a key that works across all organizations. The owner does this on the [API keys page of admin.claude.com](https://admin.claude.com/api-keys). A deleted key cannot be restored, so create a new key.
* For `API key has expired.`, create a new key.

To switch your integration to a new key, see [Manage and rotate keys](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#manage-and-rotate-keys).

## 403 Forbidden

The key in `x-api-key` is valid but does not carry a scope the endpoint accepts. The verbatim message shows the key’s scopes and the scopes the endpoint accepts, so you can check them without opening the Claude Console or claude.ai:

* **`Got:`** The key carries these scopes.
* **`Needed one of:`** A read endpoint accepts any one of these scopes.
* **`Needed:`** A delete endpoint requires this scope.

On a read endpoint, the `Needed one of:` list also includes `read:org_audit`. This read-only audit scope covers every Compliance API read endpoint (see [Enterprise Admin API key scopes](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes#across-several-apis)).

A Compliance Access Key’s scopes can’t change after it’s created. To add a scope, create a new key.

A standalone Claude Console organization is one with no parent organization. It cannot create a Compliance Access Key, so fixes that require one do not apply to it. With a Console Admin API key created while the Compliance API was enabled, it can query the Activity Feed.

On the Safety Cases API, the fix depends on what you requested:

* **Safety Cases:** Create a [Console Admin API key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#create-an-admin-api-key) while that API is available to your organization. An earlier key gets a 403 error.
* **A flagged message:** This error can have other causes and messages. See [A message read returns a 403 error](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api-troubleshooting#read-403).

On a project in the new projects experience, the project and file deletes can also return a 403 that is not about scope. It usually carries an error code. See [Delete refused by organization settings](https://platform.claude.com/docs/en/manage-claude/compliance-errors#delete-refused-by-organization-settings).

### Insufficient scope: Activity Feed

**Type:** `permission_error`

```text wrap
Missing required scopes. Got: ['read:compliance_user_data'] Needed one of: ['read:compliance_activities', 'read:org_audit']
```

**Cause:** A key without `read:compliance_activities` was used to call `GET /v1/compliance/activities`. There are two common paths to this error:

* A Compliance Access Key (`sk-ant-api01-...`) was created without the `read:compliance_activities` scope.
* A Claude Console Admin API key (`sk-ant-admin01-...`) was created while the Compliance API was not enabled for the organization. Keys created while the Compliance API was not enabled do not carry the scope; see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api).

**Fix:** Compliance Access Key scopes are immutable after creation. Create a new key that includes `read:compliance_activities`, or use a Claude Console Admin API key. See [Which key do you need?](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#which-key-do-you-need) for the conditions under which an Admin API key carries this scope.

### Insufficient scope: organization data

**Type:** `permission_error`

```text wrap
Missing required scopes. Got: ['read:compliance_user_data'] Needed one of: ['read:compliance_org_data', 'read:org_audit']
```

**Cause:** A key without `read:compliance_org_data` was used to call an organizations, roles, groups, or effective-settings endpoint, or the Security posture endpoint. There are two common paths to this error:

* A Compliance Access Key (`sk-ant-api01-...`) was created without the `read:compliance_org_data` scope.
* A Console Admin API key (`sk-ant-admin01-...`) was used. A key created on the [Admin keys](https://platform.claude.com/keys/admin-keys) page in the Claude Console can’t hold `read:compliance_org_data`, so it can’t read organization metadata.

**Fix:** [Create a new Compliance Access Key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api) with `read:compliance_org_data` selected.

### Retired scope: organization settings

**Type:** `permission_error`

```text wrap
Missing required scopes. Got: ['read:compliance_org_settings'] Needed one of: ['read:compliance_org_data', 'read:org_audit']
```

**Cause:** The `read:compliance_org_settings` scope is retired and does not authorize any request. `GET /v1/compliance/organizations/{organization_id}/settings` requires `read:compliance_org_data`, the same scope as the other organization endpoints. A Compliance Access Key that carries only `read:compliance_org_settings` returns this error on every call to the settings endpoint. You cannot select or grant the retired scope when you create a key.

**Fix:** Compliance Access Key scopes are immutable after creation. [Create a new Compliance Access Key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api) with `read:compliance_org_data` selected, update your integration to use it, then delete the old key. A key that already carries `read:compliance_org_data` is unaffected by the retirement.

### Insufficient scope: user data

**Type:** `permission_error`

```text wrap
Missing required scopes. Got: ['read:compliance_activities'] Needed one of: ['read:compliance_user_data', 'read:org_audit']
```

**Cause:** A key without `read:compliance_user_data` was used to call a chats, messages, files, artifacts, projects, sessions, organization users, user preferences, or group-members endpoint. There are two common paths to this error:

* A Compliance Access Key (`sk-ant-api01-...`) was created without the `read:compliance_user_data` scope.
* A Console Admin API key (`sk-ant-admin01-...`) was used. A key created on the [Admin keys](https://platform.claude.com/keys/admin-keys) page in the Claude Console can’t hold `read:compliance_user_data`.

**Fix:** Use a [Compliance Access Key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api) created in claude.ai with `read:compliance_user_data` selected. If the request really should be Activity Feed only, point the Admin API key at `GET /v1/compliance/activities` instead.

### Insufficient scope: delete

**Type:** `permission_error`

```text wrap
Missing required scopes. Got: ['read:compliance_user_data'] Needed: ['delete:compliance_user_data']
```

**Cause:** A Compliance Access Key without `delete:compliance_user_data` was used to call a `DELETE` endpoint on chats, files, projects, or code artifacts.

**Fix:** [Create a new Compliance Access Key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api) with `delete:compliance_user_data` selected. The delete scope is separate from `read:compliance_user_data` so that read-only audit keys cannot delete content.

### Delete refused by organization settings

**Type:** `permission_error`

**Error code:** `organization_requires_own_api_key` or `organization_compliance_restricted`, returned in `error.details.error_code`

```text wrap
The project's organization has compliance settings under which only an API key created in that organization can delete this kind of project. Nothing was deleted.
```

```text wrap
One of the organizations your API key reaches has compliance settings that do not allow this kind of project to be deleted through the Compliance API, so this request cannot tell whether the project exists. Nothing was deleted.
```

**Cause:** An organization’s compliance settings, not the key’s scopes, blocked the delete. This can happen with either of these calls:

* `DELETE /v1/compliance/apps/projects/{project_id}` on a project in the new projects experience
* `DELETE /v1/compliance/apps/chats/files/{claude_file_id}` on one of that project’s files

The bodies shown are the project delete’s. The file delete words them differently, so identify each response by its error code.

A 403 with no error code can have a message that begins `Your API key can delete this kind of`. It means that the key can delete only in its own organization, which does not hold the project.

Where a key can delete projects in the new projects experience depends on the key:

* A Compliance Access Key created in claude.ai after June 2026 deletes them only in the organization it was created in.
* Keys [created at admin.claude.com](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#keys-under-centralized-management) and most older keys that work across all organizations can delete them in any organization under your parent organization.

**Fix:** Handle each response as follows:

* For `organization_requires_own_api_key`, send the request with a [Compliance Access Key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api) that covers only the project’s organization.
* For `organization_compliance_restricted`, do not retry. If you need the content deleted, contact your Anthropic representative.
* For the 403 with no error code, send the request with a key that covers only the project’s organization.

The `organization_compliance_restricted` response and the 403 with no error code can also come after an earlier call deleted the project. To check whether it is gone, see [Delete a project or file in the new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#delete-a-project-or-file-in-the-new-projects-experience).

## 404 Not Found

A 404 whose message names a resource or a resource type means the ID in the path does not exist or was already deleted. Compliance API deletes are permanent, so a 404 on a previously known ID usually means the content is gone. A Compliance API delete call or a retention policy removed it. For a file or artifact, a user might instead have deleted its chat in claude.ai.

These 404s mean something else:

* **Bare `Not found`:** The request did not authenticate, or the path does not exist. Any endpoint can return it, list endpoints included. See [Request not authenticated](https://platform.claude.com/docs/en/manage-claude/compliance-errors#request-not-authenticated).
* **Bare `Not found` from the Security posture endpoint:** It does not mean that the request did not authenticate. The [Security posture results reference](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/results-reference#handle-errors) lists its causes.
* **`Local sessions are not available.`:** Every local session call returns it, the list included, while the endpoints are unavailable to your parent organization. It does not depend on the session ID and can be temporary. Keep your queued IDs, and see [Local session not found](https://platform.claude.com/docs/en/manage-claude/compliance-errors#local-session-not-found).
* **404 from a `pending` remote session’s messages endpoint:** A session still being provisioned has no transcript yet. Its messages endpoint returns 404 until the session starts. See [Remote session not found](https://platform.claude.com/docs/en/manage-claude/compliance-errors#remote-session-not-found).
* **A file in the new projects experience:** An ID from before the file’s last save usually returns 404 while the file remains. See [File not found](https://platform.claude.com/docs/en/manage-claude/compliance-errors#file-not-found).
* **A project in the new projects experience:** The API doesn’t return every such project, so a 404 doesn’t prove that the project or its files are gone. See [Delete a project or file in the new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#delete-a-project-or-file-in-the-new-projects-experience).

The activity-type strings cited in each Fix, such as `claude_chat_created`, are values you can pass to the Activity Feed `activity_types[]` filter. For every supported value, see [Query compliance activities](https://platform.claude.com/docs/en/api/compliance/activities/list).

### Request not authenticated

**Type:** `not_found_error`

```text wrap
Not found
```

**Cause:** The request did not carry a credential the Compliance API accepts. Either you sent no API key, or the key is not a Compliance Access Key (`sk-ant-api01-...`) or Console Admin API key (`sk-ant-admin01-...`). For example, a Developer API key (`sk-ant-api03-...`) does not work.

The status, type, and message are the same as for a path that does not exist. They do not depend on the endpoint or any resource ID. List endpoints such as `GET /v1/compliance/activities` return this body too. Two endpoints answer these requests with 401 `authentication_error`: `GET /v1/compliance/organizations/{organization_id}/settings` and the Security posture endpoint, `GET /v1/compliance/organizations/{organization_id}/security_posture`. On every endpoint, a Compliance Access Key or Console Admin API key that does not authenticate returns [401 Unauthorized](https://platform.claude.com/docs/en/manage-claude/compliance-errors#401-unauthorized) instead.

**Fix:** Follow the step for your case:

* **Missing or wrong key:** Send the key in the `x-api-key` header and check that it starts with `sk-ant-api01-` or `sk-ant-admin01-`. See [Which key do you need?](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#which-key-do-you-need) for the key types.
* **Flagged message read:** Instead of a key, send an [access token for flagged messages](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#read-a-message). For other causes, see [Every message read returns a 404 error](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api-troubleshooting#every-read-404).
* **`Not found` on one path while others succeed:** If the header and key are right, check that path against the [Compliance API reference](https://platform.claude.com/docs/en/api/compliance).
* **Security posture endpoint:** See [Errors in the Security posture results reference](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/results-reference#handle-errors) instead.
* **Transparency log endpoints:** With a valid key, a bare `Not found` can mean that there is no log this key can read. See [Errors in the transparency log guide](https://platform.claude.com/docs/en/manage-claude/access-transparency-log#errors).
* **[Claude Models on Google Cloud (Anthropic managed)](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed) and [Claude Platform on AWS](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws):** Use the platform’s credentials instead of a key. See [How the Compliance API works](https://platform.claude.com/docs/en/manage-claude/compliance-api#how-the-compliance-api-works).

### Chat not found

**Type:** `not_found_error`

```text wrap
Chat conversation not found: 'claude_chat_01H5CWunD7RpVJ5bHa8RCkja'
```

**Cause:** The chat ID in the path does not match a chat readable through the Compliance API. The chat might have been hard-deleted through a previous Compliance API call or removed by your organization’s retention policy, or it might belong to an organization the calling key cannot read. Chats that a user deleted in claude.ai do not return 404; they remain readable, with `deleted_at` populated, but without their message content.

**Fix:** Confirm the chat ID against a recent `claude_chat_created` or `claude_chat_viewed` activity. If the activity is recent and the read still fails, the chat has been hard-deleted (through this API or by retention-policy expiry) or belongs to an organization outside your key’s scope.

### File not found

**Type:** `not_found_error`

```text wrap
File not found: 0d3b8f72-6c1e-4a59-b2de-7f4c9a1e5b60
```

```text wrap
No file is found with the provided id.
```

**Cause:** The file ID does not exist in an organization your key can read, or the file has been deleted. Deleting a chat in claude.ai usually also deletes the files attached to it, although the chat itself remains listed. For exceptions, see [Content that remains after a delete](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#content-that-remains-after-a-delete).

The metadata, content, and delete endpoints return a body that depends on the ID kind:

* **`claude_file_...` ID:** The first body. It identifies the file by its underlying UUID rather than by the ID sent in the request.
* **`claude_proj_file_...` ID:** The second body. Each save gives the file a new ID, so an ID from before the last save usually returns this body even though the file remains.

**Fix:** Follow the step for the ID kind:

* **`claude_proj_file_...` ID:** List the project’s attachments with `GET /v1/compliance/apps/projects/{project_id}/attachments` to find the file’s current ID.
* **`claude_file_...` ID:** Reconcile against recent `claude_file_uploaded` or `claude_file_deleted` activities.

When you reconcile, also check for the chat’s `claude_chat_deleted` activity, because files deleted along with a chat have no `claude_file_deleted` activity. When your organization’s retention policy deletes a chat, the Activity Feed records no `claude_chat_deleted` activity.

If the file was deleted, its content is gone. Its activity records remain in the feed for the 6-year retention window.

### Generated file or artifact not found

**Type:** `not_found_error`

```text wrap
Generated file not found: 'claude_gen_file_01TbR8wAcCeFhJkLnPqStUvX'
```

```text wrap
Generated file content not found: 'claude_gen_file_01TbR8wAcCeFhJkLnPqStUvX'
```

```text wrap
Artifact version not found: 'claude_artifact_version_01KmNpQrSt3UvWxYz5AbCdEfG'
```

**Cause:** The ID in the path does not match a tool-generated file or artifact version readable through the Compliance API. The generated-file metadata endpoint returns the first body, the content endpoint returns the second, and both artifact endpoints return the third. Generated files and artifacts are deleted with the chat they were created in, including when a user deletes the chat in claude.ai.

**Fix:** Use [Get chat messages](https://platform.claude.com/docs/en/api/compliance/apps/chats/messages/list) to look up the chat the ID came from. If the chat’s `deleted_at` is populated, or a `claude_chat_deleted` activity names the chat, the content is gone; remove the ID from your queue. Otherwise, confirm the ID against the `generated_files` and `artifacts` arrays on the chat’s messages. When your organization’s retention policy deletes a chat, the Activity Feed records no `claude_chat_deleted` activity.

### Project not found

**Type:** `not_found_error`

```text wrap
No project is found with the provided id.
```

```text wrap
No project found with provided id, or it has already been deleted.
```

**Cause:** The project ID does not exist or has been deleted. The project detail, attachments, and collaborators endpoints return the first body; `DELETE /v1/compliance/apps/projects/{project_id}` returns the second.

The API doesn’t return every project in the new projects experience, so these errors can also appear for one that still exists.

**Fix:** Reconcile against recent `claude_project_created` or `claude_project_deleted` activities. The Activity Feed continues to expose the project’s lifecycle events even after the project itself is gone. When your organization’s retention policy deletes a project, the Activity Feed records no `claude_project_deleted` activity.

### Project document not found

**Type:** `not_found_error`

```text wrap
No project document found with the provided id.
```

```text wrap
No project document found with the provided id, or it has already been deleted.
```

**Cause:** The project document ID does not exist or has been deleted. The document content and metadata endpoints return the first body; `DELETE /v1/compliance/apps/projects/documents/{document_id}` returns the second. This error applies to text project documents (`claude_proj_doc_...`), not to project files.

**Fix:** Use `GET /v1/compliance/apps/projects/{project_id}/attachments` to list current attachments. If the document is missing, it was deleted; retrieve it through a `claude_project_document_uploaded` activity record if you only need the metadata. The activity record shows who uploaded the document, when, and to which project, but not its name.

### Local session not found

**Type:** `not_found_error`

```text wrap
Local session not found.
```

**Cause:** The session ID passed to `GET /v1/compliance/apps/sessions/local/{session_id}` or `GET /v1/compliance/apps/sessions/local/{session_id}/messages` does not match a local session readable through the Compliance API. Both endpoints return this one message, without distinguishing the cause, in any of the following cases:

* The ID is not a session in an organization your key can read (including IDs that belong to another parent organization).
* The session never existed.
* [Zero data retention](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention#zero-data-retention-zdr-scope) is in effect for the session.
* All of the session’s activity has aged past the retention period that applies to the organization that ran it.

The `Local session not found.` response has no transient form, because local sessions have no provisioning (`pending`) state; compare [Remote session not found](https://platform.claude.com/docs/en/manage-claude/compliance-errors#remote-session-not-found), where a `pending` session 404s until it starts. A session ID that is not a well-formed `clls_` identifier returns [400 Bad Request](https://platform.claude.com/docs/en/manage-claude/compliance-errors#400-bad-request) instead.

The local session endpoints, including the list endpoint, return a different 404 message, `Local sessions are not available.`, while the endpoints themselves are unavailable to your parent organization. That response does not depend on the session ID; no customer-side key, scope, or setting changes it, and it can be temporary. Both responses carry the `not_found_error` type; the message text is what tells them apart.

**Fix:** Confirm the session ID against `GET /v1/compliance/apps/sessions/local`; see [Sessions on users’ machines](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions). If the session no longer appears in the list, its content has aged past retention (or the session is otherwise no longer in an organization your key can read) and its transcript is not retrievable; remove the ID from your queue. If every call, including the list, returns `Local sessions are not available.`, keep your queued session IDs and retry on your next scheduled run; if the response persists, contact your Anthropic representative and include the `request-id` response header.

### Remote session not found

**Type:** `not_found_error`

```text wrap
Remote session not found.
```

**Cause:** The session ID passed to `GET /v1/compliance/apps/sessions/remote/{session_id}/messages` does not match a session transcript readable through the Compliance API. This occurs in any of the following cases:

* The session ID (`cse_...`) does not exist or the session has been deleted.
* The session belongs to an organization your key cannot read.
* The session’s `status` is still `pending`: a pending session has no transcript yet, so the messages endpoint returns 404 until the session starts.

A session ID that is not a well-formed `cse_` identifier returns [400 Bad Request](https://platform.claude.com/docs/en/manage-claude/compliance-errors#400-bad-request) instead.

**Fix:** Confirm the session ID and its `status` against `GET /v1/compliance/apps/sessions/remote`; see [Sessions in the cloud](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-remote-sessions). If the session is `pending`, retry after it leaves that status. If the session no longer appears in the list, it has been deleted and its transcript is not retrievable.

### Organization, role, or group not found

**Type:** `not_found_error`

```text wrap
The "ce86b5f3-7c16-48b3-a9f3-e1d2c4b8a0f1" organization does not exist or the requester is not authorized to access it.
```

The organization, role, and group endpoints return a 404 `not_found_error` in the standard error format. The organization message names the `org_uuid`; the role and group messages are generic (`Role not found.`, `Group not found.`). This occurs when a path ID (`org_uuid`, `role_id`, or `group_id`) does not exist or no longer belongs to a tree the calling key can read.

**Cause:** The ID in the path does not match a record readable through the Compliance API. Roles and groups can be deleted, and organizations can be unlinked from the parent tree.

**Fix:** Verify the ID against the corresponding list endpoint, and reconcile against recent organization, role, or group activities in the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed).

### Organization settings not available

**Type:** `not_found_error`

```text wrap
organization `91012d09-e48b-438e-a489-1bebfd8fa6f9` not found in this organization's hierarchy
```

**Cause:** `GET /v1/compliance/organizations/{organization_id}/settings` returns this 404 in three cases:

* The `organization_id` is not one of the organizations that your key covers.
* The `organization_id` is not a valid UUID.
* The settings endpoint is not enabled for your parent organization.

The endpoint intentionally returns the same body in all three cases, so a 404 does not reveal whether an organization exists.

**Fix:** Verify the ID against [List organizations](https://platform.claude.com/docs/en/api/compliance/organizations/list). If a known-good organization ID still returns 404, the settings endpoint is not enabled for your parent organization; contact your Anthropic representative.

## 409 Conflict

The request is well-formed and authorized but conflicts with the resource’s current state. The body carries the `invalid_request_error` type, which 400 responses also use, so distinguish a conflict by the 409 status code rather than by `error.type`.

### Project has attached chats

**Type:** `invalid_request_error`

```text wrap
The "claude_proj_01KGp4eZNug9ri4kE35RSppq" project cannot be deleted as it has chats attached to it. Delete or detach all chats, and try deleting the project again.
```

**Cause:** `DELETE /v1/compliance/apps/projects/{project_id}` was called on a classic project (`is_coordinated` is `false`) that still has chats attached.

**Fix:** List the project’s chats with `GET /v1/compliance/apps/chats?user_ids[]={user_id}&project_ids[]={project_id}` (the `project_ids[]` filter requires at least one `user_ids[]` value; enumerate IDs through [List organization users](https://platform.claude.com/docs/en/manage-claude/compliance-org-data#list-organization-users)), delete each one with `DELETE /v1/compliance/apps/chats/{claude_chat_id}`, and then retry the project delete.

### Project has sessions this API cannot delete

**Type:** `invalid_request_error`

```text wrap
The "chan_01Hq7ZkXw3Tn5vB8mRc2LdPy" project was not deleted as it has sessions attached to it that this API cannot delete.
```

**Cause:** `DELETE /v1/compliance/apps/projects/{project_id}` was called on a project in the new projects experience. Any of these can cause the error:

* The project holds a session that this endpoint cannot delete. Examples are a thread connected to the owner’s computer and a thread session that another user owns or started.
* A chat is connected to the owner’s computer.
* The project has more than 5,000 sessions.

This request deleted nothing. Sessions that an earlier request for the project deleted stay deleted.

**Fix:** A retry returns the same response until the cause is removed. For a thread connected to the owner’s computer, the owner can do one of these:

* Disconnect the computer from the thread in Claude.
* Resolve the thread.
* Delete the thread.

Then, send the delete again.

In most cases, the owner can delete the project in Claude instead. That delete can also leave some sessions.

If neither works, contact your Anthropic representative and include the `request-id` response header.

## 429 Too Many Requests

Requests to the Compliance API are limited to **600 requests per minute for each [parent organization](https://platform.claude.com/docs/en/manage-claude/compliance-api#how-the-compliance-api-works)**. The limit is one budget shared across every key under the parent (Compliance Access Keys and the Admin API keys of all linked organizations) and across every `/v1/compliance/*` endpoint. Some requests also count against another limit for each parent organization. The remote session endpoints carry a second request budget, and their list has a lower limit for requests with `order_by=updated_at`. The Security posture endpoint has a lower limit of its own. For a standalone Claude Console organization, which has no parent organization, the 600-request budget applies to the organization itself and is shared across its Admin API keys. Contact your Anthropic representative if your integration needs a higher limit.

One 429 is different: on a very large session, the local session messages endpoint might return [Server busy reading large transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-errors#server-busy-reading-large-transcripts), which is not a rate limit and not a limit on your organization. Its entry, at the end of this section, says how to identify it and what to do.

Once your API key authenticates, Compliance API responses report the shared budget, so your client can throttle proactively instead of waiting for a 429. Responses from Security posture, and from the remote session list with `order_by=updated_at`, can report their own limit instead, as described later in this section. Each response uses the standard [rate-limit response headers](https://platform.claude.com/docs/en/api/rate-limits#response-headers):

* `anthropic-ratelimit-requests-limit` is the per-minute request budget.
* `anthropic-ratelimit-requests-remaining` is the budget left in the current window.
* `anthropic-ratelimit-requests-reset` is the RFC 3339 timestamp when the window resets and the full budget is restored.

A 429 response also carries a `retry-after` header with the number of seconds to wait before sending the next request. This value might include a small safety margin beyond `anthropic-ratelimit-requests-reset`; honor `retry-after`.

```http
HTTP/1.1 429 Too Many Requests
date: Tue, 21 Apr 2026 14:38:02 GMT
retry-after: 25
anthropic-ratelimit-requests-limit: 600
anthropic-ratelimit-requests-remaining: 0
anthropic-ratelimit-requests-reset: 2026-04-21T14:38:25Z
```

```json
{
  "error": {
    "type": "rate_limit_error",
    "message": "Compliance API rate limit of 600 requests per minute per parent organization has been exceeded. Retry after the time indicated by the retry-after header. Quote the request-id response header when contacting Anthropic support."
  }
}
```

**Cause:** Your requests exhausted one of these limits:

* The shared limit. Your parent organization (or standalone Claude Console organization) sent more than 600 requests to `/v1/compliance/*` in a 1-minute window. The count covers all keys that share its budget.
* The remote session endpoints’ second request budget.
* The remote session list’s limit for `order_by=updated_at`.
* The Security posture endpoint’s own limit.
* A separate delete budget for your parent organization. A project or file delete in the new projects experience can exhaust it.

The rest of this section describes the limits after the first.

**Fix:** Wait the number of seconds in the `retry-after` header, then retry. If the header is absent (for example, stripped by an intermediary), fall back to exponential backoff (start at 1 second, double up to 60 seconds). Do not advance your pagination cursor on a 429: the failed request returned no data, so the cursor from the last successful page is still correct.

Requests that fail authentication (a missing or unrecognized key, or a Claude API key rather than a Compliance Access Key or Admin API key) are rejected before the rate limiter and do not consume quota. A valid key that lacks the endpoint’s required scope consumes one quota unit before the 403 is returned. On Security posture, the scope is checked before the rate limit, so that 403 uses no quota. That endpoint also has a lower limit of its own, keyed to your parent organization like the shared limit. A request there that the shared limit lets through also counts against the endpoint’s own limit, so a request that the endpoint’s own limit refuses has still used one request of the shared limit. The endpoint’s `anthropic-ratelimit-requests-*` headers describe the limit that refused the request, or else the one with fewer requests left. A 404 counts against both limits when Security posture isn’t available to the requested organization, when the Security posture page has been turned off for that organization, or when the endpoint doesn’t serve that organization.

The [local session endpoints](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions) count only against the shared limit. The [remote session endpoints](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-remote-sessions) also carry a second request budget, keyed to your parent organization like the shared limit, on top of it. A 429 from that budget carries a `retry-after` header that is always `1` (a minimum wait, not the actual reset time). Any `anthropic-ratelimit-*` headers on that response describe the shared limit rather than this budget, so back off exponentially if the 429 repeats. A remote session list request with `order_by=updated_at` that the shared limit lets through also counts against a lower limit for that order. Its `anthropic-ratelimit-requests-*` headers describe whichever of these two limits refused the request, or else the one of the two with fewer requests left. One 429 comes from no request budget: [Server busy reading large transcripts](https://platform.claude.com/docs/en/manage-claude/compliance-errors#server-busy-reading-large-transcripts), which only the local session messages endpoint returns.

These deletes in the new projects experience also count against a delete budget for your parent organization, on top of the shared limit:

* The project delete (`DELETE /v1/compliance/apps/projects/{project_id}`) on a project in the new projects experience
* The file delete (`DELETE /v1/compliance/apps/chats/files/{claude_file_id}`) on one of its files

A 429 from that budget carries a `retry-after` header of `1`. That is a minimum wait, so back off exponentially if the 429 repeats. For how a project delete proceeds over several calls, see [Delete a project or file in the new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#delete-a-project-or-file-in-the-new-projects-experience).

If you poll the [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) on a schedule, budget your aggregate request rate (across all keys, linked organizations, and concurrent workers) below the shared limit. Watch `anthropic-ratelimit-requests-remaining` to slow down before you reach it. See [Design your compliance integration](https://platform.claude.com/docs/en/manage-claude/compliance-integration-patterns#choose-a-feed-consumption-pattern) for choosing between window-polling and cursor-driven ingestion.

### Server busy reading large transcripts

**Type:** `rate_limit_error`

**Error code:** `transcript_read_server_busy`, returned in `error.details.error_code`

```text wrap
Too many large session transcripts are being read at once. This is not a limit on your organization. Retry this request after the number of seconds in the retry-after header.
```

**Cause:** `GET /v1/compliance/apps/sessions/local/{session_id}/messages` might return this 429 for a page of a very large session. Only this endpoint returns this error, and it might occur with either `order` value. It is not a rate limit and not a limit on your organization: it does not mean you exceeded the shared limit or any other request budget. This error shares the 429 status code and the `rate_limit_error` type with the rate-limit responses, so identify it by its error code, not by the message text, which might be reworded.

**Fix:** Wait the number of seconds in the `retry-after` header, then send the same request again, unchanged: keep the same `page` value, or none if the request had none. If the retry returns this error again, wait and retry in the same way. If the `retry-after` header is absent, fall back to exponential backoff (start at 1 second, double up to 60 seconds). If this error keeps recurring across runs, contact your Anthropic representative and include the `request-id` response header.

## 500 Internal Server Error

A 500 from the Compliance API carries an `x-should-retry: false` response header when the failure is deterministic. The Anthropic SDK honors this header automatically. If you use a generic HTTP retry library that retries on every 5xx, suppress retries when `x-should-retry` is `false`; retrying this error fails identically on every attempt.

A 500 without the `x-should-retry: false` header is transient. Retry it with exponential backoff (start at 1 second, double up to 60 seconds). The same applies to 502, 503, 504, and 529 responses, except for these 503s:

* A small set of [local session 503s](https://platform.claude.com/docs/en/manage-claude/compliance-errors#local-sessions-temporarily-unavailable). They depend on an organization’s settings or encryption key rather than on load.
* A 503 whose `error.details.error_code` is `deletion_not_run` and that carries `x-should-retry: false`. See [Delete not run](https://platform.claude.com/docs/en/manage-claude/compliance-errors#delete-not-run).
* A 503 whose code is `organization_data_location_unknown`. See [Delete not run](https://platform.claude.com/docs/en/manage-claude/compliance-errors#delete-not-run).
* A Security posture 503, which can keep recurring for one organization. See [Security posture errors](https://platform.claude.com/docs/en/manage-claude/compliance-security-posture/results-reference#handle-errors).

On the project and file deletes for the new projects experience, a 503 with no error code means that the delete might have run in part or in full. Retry it as you would after a timeout. See [Delete a project or file in the new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#delete-a-project-or-file-in-the-new-projects-experience).

See [Claude API errors](https://platform.claude.com/docs/en/api/errors) for the platform-wide retry semantics.

### Local sessions temporarily unavailable

**Type:** `overloaded_error`

```text wrap
The local-sessions index is temporarily unavailable. Try again shortly.
```

```text wrap
Captured content is temporarily unavailable. Try again shortly.
```

```text wrap
The local-sessions index cannot currently evaluate retention overrides for this page. Try again later.
```

```text wrap
The tags of one or more sessions can't be read right now. Try again after the number of seconds in the `Retry-After` header.
```

**Cause:** The [local session endpoints](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#retrieve-local-sessions) return 503 with one of these bodies. All four share the `overloaded_error` type, so this is one of the few errors on this page where you need the message text, not `error.type`, to tell the conditions apart:

* The `index is temporarily unavailable` body means session listings are briefly unavailable because of load or a backend condition. This is transient.
* The `Captured content` body means a session’s transcript content cannot be returned right now. This is usually transient too. In organizations that use [customer-managed encryption keys](https://platform.claude.com/docs/en/manage-claude/cmek), the messages endpoint also returns this body for every page that contains content your customer-managed key cannot decrypt, for example because you disabled, revoked, or destroyed the key, or because the key cannot be reached. In that case the error persists for as long as the key cannot be used. The message text is the same either way, so the only signal that the key is the cause is that the error keeps recurring for that organization. An unusable key is never reported as `not_captured`.
* The `retention overrides` body means a retention or data-handling setting that applies to one or more sessions in the requested range could not be evaluated yet. On the retrieve and messages endpoints it reads `for this session` instead of `for this page`. It depends on the data and settings of the organization that ran the session rather than on load, and it can persist for an extended period.
* The `tags of one or more sessions` body means the API cannot read a [session’s tags](https://platform.claude.com/docs/en/manage-claude/compliance-sessions#tags-on-a-local-session).

**Fix:** Handle each body as follows:

* For the two `Try again shortly.` bodies, retry with exponential backoff and do not advance your `page` cursor, because the failed request returned no data.
* If the `Captured content` body keeps recurring on the messages endpoint for an organization that uses a customer-managed key, treat it as persistent: stop walking that organization’s transcripts and check the key’s status in your key management service. Transcripts in other linked organizations, and session metadata everywhere, are unaffected. If you retry on a later run, restart each session’s walk without `page`, because messages page cursors expire 24 hours after the walk’s first page.
* For the `Try again later.` body, do not hold a walk open waiting for it to clear. On the list endpoint, either retry later by restarting without the `page` parameter (a list page token older than 24 hours is still accepted but is re-evaluated against the current retention boundary, so a parked walk can skip sessions), or narrow the `created_at` window until the request succeeds and export the skipped range separately on a later run. On the retrieve and messages endpoints, skip that session ID, continue with the rest of your export, and retry the session on a later run. Messages page cursors expire 24 hours after the walk’s first page, so restart that session’s walk without `page` when you return to it.
* For the `tags of one or more sessions` body, retry with exponential backoff, waiting at least the number of seconds in the `retry-after` header. Do not advance your `page` cursor.

If any of these conditions recurs across runs, contact your Anthropic representative and include the `request-id` response header. For the customer-managed key case, do this only if the error continues while that key is usable.

For service-wide incidents, check [status.anthropic.com](https://status.anthropic.com).

### Delete not run

**Type:** `overloaded_error`

**Error code:** `deletion_not_run`, returned in `error.details.error_code`

```text wrap
The delete was not run, and nothing was deleted.
```

**Cause:** One of these deletes could not run:

* `DELETE /v1/compliance/apps/projects/{project_id}` on a project in the [new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#the-new-projects-experience)
* `DELETE /v1/compliance/apps/chats/files/{claude_file_id}` on one of its files

This request deleted nothing. But an earlier request for the same project might have deleted some of its sessions.

These endpoints can also return a 503 with the error code `organization_data_location_unknown` and this body:

```text wrap
Anthropic cannot establish where an organization's data is stored, so nothing was deleted.
```

**Fix:** Check the `x-should-retry` response header:

* If it is `true`, retry with exponential backoff. The condition can last for a while.
* If it is `false`, do not retry, because a retry returns the same response. The header is always `false` for `organization_data_location_unknown`.

An earlier call might already have deleted the project. To check, see [Delete a project or file in the new projects experience](https://platform.claude.com/docs/en/manage-claude/compliance-content-data#delete-a-project-or-file-in-the-new-projects-experience). If you still need the content deleted, contact your Anthropic representative and include the `request-id` response header.

## Next steps

<CardGroup cols={2}>
  <Card title="Compliance API FAQ" href="https://platform.claude.com/docs/en/manage-claude/compliance-faq">
    Common questions about access, scopes, retention, and integration.
  </Card>

  <Card title="Claude API errors" href="https://platform.claude.com/docs/en/api/errors">
    The platform-wide error catalog and retry semantics.
  </Card>
</CardGroup>
