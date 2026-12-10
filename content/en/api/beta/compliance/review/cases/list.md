---
title: List Review Cases
url: https://platform.claude.com/docs/en/api/beta/compliance/review/cases/list
---

# List Review Cases

**GET** `/v1/compliance/review/cases`

List the review cases of every organization that the API key can reach, newest first by default. Both open and closed cases are returned unless `status` is set.

To sync, store the largest `updated_at` you have read, and send it as the at-or-after filter on `updated_at`, sorted by `updated_at` ascending. That finds new cases, newly closed cases, and cases with a new notice. Read every page, match results by `id`, and store the new largest value after the last page.

A request with the `anthropic-user-profile-id` header and no `user_profile_id` parameter returns a 400 error.

An Admin API key with the `read:compliance_review_cases` scope can call this endpoint.

## Query parameters

- `"created_at[gt]": optional string`

  Return only cases whose `created_at` is after this time.

  format: date-time

- `"created_at[gte]": optional string`

  Return only cases whose `created_at` is at or after this time.

  format: date-time

- `"created_at[lt]": optional string`

  Return only cases whose `created_at` is before this time.

  format: date-time

- `"created_at[lte]": optional string`

  Return only cases whose `created_at` is at or before this time.

  format: date-time

- `limit: optional number`

  Number of cases to return per page, between 1 and 100. Defaults to 20.

  format: int32

- `order: optional BetaComplianceReviewOrder`

  Sort direction, by `order_by` and then by `id`. Defaults to `desc`.

  - `"asc"`

    Oldest first.

  - `"desc"`

    Newest first.

- `order_by: optional BetaComplianceReviewCaseOrderBy`

  The field to sort by. Defaults to `created_at`.

  - `"created_at"`

    Sort by when Anthropic sent the case.

  - `"updated_at"`

    Sort by when the case last changed.

- `page: optional string`

  Opaque cursor from a previous response's `next_page`. Leave it out to get the first page. A cursor works only with the filters and sort order of the request that returned it.

- `status: optional BetaComplianceReviewCaseStatusFilter`

  Return only cases with this status. Leave it out to get both open and closed cases.

  - `"open"`

    Cases that Anthropic is waiting for a response to.

  - `"closed"`

    Cases that Anthropic has stopped waiting on.

- `"updated_at[gt]": optional string`

  Return only cases whose `updated_at` is after this time.

  format: date-time

- `"updated_at[gte]": optional string`

  Return cases whose `updated_at` is at or after this time. Cases slightly older than this time are also returned, so that a sync misses no change.

  format: date-time

- `"updated_at[lt]": optional string`

  Return only cases whose `updated_at` is before this time.

  format: date-time

- `"updated_at[lte]": optional string`

  Return only cases whose `updated_at` is at or before this time.

  format: date-time

- `user_profile_id: optional string`

  Return only cases where a message's `user_profile_id` is this ID, including cases that also have messages of other user profiles. A case stops matching once its messages' `user_profile_id` is null. An ID that matches no reachable case returns no cases. A request that sends the `anthropic-user-profile-id` header without this parameter returns a 400 error.

## Headers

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

## Returns

- `data: array of BetaComplianceReviewCase`

  The cases on this page.

  - `type: "compliance_review_case"`

    The object type, always `compliance_review_case`.

  - `id: string`

    The unique ID of the case (`rvc_...`).

  - `created_at: string`

    When Anthropic sent the case. The time you have to respond starts here.

    format: date-time

  - `enforcement_action: BetaComplianceReviewEnforcementAction or null`

    The action that Anthropic took before it sent the case. Null when none of this field's types applied to the case at that time.

    - `BetaComplianceReviewRefusalAction object`

      At least one listed message ended in a refusal.

      - `type: "refusal"`

  - `organization_id: string`

    The UUID of the organization that sent the flagged messages, which the case belongs to.

  - `policy_categories: array of BetaComplianceReviewPolicyCategory`

    Anthropic's labels for why the messages were flagged, such as `cyber` or `fraud`. There is at least one. New values can appear, so accept a value that you don't know.

    - `"cyber"`

    - `"bio"`

    - `"chem"`

    - `"radnuc"`

    - `"cgw"`

    - `"mgw"`

    - `"io"`

    - `"fraud"`

    - `"violent_extremism"`

    - `"surveillance"`

    - `"human_exploitation"`

    - `"self_harm"`

    - `"adult_content"`

    - `"reasoning_extraction"`

    - `"frontier_llm"`

    - `"compromised_key"`

    - `"benign"`

    - `"other"`

    - `"undetermined"`

  - `status: BetaComplianceReviewCaseStatus`

    Whether Anthropic is still waiting for a response.

    - `BetaComplianceReviewCaseOpen object`

      Anthropic is waiting for a response to the case.

      - `type: "open"`

    - `BetaComplianceReviewCaseClosed object`

      Anthropic has stopped waiting for a response. A closed case stays closed.

      - `type: "closed"`

      - `reason: BetaComplianceReviewCaseCloseReason`

        Why the case closed. It doesn't change afterwards.

        - `type: "responded" or "window_ended" or "ended_by_anthropic"`

          `responded` means that Anthropic recorded a response. `window_ended` means that the time to respond ended with no response. `ended_by_anthropic` means that Anthropic ended the case before that time was over. New values can appear, so accept a value that you don't know.

          - `"responded"`

          - `"window_ended"`

          - `"ended_by_anthropic"`

  - `transcripts: array of BetaComplianceReviewTranscript`

    The flagged messages. There is at least one, and the list isn't paginated.

    - `item_id: string`

      The ID of the flagged message.

    - `user_profile_id: string or null`

      The ID of the user profile that the message belongs to. Null when the message belongs to none, or when the profile can no longer be looked up.

  - `updated_at: string`

    When the case last changed. It changes when Anthropic sends the case, when the case closes, and when Anthropic sends a notice about the case.

    format: date-time

  - `workspace_id: string or null`

    The ID of the workspace that sent the flagged messages (`wrkspc_...`). Null when the messages have no workspace, and it can be null for the default workspace.

- `next_page: string or null`

  Cursor for the next page. Null on the last page. A page can be short or empty while this is set.

## Example

```bash
curl https://api.anthropic.com/v1/compliance/review/cases \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

### Response (200)

```json
{
  "data": [
    {
      "id": "id",
      "created_at": "2019-12-27T18:11:19.117Z",
      "enforcement_action": {
        "type": "refusal"
      },
      "organization_id": "organization_id",
      "policy_categories": [
        "cyber"
      ],
      "status": {
        "type": "open"
      },
      "transcripts": [
        {
          "item_id": "item_id",
          "user_profile_id": "user_profile_id"
        }
      ],
      "type": "compliance_review_case",
      "updated_at": "2019-12-27T18:11:19.117Z",
      "workspace_id": "workspace_id"
    }
  ],
  "next_page": "next_page"
}
```
