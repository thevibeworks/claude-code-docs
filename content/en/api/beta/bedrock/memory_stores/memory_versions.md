---
title: Memory Versions (Amazon Bedrock)
url: https://platform.claude.com/docs/en/api/beta/bedrock/memory_stores/memory_versions
---

# Memory Versions (Amazon Bedrock)

## List Memory Versions

**GET** `/anthropic/v1/memory_stores/{memory_store_id}/memory_versions`

List Memory Versions

### Path parameters

- `memory_store_id: string`

  The ID of the memory store whose version history to list (`memstore_...`).

### Query parameters

- `"created_at[gte]": optional string`

  Return versions created at or after this time (inclusive).

  format: date-time

- `"created_at[lte]": optional string`

  Return versions created at or before this time (inclusive).

  format: date-time

- `created_by_me: optional boolean`

  When true, returns only versions that the caller wrote through the API. Default: false.

- `limit: optional number`

  The maximum number of versions to return per page, from 1 to 100. Defaults to 20. With `view=full`, a page holds at most 20 versions.

  format: int32

- `memory_id: optional string`

  Return only versions of the memory with this ID (`mem_...`). The filter follows renames and still works after the memory is deleted.

- `operation: optional BetaManagedAgentsMemoryVersionOperation`

  Return only versions that record this kind of change.

  - `"created"`

    The memory was created. The first version in any memory's lineage.

  - `"modified"`

    The memory's `content`, `path`, or both were changed via update. Writes the agent makes through the filesystem mount also appear as `modified`.

  - `"deleted"`

    The memory was deleted. The `content`, `content_size_bytes`, and `content_sha256` fields are `null` on this version. The preceding version, while it is retained, records the deleted content's size and hash.

- `page: optional string`

  Opaque pagination cursor from a previous response.

- `session_id: optional string`

  Return only versions that an agent of the session with this ID wrote.

- `session_thread_id: optional string`

  Return only versions that the agent of the thread with this ID wrote.

- `tool_use_id: optional string`

  Return only the version that the tool call with this `agent.tool_use` event ID appended, if it appended one.

- `view: optional BetaManagedAgentsMemoryView`

  Whether a `memory` or `memory_version` in the response includes its `content`. Defaults to `full` on retrieve operations and to `basic` on list, create, and update operations.

  With `full`, list operations return at most 20 items per page.

  - `"basic"`

    Return the object with `content` set to `null`. The `content_size_bytes` and `content_sha256` fields remain populated, so sync clients can diff without fetching content.

  - `"full"`

    Return the object with `content` populated. On list endpoints, `view=full` caps `limit` at 20.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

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

- `data: array of BetaManagedAgentsBedrockMemoryVersion`

  Memory versions on this page, newest first.

  - `type: "memory_version"`

  - `id: string`

    Unique identifier for this version (a `memver_...` value).

    pattern: ^memver_(local_)?[0-9A-Za-z]{24}$

  - `content: string or null`

    The memory's UTF-8 text content as of this version. `null` when `view=basic`, when `operation` is `deleted`, or when redacted.

  - `content_sha256: string or null`

    Lowercase hex SHA-256 digest of `content` as of this version (64 characters). `null` when `operation` is `deleted` or when redacted.

  - `content_size_bytes: number or null`

    Size of `content` in bytes as of this version. `null` when `operation` is `deleted` or when redacted.

    format: int32

  - `created_at: string`

    When this version was written.

    format: date-time

  - `created_by: BetaManagedAgentsBedrockMemoryActor`

    Who made this change to the memory. Redacting the version doesn't change this field.

    - `BetaManagedAgentsBedrockSessionActor object`

      A write that an agent made through a memory tool.

      - `type: "session_actor"`

      - `session_id: string`

        ID of the session (`sesn_...`).

      - `session_thread_id: string`

        ID of the thread whose agent made the call (`sthr_...`).

        pattern: ^sthr_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `tool_use_id: string`

        The `id` of the call's `agent.tool_use` event (`sevt_...`).

        pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

      - `type: "person_actor"`

      - `issuer: string`

        The person's identity provider.

        maxLength: 512

      - `subject: string`

        The person's subject at that identity provider.

        maxLength: 1024

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

      - `type: "role_actor"`

      - `arn: string`

        The IAM role's ARN.

        maxLength: 768

      - `role_id: string`

        The IAM role's unique ID.

        maxLength: 128

  - `memory_id: string`

    The ID of the memory that this version belongs to (`mem_...`). It stays valid as a filter after the memory is deleted.

    pattern: ^mem_(local_)?[0-9A-Za-z]{24}$

  - `memory_store_id: string`

    ID of the memory store this version belongs to (a `memstore_...` value).

    pattern: ^memstore_(local_)?[0-9A-Za-z]{24}$

  - `operation: BetaManagedAgentsMemoryVersionOperation`

    The kind of change this version records: `created`, `modified`, or `deleted`.

    - `"created"`

      The memory was created. The first version in any memory's lineage.

    - `"modified"`

      The memory's `content`, `path`, or both were changed via update. Writes the agent makes through the filesystem mount also appear as `modified`.

    - `"deleted"`

      The memory was deleted. The `content`, `content_size_bytes`, and `content_sha256` fields are `null` on this version. The preceding version, while it is retained, records the deleted content's size and hash.

  - `path: string or null`

    The memory's path at the time of this write. `null` when redacted.

  - `redacted_at: string or null`

    When the version was redacted, or `null` if it hasn't been.

    format: date-time

  - `redacted_by: BetaManagedAgentsCallerIdentity or null`

    The caller that redacted this version, or `null` if it has not been redacted. Never a session: no memory tool redacts.

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

