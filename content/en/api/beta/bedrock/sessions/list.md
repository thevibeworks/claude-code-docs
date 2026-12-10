---
title: List Sessions (Amazon Bedrock)
url: https://platform.claude.com/docs/en/api/beta/bedrock/sessions/list
---

# List Sessions (Amazon Bedrock)

**GET** `/anthropic/v1/sessions`

List Sessions

## Query parameters

- `agent_id: optional string`

  Filter sessions created with this agent ID.

- `agent_version: optional number`

  Filter by agent version. Only applies when `agent_id` is also set.

  format: int32

- `"created_at[gt]": optional string`

  Return sessions created after this time (exclusive).

  format: date-time

- `"created_at[gte]": optional string`

  Return sessions created at or after this time (inclusive).

  format: date-time

- `"created_at[lt]": optional string`

  Return sessions created before this time (exclusive).

  format: date-time

- `"created_at[lte]": optional string`

  Return sessions created at or before this time (inclusive).

  format: date-time

- `created_by_me: optional boolean`

  When true, returns only sessions that the caller created. Default: false.

- `include_archived: optional boolean`

  When true, includes archived sessions. Default: false (exclude archived).

- `limit: optional number`

  Maximum results per page. Default 100, maximum 100.

  format: int32

- `memory_store_id: optional string`

  Filter sessions whose resources contain a `memory_store` with this memory store ID.

- `order: optional "asc" or "desc"`

  Sort direction for results, ordered by `created_at`. Defaults to `desc` (newest first).

  - `"asc"`

  - `"desc"`

- `page: optional string`

  Opaque pagination cursor from a previous response.

- `"statuses[]": optional array of "rescheduling" or "running" or "idle" or "terminated"`

  Filter by session status. Repeat the parameter to match any of multiple statuses.

  - `"rescheduling"`

    Transient error occurred, retrying automatically.

  - `"running"`

    Agent is actively executing.

  - `"idle"`

    Agent is waiting for input, including user messages or tool confirmations. Sessions start in idle.

  - `"terminated"`

    Session has ended, either due to an error or completion.

## Headers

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

## Returns

- `data: array of BetaManagedAgentsBedrockSessionListItem`

  List of sessions.

  - `type: "session"`

  - `id: string`

    Unique identifier of the session.

    maxLength: 64, pattern: ^sesn_(local_)?01[1-9A-HJ-NP-Za-km-z]{22,}$

  - `agent: BetaManagedAgentsBedrockSessionListItemAgent`

    The ID and the version of the agent that the session was created from. Retrieve the session to read its copy of the agent.

    - `id: string`

      Unique identifier of the agent.

    - `version: number`

      Version of the agent the session was created from.

      format: int32

  - `archived_at: string or null`

    When the session was archived. Null if not archived.

    format: date-time

  - `created_at: string`

    When the session was created.

    format: date-time

  - `created_by_me: boolean`

    True when the caller that made this list request created the session. Otherwise false.

  - `resource_arn: string or null`

    ARN of the session itself, not of an IAM role. It never changes. Null for a session that was created without one.

    maxLength: 512

  - `resources: array of BetaManagedAgentsBedrockSessionListItemResource`

    The session's memory store resources, each as its type tag and two IDs. A list shows no other kind of resource: a session whose resources are all of other kinds has an empty list here. Retrieve the session to read every resource in full.

    - `BetaManagedAgentsBedrockSessionListItemMemoryStoreResource object`

      A memory store attached to a `session`, as the list of sessions on Amazon Bedrock returns it: the type tag and the two IDs only. Retrieve the session to read the resource's other fields.

      - `type: "memory_store"`

      - `id: string`

        Unique identifier of the resource.

        pattern: ^sesrsc_(local_)?01[1-9A-HJ-NP-Za-km-z]{22}$

      - `memory_store_id: string`

        ID of the attached memory store (`memstore_...`).

  - `status: "rescheduling" or "running" or "idle" or "terminated"`

    Current status of the session.

    - `"rescheduling"`

      Transient error occurred, retrying automatically.

    - `"running"`

      Agent is actively executing.

    - `"idle"`

      Agent is waiting for input, including user messages or tool confirmations. Sessions start in idle.

    - `"terminated"`

      Session has ended, either due to an error or completion.

  - `title: string or null`

    Human-readable session title. Null until set.

  - `updated_at: string`

    When the session was last updated.

    format: date-time

  - `usage: BetaManagedAgentsBedrockSessionListItemUsage or null`

    Cumulative token usage for the session. A list returns only `input_tokens` and `output_tokens`.

    - `input_tokens: optional number`

      Total input tokens consumed across all turns.

      format: int64

    - `output_tokens: optional number`

      Total output tokens generated across all turns.

      format: int64

- `next_page: optional string or null`

  Opaque cursor for the next page. Null or omitted when there are no more results.

  pattern: ^page_[A-Za-z0-9_-]+$

- `prev_page: optional string or null`

  Opaque cursor for the previous page. Null or omitted on the first page. Pass as the `page` parameter to navigate backward.

  pattern: ^page_[A-Za-z0-9_-]+$

## Example

```bash
curl https://bedrock.$AWS_REGION.amazonaws.com/anthropic/v1/sessions \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: managed-agents-2026-04-01' \
    --aws-sigv4 "aws:amz:$AWS_REGION:bedrock" \
    --user "$AWS_ACCESS_KEY_ID:$AWS_SECRET_ACCESS_KEY" \
    -H "x-amz-security-token: $AWS_SESSION_TOKEN"
```

### Response (200)

```json
{
  "data": [
    {
      "id": "sesn_011CZkZAtmR3yMPDzynEDxu7",
      "agent": {
        "id": "agent_011CZkYpogX7uDKUyvBTophP",
        "version": 1
      },
      "archived_at": null,
      "created_at": "2026-03-15T10:00:00Z",
      "created_by_me": true,
      "resource_arn": null,
      "resources": [
        {
          "id": "sesrsc_011CZkZB2nPq8yVxKdE4wQ1a",
          "memory_store_id": "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
          "type": "memory_store"
        }
      ],
      "status": "idle",
      "title": "Claim 2291",
      "type": "session",
      "updated_at": "2026-03-15T10:00:00Z",
      "usage": {
        "input_tokens": 0,
        "output_tokens": 0
      }
    }
  ],
  "next_page": "page_N",
  "prev_page": "page_N"
}
```
