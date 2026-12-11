---
title: Data Controls
url: https://platform.claude.com/docs/en/api/beta/organization/providers/google/projects/data_controls
---

# Data Controls

## Get Google-Managed Project Data Controls

**GET** `/v1/organizations/providers/google/projects/{project_number}/data_controls`

Get a Google Cloud project's encryption keys and storage buckets for Claude on Google Cloud's Agent Platform, with each region's status.

Your organization must have proved that it owns the project.

### Path parameters

- `project_number: string`

  The Google Cloud project's number, such as `123456789012`, not its project ID.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": array of AnthropicBeta`

  This endpoint is in beta: requests must send `google-managed-data-controls-2026-09-01` in this header.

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

- `BetaGoogleManagedProjectDataControls object`

  A Google Cloud project's encryption key and storage bucket settings for Claude on Google Cloud's Agent Platform. Your organization has one of these objects for each Google Cloud project that it has proved it owns. You can read and update it, but not create or delete it. Keys and buckets are set for each region. A request's region depends on the Google endpoint it is sent to: `us` is the US multi-region endpoint and the regional endpoint of every location whose name starts with `us-`, `eu` is the EU multi-region endpoint and the regional endpoint of every location whose name starts with `europe-`, `sg` is the `asia-southeast1` regional endpoint, and `global` is the global endpoint, wherever Google serves the request. Anthropic may add regions.

  - `type: "google_managed_project_data_controls"`

    Object type. Always `google_managed_project_data_controls`.

    default: google_managed_project_data_controls

  - `cmek: BetaGoogleManagedProjectCMEKControl`

    The customer-managed encryption key control: the key in your Google Cloud KMS that is set for each region. It covers the project's requests that name no user profile, or a user profile that has no key of its own for the project.

    - `BetaGoogleManagedProjectCMEKDisabled object`

      The control is off and has no keys.

      - `type: "disabled"`

        default: disabled

      - `retired_keys: array of BetaGoogleManagedProjectRetiredKey`

        Keys that a region has retired, earliest `expires_at` first.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `external_key_id: string`

          The ID of the retired External Key (`ekey_...`).

        - `region: string`

          The code of the region that retired the key.

    - `BetaGoogleManagedProjectCMEKEnabled object`

      The control is on and has a key for at least one region.

      - `type: "enabled"`

        default: enabled

      - `external_key_ids: map[string]`

        The ID of the External Key configured for each region (`ekey_...`), keyed by region code. A region with no key is left out.

      - `retired_keys: array of BetaGoogleManagedProjectRetiredKey`

        Keys that a region has retired, earliest `expires_at` first.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `external_key_id: string`

          The ID of the retired External Key (`ekey_...`).

        - `region: string`

          The code of the region that retired the key.

      - `status: map[BetaGoogleManagedProjectCMEKRegionStatus]`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `BetaGoogleManagedProjectCMEKRegionNotConfigured object`

          No key is set for this region.

          - `type: "not_configured"`

            default: not_configured

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

        - `BetaGoogleManagedProjectCMEKRegionPending object`

          The region is validating the configured key, or the key has passed validation and the region has not started to apply it.

          - `type: "pending"`

            default: pending

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: string or null`

            Why the latest validation attempt failed. `null` when no attempt has failed.

        - `BetaGoogleManagedProjectCMEKRegionActive object`

          The configured key passed validation, and the region applies it.

          - `type: "active"`

            default: active

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: string or null`

            Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works.

          - `last_checked_at: string or null`

            When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report.

            format: date-time

          - `validated_at: string`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `BetaGoogleManagedProjectCMEKRegionFailed object`

          The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key.

          - `type: "failed"`

            default: failed

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: string`

            Why the region cannot use the configured key.

        - `BetaGoogleManagedProjectCMEKRegionSuspended object`

          Anthropic has withdrawn or paused its approval of customer-managed keys for this project, so the region does not apply the control.

          - `type: "suspended"`

            default: suspended

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

  - `project_number: string`

    The number of the Google Cloud project that these controls belong to, in decimal.

  - `storage: BetaGoogleManagedProjectStorageControl`

    The customer-owned storage control: your Cloud Storage bucket that is set for each region. It covers the project's requests that name no user profile, or a user profile that has no bucket of its own for the project.

    - `BetaGoogleManagedProjectStorageDisabled object`

      The control is off and has no buckets.

      - `type: "disabled"`

        default: disabled

      - `retired_buckets: array of BetaGoogleManagedProjectRetiredBucket`

        Buckets that a region has retired, earliest `expires_at` first.

        - `bucket_name: string`

          The bucket's Cloud Storage name.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `project_number: string`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `region: string`

          The code of the region that retired the bucket.

    - `BetaGoogleManagedProjectStorageEnabled object`

      The control is on and has a bucket for at least one region.

      - `type: "enabled"`

        default: enabled

      - `buckets: map[BetaGoogleManagedProjectStorageBucket]`

        The bucket configured for each region, keyed by region code. A region with no bucket is left out.

        - `bucket_name: string`

          The bucket's Cloud Storage name.

        - `kms_key_name: string or null`

          The resource name of the Cloud KMS key that the bucket encrypts objects under by default. `null` until the region has confirmed the bucket, and when the bucket has no default key.

        - `location: string or null`

          The bucket's location, as Cloud Storage reports it. `null` until the region has confirmed the bucket.

        - `project_id: string or null`

          The ID of the project that holds the bucket. `null` until the region has confirmed the bucket.

        - `project_number: string`

          The number of the Google Cloud project that holds the bucket, in decimal.

      - `retired_buckets: array of BetaGoogleManagedProjectRetiredBucket`

        Buckets that a region has retired, earliest `expires_at` first.

        - `bucket_name: string`

          The bucket's Cloud Storage name.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `project_number: string`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `region: string`

          The code of the region that retired the bucket.

      - `status: map[BetaGoogleManagedProjectStorageRegionStatus]`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `BetaGoogleManagedProjectStorageRegionNotConfigured object`

          No bucket is set for this region.

          - `type: "not_configured"`

            default: not_configured

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

            - `bucket_name: string`

              The bucket's Cloud Storage name.

            - `project_number: string`

              The number of the Google Cloud project that holds the bucket, in decimal.

        - `BetaGoogleManagedProjectStorageRegionPending object`

          The region is verifying the configured bucket.

          - `type: "pending"`

            default: pending

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

            The checks that the latest reported verification attempt failed. Empty when none has failed.

            - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

              - `"bucket_settings"`

              - `"deletion_policy"`

              - `"encryption"`

              - `"grant_mismatch"`

              - `"kms_key_refused"`

              - `"label_mismatch"`

              - `"lifecycle_rules"`

              - `"location_mismatch"`

              - `"probe_failed"`

              - `"project_not_verified"`

              - `"versioning"`

            - `message: string`

              What failed and, where you can fix it, what to change.

            - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

              - `"ingest"`

              - `"maintenance"`

              - `"media_erasure"`

              - `"read"`

              - `"verify"`

        - `BetaGoogleManagedProjectStorageRegionActive object`

          The configured bucket passed verification, and the region applies it.

          - `type: "active"`

            default: active

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

            The checks that the latest reported daily verification failed. Empty when it passed.

            - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `message: string`

              What failed and, where you can fix it, what to change.

            - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

          - `validated_at: string`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `BetaGoogleManagedProjectStorageRegionFailed object`

          The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket.

          - `type: "failed"`

            default: failed

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

            The checks that the last reported verification attempt failed.

            - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `message: string`

              What failed and, where you can fix it, what to change.

            - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

        - `BetaGoogleManagedProjectStorageRegionSuspended object`

          Anthropic has withdrawn or paused its approval of customer-owned storage for this project, so the region does not apply the control.

          - `type: "suspended"`

            default: suspended

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

  - `updated_at: string`

    When an update last changed a control, or a region's status last changed, in RFC 3339 format. A region that starts or stops reading `suspended`, a change to `last_checked_at` alone, and the removal of a retired entry do not count.

    format: date-time

### Example

```bash
curl https://api.anthropic.com/v1/organizations/providers/google/projects/$PROJECT_NUMBER/data_controls \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: google-managed-data-controls-2026-09-01' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "cmek": {
    "retired_keys": [
      {
        "expires_at": "2019-12-27T18:11:19.117Z",
        "external_key_id": "ekey_01SDCCSbTxrXDpWc1phhtcfK",
        "region": "us"
      }
    ],
    "type": "disabled"
  },
  "project_number": "123456789012",
  "storage": {
    "retired_buckets": [
      {
        "bucket_name": "bucket_name",
        "expires_at": "2019-12-27T18:11:19.117Z",
        "project_number": "project_number",
        "region": "us"
      }
    ],
    "type": "disabled"
  },
  "type": "google_managed_project_data_controls",
  "updated_at": "2019-12-27T18:11:19.117Z"
}
```

## Update Google-Managed Project Data Controls

**POST** `/v1/organizations/providers/google/projects/{project_number}/data_controls`

Turn a control on or off, or change the key or bucket set for a region. Controls and regions that you leave out stay as they are.

Your organization must have proved that it owns the project. Only one organization at a time can have controls turned on for a project.

**Requires a credential that identifies a user or a service account**: an OAuth access token with the `org:admin` scope, or an organization-scoped API key that belongs to a user or service account whose organization role can update these controls. The `admin`, `owner` and `primary_owner` roles can. An Admin API key gets a `403` error.

### Path parameters

- `project_number: string`

  The Google Cloud project's number, such as `123456789012`, not its project ID.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": array of AnthropicBeta`

  This endpoint is in beta: requests must send `google-managed-data-controls-2026-09-01` in this header.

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

