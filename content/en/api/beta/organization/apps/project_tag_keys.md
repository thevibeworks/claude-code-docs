---
title: Project Tag Keys
url: https://platform.claude.com/docs/en/api/beta/organization/apps/project_tag_keys
---

# Project Tag Keys

## List Project Tag Keys

**GET** `/v1/organizations/apps/project_tag_keys`

List the organization's tag keys, newest first.

**Accepted credentials:** an organization-level Admin API key with the `read:project_tags` scope.

Every request must include the beta header `anthropic-beta: ce-project-tags-2026-10-09`. The SDKs and the `ant` CLI send it for you. A request without it, or from an organization that doesn't have access to project tags, returns `404`. The Admin API for project tags is in beta for eligible Claude Enterprise organizations. See [Before you begin](https://platform.claude.com/docs/en/manage-claude/project-tags?sdk_languages=http#before-you-begin).

### Query parameters

- `include_archived: optional boolean`

  Whether to include archived tag keys. Defaults to `false`.

  default: false

- `limit: optional number`

  Number of items to return per page.

  Defaults to `20`. Ranges from `1` to `1000`.

  default: 20, minimum: 1, maximum: 1000

- `page: optional string`

  Cursor from the previous response's `next_page`. Send it with the same `include_archived` as that request. Otherwise, the request returns `400`.

  maxLength: 1024

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": array of AnthropicBeta`

  This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in this header.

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

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

### Returns

- `data: array of BetaProjectTagKey`

  Tag keys on this page, newest first.

  - `type: "project_tag_key"`

    Object type. Always `project_tag_key`.

    default: project_tag_key

  - `id: string`

    ID of the tag key (prefixed `tkey_`).

  - `allow_any_value: boolean`

    Whether a project can be given a value that is not on the key's list. If `true`, it can be given any valid value except the key's archived listed values. If `false`, it can be given only the key's active listed values.

  - `archived_at: string or null`

    RFC 3339 datetime at which the tag key was archived, or `null` while it is active.

    format: date-time

  - `created_at: string`

    RFC 3339 datetime at which the tag key was created.

    format: date-time

  - `key: string`

    The key's name, as it appears in a project's `tags`.

- `next_page: string or null`

  Opaque cursor for the next page, or `null` if there are no more results. Pass it as `page`.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `sandbox_egress_restricted` (HTTP status 403)

  The request came from a Claude sandbox with restricted network access, which is not allowed to make this request. Send it from outside the sandbox, or from a sandbox with unrestricted network access.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/apps/project_tag_keys \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: ce-project-tags-2026-10-09' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "id",
      "allow_any_value": true,
      "archived_at": "2019-12-27T18:11:19.117Z",
      "created_at": "2019-12-27T18:11:19.117Z",
      "key": "key",
      "type": "project_tag_key"
    }
  ],
  "next_page": "next_page"
}
```

## Get Project Tag Key

**GET** `/v1/organizations/apps/project_tag_keys/{project_tag_key_id}`

Retrieve a tag key, archived or not.

**Accepted credentials:** an organization-level Admin API key with the `read:project_tags` scope.

Every request must include the beta header `anthropic-beta: ce-project-tags-2026-10-09`. The SDKs and the `ant` CLI send it for you. A request without it, or from an organization that doesn't have access to project tags, returns `404`. The Admin API for project tags is in beta for eligible Claude Enterprise organizations. See [Before you begin](https://platform.claude.com/docs/en/manage-claude/project-tags?sdk_languages=http#before-you-begin).

### Path parameters

- `project_tag_key_id: string`

  ID of the tag key (prefixed `tkey_`).

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": array of AnthropicBeta`

  This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in this header.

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

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

### Returns