- `next_page: string or null`

  Opaque cursor for the next page, or `null` if there are no more results.

  pattern: ^page_[A-Za-z0-9_-]+$

### Example

```bash
curl https://bedrock.$AWS_REGION.amazonaws.com/anthropic/v1/memory_stores/$MEMORY_STORE_ID/memory_versions \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: managed-agents-2026-04-01' \
    --aws-sigv4 "aws:amz:$AWS_REGION:bedrock" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN"
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "memver_011CZkZBJq5dWxk9fVLNcPht",
      "content": null,
      "content_sha256": "ba7936d94c84d948a2232088f78228f175df6a8353b2d5bc9228eee5794a0024",
      "content_size_bytes": 28,
      "created_at": "2026-03-15T10:00:00Z",
      "created_by": {
        "session_id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
        "session_thread_id": "sthr_011CZkZVWa6oJjw1rgXZpnBt",
        "tool_use_id": "sevt_011CZkZHLu7fYzm1hXNPeRjv",
        "type": "session_actor"
      },
      "memory_id": "mem_011CZkZ9X2dpNyB6YbtxvB6e",
      "memory_store_id": "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
      "operation": "created",
      "path": "/preferences/formatting.md",
      "redacted_at": null,
      "redacted_by": null,
      "type": "memory_version"
    }
  ],
  "next_page": "page_N"
}
```

## Retrieve a Memory Version

**GET** `/anthropic/v1/memory_stores/{memory_store_id}/memory_versions/{memory_version_id}`

Retrieve a Memory Version

### Path parameters

- `memory_store_id: string`

  The ID of the memory store that holds the version (`memstore_...`).

- `memory_version_id: string`

  The ID of the memory version to retrieve (`memver_...`).

### Query parameters

- `view: optional BetaManagedAgentsMemoryView`

  Whether a `memory` or `memory_version` in the response includes its `content`. Defaults to `full` on retrieve operations and to `basic` on list, create, and update operations.

  With `full`, list operations return at most 20 items per page.

  - `"basic"`

    Return the object with `content` set to `null`. The `content_size_bytes` and `content_sha256` fields remain populated, so sync clients can diff without fetching content.

  - `"full"`

    Return the object with `content` populated. On list endpoints, `view=full` caps `limit` at 20.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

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