### Body parameters

- `cmek: optional BetaGoogleManagedProjectCMEKControlParams`

  The customer-managed encryption key control. Leave it out to keep the control as it is. Send `cmek`, `storage`, or both.

  - `BetaGoogleManagedProjectCMEKDisabledParams object`

    Turns the control off and removes every region's key.

    - `type: "disabled"`

  - `BetaGoogleManagedProjectCMEKEnabledParams object`

    Turns the control on, or changes its keys while it is on.

    - `type: "enabled"`

    - `external_key_ids: optional map[string]`

      The External Key to use in each region, keyed by region code, such as `us` or `eu`. An External Key ID (`ekey_...`) sets that region's key, `null` removes it, and a region you leave out keeps its key. While the control is on, at least one region must have a key.

- `storage: optional BetaGoogleManagedProjectStorageControlParams`

  The customer-owned storage control. Leave it out to keep the control as it is. Send `cmek`, `storage`, or both.

  - `BetaGoogleManagedProjectStorageDisabledParams object`

    Turns the control off and removes every region's bucket.

    - `type: "disabled"`

  - `BetaGoogleManagedProjectStorageEnabledParams object`

    Turns the control on, or changes its buckets while it is on.

    - `type: "enabled"`

    - `buckets: optional map[BetaGoogleManagedProjectBucketReference]`

      The bucket to use in each region, keyed by region code, such as `us` or `eu`. An object with `project_number` and `bucket_name` sets that region's bucket, `null` removes it, and a region you leave out keeps its bucket. A bucket can serve only one region. While the control is on, at least one region must have a bucket.

      - `bucket_name: string`

        The bucket's Cloud Storage name.

      - `project_number: string`

        The number of the Google Cloud project that holds the bucket, in decimal.

### Returns