- `BetaProjectTagKey object`

  One tag key the organization defined in claude.ai.

  - `type: "project_tag_key"`

    Object type. Always `project_tag_key`.

    default: project_tag_key

  - `id: string`

    ID of the tag key (prefixed `tkey_`).

  - `allow_any_value: boolean`

    Whether a project can be given a value that is not on the key's list. If `true`, it can be given any valid value except the key's archived listed values. If `false`, it can be given only the key's active listed values.

  - `archived_at: string or null`

    RFC 3339 datetime at which the tag key was archived, or `null` while it is active.

    format: date-time

  - `created_at: string`

    RFC 3339 datetime at which the tag key was created.

    format: date-time

  - `key: string`

    The key's name, as it appears in a project's `tags`.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `sandbox_egress_restricted` (HTTP status 403)

  The request came from a Claude sandbox with restricted network access, which is not allowed to make this request. Send it from outside the sandbox, or from a sandbox with unrestricted network access.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/apps/project_tag_keys/$PROJECT_TAG_KEY_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: ce-project-tags-2026-10-09' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "id": "id",
  "allow_any_value": true,
  "archived_at": "2019-12-27T18:11:19.117Z",
  "created_at": "2019-12-27T18:11:19.117Z",
  "key": "key",
  "type": "project_tag_key"
}
```

## Domain types

### Beta Project Tag Key

- `BetaProjectTagKey object`

  One tag key the organization defined in claude.ai.

  - `type: "project_tag_key"`

    Object type. Always `project_tag_key`.

    default: project_tag_key

  - `id: string`

    ID of the tag key (prefixed `tkey_`).

  - `allow_any_value: boolean`

    Whether a project can be given a value that is not on the key's list. If `true`, it can be given any valid value except the key's archived listed values. If `false`, it can be given only the key's active listed values.

  - `archived_at: string or null`

    RFC 3339 datetime at which the tag key was archived, or `null` while it is active.

    format: date-time

  - `created_at: string`

    RFC 3339 datetime at which the tag key was created.

    format: date-time

  - `key: string`

    The key's name, as it appears in a project's `tags`.

### Beta Tag Key Archived Error Details

- `BetaTagKeyArchivedErrorDetails object`

  - `error_code: "tag_key_archived"`

### Beta Tag Key Not List Error Details

- `BetaTagKeyNotListErrorDetails object`

  - `error_code: "tag_key_not_list"`

### Beta Tag Value Archived Error Details

- `BetaTagValueArchivedErrorDetails object`

  - `error_code: "tag_value_archived"`

### Beta Tag Value Not On List Error Details

- `BetaTagValueNotOnListErrorDetails object`

  - `error_code: "tag_value_not_on_list"`

### Beta Too Many Listed Tag Values Error Details

- `BetaTooManyListedTagValuesErrorDetails object`

  - `error_code: "too_many_listed_tag_values"`

### Beta Too Many Unlisted Tag Values Error Details

- `BetaTooManyUnlistedTagValuesErrorDetails object`

  - `error_code: "too_many_unlisted_tag_values"`

### Beta Unknown Tag Key Error Details

- `BetaUnknownTagKeyErrorDetails object`

  - `error_code: "unknown_tag_key"`

## Errors

### tag_key_archived

HTTP status 400

- `error_code: "tag_key_archived"`

  The tag key is archived. Values cannot be added to it, and a project's value for it can only be removed or sent back unchanged.

  - `details: BetaTagKeyArchivedErrorDetails`

    - `error_code: "tag_key_archived"`

### tag_key_not_list

HTTP status 400

- `error_code: "tag_key_not_list"`

  The tag key accepts any value, so this API does not list its values or add values to it. An owner can switch it to a list in claude.ai's settings.

  - `details: BetaTagKeyNotListErrorDetails`

    - `error_code: "tag_key_not_list"`

### tag_value_archived

HTTP status 400

- `error_code: "tag_value_archived"`

  The tag key accepts any value except the archived values on its list, and this is one of them, so only a project that already has it can keep it. Use another value.

  - `details: BetaTagValueArchivedErrorDetails`

    - `error_code: "tag_value_archived"`

### tag_value_not_on_list

HTTP status 400

- `error_code: "tag_value_not_on_list"`

  The tag key accepts only its active listed values, or the value the project already has. Add the value to the list first; an archived value must be made active again in claude.ai's settings.

  - `details: BetaTagValueNotOnListErrorDetails`

    - `error_code: "tag_value_not_on_list"`

### too_many_listed_tag_values

HTTP status 400

- `error_code: "too_many_listed_tag_values"`

  The tag key already has the maximum number of active values on its list. Archive values in claude.ai's settings first.

  - `details: BetaTooManyListedTagValuesErrorDetails`

    - `error_code: "too_many_listed_tag_values"`

### too_many_unlisted_tag_values

HTTP status 400

- `error_code: "too_many_unlisted_tag_values"`

  The tag key accepts any value and has reached its limit of different values that are not on its list. Use a value it has had before, use another tag key, or have an owner switch it to a list in claude.ai's settings and add the value to the list.

  - `details: BetaTooManyUnlistedTagValuesErrorDetails`

    - `error_code: "too_many_unlisted_tag_values"`

### unknown_tag_key

HTTP status 400

- `error_code: "unknown_tag_key"`

  A key in `tags` does not exactly match the name of one of the organization's tag keys (case-sensitive).

  - `details: BetaUnknownTagKeyErrorDetails`

    - `error_code: "unknown_tag_key"`

## Project Tag Keys › Values

### List Project Tag Values

**GET** `/v1/organizations/apps/project_tag_keys/{project_tag_key_id}/values`

List the values on a tag key's list, ordered by their lower-case form.

If the key's `allow_any_value` is `true`, the request returns a `400` with error code `tag_key_not_list`, even if the key still has a list from before it was switched to allow any value.

**Accepted credentials:** an organization-level Admin API key with the `read:project_tags` scope.

Every request must include the beta header `anthropic-beta: ce-project-tags-2026-10-09`. The SDKs and the `ant` CLI send it for you. A request without it, or from an organization that doesn't have access to project tags, returns `404`. The Admin API for project tags is in beta for eligible Claude Enterprise organizations. See [Before you begin](https://platform.claude.com/docs/en/manage-claude/project-tags?sdk_languages=http#before-you-begin).

#### Path parameters

- `project_tag_key_id: string`

  ID of the tag key (prefixed `tkey_`).

#### Query parameters

- `include_archived: optional boolean`

  Whether to include archived values. Defaults to `false`.

  default: false

- `limit: optional number`

  Number of items to return per page.

  Defaults to `20`. Ranges from `1` to `100`.

  default: 20, minimum: 1, maximum: 100

- `page: optional string`

  Cursor from the previous response's `next_page`. Send it with the same `include_archived` and `prefix` as that request. Otherwise, the request returns `400`.

  maxLength: 48000

- `prefix: optional string`

  Only return values that begin with this text, ignoring letter case. Must be 1 to 256 characters.

  minLength: 1, maxLength: 256

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": array of AnthropicBeta`

  This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in this header.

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

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

