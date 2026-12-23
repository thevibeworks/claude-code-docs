---
title: Bundles
url: https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles
---

# Bundles

## List Bundles

**GET** `/v1/organizations/claude_tag/bundles`

List the organization's Bundles, newest first by `created_at`. A Bundle that Claude Tag manages for itself is not listed.

### Query parameters

- `limit: optional number`

  Number of items to return per page, between 1 and 100. Defaults to 20.

  format: int32

- `page: optional string`

  Opaque cursor from a previous response's `next_page`.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

- `data: array of BetaClaudeTagBundle`

  Bundles on this page, newest first.

  - `type: "bundle"`

  - `id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle was created.

    format: date-time

  - `description: string or null`

    What the Bundle is for. Null when it has none.

  - `display_name: string`

    The Bundle's name. Always set.

  - `instructions: string or null`

    Instructions for Claude, added to the instructions of every session that can use the Bundle. Null when it has none.

  - `updated_at: string`

    Time of the last change to the Bundle.

    format: date-time

- `next_page: string or null`

  Cursor for the next page. Null on the last page.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "id",
      "created_at": "2019-12-27T18:11:19.117Z",
      "description": "description",
      "display_name": "display_name",
      "instructions": "instructions",
      "type": "bundle",
      "updated_at": "2019-12-27T18:11:19.117Z"
    }
  ],
  "next_page": "next_page"
}
```

## Create Bundle

**POST** `/v1/organizations/claude_tag/bundles`

Create a Bundle. The new Bundle grants nothing and is not attached to anything. Two Bundles can have the same `display_name`, so sending the request again creates a second Bundle. After a timeout or a 5xx error, wait briefly, then list the Bundles before you send the request again. The request returns 400 if the organization already has 400 or more Bundles.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

### Body parameters

- `display_name: string`

  The Bundle's name: a single line of up to 200 bytes (UTF-8) that is not blank. Another Bundle can have the same name.

- `description: optional string or null`

  What the Bundle is for, up to 2,000 bytes (UTF-8). Leading and trailing white space is removed. If null or blank, the Bundle has no description.

- `instructions: optional string or null`

  Instructions for Claude, up to 10,000 bytes (UTF-8), added to the instructions of every session that can use the Bundle. If null or empty, the Bundle has no instructions.

### Returns

- `BetaClaudeTagBundle object`

  A named set of access that Claude can use in a Slack channel or a Slack workspace: connectors, Plugins, repositories, credentials, and domains. You can create and edit a Bundle in claude.ai or through this API. You can change its connectors or delete the Bundle only in claude.ai.

  - `type: "bundle"`

  - `id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle was created.

    format: date-time

  - `description: string or null`

    What the Bundle is for. Null when it has none.

  - `display_name: string`

    The Bundle's name. Always set.

  - `instructions: string or null`

    Instructions for Claude, added to the instructions of every session that can use the Bundle. Null when it has none.

  - `updated_at: string`

    Time of the last change to the Bundle.

    format: date-time

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_limit_exceeded` (HTTP status 400)

  The organization has reached the limit on Bundles.

- `cmek_not_ruled_out` (HTTP status 400)

  The request is not supported for an organization that may use customer-managed encryption keys.

- `cmek_operation_unsupported` (HTTP status 400)

  The request is not supported for an organization that uses customer-managed encryption keys.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `remote_sessions_not_enabled` (HTTP status 403)

  Remote sessions are not enabled for the organization.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "display_name": "display_name"
        }'
```

#### Response (200)

```json
{
  "id": "id",
  "created_at": "2019-12-27T18:11:19.117Z",
  "description": "description",
  "display_name": "display_name",
  "instructions": "instructions",
  "type": "bundle",
  "updated_at": "2019-12-27T18:11:19.117Z"
}
```

## Get Bundle

**GET** `/v1/organizations/claude_tag/bundles/{bundle_id}`

Get one Bundle. What the Bundle grants is not returned. Get Bundle Plugins, Get Bundle Repositories, List Bundle Credentials, and List Bundle Domains return its Plugins, repositories, credentials (without any secret), and domains.

### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

- `BetaClaudeTagBundle object`

  A named set of access that Claude can use in a Slack channel or a Slack workspace: connectors, Plugins, repositories, credentials, and domains. You can create and edit a Bundle in claude.ai or through this API. You can change its connectors or delete the Bundle only in claude.ai.

  - `type: "bundle"`

  - `id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle was created.

    format: date-time

  - `description: string or null`

    What the Bundle is for. Null when it has none.

  - `display_name: string`

    The Bundle's name. Always set.

  - `instructions: string or null`

    Instructions for Claude, added to the instructions of every session that can use the Bundle. Null when it has none.

  - `updated_at: string`

    Time of the last change to the Bundle.

    format: date-time

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "id": "id",
  "created_at": "2019-12-27T18:11:19.117Z",
  "description": "description",
  "display_name": "display_name",
  "instructions": "instructions",
  "type": "bundle",
  "updated_at": "2019-12-27T18:11:19.117Z"
}
```

## Update Bundle

**POST** `/v1/organizations/claude_tag/bundles/{bundle_id}`

Change a Bundle's name, description, or instructions. The update is partial: a field left out is unchanged. To clear `description` or `instructions`, send null or an empty string. The later of two updates wins. Sessions that start after the change use the new instructions; sessions already running keep the ones they started with. Some Bundles are managed in claude.ai, and an update of one returns 400.

### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

### Body parameters

- `description: optional string or null`

  What the Bundle is for, up to 2,000 bytes (UTF-8). Leading and trailing white space is removed. Null or blank clears it.

- `display_name: optional string`

  The Bundle's name: a single line of up to 200 bytes (UTF-8) that is not blank. Another Bundle can have the same name.

- `instructions: optional string or null`

  Instructions for Claude, up to 10,000 bytes (UTF-8), added to the instructions of every session that can use the Bundle. Null or an empty string clears them.

### Returns

- `BetaClaudeTagBundle object`

  A named set of access that Claude can use in a Slack channel or a Slack workspace: connectors, Plugins, repositories, credentials, and domains. You can create and edit a Bundle in claude.ai or through this API. You can change its connectors or delete the Bundle only in claude.ai.

  - `type: "bundle"`

  - `id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle was created.

    format: date-time

  - `description: string or null`

    What the Bundle is for. Null when it has none.

  - `display_name: string`

    The Bundle's name. Always set.

  - `instructions: string or null`

    Instructions for Claude, added to the instructions of every session that can use the Bundle. Null when it has none.

  - `updated_at: string`

    Time of the last change to the Bundle.

    format: date-time

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `cmek_not_ruled_out` (HTTP status 400)

  The request is not supported for an organization that may use customer-managed encryption keys.

- `cmek_operation_unsupported` (HTTP status 400)

  The request is not supported for an organization that uses customer-managed encryption keys.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `remote_sessions_not_enabled` (HTTP status 403)

  Remote sessions are not enabled for the organization.

- `slack_channel_set_up_settings_conflict` (HTTP status 409)

  The request set the channel up, and something else then changed the channel or removed it. Nothing of `settings` was stored.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{}'
```

#### Response (200)

```json
{
  "id": "id",
  "created_at": "2019-12-27T18:11:19.117Z",
  "description": "description",
  "display_name": "display_name",
  "instructions": "instructions",
  "type": "bundle",
  "updated_at": "2019-12-27T18:11:19.117Z"
}
```

## Domain types

### Beta Claude Tag Bundle

- `BetaClaudeTagBundle object`

  A named set of access that Claude can use in a Slack channel or a Slack workspace: connectors, Plugins, repositories, credentials, and domains. You can create and edit a Bundle in claude.ai or through this API. You can change its connectors or delete the Bundle only in claude.ai.

  - `type: "bundle"`

  - `id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle was created.

    format: date-time

  - `description: string or null`

    What the Bundle is for. Null when it has none.

  - `display_name: string`

    The Bundle's name. Always set.

  - `instructions: string or null`

    Instructions for Claude, added to the instructions of every session that can use the Bundle. Null when it has none.

  - `updated_at: string`

    Time of the last change to the Bundle.

    format: date-time

## Bundles › Plugins

### Get Bundle Plugins

**GET** `/v1/organizations/claude_tag/bundles/{bundle_id}/plugins`

Get the identifiers of the Plugins a Bundle holds.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Returns

