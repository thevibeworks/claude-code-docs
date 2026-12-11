---
title: Notices
url: https://platform.claude.com/docs/en/api/beta/compliance/review/notices
---

# Notices

## List Review Notices

**GET** `/v1/compliance/review/notices`

List Anthropic's notices to the organizations that the API key can reach, newest first by default. A notice is returned only if the API key can read every case in its `case_ids`.

To poll, store the largest `created_at` you have read, and send it as the at-or-after filter on `created_at`. Read every page, match results by `id`, and store the new largest value after the last page.

An Admin API key with the `read:compliance_review_cases` scope can call this endpoint.

### Query parameters

- `case_id: optional string`

  Return only notices whose `case_ids` include this case (`rvc_...`). A case that the API key can't read returns an empty list.

- `"created_at[gt]": optional string`

  Return only notices whose `created_at` is after this time.

  format: date-time

- `"created_at[gte]": optional string`

  Return notices whose `created_at` is at or after this time. Notices slightly older than this time are also returned, so that a poll misses no notice.

  format: date-time

- `"created_at[lt]": optional string`

  Return only notices whose `created_at` is before this time.

  format: date-time

- `"created_at[lte]": optional string`

  Return only notices whose `created_at` is at or before this time.

  format: date-time

- `limit: optional number`

  Number of notices to return per page, between 1 and 100. Defaults to 20.

  format: int32

- `order: optional BetaComplianceReviewOrder`

  Sort direction, by `created_at` and then by `id`. Defaults to `desc`.

  - `"asc"`

    Oldest first.

  - `"desc"`

    Newest first.

- `page: optional string`

  Opaque cursor from a previous response's `next_page`. Leave it out to get the first page. A cursor works only with the filters and sort order of the request that returned it.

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

- `data: array of BetaComplianceReviewNotice`

  The notices on this page.

  - `type: "compliance_review_notice"`

    The object type, always `compliance_review_notice`.

  - `id: string`

    The unique ID of the notice (`rvn_...`).

  - `case_ids: array of string`

    The IDs of the cases that the notice is about (`rvc_...`). Empty when the notice is about the whole organization.

  - `created_at: string`

    When Anthropic sent the notice.

    format: date-time

  - `kind: BetaComplianceReviewNoticeKind`

    What kind of notice this is.

    - `type: "response_requested" or "warning" or "question"`

      `response_requested` asks you to respond to the cases in `case_ids`. For `warning` and `question`, `message` explains how to answer if an answer is needed. New values can appear, so accept a value that you don't know.

      - `"response_requested"`

      - `"warning"`

      - `"question"`

  - `message: string`

    The text of the notice.

  - `organization_id: string`

    The UUID of the organization that the notice is for.

  - `respond_by: string or null`

    The time by which Anthropic asks for an answer. Null when there is no deadline. Missing it changes nothing on a case, and the time to respond to a case can end before it.

    format: date-time

- `next_page: string or null`

  Cursor for the next page. Null on the last page.

### Example

```bash
curl https://api.anthropic.com/v1/compliance/review/notices \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "id",
      "case_ids": [
        "string"
      ],
      "created_at": "2019-12-27T18:11:19.117Z",
      "kind": {
        "type": "response_requested"
      },
      "message": "message",
      "organization_id": "organization_id",
      "respond_by": "2019-12-27T18:11:19.117Z",
      "type": "compliance_review_notice"
    }
  ],
  "next_page": "next_page"
}
```

## Domain types

### Beta Compliance Review Notice

- `BetaComplianceReviewNotice object`

  A message from Anthropic to an organization about its review cases or about the organization as a whole, such as a request to respond by a date, a warning, or a question. A notice doesn't change after Anthropic sends it.

  - `type: "compliance_review_notice"`

    The object type, always `compliance_review_notice`.

  - `id: string`

    The unique ID of the notice (`rvn_...`).

  - `case_ids: array of string`

    The IDs of the cases that the notice is about (`rvc_...`). Empty when the notice is about the whole organization.

  - `created_at: string`

    When Anthropic sent the notice.

    format: date-time

  - `kind: BetaComplianceReviewNoticeKind`

    What kind of notice this is.

    - `type: "response_requested" or "warning" or "question"`

      `response_requested` asks you to respond to the cases in `case_ids`. For `warning` and `question`, `message` explains how to answer if an answer is needed. New values can appear, so accept a value that you don't know.

      - `"response_requested"`

      - `"warning"`

      - `"question"`

  - `message: string`

    The text of the notice.

  - `organization_id: string`

    The UUID of the organization that the notice is for.

  - `respond_by: string or null`

    The time by which Anthropic asks for an answer. Null when there is no deadline. Missing it changes nothing on a case, and the time to respond to a case can end before it.

    format: date-time

### Beta Compliance Review Notice Kind

- `BetaComplianceReviewNoticeKind object`

  The kind of a review notice.

  - `type: "response_requested" or "warning" or "question"`

    `response_requested` asks you to respond to the cases in `case_ids`. For `warning` and `question`, `message` explains how to answer if an answer is needed. New values can appear, so accept a value that you don't know.

    - `"response_requested"`

    - `"warning"`

    - `"question"`