- `BetaManagedAgentsBedrockMemoryVersion object`

  One entry in a memory's history on Amazon Bedrock, recording a single change and who made it.

  Every change to a memory adds one version, whether it came through the API or through a memory tool. Retrieving a redacted version succeeds, with `content`, `path`, `content_size_bytes`, and `content_sha256` set to `null`. Check `redacted_at` to find out whether a version was redacted.

  - `type: "memory_version"`

  - `id: string`

    Unique identifier for this version (a `memver_...` value).

    pattern: ^memver_(local_)?[0-9A-Za-z]{24}$

  - `content: string or null`

    The memory's UTF-8 text content as of this version. `null` when `view=basic`, when `operation` is `deleted`, or when redacted.

  - `content_sha256: string or null`

    Lowercase hex SHA-256 digest of `content` as of this version (64 characters). `null` when `operation` is `deleted` or when redacted.

  - `content_size_bytes: number or null`

    Size of `content` in bytes as of this version. `null` when `operation` is `deleted` or when redacted.

    format: int32

  - `created_at: string`

    When this version was written.

    format: date-time

  - `created_by: BetaManagedAgentsBedrockMemoryActor`

    Who made this change to the memory. Redacting the version doesn't change this field.

    - `BetaManagedAgentsBedrockSessionActor object`

      A write that an agent made through a memory tool.

      - `type: "session_actor"`

      - `session_id: string`

        ID of the session (`sesn_...`).

      - `session_thread_id: string`

        ID of the thread whose agent made the call (`sthr_...`).

        pattern: ^sthr_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `tool_use_id: string`

        The `id` of the call's `agent.tool_use` event (`sevt_...`).

        pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

      - `type: "person_actor"`

      - `issuer: string`

        The person's identity provider.

        maxLength: 512

      - `subject: string`

        The person's subject at that identity provider.

        maxLength: 1024

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

      - `type: "role_actor"`

      - `arn: string`

        The IAM role's ARN.

        maxLength: 768

      - `role_id: string`

        The IAM role's unique ID.

        maxLength: 128

  - `memory_id: string`

    The ID of the memory that this version belongs to (`mem_...`). It stays valid as a filter after the memory is deleted.

    pattern: ^mem_(local_)?[0-9A-Za-z]{24}$

  - `memory_store_id: string`

    ID of the memory store this version belongs to (a `memstore_...` value).

    pattern: ^memstore_(local_)?[0-9A-Za-z]{24}$

  - `operation: BetaManagedAgentsMemoryVersionOperation`

    The kind of change this version records: `created`, `modified`, or `deleted`.

    - `"created"`

      The memory was created. The first version in any memory's lineage.

    - `"modified"`

      The memory's `content`, `path`, or both were changed via update. Writes the agent makes through the filesystem mount also appear as `modified`.

    - `"deleted"`

      The memory was deleted. The `content`, `content_size_bytes`, and `content_sha256` fields are `null` on this version. The preceding version, while it is retained, records the deleted content's size and hash.

  - `path: string or null`

    The memory's path at the time of this write. `null` when redacted.

  - `redacted_at: string or null`

    When the version was redacted, or `null` if it hasn't been.

    format: date-time

  - `redacted_by: BetaManagedAgentsCallerIdentity or null`

    The caller that redacted this version, or `null` if it has not been redacted. Never a session: no memory tool redacts.

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

### Example

```bash
curl https://bedrock.$AWS_REGION.amazonaws.com/anthropic/v1/memory_stores/$MEMORY_STORE_ID/memory_versions/$MEMORY_VERSION_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: managed-agents-2026-04-01' \
    --aws-sigv4 "aws:amz:$AWS_REGION:bedrock" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN"
```

#### Response (200)

```json
{
  "id": "memver_011CZkZBJq5dWxk9fVLNcPht",
  "content": null,
  "content_sha256": "ba7936d94c84d948a2232088f78228f175df6a8353b2d5bc9228eee5794a0024",
  "content_size_bytes": 28,
  "created_at": "2026-03-15T10:00:00Z",
  "created_by": {
    "session_id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
    "session_thread_id": "sthr_011CZkZVWa6oJjw1rgXZpnBt",
    "tool_use_id": "sevt_011CZkZHLu7fYzm1hXNPeRjv",
    "type": "session_actor"
  },
  "memory_id": "mem_011CZkZ9X2dpNyB6YbtxvB6e",
  "memory_store_id": "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
  "operation": "created",
  "path": "/preferences/formatting.md",
  "redacted_at": null,
  "redacted_by": null,
  "type": "memory_version"
}
```

## Redact a Memory Version

**POST** `/anthropic/v1/memory_stores/{memory_store_id}/memory_versions/{memory_version_id}/redact`

Redact a Memory Version

### Path parameters

- `memory_store_id: string`

  The ID of the memory store that holds the version (`memstore_...`).

- `memory_version_id: string`

  The ID of the memory version to redact (`memver_...`).

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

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