- `BetaClaudeTagBundlePlugins object`

  The Plugins a Bundle holds, which load in the sessions that can use the Bundle.

  - `type: "bundle_plugins"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `plugin_ids: array of string`

    The Plugins' identifiers, in the order the Bundle holds them. Each starts with `plugin_`, except that an entry added in claude.ai can have another form. Empty when it holds none.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/plugins \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "plugin_ids": [
    "plugin_01JyHfbRkZvD1gW7oTqXc3Ne"
  ],
  "type": "bundle_plugins"
}
```

### Update Bundle Plugins

**POST** `/v1/organizations/claude_tag/bundles/{bundle_id}/plugins`

Replace the Plugins a Bundle holds. `plugin_ids` replaces the whole list, null or an empty list clears it, and leaving it out changes nothing. Each Plugin the update adds must be available to the organization; one the Bundle already holds can always be kept. The later of two updates wins. Some Bundles are managed in claude.ai, and an update of one returns 400.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Body parameters

- `plugin_ids: optional array of string or null`

  The Plugins the Bundle is to hold, which replace the whole list. Each one the update adds is an identifier starting with `plugin_`, and entries the Bundle already holds can be sent back as they are. At most 200 distinct entries when the update adds one. Null or an empty list clears it.

#### Returns

- `BetaClaudeTagBundlePlugins object`

  The Plugins a Bundle holds, which load in the sessions that can use the Bundle.

  - `type: "bundle_plugins"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `plugin_ids: array of string`

    The Plugins' identifiers, in the order the Bundle holds them. Each starts with `plugin_`, except that an entry added in claude.ai can have another form. Empty when it holds none.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `cmek_not_ruled_out` (HTTP status 400)

  The request is not supported for an organization that may use customer-managed encryption keys.

- `cmek_operation_unsupported` (HTTP status 400)

  The request is not supported for an organization that uses customer-managed encryption keys.

- `plugin_limit_exceeded` (HTTP status 400)

  The update adds an entry, and the list would hold more distinct entries than the limit.

- `plugin_not_available` (HTTP status 400)

  The update adds a Plugin that is not available to the organization.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `remote_sessions_not_enabled` (HTTP status 403)

  Remote sessions are not enabled for the organization.

- `slack_channel_set_up_settings_conflict` (HTTP status 409)

  The request set the channel up, and something else then changed the channel or removed it. Nothing of `settings` was stored.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/plugins \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "plugin_ids": [
            "plugin_01JyHfbRkZvD1gW7oTqXc3Ne"
          ]
        }'
```

##### Response (200)

```json
{
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "plugin_ids": [
    "plugin_01JyHfbRkZvD1gW7oTqXc3Ne"
  ],
  "type": "bundle_plugins"
}
```

## Bundles › Repositories

### Get Bundle Repositories

**GET** `/v1/organizations/claude_tag/bundles/{bundle_id}/repositories`

Get the GitHub repositories a Bundle grants Claude write access or read-only access to, by their current names. Access to a personal account's repositories and access that Claude's GitHub App cannot use now are not returned.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Returns