- `BetaGoogleManagedProjectDataControls object`

  A Google Cloud project's encryption key and storage bucket settings for Claude on Google Cloud's Agent Platform. Your organization has one of these objects for each Google Cloud project that it has proved it owns. You can read and update it, but not create or delete it. Keys and buckets are set for each region. A request's region depends on the Google endpoint it is sent to: `us` is the US multi-region endpoint and the regional endpoint of every location whose name starts with `us-`, `eu` is the EU multi-region endpoint and the regional endpoint of every location whose name starts with `europe-`, `sg` is the `asia-southeast1` regional endpoint, and `global` is the global endpoint, wherever Google serves the request. Anthropic may add regions.

  - `type: "google_managed_project_data_controls"`

    Object type. Always `google_managed_project_data_controls`.

    default: google_managed_project_data_controls

  - `cmek: BetaGoogleManagedProjectCMEKControl`

    The customer-managed encryption key control: the key in your Google Cloud KMS that is set for each region. It covers the project's requests that name no user profile, or a user profile that has no key of its own for the project.

    - `BetaGoogleManagedProjectCMEKDisabled object`

      The control is off and has no keys.

      - `type: "disabled"`

        default: disabled

      - `retired_keys: array of BetaGoogleManagedProjectRetiredKey`

        Keys that a region has retired, earliest `expires_at` first.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `external_key_id: string`

          The ID of the retired External Key (`ekey_...`).

        - `region: string`

          The code of the region that retired the key.

    - `BetaGoogleManagedProjectCMEKEnabled object`

      The control is on and has a key for at least one region.

      - `type: "enabled"`

        default: enabled

      - `external_key_ids: map[string]`

        The ID of the External Key configured for each region (`ekey_...`), keyed by region code. A region with no key is left out.

      - `retired_keys: array of BetaGoogleManagedProjectRetiredKey`

        Keys that a region has retired, earliest `expires_at` first.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `external_key_id: string`

          The ID of the retired External Key (`ekey_...`).

        - `region: string`

          The code of the region that retired the key.

      - `status: map[BetaGoogleManagedProjectCMEKRegionStatus]`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `BetaGoogleManagedProjectCMEKRegionNotConfigured object`

          No key is set for this region.

          - `type: "not_configured"`

            default: not_configured

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

        - `BetaGoogleManagedProjectCMEKRegionPending object`

          The region is validating the configured key, or the key has passed validation and the region has not started to apply it.

          - `type: "pending"`

            default: pending

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: string or null`

            Why the latest validation attempt failed. `null` when no attempt has failed.

        - `BetaGoogleManagedProjectCMEKRegionActive object`

          The configured key passed validation, and the region applies it.

          - `type: "active"`

            default: active

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: string or null`

            Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works.

          - `last_checked_at: string or null`

            When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report.

            format: date-time

          - `validated_at: string`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `BetaGoogleManagedProjectCMEKRegionFailed object`

          The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key.

          - `type: "failed"`

            default: failed

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: string`

            Why the region cannot use the configured key.

        - `BetaGoogleManagedProjectCMEKRegionSuspended object`

          Anthropic has withdrawn or paused its approval of customer-managed keys for this project, so the region does not apply the control.

          - `type: "suspended"`

            default: suspended

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

  - `project_number: string`

    The number of the Google Cloud project that these controls belong to, in decimal.

  - `storage: BetaGoogleManagedProjectStorageControl`

    The customer-owned storage control: your Cloud Storage bucket that is set for each region. It covers the project's requests that name no user profile, or a user profile that has no bucket of its own for the project.

    - `BetaGoogleManagedProjectStorageDisabled object`

      The control is off and has no buckets.

      - `type: "disabled"`

        default: disabled

      - `retired_buckets: array of BetaGoogleManagedProjectRetiredBucket`

        Buckets that a region has retired, earliest `expires_at` first.

        - `bucket_name: string`

          The bucket's Cloud Storage name.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `project_number: string`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `region: string`

          The code of the region that retired the bucket.

    - `BetaGoogleManagedProjectStorageEnabled object`

      The control is on and has a bucket for at least one region.

      - `type: "enabled"`

        default: enabled

      - `buckets: map[BetaGoogleManagedProjectStorageBucket]`

        The bucket configured for each region, keyed by region code. A region with no bucket is left out.

        - `bucket_name: string`

          The bucket's Cloud Storage name.

        - `kms_key_name: string or null`

          The resource name of the Cloud KMS key that the bucket encrypts objects under by default. `null` until the region has confirmed the bucket, and when the bucket has no default key.

        - `location: string or null`

          The bucket's location, as Cloud Storage reports it. `null` until the region has confirmed the bucket.

        - `project_id: string or null`

          The ID of the project that holds the bucket. `null` until the region has confirmed the bucket.

        - `project_number: string`

          The number of the Google Cloud project that holds the bucket, in decimal.

      - `retired_buckets: array of BetaGoogleManagedProjectRetiredBucket`

        Buckets that a region has retired, earliest `expires_at` first.

        - `bucket_name: string`

          The bucket's Cloud Storage name.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `project_number: string`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `region: string`

          The code of the region that retired the bucket.

      - `status: map[BetaGoogleManagedProjectStorageRegionStatus]`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `BetaGoogleManagedProjectStorageRegionNotConfigured object`

          No bucket is set for this region.

          - `type: "not_configured"`

            default: not_configured

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

            - `bucket_name: string`

              The bucket's Cloud Storage name.

            - `project_number: string`

              The number of the Google Cloud project that holds the bucket, in decimal.

        - `BetaGoogleManagedProjectStorageRegionPending object`

          The region is verifying the configured bucket.

          - `type: "pending"`

            default: pending

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

            The checks that the latest reported verification attempt failed. Empty when none has failed.

            - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

              - `"bucket_settings"`

              - `"deletion_policy"`

              - `"encryption"`

              - `"grant_mismatch"`

              - `"kms_key_refused"`

              - `"label_mismatch"`

              - `"lifecycle_rules"`

              - `"location_mismatch"`

              - `"probe_failed"`

              - `"project_not_verified"`

              - `"versioning"`

            - `message: string`

              What failed and, where you can fix it, what to change.

            - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

              - `"ingest"`

              - `"maintenance"`

              - `"media_erasure"`

              - `"read"`

              - `"verify"`

        - `BetaGoogleManagedProjectStorageRegionActive object`

          The configured bucket passed verification, and the region applies it.

          - `type: "active"`

            default: active

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

            The checks that the latest reported daily verification failed. Empty when it passed.

            - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `message: string`

              What failed and, where you can fix it, what to change.

            - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

          - `validated_at: string`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `BetaGoogleManagedProjectStorageRegionFailed object`

          The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket.

          - `type: "failed"`

            default: failed

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

            The checks that the last reported verification attempt failed.

            - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `message: string`

              What failed and, where you can fix it, what to change.

            - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

        - `BetaGoogleManagedProjectStorageRegionSuspended object`

          Anthropic has withdrawn or paused its approval of customer-owned storage for this project, so the region does not apply the control.

          - `type: "suspended"`

            default: suspended

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

  - `updated_at: string`

    When an update last changed a control, or a region's status last changed, in RFC 3339 format. A region that starts or stops reading `suspended`, a change to `last_checked_at` alone, and the removal of a retired entry do not count.

    format: date-time

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `cmek_not_approved` (HTTP status 400)

  Anthropic has not approved customer-managed encryption keys for the organization, project or user profile this request applies to, or has paused or withdrawn its approval. If you did not expect this, contact Anthropic.

- `external_key_not_found` (HTTP status 400)

  The organization has no active External Key with this ID. The message names the field.

- `external_key_provider_mismatch` (HTTP status 400)

  The External Key is held by a key management service that this endpoint does not take. The message names the field and the service it takes.

- `gcp_project_not_verified` (HTTP status 400)

  The organization has not proved that it owns the Google Cloud project that holds the key or bucket. The message names the field.

- `key_profile_mismatch` (HTTP status 400)

  After this request, the External Key and the Workspace would not have the same user profile. A key and its Workspace must have the same user profile, or both have none.

- `organization_not_eligible` (HTTP status 400)

  The feature isn't offered to this organization. The error's `message` names the kind of organization or, when it names none, says to contact your Anthropic account team.

- `region_not_supported` (HTTP status 400)

  The request names a region code that the control does not take from this organization. The message names the field.

- `storage_not_approved` (HTTP status 400)

  Anthropic has not approved keeping data in a customer-owned storage bucket for the organization, project or user profile this request applies to, or has paused or withdrawn its approval. If you did not expect this, contact Anthropic.

- `sandbox_egress_restricted` (HTTP status 403)

  The request came from a Claude sandbox with restricted network access, which is not allowed to make this request. Send it from outside the sandbox, or from a sandbox with unrestricted network access.

- `gcp_project_controlled_by_another_organization` (HTTP status 409)

  Another organization has data controls turned on for this Google Cloud project, or turned them off recently. The message says how long to wait.

- `storage_in_use` (HTTP status 409)

  The bucket is already in use, or was in use recently. Name a different bucket.

- `authorization_check_unavailable` (HTTP status 503)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/providers/google/projects/$PROJECT_NUMBER/data_controls \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: google-managed-data-controls-2026-09-01' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{}'
```

#### Response (200)

```json
{
  "cmek": {
    "retired_keys": [
      {
        "expires_at": "2019-12-27T18:11:19.117Z",
        "external_key_id": "ekey_01SDCCSbTxrXDpWc1phhtcfK",
        "region": "us"
      }
    ],
    "type": "disabled"
  },
  "project_number": "123456789012",
  "storage": {
    "retired_buckets": [
      {
        "bucket_name": "bucket_name",
        "expires_at": "2019-12-27T18:11:19.117Z",
        "project_number": "project_number",
        "region": "us"
      }
    ],
    "type": "disabled"
  },
  "type": "google_managed_project_data_controls",
  "updated_at": "2019-12-27T18:11:19.117Z"
}
```

## Domain types

### Beta Google Managed Project Bucket Reference

- `BetaGoogleManagedProjectBucketReference object`

  A Cloud Storage bucket, named by the project that holds it and by its own name.

  - `bucket_name: string`

    The bucket's Cloud Storage name.

  - `project_number: string`

    The number of the Google Cloud project that holds the bucket, in decimal.

### Beta Google Managed Project CMEK Control