- `BetaManagedAgentsBedrockMemoryVersion object`

  One entry in a memory's history on Amazon Bedrock, recording a single change and who made it.

  Every change to a memory adds one version, whether it came through the API or through a memory tool. Retrieving a redacted version succeeds, with `content`, `path`, `content_size_bytes`, and `content_sha256` set to `null`. Check `redacted_at` to find out whether a version was redacted.

  - `type: "memory_version"`

  - `id: string`

    Unique identifier for this version (a `memver_...` value).

    pattern: ^memver_(local_)?[0-9A-Za-z]{24}$

  - `content: string or null`

    The memory's UTF-8 text content as of this version. `null` when `view=basic`, when `operation` is `deleted`, or when redacted.

  - `content_sha256: string or null`

    Lowercase hex SHA-256 digest of `content` as of this version (64 characters). `null` when `operation` is `deleted` or when redacted.

  - `content_size_bytes: number or null`

    Size of `content` in bytes as of this version. `null` when `operation` is `deleted` or when redacted.

    format: int32

  - `created_at: string`

    When this version was written.

    format: date-time

  - `created_by: BetaManagedAgentsBedrockMemoryActor`

    Who made this change to the memory. Redacting the version doesn't change this field.

    - `BetaManagedAgentsBedrockSessionActor object`

      A write that an agent made through a memory tool.

      - `type: "session_actor"`

      - `session_id: string`

        ID of the session (`sesn_...`).

      - `session_thread_id: string`

        ID of the thread whose agent made the call (`sthr_...`).

        pattern: ^sthr_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `tool_use_id: string`

        The `id` of the call's `agent.tool_use` event (`sevt_...`).

        pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

      - `type: "person_actor"`

      - `issuer: string`

        The person's identity provider.

        maxLength: 512

      - `subject: string`

        The person's subject at that identity provider.

        maxLength: 1024

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

      - `type: "role_actor"`

      - `arn: string`

        The IAM role's ARN.

        maxLength: 768

      - `role_id: string`

        The IAM role's unique ID.

        maxLength: 128

  - `memory_id: string`

    The ID of the memory that this version belongs to (`mem_...`). It stays valid as a filter after the memory is deleted.

    pattern: ^mem_(local_)?[0-9A-Za-z]{24}$

  - `memory_store_id: string`

    ID of the memory store this version belongs to (a `memstore_...` value).

    pattern: ^memstore_(local_)?[0-9A-Za-z]{24}$

  - `operation: BetaManagedAgentsMemoryVersionOperation`

    The kind of change this version records: `created`, `modified`, or `deleted`.

    - `"created"`

      The memory was created. The first version in any memory's lineage.

    - `"modified"`

      The memory's `content`, `path`, or both were changed via update. Writes the agent makes through the filesystem mount also appear as `modified`.

    - `"deleted"`

      The memory was deleted. The `content`, `content_size_bytes`, and `content_sha256` fields are `null` on this version. The preceding version, while it is retained, records the deleted content's size and hash.

  - `path: string or null`

    The memory's path at the time of this write. `null` when redacted.

  - `redacted_at: string or null`

    When the version was redacted, or `null` if it hasn't been.

    format: date-time

  - `redacted_by: BetaManagedAgentsCallerIdentity or null`

    The caller that redacted this version, or `null` if it has not been redacted. Never a session: no memory tool redacts.

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

### Example

```bash
curl https://bedrock.$AWS_REGION.amazonaws.com/anthropic/v1/memory_stores/$MEMORY_STORE_ID/memory_versions/$MEMORY_VERSION_ID/redact \
    -X POST \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: managed-agents-2026-04-01' \
    --aws-sigv4 "aws:amz:$AWS_REGION:bedrock" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN"
```

#### Response (200)

```json
{
  "id": "memver_011CZkZBJq5dWxk9fVLNcPht",
  "content": null,
  "content_sha256": "ba7936d94c84d948a2232088f78228f175df6a8353b2d5bc9228eee5794a0024",
  "content_size_bytes": 28,
  "created_at": "2026-03-15T10:00:00Z",
  "created_by": {
    "session_id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
    "session_thread_id": "sthr_011CZkZVWa6oJjw1rgXZpnBt",
    "tool_use_id": "sevt_011CZkZHLu7fYzm1hXNPeRjv",
    "type": "session_actor"
  },
  "memory_id": "mem_011CZkZ9X2dpNyB6YbtxvB6e",
  "memory_store_id": "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
  "operation": "created",
  "path": "/preferences/formatting.md",
  "redacted_at": null,
  "redacted_by": null,
  "type": "memory_version"
}
```

## Domain types

### Beta Managed Agents Bedrock Memory Actor

- `BetaManagedAgentsBedrockMemoryActor = BetaManagedAgentsBedrockSessionActor or BetaManagedAgentsPersonActor or BetaManagedAgentsRoleActor`

  Who wrote a memory version. A write through a memory tool is a `session_actor`. A write through the API is the caller, with the fields `created_by` has on a memory store. Treat a `type` you don't know as an unknown writer.

  - `BetaManagedAgentsBedrockSessionActor object`

    A write that an agent made through a memory tool.

    - `type: "session_actor"`

    - `session_id: string`

      ID of the session (`sesn_...`).

    - `session_thread_id: string`

      ID of the thread whose agent made the call (`sthr_...`).

      pattern: ^sthr_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

    - `tool_use_id: string`

      The `id` of the call's `agent.tool_use` event (`sevt_...`).

      pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

  - `BetaManagedAgentsPersonActor object`

    A person who signed in through an identity provider.

    - `type: "person_actor"`

    - `issuer: string`

      The person's identity provider.

      maxLength: 512

    - `subject: string`

      The person's subject at that identity provider.

      maxLength: 1024

  - `BetaManagedAgentsRoleActor object`

    An IAM role.

    - `type: "role_actor"`

    - `arn: string`

      The IAM role's ARN.

      maxLength: 768

    - `role_id: string`

      The IAM role's unique ID.

      maxLength: 128