- `BetaClaudeTagBundleRepositories object`

  The GitHub repositories a Bundle grants Claude write access or read-only access to.

  - `type: "bundle_repositories"`

  - `bundle_id: string`

    The Bundle's identifier, starting with `capp_`.

  - `read_only_repositories: array of string`

    The repositories with read-only access, spelled and sorted like `repositories`. A repository with write access is only in `repositories`.

  - `repositories: array of string`

    The repositories with write access. Entries of the form `owner/repo`, or `owner/*` for every repository Claude's GitHub App reaches in that GitHub organization, with `host/` in front on a GitHub Enterprise host. Each is spelled as GitHub spells it now, and the list is sorted by code point after lowercasing.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/repositories \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "read_only_repositories": [
    "acme/docs"
  ],
  "repositories": [
    "acme/api",
    "acme-labs/*"
  ],
  "type": "bundle_repositories"
}
```

### Update Bundle Repositories

**POST** `/v1/organizations/claude_tag/bundles/{bundle_id}/repositories`

Replace the GitHub repositories a Bundle grants Claude write access or read-only access to. A list left out is unchanged, and null or an empty list clears it. To move a repository from one list to the other, send both lists. An entry the list does not hold must be available to the organization. Access that a read does not return is left as it is, except that adding `owner/*` removes access to a repository that Claude's GitHub App no longer reaches in that GitHub organization. The later of two updates wins. Some Bundles are managed in claude.ai, and an update of one returns 400.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Body parameters

- `read_only_repositories: optional array of string or null`

  The whole list of repositories with read-only access. Each entry the update adds has the form `owner/repo`. Order and letter case are ignored. At most 1,000 distinct entries when the update adds one. Null or an empty list clears it.

- `repositories: optional array of string or null`

  The whole list, in the forms a read returns. Order and letter case are ignored. At most 1,000 distinct entries when the update adds one. Null or an empty list clears it.

#### Returns

- `BetaClaudeTagBundleRepositories object`

  The GitHub repositories a Bundle grants Claude write access or read-only access to.

  - `type: "bundle_repositories"`

  - `bundle_id: string`

    The Bundle's identifier, starting with `capp_`.

  - `read_only_repositories: array of string`

    The repositories with read-only access, spelled and sorted like `repositories`. A repository with write access is only in `repositories`.

  - `repositories: array of string`

    The repositories with write access. Entries of the form `owner/repo`, or `owner/*` for every repository Claude's GitHub App reaches in that GitHub organization, with `host/` in front on a GitHub Enterprise host. Each is spelled as GitHub spells it now, and the list is sorted by code point after lowercasing.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `cmek_not_ruled_out` (HTTP status 400)

  The request is not supported for an organization that may use customer-managed encryption keys.

- `cmek_operation_unsupported` (HTTP status 400)

  The request is not supported for an organization that uses customer-managed encryption keys.

- `repository_limit_exceeded` (HTTP status 400)

  The update adds an entry, and the request or the Bundle would hold more than the limit.

- `repository_not_available` (HTTP status 400)

  An added entry names nothing available to the organization.

- `repository_read_only` (HTTP status 400)

  An added entry of `repositories` would raise read-only access that the Bundle grants, and the request leaves `read_only_repositories` out.

- `repository_renamed` (HTTP status 400)

  An added entry is a former name of a repository that is available to the organization.

- `repository_writable` (HTTP status 400)

  An added entry of `read_only_repositories` names a repository that the Bundle grants write access to, and the request leaves `repositories` out.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `remote_sessions_not_enabled` (HTTP status 403)

  Remote sessions are not enabled for the organization.

- `slack_channel_set_up_settings_conflict` (HTTP status 409)

  The request set the channel up, and something else then changed the channel or removed it. Nothing of `settings` was stored.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/repositories \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "read_only_repositories": [
            "acme/docs"
          ],
          "repositories": [
            "acme/api",
            "acme-labs/*"
          ]
        }'
```

##### Response (200)

```json
{
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "read_only_repositories": [
    "acme/docs"
  ],
  "repositories": [
    "acme/api",
    "acme-labs/*"
  ],
  "type": "bundle_repositories"
}
```

## Bundles › Credentials

### List Bundle Credentials

**GET** `/v1/organizations/claude_tag/bundles/{bundle_id}/credentials`

List the credentials a Bundle holds, newest first by `created_at`. No secret is returned.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

#### Query parameters

- `limit: optional number`

  Number of items to return per page, between 1 and 100. Defaults to 20.

  format: int32

- `page: optional string`

  Opaque cursor from a previous response's `next_page`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Returns

- `data: array of BetaClaudeTagBundleCredential`

  Credentials on this page, newest first.

  - `type: "bundle_credential"`

  - `id: string`

    The credential's identifier. Starts with `apc_`.

  - `allowed_hosts: array of string`

    The hosts the credential is sent to. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. Never empty.

  - `auth: BetaClaudeTagBundleCredentialAuth`

    How the credential authenticates.

    - `BetaClaudeTagBundleCredentialBearerAuth object`

      The credential sends fixed headers.

      - `type: "bearer"`

      - `headers: array of BetaClaudeTagBundleCredentialHeader`

        The headers it sends. Their values are never returned.

        - `name: string`

          The header's name.

    - `BetaClaudeTagBundleCredentialBasicAuth object`

      The credential sends a username and password by HTTP Basic authentication. Neither is returned.

      - `type: "basic"`

    - `BetaClaudeTagBundleCredentialAnthropicOIDCAuth object`

      A credential of the type `anthropic_oidc`, which is managed in claude.ai.

      - `type: "anthropic_oidc"`

    - `BetaClaudeTagBundleCredentialAWSSigV4Auth object`

      A credential of the type `aws_sigv4`, which is managed in claude.ai.

      - `type: "aws_sigv4"`

    - `BetaClaudeTagBundleCredentialBodyParamAuth object`

      A credential of the type `body_param`, which is managed in claude.ai.

      - `type: "body_param"`

    - `BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth object`

      An access token that Claude Tag gets with a Google Cloud service-account key.

      - `type: "gcp_service_account_key"`

      - `scope: string`

        The scope of its access tokens.

      - `subject: string or null`

        The email address of the Google Workspace user it acts as. Null when it acts as the service account.

    - `BetaClaudeTagBundleCredentialMCPOAuthAuth object`

      A credential of the type `mcp_oauth`, which is managed in claude.ai.

      - `type: "mcp_oauth"`

    - `BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth object`

      A credential of the type `oauth2_authorization_code`, which is managed in claude.ai.

      - `type: "oauth2_authorization_code"`

    - `BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth object`

      A credential of the type `oauth2_client_credentials`, which is managed in claude.ai.

      - `type: "oauth2_client_credentials"`

    - `BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth object`

      An access token that Claude Tag gets with a signed JWT (RFC 7523).

      - `type: "oauth2_jwt_bearer"`

      - `audience: string`

        The JWT's `aud` claim.

      - `issuer: string`

        The JWT's `iss` claim.

      - `jwt_lifetime_seconds: number`

        How many seconds each JWT is valid.

        format: int32

      - `scope: string or null`

        The JWT's `scope` claim. Null when it has none.

      - `subject: string or null`

        The JWT's `sub` claim. Null when it has none.

      - `token_endpoint: string`

        The URL that exchanges the JWT for an access token.

    - `BetaClaudeTagBundleCredentialGCPIAPAuth object`

      A credential of the type `gcp_iap`, which is managed in claude.ai.

      - `type: "gcp_iap"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the credential was created.

    format: date-time

  - `display_name: string`

    The credential's name. Always set.

  - `last_used_at: string or null`

    Time the credential was last sent. Null when it never was. It can trail the last use.

    format: date-time

  - `path_prefixes: array of string or null`

    The starts of the paths the credential is sent to. Empty when every path is allowed. Null when `read_only` is true.

  - `read_only: boolean`

    True when this API cannot update or delete the credential. A person changes it in claude.ai.

  - `updated_at: string`

    Time of the last change to the credential.

    format: date-time

- `next_page: string or null`

  Cursor for the next page. Null on the last page.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/credentials \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "data": [
    {
      "id": "apc_01SvpyRQK3nN6eH9uhRA7n1q",
      "allowed_hosts": [
        "api.example.com"
      ],
      "auth": {
        "headers": [
          {
            "name": "Authorization"
          }
        ],
        "type": "bearer"
      },
      "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
      "created_at": "2026-12-09T18:00:00Z",
      "display_name": "Internal billing API",
      "last_used_at": null,
      "path_prefixes": [
        "/api/v1/"
      ],
      "read_only": false,
      "type": "bundle_credential",
      "updated_at": "2026-12-09T18:00:00Z"
    }
  ],
  "next_page": "next_page"
}
```

### Create Bundle Credential

**POST** `/v1/organizations/claude_tag/bundles/{bundle_id}/credentials`

Add a credential to a Bundle. Sessions that use the Bundle can then reach the credential's hosts and paths with any HTTP method. Claude Tag adds the credential to those requests. In an Anthropic-hosted environment, this does not apply to Claude's fetch tool or to API requests and Git operations on GitHub. The secret is not tried against the service, and no response returns it. The request can be sent again after a timeout or a 5xx: it returns 409 if the credential was stored.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Body parameters

- `allowed_hosts: array of string`

  The hosts to send the credential to. 1 to 100 entries. An entry is a hostname, or `*.` followed by a domain.

- `auth: BetaClaudeTagBundleCredentialAuthParam`

  How the credential authenticates.

  - `BetaClaudeTagBundleCredentialBearerAuthParam object`

    Send fixed headers. Each replaces a header of the same name that the session sent.

    - `type: "bearer"`

    - `headers: array of BetaClaudeTagBundleCredentialHeaderParam`

      The headers to send, 1 to 16.

      - `name: string`

        An HTTP header name, up to 128 bytes.

      - `value: string`

        The header's whole value, with any scheme, as in `Bearer sk_...`. Up to 8,192 bytes. Never returned.

  - `BetaClaudeTagBundleCredentialBasicAuthParam object`

    Send a username and password by HTTP Basic authentication.

    - `type: "basic"`

    - `password: string`

      The password, up to 8,192 bytes. It can be empty. Never returned.

    - `username: string`

      The username, 1 to 512 bytes. Never returned.

  - `BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam object`

    Send an access token that Claude Tag gets with a Google Cloud service-account key.

    - `type: "gcp_service_account_key"`

    - `key: string`

      The JSON key file of a Google Cloud service account. Never returned.

    - `scope: string`

      One or more OAuth scopes, separated by spaces.

    - `subject: optional string or null`

      The email address of the Google Workspace user to act as. Null acts as the service account.

  - `BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam object`

    Send an access token that Claude Tag gets with a signed JWT (RFC 7523).

    - `type: "oauth2_jwt_bearer"`

    - `audience: string`

      The JWT's `aud` claim.

    - `issuer: string`

      The JWT's `iss` claim.

    - `private_key: string`

      An unencrypted RSA private key in PEM format. Never returned.

    - `token_endpoint: string`

      The HTTPS URL that exchanges the JWT for an access token.

    - `jwt_lifetime_seconds: optional number or null`

      How many seconds each JWT is valid, 1 to 3,600. Defaults to 300.

      format: int32

    - `scope: optional string or null`

      The JWT's `scope` claim. Null sends none.

    - `subject: optional string or null`

      The JWT's `sub` claim. Null sends none.

- `display_name: string`

  A single-line name, up to 255 characters.

- `path_prefixes: optional array of string or null`

  The starts of the paths to send the credential to. Up to 8 entries of up to 128 bytes, each starting with `/`. Null or an empty list allows every path.

#### Returns

- `BetaClaudeTagBundleCredential object`

  A secret a Bundle holds for an outside service. Claude Tag adds it to the requests that a session sends to that service, and does not give it to the session.

  - `type: "bundle_credential"`

  - `id: string`

    The credential's identifier. Starts with `apc_`.

  - `allowed_hosts: array of string`

    The hosts the credential is sent to. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. Never empty.

  - `auth: BetaClaudeTagBundleCredentialAuth`

    How the credential authenticates.

    - `BetaClaudeTagBundleCredentialBearerAuth object`

      The credential sends fixed headers.

      - `type: "bearer"`

      - `headers: array of BetaClaudeTagBundleCredentialHeader`

        The headers it sends. Their values are never returned.

        - `name: string`

          The header's name.

    - `BetaClaudeTagBundleCredentialBasicAuth object`

      The credential sends a username and password by HTTP Basic authentication. Neither is returned.

      - `type: "basic"`

    - `BetaClaudeTagBundleCredentialAnthropicOIDCAuth object`

      A credential of the type `anthropic_oidc`, which is managed in claude.ai.

      - `type: "anthropic_oidc"`

    - `BetaClaudeTagBundleCredentialAWSSigV4Auth object`

      A credential of the type `aws_sigv4`, which is managed in claude.ai.

      - `type: "aws_sigv4"`

    - `BetaClaudeTagBundleCredentialBodyParamAuth object`

      A credential of the type `body_param`, which is managed in claude.ai.

      - `type: "body_param"`

    - `BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth object`

      An access token that Claude Tag gets with a Google Cloud service-account key.

      - `type: "gcp_service_account_key"`

      - `scope: string`

        The scope of its access tokens.

      - `subject: string or null`

        The email address of the Google Workspace user it acts as. Null when it acts as the service account.

    - `BetaClaudeTagBundleCredentialMCPOAuthAuth object`

      A credential of the type `mcp_oauth`, which is managed in claude.ai.

      - `type: "mcp_oauth"`

    - `BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth object`

      A credential of the type `oauth2_authorization_code`, which is managed in claude.ai.

      - `type: "oauth2_authorization_code"`

    - `BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth object`

      A credential of the type `oauth2_client_credentials`, which is managed in claude.ai.

      - `type: "oauth2_client_credentials"`

    - `BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth object`

      An access token that Claude Tag gets with a signed JWT (RFC 7523).

      - `type: "oauth2_jwt_bearer"`

      - `audience: string`

        The JWT's `aud` claim.

      - `issuer: string`

        The JWT's `iss` claim.

      - `jwt_lifetime_seconds: number`

        How many seconds each JWT is valid.

        format: int32

      - `scope: string or null`

        The JWT's `scope` claim. Null when it has none.

      - `subject: string or null`

        The JWT's `sub` claim. Null when it has none.

      - `token_endpoint: string`

        The URL that exchanges the JWT for an access token.

    - `BetaClaudeTagBundleCredentialGCPIAPAuth object`

      A credential of the type `gcp_iap`, which is managed in claude.ai.

      - `type: "gcp_iap"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the credential was created.

    format: date-time

  - `display_name: string`

    The credential's name. Always set.

  - `last_used_at: string or null`

    Time the credential was last sent. Null when it never was. It can trail the last use.

    format: date-time

  - `path_prefixes: array of string or null`

    The starts of the paths the credential is sent to. Empty when every path is allowed. Null when `read_only` is true.

  - `read_only: boolean`

    True when this API cannot update or delete the credential. A person changes it in claude.ai.

  - `updated_at: string`

    Time of the last change to the credential.

    format: date-time

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `cmek_not_ruled_out` (HTTP status 400)

  The request is not supported for an organization that may use customer-managed encryption keys.

- `cmek_operation_unsupported` (HTTP status 400)

  The request is not supported for an organization that uses customer-managed encryption keys.

- `credential_auth_required` (HTTP status 400)

  The update lets the credential match a request that it did not match before, or changes a setting in `auth`, and leaves the secret out.

- `credential_host_not_allowed` (HTTP status 400)

  The request includes a host that no credential may reach.

- `credential_host_restricted` (HTTP status 400)

  The organization has a network rule that blocks requests to a host in the request or requires approval for them.

- `credential_limit_exceeded` (HTTP status 400)

  The Bundle holds as many credentials as it can. Only a create returns this.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `remote_sessions_not_enabled` (HTTP status 403)

  Remote sessions are not enabled for the organization.

- `credential_already_exists` (HTTP status 409)

  Another credential of the Bundle has the same `allowed_hosts` and `path_prefixes`.

- `credential_host_in_use` (HTTP status 409)

  `allowed_hosts` covers a host that a read-only credential of the Bundle also covers.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/credentials \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "allowed_hosts": [
            "api.example.com"
          ],
          "auth": {
            "headers": [
              {
                "name": "Authorization",
                "value": "Bearer YOUR_TOKEN"
              }
            ],
            "type": "bearer"
          },
          "display_name": "Internal billing API"
        }'
```

##### Response (200)

```json
{
  "id": "apc_01SvpyRQK3nN6eH9uhRA7n1q",
  "allowed_hosts": [
    "api.example.com"
  ],
  "auth": {
    "headers": [
      {
        "name": "Authorization"
      }
    ],
    "type": "bearer"
  },
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "created_at": "2026-12-09T18:00:00Z",
  "display_name": "Internal billing API",
  "last_used_at": null,
  "path_prefixes": [
    "/api/v1/"
  ],
  "read_only": false,
  "type": "bundle_credential",
  "updated_at": "2026-12-09T18:00:00Z"
}
```

### Get Bundle Credential

**GET** `/v1/organizations/claude_tag/bundles/{bundle_id}/credentials/{credential_id}`

Get one credential of a Bundle. No secret is returned.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `credential_id: string`

  The credential's identifier, starting with `apc_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Returns

- `BetaClaudeTagBundleCredential object`

  A secret a Bundle holds for an outside service. Claude Tag adds it to the requests that a session sends to that service, and does not give it to the session.

  - `type: "bundle_credential"`

  - `id: string`

    The credential's identifier. Starts with `apc_`.

  - `allowed_hosts: array of string`

    The hosts the credential is sent to. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. Never empty.

  - `auth: BetaClaudeTagBundleCredentialAuth`

    How the credential authenticates.

    - `BetaClaudeTagBundleCredentialBearerAuth object`

      The credential sends fixed headers.

      - `type: "bearer"`

      - `headers: array of BetaClaudeTagBundleCredentialHeader`

        The headers it sends. Their values are never returned.

        - `name: string`

          The header's name.

    - `BetaClaudeTagBundleCredentialBasicAuth object`

      The credential sends a username and password by HTTP Basic authentication. Neither is returned.

      - `type: "basic"`

    - `BetaClaudeTagBundleCredentialAnthropicOIDCAuth object`

      A credential of the type `anthropic_oidc`, which is managed in claude.ai.

      - `type: "anthropic_oidc"`

    - `BetaClaudeTagBundleCredentialAWSSigV4Auth object`

      A credential of the type `aws_sigv4`, which is managed in claude.ai.

      - `type: "aws_sigv4"`

    - `BetaClaudeTagBundleCredentialBodyParamAuth object`

      A credential of the type `body_param`, which is managed in claude.ai.

      - `type: "body_param"`

    - `BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth object`

      An access token that Claude Tag gets with a Google Cloud service-account key.

      - `type: "gcp_service_account_key"`

      - `scope: string`

        The scope of its access tokens.

      - `subject: string or null`

        The email address of the Google Workspace user it acts as. Null when it acts as the service account.

    - `BetaClaudeTagBundleCredentialMCPOAuthAuth object`

      A credential of the type `mcp_oauth`, which is managed in claude.ai.

      - `type: "mcp_oauth"`

    - `BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth object`

      A credential of the type `oauth2_authorization_code`, which is managed in claude.ai.

      - `type: "oauth2_authorization_code"`

    - `BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth object`

      A credential of the type `oauth2_client_credentials`, which is managed in claude.ai.

      - `type: "oauth2_client_credentials"`

    - `BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth object`

      An access token that Claude Tag gets with a signed JWT (RFC 7523).

      - `type: "oauth2_jwt_bearer"`

      - `audience: string`

        The JWT's `aud` claim.

      - `issuer: string`

        The JWT's `iss` claim.

      - `jwt_lifetime_seconds: number`

        How many seconds each JWT is valid.

        format: int32

      - `scope: string or null`

        The JWT's `scope` claim. Null when it has none.

      - `subject: string or null`

        The JWT's `sub` claim. Null when it has none.

      - `token_endpoint: string`

        The URL that exchanges the JWT for an access token.

    - `BetaClaudeTagBundleCredentialGCPIAPAuth object`

      A credential of the type `gcp_iap`, which is managed in claude.ai.

      - `type: "gcp_iap"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the credential was created.

    format: date-time

  - `display_name: string`

    The credential's name. Always set.

  - `last_used_at: string or null`

    Time the credential was last sent. Null when it never was. It can trail the last use.

    format: date-time

  - `path_prefixes: array of string or null`

    The starts of the paths the credential is sent to. Empty when every path is allowed. Null when `read_only` is true.

  - `read_only: boolean`

    True when this API cannot update or delete the credential. A person changes it in claude.ai.

  - `updated_at: string`

    Time of the last change to the credential.

    format: date-time

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/credentials/$CREDENTIAL_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "id": "apc_01SvpyRQK3nN6eH9uhRA7n1q",
  "allowed_hosts": [
    "api.example.com"
  ],
  "auth": {
    "headers": [
      {
        "name": "Authorization"
      }
    ],
    "type": "bearer"
  },
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "created_at": "2026-12-09T18:00:00Z",
  "display_name": "Internal billing API",
  "last_used_at": null,
  "path_prefixes": [
    "/api/v1/"
  ],
  "read_only": false,
  "type": "bundle_credential",
  "updated_at": "2026-12-09T18:00:00Z"
}
```

### Update Bundle Credential

**POST** `/v1/organizations/claude_tag/bundles/{bundle_id}/credentials/{credential_id}`

Change a credential of a Bundle. It keeps its identifier. If any field is refused, no field is stored. A field left out is unchanged. You must include the secret if the update lets the credential match requests that it did not match before or changes a setting in `auth`. A credential whose `read_only` is true is changed in claude.ai.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `credential_id: string`

  The credential's identifier, starting with `apc_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Body parameters

- `allowed_hosts: optional array of string`

  The hosts to send the credential to, as the whole list. 1 to 100 entries. An entry is a hostname, or `*.` followed by a domain.

- `auth: optional BetaClaudeTagBundleCredentialAuthUpdate`

  How the credential authenticates. Its `type` must match the credential's. For `bearer` and `basic`, it replaces the whole object. For `gcp_service_account_key` and `oauth2_jwt_bearer`, a field left out is unchanged.

  - `BetaClaudeTagBundleCredentialBearerAuthParam object`

    Send fixed headers. Each replaces a header of the same name that the session sent.

    - `type: "bearer"`

    - `headers: array of BetaClaudeTagBundleCredentialHeaderParam`

      The headers to send, 1 to 16.

      - `name: string`

        An HTTP header name, up to 128 bytes.

      - `value: string`

        The header's whole value, with any scheme, as in `Bearer sk_...`. Up to 8,192 bytes. Never returned.

  - `BetaClaudeTagBundleCredentialBasicAuthParam object`

    Send a username and password by HTTP Basic authentication.

    - `type: "basic"`

    - `password: string`

      The password, up to 8,192 bytes. It can be empty. Never returned.

    - `username: string`

      The username, 1 to 512 bytes. Never returned.

  - `BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate object`

    Send an access token that Claude Tag gets with a Google Cloud service-account key. A field left out is unchanged.

    - `type: "gcp_service_account_key"`

    - `key: optional string`

      The JSON key file of a Google Cloud service account. Required when the update changes another field of `auth` or lets the credential match requests that it did not match before. Never returned.

    - `scope: optional string`

      One or more OAuth scopes, separated by spaces.

    - `subject: optional string or null`

      The email address of the Google Workspace user to act as. Null acts as the service account.

  - `BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate object`

    Send an access token that Claude Tag gets with a signed JWT (RFC 7523). A field left out is unchanged.

    - `type: "oauth2_jwt_bearer"`

    - `audience: optional string`

      The JWT's `aud` claim.

    - `issuer: optional string`

      The JWT's `iss` claim.

    - `jwt_lifetime_seconds: optional number or null`

      How many seconds each JWT is valid, 1 to 3,600. Null resets it to 300.

      format: int32

    - `private_key: optional string`

      An unencrypted RSA private key in PEM format. Required when the update changes another field of `auth` or lets the credential match requests that it did not match before. A new key sent alone keeps the current `token_endpoint`, so check that URL first. Never returned.

    - `scope: optional string or null`

      The JWT's `scope` claim. Null sends none.

    - `subject: optional string or null`

      The JWT's `sub` claim. Null sends none.

    - `token_endpoint: optional string`

      The HTTPS URL that exchanges the JWT for an access token.

- `display_name: optional string`

  A single-line name, up to 255 characters.

- `path_prefixes: optional array of string or null`

  The starts of the paths to send the credential to, as the whole list. Up to 8 entries of up to 128 bytes, each starting with `/`. Null or an empty list allows every path.

#### Returns

- `BetaClaudeTagBundleCredential object`

  A secret a Bundle holds for an outside service. Claude Tag adds it to the requests that a session sends to that service, and does not give it to the session.

  - `type: "bundle_credential"`

  - `id: string`

    The credential's identifier. Starts with `apc_`.

  - `allowed_hosts: array of string`

    The hosts the credential is sent to. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. Never empty.

  - `auth: BetaClaudeTagBundleCredentialAuth`

    How the credential authenticates.

    - `BetaClaudeTagBundleCredentialBearerAuth object`

      The credential sends fixed headers.

      - `type: "bearer"`

      - `headers: array of BetaClaudeTagBundleCredentialHeader`

        The headers it sends. Their values are never returned.

        - `name: string`

          The header's name.

    - `BetaClaudeTagBundleCredentialBasicAuth object`

      The credential sends a username and password by HTTP Basic authentication. Neither is returned.

      - `type: "basic"`

    - `BetaClaudeTagBundleCredentialAnthropicOIDCAuth object`

      A credential of the type `anthropic_oidc`, which is managed in claude.ai.

      - `type: "anthropic_oidc"`

    - `BetaClaudeTagBundleCredentialAWSSigV4Auth object`

      A credential of the type `aws_sigv4`, which is managed in claude.ai.

      - `type: "aws_sigv4"`

    - `BetaClaudeTagBundleCredentialBodyParamAuth object`

      A credential of the type `body_param`, which is managed in claude.ai.

      - `type: "body_param"`

    - `BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth object`

      An access token that Claude Tag gets with a Google Cloud service-account key.

      - `type: "gcp_service_account_key"`

      - `scope: string`

        The scope of its access tokens.

      - `subject: string or null`

        The email address of the Google Workspace user it acts as. Null when it acts as the service account.

    - `BetaClaudeTagBundleCredentialMCPOAuthAuth object`

      A credential of the type `mcp_oauth`, which is managed in claude.ai.

      - `type: "mcp_oauth"`

    - `BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth object`

      A credential of the type `oauth2_authorization_code`, which is managed in claude.ai.

      - `type: "oauth2_authorization_code"`

    - `BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth object`

      A credential of the type `oauth2_client_credentials`, which is managed in claude.ai.

      - `type: "oauth2_client_credentials"`

    - `BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth object`

      An access token that Claude Tag gets with a signed JWT (RFC 7523).

      - `type: "oauth2_jwt_bearer"`

      - `audience: string`

        The JWT's `aud` claim.

      - `issuer: string`

        The JWT's `iss` claim.

      - `jwt_lifetime_seconds: number`

        How many seconds each JWT is valid.

        format: int32

      - `scope: string or null`

        The JWT's `scope` claim. Null when it has none.

      - `subject: string or null`

        The JWT's `sub` claim. Null when it has none.

      - `token_endpoint: string`

        The URL that exchanges the JWT for an access token.

    - `BetaClaudeTagBundleCredentialGCPIAPAuth object`

      A credential of the type `gcp_iap`, which is managed in claude.ai.

      - `type: "gcp_iap"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the credential was created.

    format: date-time

  - `display_name: string`

    The credential's name. Always set.

  - `last_used_at: string or null`

    Time the credential was last sent. Null when it never was. It can trail the last use.

    format: date-time

  - `path_prefixes: array of string or null`

    The starts of the paths the credential is sent to. Empty when every path is allowed. Null when `read_only` is true.

  - `read_only: boolean`

    True when this API cannot update or delete the credential. A person changes it in claude.ai.

  - `updated_at: string`

    Time of the last change to the credential.

    format: date-time

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `cmek_not_ruled_out` (HTTP status 400)

  The request is not supported for an organization that may use customer-managed encryption keys.

- `cmek_operation_unsupported` (HTTP status 400)

  The request is not supported for an organization that uses customer-managed encryption keys.

- `credential_auth_required` (HTTP status 400)

  The update lets the credential match a request that it did not match before, or changes a setting in `auth`, and leaves the secret out.

- `credential_host_not_allowed` (HTTP status 400)

  The request includes a host that no credential may reach.

- `credential_host_restricted` (HTTP status 400)

  The organization has a network rule that blocks requests to a host in the request or requires approval for them.

- `credential_limit_exceeded` (HTTP status 400)

  The Bundle holds as many credentials as it can. Only a create returns this.

- `credential_read_only` (HTTP status 400)

  The credential is read-only: it is changed in claude.ai.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `remote_sessions_not_enabled` (HTTP status 403)

  Remote sessions are not enabled for the organization.

- `credential_already_exists` (HTTP status 409)

  Another credential of the Bundle has the same `allowed_hosts` and `path_prefixes`.

- `credential_host_in_use` (HTTP status 409)

  `allowed_hosts` covers a host that a read-only credential of the Bundle also covers.

- `slack_channel_set_up_settings_conflict` (HTTP status 409)

  The request set the channel up, and something else then changed the channel or removed it. Nothing of `settings` was stored.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/credentials/$CREDENTIAL_ID \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "display_name": "Internal billing API"
        }'
```

##### Response (200)

```json
{
  "id": "apc_01SvpyRQK3nN6eH9uhRA7n1q",
  "allowed_hosts": [
    "api.example.com"
  ],
  "auth": {
    "headers": [
      {
        "name": "Authorization"
      }
    ],
    "type": "bearer"
  },
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "created_at": "2026-12-09T18:00:00Z",
  "display_name": "Internal billing API",
  "last_used_at": null,
  "path_prefixes": [
    "/api/v1/"
  ],
  "read_only": false,
  "type": "bundle_credential",
  "updated_at": "2026-12-09T18:00:00Z"
}
```

### Delete Bundle Credential

**DELETE** `/v1/organizations/claude_tag/bundles/{bundle_id}/credentials/{credential_id}`

Delete a credential and the access to hosts that it gave. Claude Tag stops sending it within about a minute. This does not revoke the secret at the service. You cannot undo a deletion.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `credential_id: string`

  The credential's identifier, starting with `apc_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Returns

- `BetaClaudeTagDeletedBundleCredential object`

  Confirms that a credential was deleted.

  - `type: "bundle_credential_deleted"`

  - `bundle_credential_id: string`

    The identifier the credential had.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `credential_read_only` (HTTP status 400)

  The credential is read-only: it is changed in claude.ai.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_credentials_not_enabled` (HTTP status 403)

  Bundle Credentials are not enabled for the organization. An organization owner can delete the credential in claude.ai.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `slack_channel_set_up_settings_conflict` (HTTP status 409)

  The request set the channel up, and something else then changed the channel or removed it. Nothing of `settings` was stored.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/credentials/$CREDENTIAL_ID \
    -X DELETE \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "bundle_credential_id": "bundle_credential_id",
  "type": "bundle_credential_deleted"
}
```

## Bundles › Domains

### List Bundle Domains

**GET** `/v1/organizations/claude_tag/bundles/{bundle_id}/domains`

List the hosts that a Bundle allows or blocks, newest first by `created_at`.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

#### Query parameters

- `limit: optional number`

  Number of items to return per page, between 1 and 100. Defaults to 20.

  format: int32

- `page: optional string`

  Opaque cursor from a previous response's `next_page`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Returns

- `data: array of BetaClaudeTagBundleDomain`

  Bundle Domains on this page, newest first.

  - `type: "bundle_domain"`

  - `id: string`

    The Bundle Domain's identifier. Starts with `apr_`.

  - `action: BetaClaudeTagBundleDomainAction`

    What happens to those requests.

    - `BetaClaudeTagBundleDomainAllow object`

      Let the requests through.

      - `type: "allow"`

    - `BetaClaudeTagBundleDomainBlock object`

      Refuse the requests.

      - `type: "block"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle Domain was created.

    format: date-time

  - `match: BetaClaudeTagBundleDomainMatch`

    The requests it covers.

    - `condition: string or null`

      A CEL expression that the requests also fit. Null when there is none. This API cannot set it.

    - `hosts: array of string`

      The hosts. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. `["*"]` covers every host. Never empty.

    - `methods: array of BetaClaudeTagBundleDomainMethod or null`

      The HTTP methods. Null for every method.

      - `"GET"`

      - `"HEAD"`

      - `"POST"`

      - `"PUT"`

      - `"PATCH"`

      - `"DELETE"`

      - `"OPTIONS"`

    - `path_patterns: array of string or null`

      RE2 regular expressions for the paths. Null for every path.

    - `ports: array of number or null`

      The ports. Null for every port.

  - `read_only: boolean`

    True when this API cannot update or delete the Bundle Domain.

  - `updated_at: string`

    Time of the last change to the Bundle Domain.

    format: date-time

- `next_page: string or null`

  Cursor for the next page. Null on the last page.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/domains \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "data": [
    {
      "id": "apr_01SvpyRQK3nN6eH9uhRA7n1q",
      "action": {
        "type": "allow"
      },
      "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
      "created_at": "2026-12-01T17:00:00Z",
      "match": {
        "condition": null,
        "hosts": [
          "example.com"
        ],
        "methods": [
          "GET",
          "HEAD",
          "OPTIONS"
        ],
        "path_patterns": [
          "^/docs(/|$)"
        ],
        "ports": [
          443
        ]
      },
      "read_only": false,
      "type": "bundle_domain",
      "updated_at": "2026-12-01T17:00:00Z"
    }
  ],
  "next_page": "next_page"
}
```

### Create Bundle Domain

**POST** `/v1/organizations/claude_tag/bundles/{bundle_id}/domains`

Allow or block requests in the sessions that can use a Bundle. In an Anthropic-hosted environment, this does not apply to Claude's fetch tool or to API requests and Git operations on GitHub. A Bundle attached closer to the channel can override a block. Allowing a named host covers only `GET`, `HEAD`, and `OPTIONS` by default and stops other methods that only the environment allowed. The request can be sent again after a timeout or a 5xx: it returns 409 if the Bundle Domain was stored.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Body parameters

- `action: BetaClaudeTagBundleDomainAction`

  What happens to those requests.

  - `BetaClaudeTagBundleDomainAllow object`

    Let the requests through.

    - `type: "allow"`

  - `BetaClaudeTagBundleDomainBlock object`

    Refuse the requests.

    - `type: "block"`

- `match: BetaClaudeTagBundleDomainMatchParam`

  The requests to cover.

  - `hosts: array of string`

    The hosts. An entry is a hostname, or `*.` followed by a domain. `*.example.com` does not cover `example.com` itself. To allow every host, send `["*"]`. You cannot use `*` in a block or with other hosts.

  - `methods: optional array of BetaClaudeTagBundleDomainMethod or null`

    The HTTP methods. Null covers every method, including `POST` and `DELETE`. Defaults to `GET`, `HEAD`, and `OPTIONS` for an allow and to every method for a block.

    - `"GET"`

    - `"HEAD"`

    - `"POST"`

    - `"PUT"`

    - `"PATCH"`

    - `"DELETE"`

    - `"OPTIONS"`

  - `path_patterns: optional array of string or null`

    RE2 regular expressions for the paths. A pattern can match anywhere in the path. Null, the default, covers every path.

  - `ports: optional array of number or null`

    The port numbers. Defaults to `[443]` for an allow, and to null, which covers every port, for a block. It cannot be null for an allow.

#### Returns

- `BetaClaudeTagBundleDomain object`

  A network rule of a Bundle. It allows or blocks requests in the sessions that can use the Bundle.

  - `type: "bundle_domain"`

  - `id: string`

    The Bundle Domain's identifier. Starts with `apr_`.

  - `action: BetaClaudeTagBundleDomainAction`

    What happens to those requests.

    - `BetaClaudeTagBundleDomainAllow object`

      Let the requests through.

      - `type: "allow"`

    - `BetaClaudeTagBundleDomainBlock object`

      Refuse the requests.

      - `type: "block"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle Domain was created.

    format: date-time

  - `match: BetaClaudeTagBundleDomainMatch`

    The requests it covers.

    - `condition: string or null`

      A CEL expression that the requests also fit. Null when there is none. This API cannot set it.

    - `hosts: array of string`

      The hosts. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. `["*"]` covers every host. Never empty.

    - `methods: array of BetaClaudeTagBundleDomainMethod or null`

      The HTTP methods. Null for every method.

      - `"GET"`

      - `"HEAD"`

      - `"POST"`

      - `"PUT"`

      - `"PATCH"`

      - `"DELETE"`

      - `"OPTIONS"`

    - `path_patterns: array of string or null`

      RE2 regular expressions for the paths. Null for every path.

    - `ports: array of number or null`

      The ports. Null for every port.

  - `read_only: boolean`

    True when this API cannot update or delete the Bundle Domain.

  - `updated_at: string`

    Time of the last change to the Bundle Domain.

    format: date-time

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `cmek_not_ruled_out` (HTTP status 400)

  The request is not supported for an organization that may use customer-managed encryption keys.

- `cmek_operation_unsupported` (HTTP status 400)

  The request is not supported for an organization that uses customer-managed encryption keys.

- `credential_host_restricted` (HTTP status 400)

  The organization has a network rule that blocks requests to a host in the request or requires approval for them.

- `domain_limit_exceeded` (HTTP status 400)

  The Bundle holds as many Bundle Domains as it can. Only a create returns this.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `remote_sessions_not_enabled` (HTTP status 403)

  Remote sessions are not enabled for the organization.

- `domain_already_exists` (HTTP status 409)

  Another Bundle Domain of the Bundle has the same `match` and `action`.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/domains \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "action": {
            "type": "allow"
          },
          "match": {
            "hosts": [
              "example.com"
            ]
          }
        }'
```

##### Response (200)

```json
{
  "id": "apr_01SvpyRQK3nN6eH9uhRA7n1q",
  "action": {
    "type": "allow"
  },
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "created_at": "2026-12-01T17:00:00Z",
  "match": {
    "condition": null,
    "hosts": [
      "example.com"
    ],
    "methods": [
      "GET",
      "HEAD",
      "OPTIONS"
    ],
    "path_patterns": [
      "^/docs(/|$)"
    ],
    "ports": [
      443
    ]
  },
  "read_only": false,
  "type": "bundle_domain",
  "updated_at": "2026-12-01T17:00:00Z"
}
```

### Get Bundle Domain

**GET** `/v1/organizations/claude_tag/bundles/{bundle_id}/domains/{domain_id}`

Get one Bundle Domain.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `domain_id: string`

  The Bundle Domain's identifier, starting with `apr_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Returns

- `BetaClaudeTagBundleDomain object`

  A network rule of a Bundle. It allows or blocks requests in the sessions that can use the Bundle.

  - `type: "bundle_domain"`

  - `id: string`

    The Bundle Domain's identifier. Starts with `apr_`.

  - `action: BetaClaudeTagBundleDomainAction`

    What happens to those requests.

    - `BetaClaudeTagBundleDomainAllow object`

      Let the requests through.

      - `type: "allow"`

    - `BetaClaudeTagBundleDomainBlock object`

      Refuse the requests.

      - `type: "block"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle Domain was created.

    format: date-time

  - `match: BetaClaudeTagBundleDomainMatch`

    The requests it covers.

    - `condition: string or null`

      A CEL expression that the requests also fit. Null when there is none. This API cannot set it.

    - `hosts: array of string`

      The hosts. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. `["*"]` covers every host. Never empty.

    - `methods: array of BetaClaudeTagBundleDomainMethod or null`

      The HTTP methods. Null for every method.

      - `"GET"`

      - `"HEAD"`

      - `"POST"`

      - `"PUT"`

      - `"PATCH"`

      - `"DELETE"`

      - `"OPTIONS"`

    - `path_patterns: array of string or null`

      RE2 regular expressions for the paths. Null for every path.

    - `ports: array of number or null`

      The ports. Null for every port.

  - `read_only: boolean`

    True when this API cannot update or delete the Bundle Domain.

  - `updated_at: string`

    Time of the last change to the Bundle Domain.

    format: date-time

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/domains/$DOMAIN_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "id": "apr_01SvpyRQK3nN6eH9uhRA7n1q",
  "action": {
    "type": "allow"
  },
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "created_at": "2026-12-01T17:00:00Z",
  "match": {
    "condition": null,
    "hosts": [
      "example.com"
    ],
    "methods": [
      "GET",
      "HEAD",
      "OPTIONS"
    ],
    "path_patterns": [
      "^/docs(/|$)"
    ],
    "ports": [
      443
    ]
  },
  "read_only": false,
  "type": "bundle_domain",
  "updated_at": "2026-12-01T17:00:00Z"
}
```

### Update Bundle Domain

**POST** `/v1/organizations/claude_tag/bundles/{bundle_id}/domains/{domain_id}`

Change a Bundle Domain. It keeps its identifier. A field left out is unchanged, also inside `match`. A change of `action` must also send `ports`, `methods`, and `path_patterns`.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `domain_id: string`

  The Bundle Domain's identifier, starting with `apr_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Body parameters

- `action: optional BetaClaudeTagBundleDomainAction`

  What happens to those requests.

  - `BetaClaudeTagBundleDomainAllow object`

    Let the requests through.

    - `type: "allow"`

  - `BetaClaudeTagBundleDomainBlock object`

    Refuse the requests.

    - `type: "block"`

- `match: optional BetaClaudeTagBundleDomainMatchUpdate`

  The requests to cover.

  - `hosts: optional array of string`

    The hosts, as the whole list. An entry is a hostname, or `*.` followed by a domain. `*.example.com` does not cover `example.com` itself. To allow every host, send `["*"]`. You cannot use `*` in a block or with other hosts.

  - `methods: optional array of BetaClaudeTagBundleDomainMethod or null`

    The HTTP methods, as the whole list. Null covers every method, including `POST` and `DELETE`.

    - `"GET"`

    - `"HEAD"`

    - `"POST"`

    - `"PUT"`

    - `"PATCH"`

    - `"DELETE"`

    - `"OPTIONS"`

  - `path_patterns: optional array of string or null`

    RE2 regular expressions for the paths, as the whole list. A pattern can match anywhere in the path. Null covers every path.

  - `ports: optional array of number or null`

    The port numbers, as the whole list. Null covers every port. It cannot be null for an allow.

#### Returns

- `BetaClaudeTagBundleDomain object`

  A network rule of a Bundle. It allows or blocks requests in the sessions that can use the Bundle.

  - `type: "bundle_domain"`

  - `id: string`

    The Bundle Domain's identifier. Starts with `apr_`.

  - `action: BetaClaudeTagBundleDomainAction`

    What happens to those requests.

    - `BetaClaudeTagBundleDomainAllow object`

      Let the requests through.

      - `type: "allow"`

    - `BetaClaudeTagBundleDomainBlock object`

      Refuse the requests.

      - `type: "block"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle Domain was created.

    format: date-time

  - `match: BetaClaudeTagBundleDomainMatch`

    The requests it covers.

    - `condition: string or null`

      A CEL expression that the requests also fit. Null when there is none. This API cannot set it.

    - `hosts: array of string`

      The hosts. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. `["*"]` covers every host. Never empty.

    - `methods: array of BetaClaudeTagBundleDomainMethod or null`

      The HTTP methods. Null for every method.

      - `"GET"`

      - `"HEAD"`

      - `"POST"`

      - `"PUT"`

      - `"PATCH"`

      - `"DELETE"`

      - `"OPTIONS"`

    - `path_patterns: array of string or null`

      RE2 regular expressions for the paths. Null for every path.

    - `ports: array of number or null`

      The ports. Null for every port.

  - `read_only: boolean`

    True when this API cannot update or delete the Bundle Domain.

  - `updated_at: string`

    Time of the last change to the Bundle Domain.

    format: date-time

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `cmek_not_ruled_out` (HTTP status 400)

  The request is not supported for an organization that may use customer-managed encryption keys.

- `cmek_operation_unsupported` (HTTP status 400)

  The request is not supported for an organization that uses customer-managed encryption keys.

- `credential_host_restricted` (HTTP status 400)

  The organization has a network rule that blocks requests to a host in the request or requires approval for them.

- `domain_limit_exceeded` (HTTP status 400)

  The Bundle holds as many Bundle Domains as it can. Only a create returns this.

- `domain_read_only` (HTTP status 400)

  The Bundle Domain is read-only.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `remote_sessions_not_enabled` (HTTP status 403)

  Remote sessions are not enabled for the organization.

- `domain_already_exists` (HTTP status 409)

  Another Bundle Domain of the Bundle has the same `match` and `action`.

- `slack_channel_set_up_settings_conflict` (HTTP status 409)

  The request set the channel up, and something else then changed the channel or removed it. Nothing of `settings` was stored.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/domains/$DOMAIN_ID \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "match": {
            "hosts": [
              "example.com",
              "*.example.com"
            ]
          }
        }'
```

##### Response (200)

```json
{
  "id": "apr_01SvpyRQK3nN6eH9uhRA7n1q",
  "action": {
    "type": "allow"
  },
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "created_at": "2026-12-01T17:00:00Z",
  "match": {
    "condition": null,
    "hosts": [
      "example.com"
    ],
    "methods": [
      "GET",
      "HEAD",
      "OPTIONS"
    ],
    "path_patterns": [
      "^/docs(/|$)"
    ],
    "ports": [
      443
    ]
  },
  "read_only": false,
  "type": "bundle_domain",
  "updated_at": "2026-12-01T17:00:00Z"
}
```

### Delete Bundle Domain

**DELETE** `/v1/organizations/claude_tag/bundles/{bundle_id}/domains/{domain_id}`

Delete a Bundle Domain. Requests that it allowed or blocked are then decided by what else covers them.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `domain_id: string`

  The Bundle Domain's identifier, starting with `apr_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Returns

- `BetaClaudeTagDeletedBundleDomain object`

  Confirms that a Bundle Domain was deleted.

  - `type: "bundle_domain_deleted"`

  - `bundle_domain_id: string`

    The identifier the Bundle Domain had.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `domain_read_only` (HTTP status 400)

  The Bundle Domain is read-only.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `slack_channel_set_up_settings_conflict` (HTTP status 409)

  The request set the channel up, and something else then changed the channel or removed it. Nothing of `settings` was stored.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/domains/$DOMAIN_ID \
    -X DELETE \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "bundle_domain_id": "bundle_domain_id",
  "type": "bundle_domain_deleted"
}
```

## Bundles › Targets

### List Bundle Targets

**GET** `/v1/organizations/claude_tag/bundles/{bundle_id}/targets`

List the Slack channels and Slack workspaces a Bundle is attached to, newest first by `created_at`. Only channels and workspaces the organization owns are listed; a Bundle that is attached to anything else has no Bundle Target for it.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

#### Query parameters

- `limit: optional number`

  Number of items to return per page, between 1 and 100. Defaults to 20.

  format: int32

- `page: optional string`

  Opaque cursor from a previous response's `next_page`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Returns

- `data: array of BetaClaudeTagBundleTarget`

  Bundle Targets on this page, newest first.

  - `BetaClaudeTagSlackChannelBundleTarget object`

    One Bundle attached to one Slack channel. The Bundle can be used in that channel only.

    - `type: "slack_channel"`

    - `id: string`

      The Bundle Target's identifier. Starts with `btgt_`. No two Bundle Targets have the same one, and the same Bundle and target always give the same one, also after a detach and a new attach. It is opaque.

    - `created_at: string`

      Time the Bundle was attached.

      format: date-time

    - `slack_channel_id: string`

      The identifier of the Slack channel the Bundle is attached to, starting with `slch_`. It is the channel object's `id`, not Slack's `channel_id`.

  - `BetaClaudeTagSlackWorkspaceBundleTarget object`

    One Bundle attached to one Slack workspace. The Bundle can be used in the workspace and in every channel in it.

    - `type: "slack_workspace"`

    - `id: string`

      The Bundle Target's identifier. Starts with `btgt_`. No two Bundle Targets have the same one, and the same Bundle and target always give the same one, also after a detach and a new attach. It is opaque.

    - `created_at: string`

      Time the Bundle was attached.

      format: date-time

    - `slack_workspace_id: string`

      The identifier of the Slack workspace the Bundle is attached to, starting with `slws_`.

- `next_page: string or null`

  Cursor for the next page. Null on the last page.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/targets \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "data": [
    {
      "id": "id",
      "created_at": "2019-12-27T18:11:19.117Z",
      "slack_channel_id": "slack_channel_id",
      "type": "slack_channel"
    }
  ],
  "next_page": "next_page"
}
```

### Attach Bundle

**POST** `/v1/organizations/claude_tag/bundles/{bundle_id}/targets`

Attach a Bundle to a Slack channel or a Slack workspace. A Bundle attached to a workspace can be used in the workspace and in every channel in it. Attaching a Bundle to a channel or workspace it is already attached to returns the existing Bundle Target. The channel or workspace must be set up: attaching never sets a channel up. A group direct message takes no Bundle and returns 400.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Body parameters

- `target: BetaClaudeTagBundleTargetCreate`

  - `BetaClaudeTagSlackChannelBundleTargetCreate object`

    Attach the Bundle to a Slack channel.

    - `type: "slack_channel"`

    - `slack_channel_id: string`

      The identifier of the Slack channel to attach the Bundle to, starting with `slch_`. It is the channel object's `id`, not Slack's `channel_id`.

      minLength: 8, maxLength: 64

  - `BetaClaudeTagSlackWorkspaceBundleTargetCreate object`

    Attach the Bundle to a Slack workspace.

    - `type: "slack_workspace"`

    - `slack_workspace_id: string`

      The identifier of the Slack workspace to attach the Bundle to, starting with `slws_`.

      minLength: 8, maxLength: 64

#### Returns

- `BetaClaudeTagBundleTarget = BetaClaudeTagSlackChannelBundleTarget or BetaClaudeTagSlackWorkspaceBundleTarget`

  One Bundle attached to one Slack channel or one Slack workspace. More types of target can be added.

  - `BetaClaudeTagSlackChannelBundleTarget object`

    One Bundle attached to one Slack channel. The Bundle can be used in that channel only.

    - `type: "slack_channel"`

    - `id: string`

      The Bundle Target's identifier. Starts with `btgt_`. No two Bundle Targets have the same one, and the same Bundle and target always give the same one, also after a detach and a new attach. It is opaque.

    - `created_at: string`

      Time the Bundle was attached.

      format: date-time

    - `slack_channel_id: string`

      The identifier of the Slack channel the Bundle is attached to, starting with `slch_`. It is the channel object's `id`, not Slack's `channel_id`.

  - `BetaClaudeTagSlackWorkspaceBundleTarget object`

    One Bundle attached to one Slack workspace. The Bundle can be used in the workspace and in every channel in it.

    - `type: "slack_workspace"`

    - `id: string`

      The Bundle Target's identifier. Starts with `btgt_`. No two Bundle Targets have the same one, and the same Bundle and target always give the same one, also after a detach and a new attach. It is opaque.

    - `created_at: string`

      Time the Bundle was attached.

      format: date-time

    - `slack_workspace_id: string`

      The identifier of the Slack workspace the Bundle is attached to, starting with `slws_`.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/targets \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "slack_channel_id": "slch_01SvpyRQK3nN6eH9uhRA7n1q",
          "type": "slack_channel"
        }'
```

##### Response (200)

```json
{
  "id": "id",
  "created_at": "2019-12-27T18:11:19.117Z",
  "slack_channel_id": "slack_channel_id",
  "type": "slack_channel"
}
```

### Get Bundle Target

**GET** `/v1/organizations/claude_tag/bundles/{bundle_id}/targets/{target_id}`

Get one Bundle Target. Returns 404 when `target_id` is the identifier of another Bundle's Bundle Target, or the Bundle Target was detached.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `target_id: string`

  The Bundle Target's identifier, starting with `btgt_`. Attach Bundle and List Bundle Targets return it. It is never the identifier of the channel or workspace.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Returns

- `BetaClaudeTagBundleTarget = BetaClaudeTagSlackChannelBundleTarget or BetaClaudeTagSlackWorkspaceBundleTarget`

  One Bundle attached to one Slack channel or one Slack workspace. More types of target can be added.

  - `BetaClaudeTagSlackChannelBundleTarget object`

    One Bundle attached to one Slack channel. The Bundle can be used in that channel only.

    - `type: "slack_channel"`

    - `id: string`

      The Bundle Target's identifier. Starts with `btgt_`. No two Bundle Targets have the same one, and the same Bundle and target always give the same one, also after a detach and a new attach. It is opaque.

    - `created_at: string`

      Time the Bundle was attached.

      format: date-time

    - `slack_channel_id: string`

      The identifier of the Slack channel the Bundle is attached to, starting with `slch_`. It is the channel object's `id`, not Slack's `channel_id`.

  - `BetaClaudeTagSlackWorkspaceBundleTarget object`

    One Bundle attached to one Slack workspace. The Bundle can be used in the workspace and in every channel in it.

    - `type: "slack_workspace"`

    - `id: string`

      The Bundle Target's identifier. Starts with `btgt_`. No two Bundle Targets have the same one, and the same Bundle and target always give the same one, also after a detach and a new attach. It is opaque.

    - `created_at: string`

      Time the Bundle was attached.

      format: date-time

    - `slack_workspace_id: string`

      The identifier of the Slack workspace the Bundle is attached to, starting with `slws_`.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/targets/$TARGET_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "id": "id",
  "created_at": "2019-12-27T18:11:19.117Z",
  "slack_channel_id": "slack_channel_id",
  "type": "slack_channel"
}
```

### Detach Bundle

**DELETE** `/v1/organizations/claude_tag/bundles/{bundle_id}/targets/{target_id}`

Detach a Bundle from a Slack channel or a Slack workspace. A repeated detach returns 404.

#### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `target_id: string`

  The Bundle Target's identifier, starting with `btgt_`. Attach Bundle and List Bundle Targets return it. It is never the identifier of the channel or workspace.

#### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

#### Returns

- `BetaClaudeTagDeletedBundleTarget object`

  Confirms that a Bundle was detached.

  - `type: "bundle_target_deleted"`

  - `bundle_target_id: string`

    The identifier the Bundle Target had.

  - `id: string`

    **Deprecated**: Use `bundle_target_id` instead. It always has the same value as `id`.

    The identifier the Bundle Target had.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/targets/$TARGET_ID \
    -X DELETE \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

```json
{
  "id": "id",
  "bundle_target_id": "bundle_target_id",
  "type": "bundle_target_deleted"
}
```