- `BetaGoogleManagedProjectCMEKControl = BetaGoogleManagedProjectCMEKDisabled or BetaGoogleManagedProjectCMEKEnabled`

  The customer-managed encryption key control: the key in your Google Cloud KMS that is set for each region. It covers the project's requests that name no user profile, or a user profile that has no key of its own for the project.

  - `BetaGoogleManagedProjectCMEKDisabled object`

    The control is off and has no keys.

    - `type: "disabled"`

      default: disabled

    - `retired_keys: array of BetaGoogleManagedProjectRetiredKey`

      Keys that a region has retired, earliest `expires_at` first.

      - `expires_at: string`

        When this entry is removed, in RFC 3339 format.

        format: date-time

      - `external_key_id: string`

        The ID of the retired External Key (`ekey_...`).

      - `region: string`

        The code of the region that retired the key.

  - `BetaGoogleManagedProjectCMEKEnabled object`

    The control is on and has a key for at least one region.

    - `type: "enabled"`

      default: enabled

    - `external_key_ids: map[string]`

      The ID of the External Key configured for each region (`ekey_...`), keyed by region code. A region with no key is left out.

    - `retired_keys: array of BetaGoogleManagedProjectRetiredKey`

      Keys that a region has retired, earliest `expires_at` first.

      - `expires_at: string`

        When this entry is removed, in RFC 3339 format.

        format: date-time

      - `external_key_id: string`

        The ID of the retired External Key (`ekey_...`).

      - `region: string`

        The code of the region that retired the key.

    - `status: map[BetaGoogleManagedProjectCMEKRegionStatus]`

      Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

      - `BetaGoogleManagedProjectCMEKRegionNotConfigured object`

        No key is set for this region.

        - `type: "not_configured"`

          default: not_configured

        - `effective_external_key_id: string or null`

          The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

      - `BetaGoogleManagedProjectCMEKRegionPending object`

        The region is validating the configured key, or the key has passed validation and the region has not started to apply it.

        - `type: "pending"`

          default: pending

        - `effective_external_key_id: string or null`

          The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

        - `error: string or null`

          Why the latest validation attempt failed. `null` when no attempt has failed.

      - `BetaGoogleManagedProjectCMEKRegionActive object`

        The configured key passed validation, and the region applies it.

        - `type: "active"`

          default: active

        - `effective_external_key_id: string or null`

          The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

        - `error: string or null`

          Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works.

        - `last_checked_at: string or null`

          When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report.

          format: date-time

        - `validated_at: string`

          When the status last became `active`, in RFC 3339 format.

          format: date-time

      - `BetaGoogleManagedProjectCMEKRegionFailed object`

        The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key.

        - `type: "failed"`

          default: failed

        - `effective_external_key_id: string or null`

          The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

        - `error: string`

          Why the region cannot use the configured key.

      - `BetaGoogleManagedProjectCMEKRegionSuspended object`

        Anthropic has withdrawn or paused its approval of customer-managed keys for this project, so the region does not apply the control.

        - `type: "suspended"`

          default: suspended

        - `effective_external_key_id: string or null`

          The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

### Beta Google Managed Project CMEK Control Params

- `BetaGoogleManagedProjectCMEKControlParams = BetaGoogleManagedProjectCMEKDisabledParams or BetaGoogleManagedProjectCMEKEnabledParams`

  The customer-managed encryption key control. Leave it out to keep the control as it is. Send `cmek`, `storage`, or both.

  - `BetaGoogleManagedProjectCMEKDisabledParams object`

    Turns the control off and removes every region's key.

    - `type: "disabled"`

  - `BetaGoogleManagedProjectCMEKEnabledParams object`

    Turns the control on, or changes its keys while it is on.

    - `type: "enabled"`

    - `external_key_ids: optional map[string]`

      The External Key to use in each region, keyed by region code, such as `us` or `eu`. An External Key ID (`ekey_...`) sets that region's key, `null` removes it, and a region you leave out keeps its key. While the control is on, at least one region must have a key.

### Beta Google Managed Project CMEK Disabled

- `BetaGoogleManagedProjectCMEKDisabled object`

  The control is off and has no keys.

  - `type: "disabled"`

    default: disabled

  - `retired_keys: array of BetaGoogleManagedProjectRetiredKey`

    Keys that a region has retired, earliest `expires_at` first.

    - `expires_at: string`

      When this entry is removed, in RFC 3339 format.

      format: date-time

    - `external_key_id: string`

      The ID of the retired External Key (`ekey_...`).

    - `region: string`

      The code of the region that retired the key.

### Beta Google Managed Project CMEK Disabled Params

- `BetaGoogleManagedProjectCMEKDisabledParams object`

  Turns the control off and removes every region's key.

  - `type: "disabled"`

### Beta Google Managed Project CMEK Enabled

- `BetaGoogleManagedProjectCMEKEnabled object`

  The control is on and has a key for at least one region.

  - `type: "enabled"`

    default: enabled

  - `external_key_ids: map[string]`

    The ID of the External Key configured for each region (`ekey_...`), keyed by region code. A region with no key is left out.

  - `retired_keys: array of BetaGoogleManagedProjectRetiredKey`

    Keys that a region has retired, earliest `expires_at` first.

    - `expires_at: string`

      When this entry is removed, in RFC 3339 format.

      format: date-time

    - `external_key_id: string`

      The ID of the retired External Key (`ekey_...`).

    - `region: string`

      The code of the region that retired the key.

  - `status: map[BetaGoogleManagedProjectCMEKRegionStatus]`

    Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

    - `BetaGoogleManagedProjectCMEKRegionNotConfigured object`

      No key is set for this region.

      - `type: "not_configured"`

        default: not_configured

      - `effective_external_key_id: string or null`

        The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

    - `BetaGoogleManagedProjectCMEKRegionPending object`

      The region is validating the configured key, or the key has passed validation and the region has not started to apply it.

      - `type: "pending"`

        default: pending

      - `effective_external_key_id: string or null`

        The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

      - `error: string or null`

        Why the latest validation attempt failed. `null` when no attempt has failed.

    - `BetaGoogleManagedProjectCMEKRegionActive object`

      The configured key passed validation, and the region applies it.

      - `type: "active"`

        default: active

      - `effective_external_key_id: string or null`

        The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

      - `error: string or null`

        Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works.

      - `last_checked_at: string or null`

        When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report.

        format: date-time

      - `validated_at: string`

        When the status last became `active`, in RFC 3339 format.

        format: date-time

    - `BetaGoogleManagedProjectCMEKRegionFailed object`

      The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key.

      - `type: "failed"`

        default: failed

      - `effective_external_key_id: string or null`

        The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

      - `error: string`

        Why the region cannot use the configured key.

    - `BetaGoogleManagedProjectCMEKRegionSuspended object`

      Anthropic has withdrawn or paused its approval of customer-managed keys for this project, so the region does not apply the control.

      - `type: "suspended"`

        default: suspended

      - `effective_external_key_id: string or null`

        The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

### Beta Google Managed Project CMEK Enabled Params

- `BetaGoogleManagedProjectCMEKEnabledParams object`

  Turns the control on, or changes its keys while it is on.

  - `type: "enabled"`

  - `external_key_ids: optional map[string]`

    The External Key to use in each region, keyed by region code, such as `us` or `eu`. An External Key ID (`ekey_...`) sets that region's key, `null` removes it, and a region you leave out keeps its key. While the control is on, at least one region must have a key.

### Beta Google Managed Project CMEK Region Active

- `BetaGoogleManagedProjectCMEKRegionActive object`

  The configured key passed validation, and the region applies it.

  - `type: "active"`

    default: active

  - `effective_external_key_id: string or null`

    The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

  - `error: string or null`

    Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works.

  - `last_checked_at: string or null`

    When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report.

    format: date-time

  - `validated_at: string`

    When the status last became `active`, in RFC 3339 format.

    format: date-time

### Beta Google Managed Project CMEK Region Failed

- `BetaGoogleManagedProjectCMEKRegionFailed object`

  The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key.

  - `type: "failed"`

    default: failed

  - `effective_external_key_id: string or null`

    The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

  - `error: string`

    Why the region cannot use the configured key.

### Beta Google Managed Project CMEK Region Not Configured

- `BetaGoogleManagedProjectCMEKRegionNotConfigured object`

  No key is set for this region.

  - `type: "not_configured"`

    default: not_configured

  - `effective_external_key_id: string or null`

    The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