### Beta Managed Agents Bedrock Memory Version

- `BetaManagedAgentsBedrockMemoryVersion object`

  One entry in a memory's history on Amazon Bedrock, recording a single change and who made it.

  Every change to a memory adds one version, whether it came through the API or through a memory tool. Retrieving a redacted version succeeds, with `content`, `path`, `content_size_bytes`, and `content_sha256` set to `null`. Check `redacted_at` to find out whether a version was redacted.

  - `type: "memory_version"`

  - `id: string`

    Unique identifier for this version (a `memver_...` value).

    pattern: ^memver_(local_)?[0-9A-Za-z]{24}$

  - `content: string or null`

    The memory's UTF-8 text content as of this version. `null` when `view=basic`, when `operation` is `deleted`, or when redacted.

  - `content_sha256: string or null`

    Lowercase hex SHA-256 digest of `content` as of this version (64 characters). `null` when `operation` is `deleted` or when redacted.

  - `content_size_bytes: number or null`

    Size of `content` in bytes as of this version. `null` when `operation` is `deleted` or when redacted.

    format: int32

  - `created_at: string`

    When this version was written.

    format: date-time

  - `created_by: BetaManagedAgentsBedrockMemoryActor`

    Who made this change to the memory. Redacting the version doesn't change this field.

    - `BetaManagedAgentsBedrockSessionActor object`

      A write that an agent made through a memory tool.

      - `type: "session_actor"`

      - `session_id: string`

        ID of the session (`sesn_...`).

      - `session_thread_id: string`

        ID of the thread whose agent made the call (`sthr_...`).

        pattern: ^sthr_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `tool_use_id: string`

        The `id` of the call's `agent.tool_use` event (`sevt_...`).

        pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

      - `type: "person_actor"`

      - `issuer: string`

        The person's identity provider.

        maxLength: 512

      - `subject: string`

        The person's subject at that identity provider.

        maxLength: 1024

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

      - `type: "role_actor"`

      - `arn: string`

        The IAM role's ARN.

        maxLength: 768

      - `role_id: string`

        The IAM role's unique ID.

        maxLength: 128

  - `memory_id: string`

    The ID of the memory that this version belongs to (`mem_...`). It stays valid as a filter after the memory is deleted.

    pattern: ^mem_(local_)?[0-9A-Za-z]{24}$

  - `memory_store_id: string`

    ID of the memory store this version belongs to (a `memstore_...` value).

    pattern: ^memstore_(local_)?[0-9A-Za-z]{24}$

  - `operation: BetaManagedAgentsMemoryVersionOperation`

    The kind of change this version records: `created`, `modified`, or `deleted`.

    - `"created"`

      The memory was created. The first version in any memory's lineage.

    - `"modified"`

      The memory's `content`, `path`, or both were changed via update. Writes the agent makes through the filesystem mount also appear as `modified`.

    - `"deleted"`

      The memory was deleted. The `content`, `content_size_bytes`, and `content_sha256` fields are `null` on this version. The preceding version, while it is retained, records the deleted content's size and hash.

  - `path: string or null`

    The memory's path at the time of this write. `null` when redacted.

  - `redacted_at: string or null`

    When the version was redacted, or `null` if it hasn't been.

    format: date-time

  - `redacted_by: BetaManagedAgentsCallerIdentity or null`

    The caller that redacted this version, or `null` if it has not been redacted. Never a session: no memory tool redacts.

    - `BetaManagedAgentsPersonActor object`

      A person who signed in through an identity provider.

    - `BetaManagedAgentsRoleActor object`

      An IAM role.

### Beta Managed Agents Bedrock Session Actor

- `BetaManagedAgentsBedrockSessionActor object`

  A write that an agent made through a memory tool.

  - `type: "session_actor"`

  - `session_id: string`

    ID of the session (`sesn_...`).

  - `session_thread_id: string`

    ID of the thread whose agent made the call (`sthr_...`).

    pattern: ^sthr_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

  - `tool_use_id: string`

    The `id` of the call's `agent.tool_use` event (`sevt_...`).

    pattern: ^sevt_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$