#### Returns

- `data: array of BetaProjectTagValue`

  Listed values on this page, ordered by their lower-case form.

  - `type: "project_tag_value"`

    Object type. Always `project_tag_value`.

    default: project_tag_value

  - `archived_at: string or null`

    RFC 3339 datetime at which the value was archived, or `null` while it is active.

    format: date-time

  - `created_at: string`

    RFC 3339 datetime at which the tag key first had this value, whether it was added to the list or set on a project.

    format: date-time

  - `project_tag_key_id: string`

    ID of the tag key the value belongs to (prefixed `tkey_`).

  - `value: string`

    The value's text. Unique within its tag key and matched exactly, including letter case.

- `next_page: string or null`

  Opaque cursor for the next page, or `null` if there are no more results. Pass it as `page`.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `tag_key_not_list` (HTTP status 400)

  The tag key accepts any value, so this API does not list its values or add values to it. An owner can switch it to a list in claude.ai's settings.

- `sandbox_egress_restricted` (HTTP status 403)

  The request came from a Claude sandbox with restricted network access, which is not allowed to make this request. Send it from outside the sandbox, or from a sandbox with unrestricted network access.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/apps/project_tag_keys/$PROJECT_TAG_KEY_ID/values \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: ce-project-tags-2026-10-09' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "data": [
    {
      "archived_at": "2019-12-27T18:11:19.117Z",
      "created_at": "2019-12-27T18:11:19.117Z",
      "project_tag_key_id": "project_tag_key_id",
      "type": "project_tag_value",
      "value": "value"
    }
  ],
  "next_page": "next_page"
}
```

### Add Project Tag Value

**POST** `/v1/organizations/apps/project_tag_keys/{project_tag_key_id}/values`

Add a value to a tag key's list. A value that's already on the list is returned unchanged. If it's archived, it stays archived, so check `archived_at` in the response.

If the key's `allow_any_value` is `true`, the request returns a `400` with error code `tag_key_not_list`. If the key is archived, it returns a `400` with error code `tag_key_archived`.

**Accepted credentials:** an organization-level Admin API key with the `write:project_tags` scope.

Every request must include the beta header `anthropic-beta: ce-project-tags-2026-10-09`. The SDKs and the `ant` CLI send it for you. A request without it, or from an organization that doesn't have access to project tags, returns `404`. The Admin API for project tags is in beta for eligible Claude Enterprise organizations. See [Before you begin](https://platform.claude.com/docs/en/manage-claude/project-tags?sdk_languages=http#before-you-begin).

A write that returns `503` may have applied. Retrying it is safe.

#### Path parameters

- `project_tag_key_id: string`

  ID of the tag key (prefixed `tkey_`).

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": array of AnthropicBeta`

  This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in this header.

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

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