### Beta Google Managed Project CMEK Region Pending

- `BetaGoogleManagedProjectCMEKRegionPending object`

  The region is validating the configured key, or the key has passed validation and the region has not started to apply it.

  - `type: "pending"`

    default: pending

  - `effective_external_key_id: string or null`

    The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

  - `error: string or null`

    Why the latest validation attempt failed. `null` when no attempt has failed.

### Beta Google Managed Project CMEK Region Status

- `BetaGoogleManagedProjectCMEKRegionStatus = BetaGoogleManagedProjectCMEKRegionNotConfigured or BetaGoogleManagedProjectCMEKRegionPending or BetaGoogleManagedProjectCMEKRegionActive or 2 more`

  - `BetaGoogleManagedProjectCMEKRegionNotConfigured object`

    No key is set for this region.

    - `type: "not_configured"`

      default: not_configured

    - `effective_external_key_id: string or null`

      The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

  - `BetaGoogleManagedProjectCMEKRegionPending object`

    The region is validating the configured key, or the key has passed validation and the region has not started to apply it.

    - `type: "pending"`

      default: pending

    - `effective_external_key_id: string or null`

      The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

    - `error: string or null`

      Why the latest validation attempt failed. `null` when no attempt has failed.

  - `BetaGoogleManagedProjectCMEKRegionActive object`

    The configured key passed validation, and the region applies it.

    - `type: "active"`

      default: active

    - `effective_external_key_id: string or null`

      The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

    - `error: string or null`

      Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works.

    - `last_checked_at: string or null`

      When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report.

      format: date-time

    - `validated_at: string`

      When the status last became `active`, in RFC 3339 format.

      format: date-time

  - `BetaGoogleManagedProjectCMEKRegionFailed object`

    The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key.

    - `type: "failed"`

      default: failed

    - `effective_external_key_id: string or null`

      The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

    - `error: string`

      Why the region cannot use the configured key.

  - `BetaGoogleManagedProjectCMEKRegionSuspended object`

    Anthropic has withdrawn or paused its approval of customer-managed keys for this project, so the region does not apply the control.

    - `type: "suspended"`

      default: suspended

    - `effective_external_key_id: string or null`

      The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

### Beta Google Managed Project CMEK Region Suspended

- `BetaGoogleManagedProjectCMEKRegionSuspended object`

  Anthropic has withdrawn or paused its approval of customer-managed keys for this project, so the region does not apply the control.

  - `type: "suspended"`

    default: suspended

  - `effective_external_key_id: string or null`

    The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

### Beta Google Managed Project Data Controls

- `BetaGoogleManagedProjectDataControls object`

  A Google Cloud project's encryption key and storage bucket settings for Claude on Google Cloud's Agent Platform. Your organization has one of these objects for each Google Cloud project that it has proved it owns. You can read and update it, but not create or delete it. Keys and buckets are set for each region. A request's region depends on the Google endpoint it is sent to: `us` is the US multi-region endpoint and the regional endpoint of every location whose name starts with `us-`, `eu` is the EU multi-region endpoint and the regional endpoint of every location whose name starts with `europe-`, `sg` is the `asia-southeast1` regional endpoint, and `global` is the global endpoint, wherever Google serves the request. Anthropic may add regions.

  - `type: "google_managed_project_data_controls"`

    Object type. Always `google_managed_project_data_controls`.

    default: google_managed_project_data_controls

  - `cmek: BetaGoogleManagedProjectCMEKControl`

    The customer-managed encryption key control: the key in your Google Cloud KMS that is set for each region. It covers the project's requests that name no user profile, or a user profile that has no key of its own for the project.

    - `BetaGoogleManagedProjectCMEKDisabled object`

      The control is off and has no keys.

      - `type: "disabled"`

        default: disabled

      - `retired_keys: array of BetaGoogleManagedProjectRetiredKey`

        Keys that a region has retired, earliest `expires_at` first.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `external_key_id: string`

          The ID of the retired External Key (`ekey_...`).

        - `region: string`

          The code of the region that retired the key.

    - `BetaGoogleManagedProjectCMEKEnabled object`

      The control is on and has a key for at least one region.

      - `type: "enabled"`

        default: enabled

      - `external_key_ids: map[string]`

        The ID of the External Key configured for each region (`ekey_...`), keyed by region code. A region with no key is left out.

      - `retired_keys: array of BetaGoogleManagedProjectRetiredKey`

        Keys that a region has retired, earliest `expires_at` first.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `external_key_id: string`

          The ID of the retired External Key (`ekey_...`).

        - `region: string`

          The code of the region that retired the key.

      - `status: map[BetaGoogleManagedProjectCMEKRegionStatus]`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `BetaGoogleManagedProjectCMEKRegionNotConfigured object`

          No key is set for this region.

          - `type: "not_configured"`

            default: not_configured

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

        - `BetaGoogleManagedProjectCMEKRegionPending object`

          The region is validating the configured key, or the key has passed validation and the region has not started to apply it.

          - `type: "pending"`

            default: pending

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: string or null`

            Why the latest validation attempt failed. `null` when no attempt has failed.

        - `BetaGoogleManagedProjectCMEKRegionActive object`

          The configured key passed validation, and the region applies it.

          - `type: "active"`

            default: active

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: string or null`

            Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works.

          - `last_checked_at: string or null`

            When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report.

            format: date-time

          - `validated_at: string`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `BetaGoogleManagedProjectCMEKRegionFailed object`

          The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key.

          - `type: "failed"`

            default: failed

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: string`

            Why the region cannot use the configured key.

        - `BetaGoogleManagedProjectCMEKRegionSuspended object`

          Anthropic has withdrawn or paused its approval of customer-managed keys for this project, so the region does not apply the control.

          - `type: "suspended"`

            default: suspended

          - `effective_external_key_id: string or null`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

  - `project_number: string`

    The number of the Google Cloud project that these controls belong to, in decimal.

  - `storage: BetaGoogleManagedProjectStorageControl`

    The customer-owned storage control: your Cloud Storage bucket that is set for each region. It covers the project's requests that name no user profile, or a user profile that has no bucket of its own for the project.

    - `BetaGoogleManagedProjectStorageDisabled object`

      The control is off and has no buckets.

      - `type: "disabled"`

        default: disabled

      - `retired_buckets: array of BetaGoogleManagedProjectRetiredBucket`

        Buckets that a region has retired, earliest `expires_at` first.

        - `bucket_name: string`

          The bucket's Cloud Storage name.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `project_number: string`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `region: string`

          The code of the region that retired the bucket.

    - `BetaGoogleManagedProjectStorageEnabled object`

      The control is on and has a bucket for at least one region.

      - `type: "enabled"`

        default: enabled

      - `buckets: map[BetaGoogleManagedProjectStorageBucket]`

        The bucket configured for each region, keyed by region code. A region with no bucket is left out.

        - `bucket_name: string`

          The bucket's Cloud Storage name.

        - `kms_key_name: string or null`

          The resource name of the Cloud KMS key that the bucket encrypts objects under by default. `null` until the region has confirmed the bucket, and when the bucket has no default key.

        - `location: string or null`

          The bucket's location, as Cloud Storage reports it. `null` until the region has confirmed the bucket.

        - `project_id: string or null`

          The ID of the project that holds the bucket. `null` until the region has confirmed the bucket.

        - `project_number: string`

          The number of the Google Cloud project that holds the bucket, in decimal.

      - `retired_buckets: array of BetaGoogleManagedProjectRetiredBucket`

        Buckets that a region has retired, earliest `expires_at` first.

        - `bucket_name: string`

          The bucket's Cloud Storage name.

        - `expires_at: string`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `project_number: string`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `region: string`

          The code of the region that retired the bucket.

      - `status: map[BetaGoogleManagedProjectStorageRegionStatus]`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `BetaGoogleManagedProjectStorageRegionNotConfigured object`

          No bucket is set for this region.

          - `type: "not_configured"`

            default: not_configured

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

            - `bucket_name: string`

              The bucket's Cloud Storage name.

            - `project_number: string`

              The number of the Google Cloud project that holds the bucket, in decimal.

        - `BetaGoogleManagedProjectStorageRegionPending object`

          The region is verifying the configured bucket.

          - `type: "pending"`

            default: pending

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

            The checks that the latest reported verification attempt failed. Empty when none has failed.

            - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

              - `"bucket_settings"`

              - `"deletion_policy"`

              - `"encryption"`

              - `"grant_mismatch"`

              - `"kms_key_refused"`

              - `"label_mismatch"`

              - `"lifecycle_rules"`

              - `"location_mismatch"`

              - `"probe_failed"`

              - `"project_not_verified"`

              - `"versioning"`

            - `message: string`

              What failed and, where you can fix it, what to change.

            - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

              - `"ingest"`

              - `"maintenance"`

              - `"media_erasure"`

              - `"read"`

              - `"verify"`

        - `BetaGoogleManagedProjectStorageRegionActive object`

          The configured bucket passed verification, and the region applies it.

          - `type: "active"`

            default: active

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

            The checks that the latest reported daily verification failed. Empty when it passed.

            - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `message: string`

              What failed and, where you can fix it, what to change.

            - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

          - `validated_at: string`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `BetaGoogleManagedProjectStorageRegionFailed object`

          The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket.

          - `type: "failed"`

            default: failed

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

            The checks that the last reported verification attempt failed.

            - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `message: string`

              What failed and, where you can fix it, what to change.

            - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

        - `BetaGoogleManagedProjectStorageRegionSuspended object`

          Anthropic has withdrawn or paused its approval of customer-owned storage for this project, so the region does not apply the control.

          - `type: "suspended"`

            default: suspended

          - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

  - `updated_at: string`

    When an update last changed a control, or a region's status last changed, in RFC 3339 format. A region that starts or stops reading `suspended`, a change to `last_checked_at` alone, and the removal of a retired entry do not count.

    format: date-time

### Beta Google Managed Project Effective Bucket

- `BetaGoogleManagedProjectEffectiveBucket object`

  A Cloud Storage bucket, named by the project that holds it and by its own name.

  - `bucket_name: string`

    The bucket's Cloud Storage name.

  - `project_number: string`

    The number of the Google Cloud project that holds the bucket, in decimal.

### Beta Google Managed Project Retired Bucket

- `BetaGoogleManagedProjectRetiredBucket object`

  A bucket that a region has retired. Until `expires_at`, keep the bucket and Anthropic's access to it as they were when the bucket passed verification.

  - `bucket_name: string`

    The bucket's Cloud Storage name.

  - `expires_at: string`

    When this entry is removed, in RFC 3339 format.

    format: date-time

  - `project_number: string`

    The number of the Google Cloud project that holds the bucket, in decimal.

  - `region: string`

    The code of the region that retired the bucket.

### Beta Google Managed Project Retired Key

- `BetaGoogleManagedProjectRetiredKey object`

  A key that a region has retired. Keep the key usable until `expires_at`.

  - `expires_at: string`

    When this entry is removed, in RFC 3339 format.

    format: date-time

  - `external_key_id: string`

    The ID of the retired External Key (`ekey_...`).

  - `region: string`

    The code of the region that retired the key.

### Beta Google Managed Project Storage Bucket

- `BetaGoogleManagedProjectStorageBucket object`

  The bucket configured for a region.

  - `bucket_name: string`

    The bucket's Cloud Storage name.

  - `kms_key_name: string or null`

    The resource name of the Cloud KMS key that the bucket encrypts objects under by default. `null` until the region has confirmed the bucket, and when the bucket has no default key.

  - `location: string or null`

    The bucket's location, as Cloud Storage reports it. `null` until the region has confirmed the bucket.

  - `project_id: string or null`

    The ID of the project that holds the bucket. `null` until the region has confirmed the bucket.

  - `project_number: string`

    The number of the Google Cloud project that holds the bucket, in decimal.

### Beta Google Managed Project Storage Control

- `BetaGoogleManagedProjectStorageControl = BetaGoogleManagedProjectStorageDisabled or BetaGoogleManagedProjectStorageEnabled`

  The customer-owned storage control: your Cloud Storage bucket that is set for each region. It covers the project's requests that name no user profile, or a user profile that has no bucket of its own for the project.

  - `BetaGoogleManagedProjectStorageDisabled object`

    The control is off and has no buckets.

    - `type: "disabled"`

      default: disabled

    - `retired_buckets: array of BetaGoogleManagedProjectRetiredBucket`

      Buckets that a region has retired, earliest `expires_at` first.

      - `bucket_name: string`

        The bucket's Cloud Storage name.

      - `expires_at: string`

        When this entry is removed, in RFC 3339 format.

        format: date-time

      - `project_number: string`

        The number of the Google Cloud project that holds the bucket, in decimal.

      - `region: string`

        The code of the region that retired the bucket.

  - `BetaGoogleManagedProjectStorageEnabled object`

    The control is on and has a bucket for at least one region.

    - `type: "enabled"`

      default: enabled

    - `buckets: map[BetaGoogleManagedProjectStorageBucket]`

      The bucket configured for each region, keyed by region code. A region with no bucket is left out.

      - `bucket_name: string`

        The bucket's Cloud Storage name.

      - `kms_key_name: string or null`

        The resource name of the Cloud KMS key that the bucket encrypts objects under by default. `null` until the region has confirmed the bucket, and when the bucket has no default key.

      - `location: string or null`

        The bucket's location, as Cloud Storage reports it. `null` until the region has confirmed the bucket.

      - `project_id: string or null`

        The ID of the project that holds the bucket. `null` until the region has confirmed the bucket.

      - `project_number: string`

        The number of the Google Cloud project that holds the bucket, in decimal.

    - `retired_buckets: array of BetaGoogleManagedProjectRetiredBucket`

      Buckets that a region has retired, earliest `expires_at` first.

      - `bucket_name: string`

        The bucket's Cloud Storage name.

      - `expires_at: string`

        When this entry is removed, in RFC 3339 format.

        format: date-time

      - `project_number: string`

        The number of the Google Cloud project that holds the bucket, in decimal.

      - `region: string`

        The code of the region that retired the bucket.

    - `status: map[BetaGoogleManagedProjectStorageRegionStatus]`

      Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

      - `BetaGoogleManagedProjectStorageRegionNotConfigured object`

        No bucket is set for this region.

        - `type: "not_configured"`

          default: not_configured

        - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

          The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `bucket_name: string`

            The bucket's Cloud Storage name.

          - `project_number: string`

            The number of the Google Cloud project that holds the bucket, in decimal.

      - `BetaGoogleManagedProjectStorageRegionPending object`

        The region is verifying the configured bucket.

        - `type: "pending"`

          default: pending

        - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

          The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

        - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

          The checks that the latest reported verification attempt failed. Empty when none has failed.

          - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

            Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `"bucket_settings"`

            - `"deletion_policy"`

            - `"encryption"`

            - `"grant_mismatch"`

            - `"kms_key_refused"`

            - `"label_mismatch"`

            - `"lifecycle_rules"`

            - `"location_mismatch"`

            - `"probe_failed"`

            - `"project_not_verified"`

            - `"versioning"`

          - `message: string`

            What failed and, where you can fix it, what to change.

          - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

            On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

            - `"ingest"`

            - `"maintenance"`

            - `"media_erasure"`

            - `"read"`

            - `"verify"`

      - `BetaGoogleManagedProjectStorageRegionActive object`

        The configured bucket passed verification, and the region applies it.

        - `type: "active"`

          default: active

        - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

          The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

        - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

          The checks that the latest reported daily verification failed. Empty when it passed.

          - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

            Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

          - `message: string`

            What failed and, where you can fix it, what to change.

          - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

            On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

        - `validated_at: string`

          When the status last became `active`, in RFC 3339 format.

          format: date-time

      - `BetaGoogleManagedProjectStorageRegionFailed object`

        The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket.

        - `type: "failed"`

          default: failed

        - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

          The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

        - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

          The checks that the last reported verification attempt failed.

          - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

            Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

          - `message: string`

            What failed and, where you can fix it, what to change.

          - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

            On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

      - `BetaGoogleManagedProjectStorageRegionSuspended object`

        Anthropic has withdrawn or paused its approval of customer-owned storage for this project, so the region does not apply the control.

        - `type: "suspended"`

          default: suspended

        - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

          The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

### Beta Google Managed Project Storage Control Params

- `BetaGoogleManagedProjectStorageControlParams = BetaGoogleManagedProjectStorageDisabledParams or BetaGoogleManagedProjectStorageEnabledParams`

  The customer-owned storage control. Leave it out to keep the control as it is. Send `cmek`, `storage`, or both.

  - `BetaGoogleManagedProjectStorageDisabledParams object`

    Turns the control off and removes every region's bucket.

    - `type: "disabled"`

  - `BetaGoogleManagedProjectStorageEnabledParams object`

    Turns the control on, or changes its buckets while it is on.

    - `type: "enabled"`

    - `buckets: optional map[BetaGoogleManagedProjectBucketReference]`

      The bucket to use in each region, keyed by region code, such as `us` or `eu`. An object with `project_number` and `bucket_name` sets that region's bucket, `null` removes it, and a region you leave out keeps its bucket. A bucket can serve only one region. While the control is on, at least one region must have a bucket.

      - `bucket_name: string`

        The bucket's Cloud Storage name.

      - `project_number: string`

        The number of the Google Cloud project that holds the bucket, in decimal.

### Beta Google Managed Project Storage Disabled

- `BetaGoogleManagedProjectStorageDisabled object`

  The control is off and has no buckets.

  - `type: "disabled"`

    default: disabled

  - `retired_buckets: array of BetaGoogleManagedProjectRetiredBucket`

    Buckets that a region has retired, earliest `expires_at` first.

    - `bucket_name: string`

      The bucket's Cloud Storage name.

    - `expires_at: string`

      When this entry is removed, in RFC 3339 format.

      format: date-time

    - `project_number: string`

      The number of the Google Cloud project that holds the bucket, in decimal.

    - `region: string`

      The code of the region that retired the bucket.

### Beta Google Managed Project Storage Disabled Params

- `BetaGoogleManagedProjectStorageDisabledParams object`

  Turns the control off and removes every region's bucket.

  - `type: "disabled"`

### Beta Google Managed Project Storage Enabled

- `BetaGoogleManagedProjectStorageEnabled object`

  The control is on and has a bucket for at least one region.

  - `type: "enabled"`

    default: enabled

  - `buckets: map[BetaGoogleManagedProjectStorageBucket]`

    The bucket configured for each region, keyed by region code. A region with no bucket is left out.

    - `bucket_name: string`

      The bucket's Cloud Storage name.

    - `kms_key_name: string or null`

      The resource name of the Cloud KMS key that the bucket encrypts objects under by default. `null` until the region has confirmed the bucket, and when the bucket has no default key.

    - `location: string or null`

      The bucket's location, as Cloud Storage reports it. `null` until the region has confirmed the bucket.

    - `project_id: string or null`

      The ID of the project that holds the bucket. `null` until the region has confirmed the bucket.

    - `project_number: string`

      The number of the Google Cloud project that holds the bucket, in decimal.

  - `retired_buckets: array of BetaGoogleManagedProjectRetiredBucket`

    Buckets that a region has retired, earliest `expires_at` first.

    - `bucket_name: string`

      The bucket's Cloud Storage name.

    - `expires_at: string`

      When this entry is removed, in RFC 3339 format.

      format: date-time

    - `project_number: string`

      The number of the Google Cloud project that holds the bucket, in decimal.

    - `region: string`

      The code of the region that retired the bucket.

  - `status: map[BetaGoogleManagedProjectStorageRegionStatus]`

    Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

    - `BetaGoogleManagedProjectStorageRegionNotConfigured object`

      No bucket is set for this region.

      - `type: "not_configured"`

        default: not_configured

      - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

        The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

        - `bucket_name: string`

          The bucket's Cloud Storage name.

        - `project_number: string`

          The number of the Google Cloud project that holds the bucket, in decimal.

    - `BetaGoogleManagedProjectStorageRegionPending object`

      The region is verifying the configured bucket.

      - `type: "pending"`

        default: pending

      - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

        The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

      - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

        The checks that the latest reported verification attempt failed. Empty when none has failed.

        - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

          Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

          - `"bucket_settings"`

          - `"deletion_policy"`

          - `"encryption"`

          - `"grant_mismatch"`

          - `"kms_key_refused"`

          - `"label_mismatch"`

          - `"lifecycle_rules"`

          - `"location_mismatch"`

          - `"probe_failed"`

          - `"project_not_verified"`

          - `"versioning"`

        - `message: string`

          What failed and, where you can fix it, what to change.

        - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

          On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

          - `"ingest"`

          - `"maintenance"`

          - `"media_erasure"`

          - `"read"`

          - `"verify"`

    - `BetaGoogleManagedProjectStorageRegionActive object`

      The configured bucket passed verification, and the region applies it.

      - `type: "active"`

        default: active

      - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

        The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

      - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

        The checks that the latest reported daily verification failed. Empty when it passed.

        - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

          Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

        - `message: string`

          What failed and, where you can fix it, what to change.

        - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

          On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

      - `validated_at: string`

        When the status last became `active`, in RFC 3339 format.

        format: date-time

    - `BetaGoogleManagedProjectStorageRegionFailed object`

      The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket.

      - `type: "failed"`

        default: failed

      - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

        The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

      - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

        The checks that the last reported verification attempt failed.

        - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

          Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

        - `message: string`

          What failed and, where you can fix it, what to change.

        - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

          On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

    - `BetaGoogleManagedProjectStorageRegionSuspended object`

      Anthropic has withdrawn or paused its approval of customer-owned storage for this project, so the region does not apply the control.

      - `type: "suspended"`

        default: suspended

      - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

        The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

### Beta Google Managed Project Storage Enabled Params

- `BetaGoogleManagedProjectStorageEnabledParams object`

  Turns the control on, or changes its buckets while it is on.

  - `type: "enabled"`

  - `buckets: optional map[BetaGoogleManagedProjectBucketReference]`

    The bucket to use in each region, keyed by region code, such as `us` or `eu`. An object with `project_number` and `bucket_name` sets that region's bucket, `null` removes it, and a region you leave out keeps its bucket. A bucket can serve only one region. While the control is on, at least one region must have a bucket.

    - `bucket_name: string`

      The bucket's Cloud Storage name.

    - `project_number: string`

      The number of the Google Cloud project that holds the bucket, in decimal.

### Beta Google Managed Project Storage Failed Check

- `BetaGoogleManagedProjectStorageFailedCheck object`

  One check that a verification attempt failed.

  - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

    Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

    - `"bucket_settings"`

    - `"deletion_policy"`

    - `"encryption"`

    - `"grant_mismatch"`

    - `"kms_key_refused"`

    - `"label_mismatch"`

    - `"lifecycle_rules"`

    - `"location_mismatch"`

    - `"probe_failed"`

    - `"project_not_verified"`

    - `"versioning"`

  - `message: string`

    What failed and, where you can fix it, what to change.

  - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

    On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

    - `"ingest"`

    - `"maintenance"`

    - `"media_erasure"`

    - `"read"`

    - `"verify"`

### Beta Google Managed Project Storage Region Active

- `BetaGoogleManagedProjectStorageRegionActive object`

  The configured bucket passed verification, and the region applies it.

  - `type: "active"`

    default: active

  - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

    The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

    - `bucket_name: string`

      The bucket's Cloud Storage name.

    - `project_number: string`

      The number of the Google Cloud project that holds the bucket, in decimal.

  - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

    The checks that the latest reported daily verification failed. Empty when it passed.

    - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

      Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

      - `"bucket_settings"`

      - `"deletion_policy"`

      - `"encryption"`

      - `"grant_mismatch"`

      - `"kms_key_refused"`

      - `"label_mismatch"`

      - `"lifecycle_rules"`

      - `"location_mismatch"`

      - `"probe_failed"`

      - `"project_not_verified"`

      - `"versioning"`

    - `message: string`

      What failed and, where you can fix it, what to change.

    - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

      On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

      - `"ingest"`

      - `"maintenance"`

      - `"media_erasure"`

      - `"read"`

      - `"verify"`

  - `validated_at: string`

    When the status last became `active`, in RFC 3339 format.

    format: date-time

### Beta Google Managed Project Storage Region Failed

- `BetaGoogleManagedProjectStorageRegionFailed object`

  The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket.

  - `type: "failed"`

    default: failed

  - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

    The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

    - `bucket_name: string`

      The bucket's Cloud Storage name.

    - `project_number: string`

      The number of the Google Cloud project that holds the bucket, in decimal.

  - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

    The checks that the last reported verification attempt failed.

    - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

      Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

      - `"bucket_settings"`

      - `"deletion_policy"`

      - `"encryption"`

      - `"grant_mismatch"`

      - `"kms_key_refused"`

      - `"label_mismatch"`

      - `"lifecycle_rules"`

      - `"location_mismatch"`

      - `"probe_failed"`

      - `"project_not_verified"`

      - `"versioning"`

    - `message: string`

      What failed and, where you can fix it, what to change.

    - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

      On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

      - `"ingest"`

      - `"maintenance"`

      - `"media_erasure"`

      - `"read"`

      - `"verify"`

### Beta Google Managed Project Storage Region Not Configured

- `BetaGoogleManagedProjectStorageRegionNotConfigured object`

  No bucket is set for this region.

  - `type: "not_configured"`

    default: not_configured

  - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

    The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

    - `bucket_name: string`

      The bucket's Cloud Storage name.

    - `project_number: string`

      The number of the Google Cloud project that holds the bucket, in decimal.

### Beta Google Managed Project Storage Region Pending

- `BetaGoogleManagedProjectStorageRegionPending object`

  The region is verifying the configured bucket.

  - `type: "pending"`

    default: pending

  - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

    The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

    - `bucket_name: string`

      The bucket's Cloud Storage name.

    - `project_number: string`

      The number of the Google Cloud project that holds the bucket, in decimal.

  - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

    The checks that the latest reported verification attempt failed. Empty when none has failed.

    - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

      Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

      - `"bucket_settings"`

      - `"deletion_policy"`

      - `"encryption"`

      - `"grant_mismatch"`

      - `"kms_key_refused"`

      - `"label_mismatch"`

      - `"lifecycle_rules"`

      - `"location_mismatch"`

      - `"probe_failed"`

      - `"project_not_verified"`

      - `"versioning"`

    - `message: string`

      What failed and, where you can fix it, what to change.

    - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

      On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

      - `"ingest"`

      - `"maintenance"`

      - `"media_erasure"`

      - `"read"`

      - `"verify"`

### Beta Google Managed Project Storage Region Status

- `BetaGoogleManagedProjectStorageRegionStatus = BetaGoogleManagedProjectStorageRegionNotConfigured or BetaGoogleManagedProjectStorageRegionPending or BetaGoogleManagedProjectStorageRegionActive or 2 more`

  - `BetaGoogleManagedProjectStorageRegionNotConfigured object`

    No bucket is set for this region.

    - `type: "not_configured"`

      default: not_configured

    - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

      The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

      - `bucket_name: string`

        The bucket's Cloud Storage name.

      - `project_number: string`

        The number of the Google Cloud project that holds the bucket, in decimal.

  - `BetaGoogleManagedProjectStorageRegionPending object`

    The region is verifying the configured bucket.

    - `type: "pending"`

      default: pending

    - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

      The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

    - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

      The checks that the latest reported verification attempt failed. Empty when none has failed.

      - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

        Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

        - `"bucket_settings"`

        - `"deletion_policy"`

        - `"encryption"`

        - `"grant_mismatch"`

        - `"kms_key_refused"`

        - `"label_mismatch"`

        - `"lifecycle_rules"`

        - `"location_mismatch"`

        - `"probe_failed"`

        - `"project_not_verified"`

        - `"versioning"`

      - `message: string`

        What failed and, where you can fix it, what to change.

      - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

        On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

        - `"ingest"`

        - `"maintenance"`

        - `"media_erasure"`

        - `"read"`

        - `"verify"`

  - `BetaGoogleManagedProjectStorageRegionActive object`

    The configured bucket passed verification, and the region applies it.

    - `type: "active"`

      default: active

    - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

      The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

    - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

      The checks that the latest reported daily verification failed. Empty when it passed.

      - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

        Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

      - `message: string`

        What failed and, where you can fix it, what to change.

      - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

        On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

    - `validated_at: string`

      When the status last became `active`, in RFC 3339 format.

      format: date-time

  - `BetaGoogleManagedProjectStorageRegionFailed object`

    The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket.

    - `type: "failed"`

      default: failed

    - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

      The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

    - `failed_checks: array of BetaGoogleManagedProjectStorageFailedCheck`

      The checks that the last reported verification attempt failed.

      - `check: "bucket_settings" or "deletion_policy" or "encryption" or 8 more`

        Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

      - `message: string`

        What failed and, where you can fix it, what to change.

      - `role: "ingest" or "maintenance" or "media_erasure" or 2 more or null`

        On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

  - `BetaGoogleManagedProjectStorageRegionSuspended object`

    Anthropic has withdrawn or paused its approval of customer-owned storage for this project, so the region does not apply the control.

    - `type: "suspended"`

      default: suspended

    - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

      The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

### Beta Google Managed Project Storage Region Suspended

- `BetaGoogleManagedProjectStorageRegionSuspended object`

  Anthropic has withdrawn or paused its approval of customer-owned storage for this project, so the region does not apply the control.

  - `type: "suspended"`

    default: suspended

  - `effective_bucket: BetaGoogleManagedProjectEffectiveBucket or null`

    The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

    - `bucket_name: string`

      The bucket's Cloud Storage name.

    - `project_number: string`

      The number of the Google Cloud project that holds the bucket, in decimal.