#### Body parameters

- `value: string`

  The value to add, 1 to 256 characters. A value that's already on the list, compared exactly and case-sensitively, is returned unchanged. If it's archived, it stays archived, so check `archived_at` in the response.

  minLength: 1, maxLength: 256

#### Returns

- `BetaProjectTagValue object`

  One of a tag key's listed values.

  - `type: "project_tag_value"`

    Object type. Always `project_tag_value`.

    default: project_tag_value

  - `archived_at: string or null`

    RFC 3339 datetime at which the value was archived, or `null` while it is active.

    format: date-time

  - `created_at: string`

    RFC 3339 datetime at which the tag key first had this value, whether it was added to the list or set on a project.

    format: date-time

  - `project_tag_key_id: string`

    ID of the tag key the value belongs to (prefixed `tkey_`).

  - `value: string`

    The value's text. Unique within its tag key and matched exactly, including letter case.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `invalid_tag_value` (HTTP status 400)

  A tag value is not a string of 1 to 256 characters with no leading or trailing whitespace, no `anthropic:` prefix in any letter case, and no control, line-break, invisible or blank-looking characters. A project's tags also take `null`, which removes a key's value.

- `tag_key_archived` (HTTP status 400)

  The tag key is archived. Values cannot be added to it, and a project's value for it can only be removed or sent back unchanged.

- `tag_key_not_list` (HTTP status 400)

  The tag key accepts any value, so this API does not list its values or add values to it. An owner can switch it to a list in claude.ai's settings.

- `too_many_listed_tag_values` (HTTP status 400)

  The tag key already has the maximum number of active values on its list. Archive values in claude.ai's settings first.

- `sandbox_egress_restricted` (HTTP status 403)

  The request came from a Claude sandbox with restricted network access, which is not allowed to make this request. Send it from outside the sandbox, or from a sandbox with unrestricted network access.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/apps/project_tag_keys/$PROJECT_TAG_KEY_ID/values \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: ce-project-tags-2026-10-09' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "value": "x"
        }'
```

##### Response (200)

```json
{
  "archived_at": "2019-12-27T18:11:19.117Z",
  "created_at": "2019-12-27T18:11:19.117Z",
  "project_tag_key_id": "project_tag_key_id",
  "type": "project_tag_value",
  "value": "value"
}
```
