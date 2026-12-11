---
title: User Profiles
url: https://platform.claude.com/docs/en/api/csharp/beta/user_profiles
---

# User Profiles

Register the end customers that your platform serves, so each request can name who it's for. To get started, see the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=csharp).

## Create User Profile

`BetaUserProfile Beta.UserProfiles.Create(parameters, cancellationToken = default)`

**POST** `/v1/user_profiles`

Register one of your end customers and get the ID to send on the requests you make for them.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=csharp#create-a-profile-for-each-end-customer) for what to send.

### Parameters

- `UserProfileCreateParams parameters`

  - `AccessType accessType`

    How the platform uses the API for this entity. `application` (default): the profile represents an individual end-user of the platform's product. `passthrough`: the profile identifies a company the platform resells Claude access to.

    - `Application("application")`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `Passthrough("passthrough")`

      The user profile represents a company that the platform resells Claude access to.

  - `BetaUserProfileExternalUserDetailsParams externalUserDetails`

    Details about the entity this profile represents, as the platform states them. Every field is optional. Not accepted under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which take the top-level `external_id` (and, under `user-profiles-2026-08-18`, `external_user_onboarded_at`) instead.

  - `IReadOnlyDictionary<string, string> metadata`

    Free-form key-value data to attach to this user profile. Maximum 16 keys, with keys up to 64 characters and values up to 512 characters. Values must be non-empty strings.

  - `string? name`

    Optional for all profiles. Real-world name of the entity this profile represents (company or individual); for a company the platform resells Claude access to (`access_type` `passthrough`), that company's name where known. Maximum 255 characters.

    minLength: 1, maxLength: 255

  - `IReadOnlyDictionary<string, BetaUserProfilePolicyAttestationParams?> policyAttestations`

    Policy attestations to record on the new profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. A key sent with `null` records nothing. Keys must be attestation keys that Anthropic has published; any other key is rejected. Needs the `platform-efs-attestation-2026-11-05` beta header, and only platforms that Anthropic has approved for this can send it.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `JsonElement Type = "list"`

      - `required string EligibilityListID`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `JsonElement Type = "policy"`

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaUserProfile`

  A record of an entity that the platform serves through the API, such as an end-user of the platform's product or a company that the platform resells Claude access to.

  A Messages, Message Batches or token counting request can send a profile's `id` in the `anthropic-user-profile-id` header to attribute the request to that entity.

  - `JsonElement Type = "user_profile"`

    Object type. Always `user_profile`.

  - `required string ID`

    Unique identifier for this user profile, prefixed `uprof_`.

  - `required BetaUserProfileAccessType AccessType`

    How the platform uses the API for this entity: `application` (default) or `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.

    - `Application("application")`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `Passthrough("passthrough")`

      The user profile represents a company that the platform resells Claude access to.

  - `required DateTimeOffset CreatedAt`

    When this user profile was created, in RFC 3339 format.

    format: date-time

  - `required IReadOnlyList<BetaUserProfileEnforcementAction> EnforcementActions`

    The enforcement actions open on this profile; empty when none is open. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `class BetaUserProfileEnforcementActionRestriction`

      Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

      - `JsonElement Type = "restriction"`

      - `required string ID`

        The action's ID (`enac_...`), stable while the action is open.

      - `required BetaUserProfileEnforcementActionNextStep? Action`

        The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

      - `required DateTimeOffset? ExpiresAt`

        When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

        format: date-time

      - `required DateTimeOffset OpenedAt`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `required BetaUserProfileEnforcementActionReason Reason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

        - `UnsupportedRegion("unsupported_region")`

        - `FraudOrAbuse("fraud_or_abuse")`

        - `HighHarm("high_harm")`

        - `UsagePolicyViolation("usage_policy_violation")`

        - `AccountCompromise("account_compromise")`

        - `Unspecified("unspecified")`

    - `class BetaUserProfileEnforcementActionBan`

      Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

      - `JsonElement Type = "ban"`

      - `required string ID`

        The action's ID (`enac_...`), stable while the action is open.

      - `required BetaUserProfileEnforcementActionNextStep? Action`

        Always `null`: the end user cannot clear a ban.

      - `required DateTimeOffset? ExpiresAt`

        Always `null`: a ban has no end date.

        format: date-time

      - `required DateTimeOffset OpenedAt`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `required BetaUserProfileEnforcementActionReason Reason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

  - `required BetaUserProfileEnforcementStatus EnforcementStatus`

    Anthropic's enforcement status of this profile, from its open enforcement actions and any identity check under review, by the first rule that applies: `banned` while any open action is a `ban`; `pending` while a restriction that an identity check can clear is open, the end user has submitted that check, Anthropic's review of it has not ended, and no open action's `reason` is `account_compromise`; `restricted` while any action is open; `unrestricted` while none is. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `Unrestricted("unrestricted")`

    - `Pending("pending")`

    - `Restricted("restricted")`

    - `Banned("banned")`

  - `required BetaUserProfileExternalUserDetails ExternalUserDetails`

    Details about the entity this profile represents, as the platform states them; not verified by Anthropic. Every field is present, `null` until the platform supplies a value. Absent under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as `external_user_onboarded_at`.

    - `required AccountStatus? AccountStatus`

      The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

      - `Active("active")`

        The platform has neither restricted nor barred the account of the entity that the user profile represents.

      - `Suspended("suspended")`

        The platform has restricted the account of the entity that the user profile represents and may restore it.

      - `Blocked("blocked")`

        The platform has barred the account of the entity that the user profile represents.

    - `required string? Country`

      The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

    - `required string? EmailHash`

      The platform-computed hash of the entity's email address. `null` until the platform supplies one.

    - `required EntityType? EntityType`

      What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

      - `Individual("individual")`

      - `Business("business")`

      - `NonProfit("non_profit")`

      - `Government("government")`

    - `required string? NameHash`

      The platform-computed hash of the entity's name. `null` until the platform supplies one.

    - `required DateTimeOffset? OnboardedAt`

      When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

      format: date-time

    - `required string? ReferenceID`

      The platform's own reference for the entity. `null` until the platform supplies one.

  - `required IReadOnlyDictionary<string, string> Metadata`

    Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

  - `required string? Name`

    Real-world name of the entity this profile represents (company or individual). For a company the platform resells Claude access to (`access_type` `passthrough`) this is that company's name. `null` until the platform supplies one.

  - `required IReadOnlyDictionary<string, BetaUserProfilePolicyAttestation> PolicyAttestations`

    Policy attestations recorded on this profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read these; without that header this can be `{}` whatever the profile holds.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `JsonElement Type = "list"`

      - `required string EligibilityListID`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `JsonElement Type = "policy"`

    - `class BetaUserProfilePolicyAttestationUnspecified`

      The attestation was recorded without saying how it was established.

      - `JsonElement Type = "unspecified"`

  - `required BetaUserProfilePrograms Programs`

    The profile's standing in each Anthropic program, such as the Cyber Verification Program. Present when the request sends no user-profiles beta header; absent under the `user-profiles-2026-09-04` and earlier beta headers, which serve `trust_grants` instead.

    - `required BetaUserProfileCyberProgram? Cyber`

      The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

      - `required BetaUserProfileCyberRequirements? Requirements`

        What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

        - `required bool DataRetention`

          Whether Anthropic must be able to retain the request's inference data.

        - `required bool HumanReview`

          Whether Anthropic personnel must be allowed to review the data retained from the request.

      - `required BetaUserProfileProgramStatus Status`

        `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

        - `Active("active")`

          The profile is in the program.

        - `Pending("pending")`

          The profile is not in the program yet, and something is still awaited.

        - `Rejected("rejected")`

          The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

      - `required IReadOnlyDictionary<string, BetaUserProfileCyberTier> Tiers`

        The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

        - `required Status Status`

          `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

          - `Active("active")`

          - `Inactive("inactive")`

    - `required BetaUserProfileEfsProgram? Efs`

      The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

      - `required IReadOnlyDictionary<string, BetaUserProfileEfsFeature> Features`

        The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

        - `required BetaUserProfileEfsFeatureStatus Status`

          `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

          - `Active("active")`

          - `Inactive("inactive")`

      - `required BetaUserProfileProgramStatus Status`

        Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

  - `required DateTimeOffset UpdatedAt`

    When this user profile was last modified, in RFC 3339 format. It normally also updates shortly after Anthropic gives the profile an approval or withdraws one. Other changes to the statuses that Anthropic reports do not always update it, so read the status itself rather than watching this timestamp.

    format: date-time

### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles;

UserProfileCreateParams parameters = new();

var betaUserProfile = await client.Beta.UserProfiles.Create(parameters);

Console.WriteLine(betaUserProfile);
```

#### Response (200)

```json
{
  "id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  "access_type": "application",
  "created_at": "2026-03-15T10:00:00Z",
  "enforcement_actions": [],
  "enforcement_status": "unrestricted",
  "external_user_details": {
    "account_status": "active",
    "country": "US",
    "email_hash": null,
    "entity_type": "business",
    "name_hash": null,
    "onboarded_at": "2024-11-02T08:15:00Z",
    "reference_id": "user_12345"
  },
  "metadata": {},
  "name": "Example User",
  "policy_attestations": {},
  "programs": {
    "cyber": {
      "requirements": null,
      "status": "active",
      "tiers": {
        "a": {
          "status": "inactive"
        },
        "b": {
          "status": "inactive"
        },
        "c": {
          "status": "inactive"
        }
      }
    },
    "efs": null
  },
  "type": "user_profile",
  "updated_at": "2026-03-15T10:00:00Z"
}
```

## List User Profiles

`UserProfileListPage Beta.UserProfiles.List(parameters, cancellationToken = default)`

**GET** `/v1/user_profiles`

List the user profiles in your organization, newest first by default.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=csharp) for how to set up and manage profiles.

### Parameters

- `UserProfileListParams parameters`

  - `IReadOnlyList<BetaUserProfileEnforcementStatus> enforcementStatus` (query parameter)

    Return only the user profiles whose `enforcement_status` is one of these values: `unrestricted`, `pending`, `restricted` or `banned`. Repeat the parameter to match any of several. With it set, a page may hold fewer than `limit` profiles, or none, and still carry a `next_page`: the service examines a bounded number of profiles per request, and only a null `next_page` means the listing is complete. Rejected with `invalid_request_error` under the `user-profiles-2026-09-04` and earlier beta headers. Fails with `overloaded_error` when a profile's enforcement actions cannot be read for the moment.

    - `Unrestricted("unrestricted")`

    - `Pending("pending")`

    - `Restricted("restricted")`

    - `Banned("banned")`

  - `int limit` (query parameter)

    The maximum number of user profiles to return, from 1 to 100. Defaults to 20.

    format: int32

  - `Order order` (query parameter)

    The sort direction, applied to the field that `order_by` selects. Defaults to `desc`.

    - `Asc("asc")`

      Oldest first when `order_by` is `created_at`, or names in ascending order when `order_by` is `name`.

    - `Desc("desc")`

      Newest first when `order_by` is `created_at`, or names in descending order when `order_by` is `name`. This is the default.

  - `OrderBy orderBy` (query parameter)

    The field to sort user profiles by, in the direction that `order` sets. Defaults to `created_at`.

    - `CreatedAt("created_at")`

      Sort by when each user profile was created. This is the default.

    - `Name("name")`

      Sort by `name`, ignoring the case of ASCII letters. Profiles without a name come last in either direction.

  - `string page` (query parameter)

    The cursor for the page to return, taken from `next_page` in a previous response.

    Leave it out to get the first page.

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaUserProfile`

  A record of an entity that the platform serves through the API, such as an end-user of the platform's product or a company that the platform resells Claude access to.

  A Messages, Message Batches or token counting request can send a profile's `id` in the `anthropic-user-profile-id` header to attribute the request to that entity.

  - `JsonElement Type = "user_profile"`

    Object type. Always `user_profile`.

  - `required string ID`

    Unique identifier for this user profile, prefixed `uprof_`.

  - `required BetaUserProfileAccessType AccessType`

    How the platform uses the API for this entity: `application` (default) or `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.

    - `Application("application")`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `Passthrough("passthrough")`

      The user profile represents a company that the platform resells Claude access to.

  - `required DateTimeOffset CreatedAt`

    When this user profile was created, in RFC 3339 format.

    format: date-time

  - `required IReadOnlyList<BetaUserProfileEnforcementAction> EnforcementActions`

    The enforcement actions open on this profile; empty when none is open. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `class BetaUserProfileEnforcementActionRestriction`

      Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

      - `JsonElement Type = "restriction"`

      - `required string ID`

        The action's ID (`enac_...`), stable while the action is open.

      - `required BetaUserProfileEnforcementActionNextStep? Action`

        The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

      - `required DateTimeOffset? ExpiresAt`

        When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

        format: date-time

      - `required DateTimeOffset OpenedAt`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `required BetaUserProfileEnforcementActionReason Reason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

        - `UnsupportedRegion("unsupported_region")`

        - `FraudOrAbuse("fraud_or_abuse")`

        - `HighHarm("high_harm")`

        - `UsagePolicyViolation("usage_policy_violation")`

        - `AccountCompromise("account_compromise")`

        - `Unspecified("unspecified")`

    - `class BetaUserProfileEnforcementActionBan`

      Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

      - `JsonElement Type = "ban"`

      - `required string ID`

        The action's ID (`enac_...`), stable while the action is open.

      - `required BetaUserProfileEnforcementActionNextStep? Action`

        Always `null`: the end user cannot clear a ban.

      - `required DateTimeOffset? ExpiresAt`

        Always `null`: a ban has no end date.

        format: date-time

      - `required DateTimeOffset OpenedAt`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `required BetaUserProfileEnforcementActionReason Reason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

  - `required BetaUserProfileEnforcementStatus EnforcementStatus`

    Anthropic's enforcement status of this profile, from its open enforcement actions and any identity check under review, by the first rule that applies: `banned` while any open action is a `ban`; `pending` while a restriction that an identity check can clear is open, the end user has submitted that check, Anthropic's review of it has not ended, and no open action's `reason` is `account_compromise`; `restricted` while any action is open; `unrestricted` while none is. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `Unrestricted("unrestricted")`

    - `Pending("pending")`

    - `Restricted("restricted")`

    - `Banned("banned")`

  - `required BetaUserProfileExternalUserDetails ExternalUserDetails`

    Details about the entity this profile represents, as the platform states them; not verified by Anthropic. Every field is present, `null` until the platform supplies a value. Absent under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as `external_user_onboarded_at`.

    - `required AccountStatus? AccountStatus`

      The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

      - `Active("active")`

        The platform has neither restricted nor barred the account of the entity that the user profile represents.

      - `Suspended("suspended")`

        The platform has restricted the account of the entity that the user profile represents and may restore it.

      - `Blocked("blocked")`

        The platform has barred the account of the entity that the user profile represents.

    - `required string? Country`

      The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

    - `required string? EmailHash`

      The platform-computed hash of the entity's email address. `null` until the platform supplies one.

    - `required EntityType? EntityType`

      What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

      - `Individual("individual")`

      - `Business("business")`

      - `NonProfit("non_profit")`

      - `Government("government")`

    - `required string? NameHash`

      The platform-computed hash of the entity's name. `null` until the platform supplies one.

    - `required DateTimeOffset? OnboardedAt`

      When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

      format: date-time

    - `required string? ReferenceID`

      The platform's own reference for the entity. `null` until the platform supplies one.

  - `required IReadOnlyDictionary<string, string> Metadata`

    Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

  - `required string? Name`

    Real-world name of the entity this profile represents (company or individual). For a company the platform resells Claude access to (`access_type` `passthrough`) this is that company's name. `null` until the platform supplies one.

  - `required IReadOnlyDictionary<string, BetaUserProfilePolicyAttestation> PolicyAttestations`

    Policy attestations recorded on this profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read these; without that header this can be `{}` whatever the profile holds.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `JsonElement Type = "list"`

      - `required string EligibilityListID`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `JsonElement Type = "policy"`

    - `class BetaUserProfilePolicyAttestationUnspecified`

      The attestation was recorded without saying how it was established.

      - `JsonElement Type = "unspecified"`

  - `required BetaUserProfilePrograms Programs`

    The profile's standing in each Anthropic program, such as the Cyber Verification Program. Present when the request sends no user-profiles beta header; absent under the `user-profiles-2026-09-04` and earlier beta headers, which serve `trust_grants` instead.

    - `required BetaUserProfileCyberProgram? Cyber`

      The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

      - `required BetaUserProfileCyberRequirements? Requirements`

        What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

        - `required bool DataRetention`

          Whether Anthropic must be able to retain the request's inference data.

        - `required bool HumanReview`

          Whether Anthropic personnel must be allowed to review the data retained from the request.

      - `required BetaUserProfileProgramStatus Status`

        `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

        - `Active("active")`

          The profile is in the program.

        - `Pending("pending")`

          The profile is not in the program yet, and something is still awaited.

        - `Rejected("rejected")`

          The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

      - `required IReadOnlyDictionary<string, BetaUserProfileCyberTier> Tiers`

        The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

        - `required Status Status`

          `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

          - `Active("active")`

          - `Inactive("inactive")`

    - `required BetaUserProfileEfsProgram? Efs`

      The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

      - `required IReadOnlyDictionary<string, BetaUserProfileEfsFeature> Features`

        The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

        - `required BetaUserProfileEfsFeatureStatus Status`

          `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

          - `Active("active")`

          - `Inactive("inactive")`

      - `required BetaUserProfileProgramStatus Status`

        Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

  - `required DateTimeOffset UpdatedAt`

    When this user profile was last modified, in RFC 3339 format. It normally also updates shortly after Anthropic gives the profile an approval or withdraws one. Other changes to the statuses that Anthropic reports do not always update it, so read the status itself rather than watching this timestamp.

    format: date-time

### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles;

UserProfileListParams parameters = new();

var page = await client.Beta.UserProfiles.List(parameters);
await foreach (var item in page.Paginate())
{
    Console.WriteLine(item);
}
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
      "access_type": "application",
      "created_at": "2026-03-15T10:00:00Z",
      "enforcement_actions": [],
      "enforcement_status": "unrestricted",
      "external_user_details": {
        "account_status": "active",
        "country": "US",
        "email_hash": null,
        "entity_type": "business",
        "name_hash": null,
        "onboarded_at": "2024-11-02T08:15:00Z",
        "reference_id": "user_12345"
      },
      "metadata": {},
      "name": "Example User",
      "policy_attestations": {},
      "programs": {
        "cyber": {
          "requirements": null,
          "status": "active",
          "tiers": {}
        },
        "efs": null
      },
      "type": "user_profile",
      "updated_at": "2026-03-15T10:00:00Z"
    }
  ],
  "next_page": "page_MjAyNS0wNS0xNFQwMDowMDowMFo="
}
```

## Get User Profile

`BetaUserProfile Beta.UserProfiles.Retrieve(parameters, cancellationToken = default)`

**GET** `/v1/user_profiles/{user_profile_id}`

Get a user profile by ID to check the details stored for it.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=csharp) for how to set up and manage profiles.

### Parameters

- `UserProfileRetrieveParams parameters`

  - `required string userProfileID` (path parameter)

    The ID of the user profile to get (`uprof_...`).

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaUserProfile`

  A record of an entity that the platform serves through the API, such as an end-user of the platform's product or a company that the platform resells Claude access to.

  A Messages, Message Batches or token counting request can send a profile's `id` in the `anthropic-user-profile-id` header to attribute the request to that entity.

  - `JsonElement Type = "user_profile"`

    Object type. Always `user_profile`.

  - `required string ID`

    Unique identifier for this user profile, prefixed `uprof_`.

  - `required BetaUserProfileAccessType AccessType`

    How the platform uses the API for this entity: `application` (default) or `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.

    - `Application("application")`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `Passthrough("passthrough")`

      The user profile represents a company that the platform resells Claude access to.

  - `required DateTimeOffset CreatedAt`

    When this user profile was created, in RFC 3339 format.

    format: date-time

  - `required IReadOnlyList<BetaUserProfileEnforcementAction> EnforcementActions`

    The enforcement actions open on this profile; empty when none is open. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `class BetaUserProfileEnforcementActionRestriction`

      Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

      - `JsonElement Type = "restriction"`

      - `required string ID`

        The action's ID (`enac_...`), stable while the action is open.

      - `required BetaUserProfileEnforcementActionNextStep? Action`

        The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

      - `required DateTimeOffset? ExpiresAt`

        When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

        format: date-time

      - `required DateTimeOffset OpenedAt`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `required BetaUserProfileEnforcementActionReason Reason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

        - `UnsupportedRegion("unsupported_region")`

        - `FraudOrAbuse("fraud_or_abuse")`

        - `HighHarm("high_harm")`

        - `UsagePolicyViolation("usage_policy_violation")`

        - `AccountCompromise("account_compromise")`

        - `Unspecified("unspecified")`

    - `class BetaUserProfileEnforcementActionBan`

      Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

      - `JsonElement Type = "ban"`

      - `required string ID`

        The action's ID (`enac_...`), stable while the action is open.

      - `required BetaUserProfileEnforcementActionNextStep? Action`

        Always `null`: the end user cannot clear a ban.

      - `required DateTimeOffset? ExpiresAt`

        Always `null`: a ban has no end date.

        format: date-time

      - `required DateTimeOffset OpenedAt`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `required BetaUserProfileEnforcementActionReason Reason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

  - `required BetaUserProfileEnforcementStatus EnforcementStatus`

    Anthropic's enforcement status of this profile, from its open enforcement actions and any identity check under review, by the first rule that applies: `banned` while any open action is a `ban`; `pending` while a restriction that an identity check can clear is open, the end user has submitted that check, Anthropic's review of it has not ended, and no open action's `reason` is `account_compromise`; `restricted` while any action is open; `unrestricted` while none is. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `Unrestricted("unrestricted")`

    - `Pending("pending")`

    - `Restricted("restricted")`

    - `Banned("banned")`

  - `required BetaUserProfileExternalUserDetails ExternalUserDetails`

    Details about the entity this profile represents, as the platform states them; not verified by Anthropic. Every field is present, `null` until the platform supplies a value. Absent under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as `external_user_onboarded_at`.

    - `required AccountStatus? AccountStatus`

      The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

      - `Active("active")`

        The platform has neither restricted nor barred the account of the entity that the user profile represents.

      - `Suspended("suspended")`

        The platform has restricted the account of the entity that the user profile represents and may restore it.

      - `Blocked("blocked")`

        The platform has barred the account of the entity that the user profile represents.

    - `required string? Country`

      The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

    - `required string? EmailHash`

      The platform-computed hash of the entity's email address. `null` until the platform supplies one.

    - `required EntityType? EntityType`

      What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

      - `Individual("individual")`

      - `Business("business")`

      - `NonProfit("non_profit")`

      - `Government("government")`

    - `required string? NameHash`

      The platform-computed hash of the entity's name. `null` until the platform supplies one.

    - `required DateTimeOffset? OnboardedAt`

      When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

      format: date-time

    - `required string? ReferenceID`

      The platform's own reference for the entity. `null` until the platform supplies one.

  - `required IReadOnlyDictionary<string, string> Metadata`

    Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

  - `required string? Name`

    Real-world name of the entity this profile represents (company or individual). For a company the platform resells Claude access to (`access_type` `passthrough`) this is that company's name. `null` until the platform supplies one.

  - `required IReadOnlyDictionary<string, BetaUserProfilePolicyAttestation> PolicyAttestations`

    Policy attestations recorded on this profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read these; without that header this can be `{}` whatever the profile holds.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `JsonElement Type = "list"`

      - `required string EligibilityListID`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `JsonElement Type = "policy"`

    - `class BetaUserProfilePolicyAttestationUnspecified`

      The attestation was recorded without saying how it was established.

      - `JsonElement Type = "unspecified"`

  - `required BetaUserProfilePrograms Programs`

    The profile's standing in each Anthropic program, such as the Cyber Verification Program. Present when the request sends no user-profiles beta header; absent under the `user-profiles-2026-09-04` and earlier beta headers, which serve `trust_grants` instead.

    - `required BetaUserProfileCyberProgram? Cyber`

      The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

      - `required BetaUserProfileCyberRequirements? Requirements`

        What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

        - `required bool DataRetention`

          Whether Anthropic must be able to retain the request's inference data.

        - `required bool HumanReview`

          Whether Anthropic personnel must be allowed to review the data retained from the request.

      - `required BetaUserProfileProgramStatus Status`

        `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

        - `Active("active")`

          The profile is in the program.

        - `Pending("pending")`

          The profile is not in the program yet, and something is still awaited.

        - `Rejected("rejected")`

          The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

      - `required IReadOnlyDictionary<string, BetaUserProfileCyberTier> Tiers`

        The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

        - `required Status Status`

          `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

          - `Active("active")`

          - `Inactive("inactive")`

    - `required BetaUserProfileEfsProgram? Efs`

      The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

      - `required IReadOnlyDictionary<string, BetaUserProfileEfsFeature> Features`

        The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

        - `required BetaUserProfileEfsFeatureStatus Status`

          `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

          - `Active("active")`

          - `Inactive("inactive")`

      - `required BetaUserProfileProgramStatus Status`

        Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

  - `required DateTimeOffset UpdatedAt`

    When this user profile was last modified, in RFC 3339 format. It normally also updates shortly after Anthropic gives the profile an approval or withdraws one. Other changes to the statuses that Anthropic reports do not always update it, so read the status itself rather than watching this timestamp.

    format: date-time

### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles;

UserProfileRetrieveParams parameters = new()
{
    UserProfileID = "uprof_011CZkZCu8hGbp5mYRQgUmz9"
};

var betaUserProfile = await client.Beta.UserProfiles.Retrieve(parameters);

Console.WriteLine(betaUserProfile);
```

#### Response (200)

```json
{
  "id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  "access_type": "application",
  "created_at": "2026-03-15T10:00:00Z",
  "enforcement_actions": [],
  "enforcement_status": "unrestricted",
  "external_user_details": {
    "account_status": "active",
    "country": "US",
    "email_hash": null,
    "entity_type": "business",
    "name_hash": null,
    "onboarded_at": "2024-11-02T08:15:00Z",
    "reference_id": "user_12345"
  },
  "metadata": {},
  "name": "Example User",
  "policy_attestations": {},
  "programs": {
    "cyber": {
      "requirements": null,
      "status": "active",
      "tiers": {
        "a": {
          "status": "inactive"
        },
        "b": {
          "status": "inactive"
        },
        "c": {
          "status": "inactive"
        }
      }
    },
    "efs": null
  },
  "type": "user_profile",
  "updated_at": "2026-03-15T10:00:00Z"
}
```

## Update User Profile

`BetaUserProfile Beta.UserProfiles.Update(parameters, cancellationToken = default)`

**POST** `/v1/user_profiles/{user_profile_id}`

Change the details of a user profile, leaving the fields that you don't send as they are.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=csharp#update-a-profile) for how each field is updated.

### Parameters

- `UserProfileUpdateParams parameters`

  - `required string userProfileID` (path parameter)

    The ID of the user profile to update (`uprof_...`).

  - `UserProfileUpdateParamsAccessType? accessType`

    If present, replaces the stored access type. Omit to leave unchanged.

    - `Application("application")`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `Passthrough("passthrough")`

      The user profile represents a company that the platform resells Claude access to.

  - `BetaUserProfileExternalUserDetailsParams externalUserDetails`

    Details about the entity this profile represents, as the platform states them. Each field sent replaces the stored value; omit a field to leave it unchanged. Once set, a value cannot be cleared and `null` is rejected. Not accepted under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers.

  - `IReadOnlyDictionary<string, string> metadata`

    Key-value pairs to merge into the stored metadata. Keys provided overwrite existing values. To remove a key, set its value to an empty string. Keys not provided are left unchanged. Maximum 16 keys, with keys up to 64 characters and values up to 512 characters.

  - `string? name`

    If present, replaces the stored name. Omit to leave unchanged. Maximum 255 characters.

    minLength: 1, maxLength: 255

  - `IReadOnlyDictionary<string, BetaUserProfilePolicyAttestationParams?> policyAttestations`

    Policy attestations to merge into the stored set, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation, and replaces the stored value whole. A key sent with `null` is withdrawn. Keys not provided are left unchanged. Keys must be attestation keys that Anthropic has published; any other key is rejected. Needs the `platform-efs-attestation-2026-11-05` beta header, and only platforms that Anthropic has approved for this can send it.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `JsonElement Type = "list"`

      - `required string EligibilityListID`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `JsonElement Type = "policy"`

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaUserProfile`

  A record of an entity that the platform serves through the API, such as an end-user of the platform's product or a company that the platform resells Claude access to.

  A Messages, Message Batches or token counting request can send a profile's `id` in the `anthropic-user-profile-id` header to attribute the request to that entity.

  - `JsonElement Type = "user_profile"`

    Object type. Always `user_profile`.

  - `required string ID`

    Unique identifier for this user profile, prefixed `uprof_`.

  - `required BetaUserProfileAccessType AccessType`

    How the platform uses the API for this entity: `application` (default) or `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.

    - `Application("application")`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `Passthrough("passthrough")`

      The user profile represents a company that the platform resells Claude access to.

  - `required DateTimeOffset CreatedAt`

    When this user profile was created, in RFC 3339 format.

    format: date-time

  - `required IReadOnlyList<BetaUserProfileEnforcementAction> EnforcementActions`

    The enforcement actions open on this profile; empty when none is open. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `class BetaUserProfileEnforcementActionRestriction`

      Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

      - `JsonElement Type = "restriction"`

      - `required string ID`

        The action's ID (`enac_...`), stable while the action is open.

      - `required BetaUserProfileEnforcementActionNextStep? Action`

        The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

      - `required DateTimeOffset? ExpiresAt`

        When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

        format: date-time

      - `required DateTimeOffset OpenedAt`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `required BetaUserProfileEnforcementActionReason Reason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

        - `UnsupportedRegion("unsupported_region")`

        - `FraudOrAbuse("fraud_or_abuse")`

        - `HighHarm("high_harm")`

        - `UsagePolicyViolation("usage_policy_violation")`

        - `AccountCompromise("account_compromise")`

        - `Unspecified("unspecified")`

    - `class BetaUserProfileEnforcementActionBan`

      Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

      - `JsonElement Type = "ban"`

      - `required string ID`

        The action's ID (`enac_...`), stable while the action is open.

      - `required BetaUserProfileEnforcementActionNextStep? Action`

        Always `null`: the end user cannot clear a ban.

      - `required DateTimeOffset? ExpiresAt`

        Always `null`: a ban has no end date.

        format: date-time

      - `required DateTimeOffset OpenedAt`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `required BetaUserProfileEnforcementActionReason Reason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

  - `required BetaUserProfileEnforcementStatus EnforcementStatus`

    Anthropic's enforcement status of this profile, from its open enforcement actions and any identity check under review, by the first rule that applies: `banned` while any open action is a `ban`; `pending` while a restriction that an identity check can clear is open, the end user has submitted that check, Anthropic's review of it has not ended, and no open action's `reason` is `account_compromise`; `restricted` while any action is open; `unrestricted` while none is. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `Unrestricted("unrestricted")`

    - `Pending("pending")`

    - `Restricted("restricted")`

    - `Banned("banned")`

  - `required BetaUserProfileExternalUserDetails ExternalUserDetails`

    Details about the entity this profile represents, as the platform states them; not verified by Anthropic. Every field is present, `null` until the platform supplies a value. Absent under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as `external_user_onboarded_at`.

    - `required AccountStatus? AccountStatus`

      The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

      - `Active("active")`

        The platform has neither restricted nor barred the account of the entity that the user profile represents.

      - `Suspended("suspended")`

        The platform has restricted the account of the entity that the user profile represents and may restore it.

      - `Blocked("blocked")`

        The platform has barred the account of the entity that the user profile represents.

    - `required string? Country`

      The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

    - `required string? EmailHash`

      The platform-computed hash of the entity's email address. `null` until the platform supplies one.

    - `required EntityType? EntityType`

      What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

      - `Individual("individual")`

      - `Business("business")`

      - `NonProfit("non_profit")`

      - `Government("government")`

    - `required string? NameHash`

      The platform-computed hash of the entity's name. `null` until the platform supplies one.

    - `required DateTimeOffset? OnboardedAt`

      When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

      format: date-time

    - `required string? ReferenceID`

      The platform's own reference for the entity. `null` until the platform supplies one.

  - `required IReadOnlyDictionary<string, string> Metadata`

    Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

  - `required string? Name`

    Real-world name of the entity this profile represents (company or individual). For a company the platform resells Claude access to (`access_type` `passthrough`) this is that company's name. `null` until the platform supplies one.

  - `required IReadOnlyDictionary<string, BetaUserProfilePolicyAttestation> PolicyAttestations`

    Policy attestations recorded on this profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read these; without that header this can be `{}` whatever the profile holds.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `JsonElement Type = "list"`

      - `required string EligibilityListID`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `JsonElement Type = "policy"`

    - `class BetaUserProfilePolicyAttestationUnspecified`

      The attestation was recorded without saying how it was established.

      - `JsonElement Type = "unspecified"`

  - `required BetaUserProfilePrograms Programs`

    The profile's standing in each Anthropic program, such as the Cyber Verification Program. Present when the request sends no user-profiles beta header; absent under the `user-profiles-2026-09-04` and earlier beta headers, which serve `trust_grants` instead.

    - `required BetaUserProfileCyberProgram? Cyber`

      The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

      - `required BetaUserProfileCyberRequirements? Requirements`

        What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

        - `required bool DataRetention`

          Whether Anthropic must be able to retain the request's inference data.

        - `required bool HumanReview`

          Whether Anthropic personnel must be allowed to review the data retained from the request.

      - `required BetaUserProfileProgramStatus Status`

        `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

        - `Active("active")`

          The profile is in the program.

        - `Pending("pending")`

          The profile is not in the program yet, and something is still awaited.

        - `Rejected("rejected")`

          The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

      - `required IReadOnlyDictionary<string, BetaUserProfileCyberTier> Tiers`

        The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

        - `required Status Status`

          `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

          - `Active("active")`

          - `Inactive("inactive")`

    - `required BetaUserProfileEfsProgram? Efs`

      The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

      - `required IReadOnlyDictionary<string, BetaUserProfileEfsFeature> Features`

        The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

        - `required BetaUserProfileEfsFeatureStatus Status`

          `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

          - `Active("active")`

          - `Inactive("inactive")`

      - `required BetaUserProfileProgramStatus Status`

        Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

  - `required DateTimeOffset UpdatedAt`

    When this user profile was last modified, in RFC 3339 format. It normally also updates shortly after Anthropic gives the profile an approval or withdraws one. Other changes to the statuses that Anthropic reports do not always update it, so read the status itself rather than watching this timestamp.

    format: date-time

### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles;

UserProfileUpdateParams parameters = new()
{
    UserProfileID = "uprof_011CZkZCu8hGbp5mYRQgUmz9"
};

var betaUserProfile = await client.Beta.UserProfiles.Update(parameters);

Console.WriteLine(betaUserProfile);
```

#### Response (200)

```json
{
  "id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  "access_type": "application",
  "created_at": "2026-03-15T10:00:00Z",
  "enforcement_actions": [],
  "enforcement_status": "unrestricted",
  "external_user_details": {
    "account_status": "active",
    "country": "US",
    "email_hash": null,
    "entity_type": "business",
    "name_hash": null,
    "onboarded_at": "2024-11-02T08:15:00Z",
    "reference_id": "user_12345"
  },
  "metadata": {},
  "name": "Example User",
  "policy_attestations": {},
  "programs": {
    "cyber": {
      "requirements": null,
      "status": "active",
      "tiers": {
        "a": {
          "status": "inactive"
        },
        "b": {
          "status": "inactive"
        },
        "c": {
          "status": "inactive"
        }
      }
    },
    "efs": null
  },
  "type": "user_profile",
  "updated_at": "2026-03-15T10:00:00Z"
}
```

## Delete User Profile

`BetaDeletedUserProfile Beta.UserProfiles.Delete(parameters, cancellationToken = default)`

**DELETE** `/v1/user_profiles/{user_profile_id}`

Delete a user profile, for example when the end customer closes their account.

Stop sending the profile's ID first. See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=csharp#delete-a-profile) for what happens after a delete.

### Parameters

- `UserProfileDeleteParams parameters`

  - `required string userProfileID` (path parameter)

    The ID of the user profile to delete (`uprof_...`).

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaDeletedUserProfile`

  - `JsonElement Type = "user_profile_deleted"`

    Object type. Always `user_profile_deleted`.

  - `required string ID`

    Identifier of the deleted user profile, prefixed `uprof_`.

### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles;

UserProfileDeleteParams parameters = new()
{
    UserProfileID = "uprof_011CZkZCu8hGbp5mYRQgUmz9"
};

var betaDeletedUserProfile = await client.Beta.UserProfiles.Delete(parameters);

Console.WriteLine(betaDeletedUserProfile);
```

#### Response (200)

```json
{
  "id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  "type": "user_profile_deleted"
}
```

## Create Enrollment URL

`BetaUserProfileEnrollmentUrl Beta.UserProfiles.CreateEnrollmentUrl(parameters, cancellationToken = default)`

**POST** `/v1/user_profiles/{user_profile_id}/enrollment_url`

Create a link that sends the profile's end customer to the Verification Portal from Claude Platform on AWS.

On the Claude API, create an action URL instead. See [Send an end customer a link to the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal?sdk_languages=csharp) for when to create the link and what the end customer sees.

### Parameters

- `UserProfileCreateEnrollmentUrlParams parameters`

  - `required string userProfileID` (path parameter)

    The ID of the user profile to create an enrollment URL for (`uprof_...`).

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaUserProfileEnrollmentUrl`

  A URL to give to the entity that a user profile represents, so that the entity can enroll in a program.

  - `JsonElement Type = "enrollment_url"`

    Object type. Always `enrollment_url`.

  - `required DateTimeOffset ExpiresAt`

    When this enrollment URL expires, in RFC 3339 format.

    format: date-time

  - `required string Url`

    Enrollment URL to send to the end user. Valid until `expires_at`.

### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles;

UserProfileCreateEnrollmentUrlParams parameters = new()
{
    UserProfileID = "uprof_011CZkZCu8hGbp5mYRQgUmz9"
};

var betaUserProfileEnrollmentUrl = await client.Beta.UserProfiles.CreateEnrollmentUrl(parameters);

Console.WriteLine(betaUserProfileEnrollmentUrl);
```

#### Response (200)

```json
{
  "expires_at": "2026-03-15T10:15:00Z",
  "type": "enrollment_url",
  "url": "https://platform.claude.com/user-profiles/enrollment/M3J0bGJxZ2ppMnptbnB1"
}
```

## Domain types

### Beta Deleted User Profile

- `class BetaDeletedUserProfile`

  - `JsonElement Type = "user_profile_deleted"`

    Object type. Always `user_profile_deleted`.

  - `required string ID`

    Identifier of the deleted user profile, prefixed `uprof_`.

### Beta User Profile

- `class BetaUserProfile`

  A record of an entity that the platform serves through the API, such as an end-user of the platform's product or a company that the platform resells Claude access to.

  A Messages, Message Batches or token counting request can send a profile's `id` in the `anthropic-user-profile-id` header to attribute the request to that entity.

  - `JsonElement Type = "user_profile"`

    Object type. Always `user_profile`.

  - `required string ID`

    Unique identifier for this user profile, prefixed `uprof_`.

  - `required BetaUserProfileAccessType AccessType`

    How the platform uses the API for this entity: `application` (default) or `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.

    - `Application("application")`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `Passthrough("passthrough")`

      The user profile represents a company that the platform resells Claude access to.

  - `required DateTimeOffset CreatedAt`

    When this user profile was created, in RFC 3339 format.

    format: date-time

  - `required IReadOnlyList<BetaUserProfileEnforcementAction> EnforcementActions`

    The enforcement actions open on this profile; empty when none is open. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `class BetaUserProfileEnforcementActionRestriction`

      Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

      - `JsonElement Type = "restriction"`

      - `required string ID`

        The action's ID (`enac_...`), stable while the action is open.

      - `required BetaUserProfileEnforcementActionNextStep? Action`

        The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

      - `required DateTimeOffset? ExpiresAt`

        When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

        format: date-time

      - `required DateTimeOffset OpenedAt`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `required BetaUserProfileEnforcementActionReason Reason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

        - `UnsupportedRegion("unsupported_region")`

        - `FraudOrAbuse("fraud_or_abuse")`

        - `HighHarm("high_harm")`

        - `UsagePolicyViolation("usage_policy_violation")`

        - `AccountCompromise("account_compromise")`

        - `Unspecified("unspecified")`

    - `class BetaUserProfileEnforcementActionBan`

      Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

      - `JsonElement Type = "ban"`

      - `required string ID`

        The action's ID (`enac_...`), stable while the action is open.

      - `required BetaUserProfileEnforcementActionNextStep? Action`

        Always `null`: the end user cannot clear a ban.

      - `required DateTimeOffset? ExpiresAt`

        Always `null`: a ban has no end date.

        format: date-time

      - `required DateTimeOffset OpenedAt`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `required BetaUserProfileEnforcementActionReason Reason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

  - `required BetaUserProfileEnforcementStatus EnforcementStatus`

    Anthropic's enforcement status of this profile, from its open enforcement actions and any identity check under review, by the first rule that applies: `banned` while any open action is a `ban`; `pending` while a restriction that an identity check can clear is open, the end user has submitted that check, Anthropic's review of it has not ended, and no open action's `reason` is `account_compromise`; `restricted` while any action is open; `unrestricted` while none is. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `Unrestricted("unrestricted")`

    - `Pending("pending")`

    - `Restricted("restricted")`

    - `Banned("banned")`

  - `required BetaUserProfileExternalUserDetails ExternalUserDetails`

    Details about the entity this profile represents, as the platform states them; not verified by Anthropic. Every field is present, `null` until the platform supplies a value. Absent under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as `external_user_onboarded_at`.

    - `required AccountStatus? AccountStatus`

      The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

      - `Active("active")`

        The platform has neither restricted nor barred the account of the entity that the user profile represents.

      - `Suspended("suspended")`

        The platform has restricted the account of the entity that the user profile represents and may restore it.

      - `Blocked("blocked")`

        The platform has barred the account of the entity that the user profile represents.

    - `required string? Country`

      The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

    - `required string? EmailHash`

      The platform-computed hash of the entity's email address. `null` until the platform supplies one.

    - `required EntityType? EntityType`

      What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

      - `Individual("individual")`

      - `Business("business")`

      - `NonProfit("non_profit")`

      - `Government("government")`

    - `required string? NameHash`

      The platform-computed hash of the entity's name. `null` until the platform supplies one.

    - `required DateTimeOffset? OnboardedAt`

      When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

      format: date-time

    - `required string? ReferenceID`

      The platform's own reference for the entity. `null` until the platform supplies one.

  - `required IReadOnlyDictionary<string, string> Metadata`

    Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

  - `required string? Name`

    Real-world name of the entity this profile represents (company or individual). For a company the platform resells Claude access to (`access_type` `passthrough`) this is that company's name. `null` until the platform supplies one.

  - `required IReadOnlyDictionary<string, BetaUserProfilePolicyAttestation> PolicyAttestations`

    Policy attestations recorded on this profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read these; without that header this can be `{}` whatever the profile holds.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `JsonElement Type = "list"`

      - `required string EligibilityListID`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `JsonElement Type = "policy"`

    - `class BetaUserProfilePolicyAttestationUnspecified`

      The attestation was recorded without saying how it was established.

      - `JsonElement Type = "unspecified"`

  - `required BetaUserProfilePrograms Programs`

    The profile's standing in each Anthropic program, such as the Cyber Verification Program. Present when the request sends no user-profiles beta header; absent under the `user-profiles-2026-09-04` and earlier beta headers, which serve `trust_grants` instead.

    - `required BetaUserProfileCyberProgram? Cyber`

      The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

      - `required BetaUserProfileCyberRequirements? Requirements`

        What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

        - `required bool DataRetention`

          Whether Anthropic must be able to retain the request's inference data.

        - `required bool HumanReview`

          Whether Anthropic personnel must be allowed to review the data retained from the request.

      - `required BetaUserProfileProgramStatus Status`

        `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

        - `Active("active")`

          The profile is in the program.

        - `Pending("pending")`

          The profile is not in the program yet, and something is still awaited.

        - `Rejected("rejected")`

          The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

      - `required IReadOnlyDictionary<string, BetaUserProfileCyberTier> Tiers`

        The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

        - `required Status Status`

          `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

          - `Active("active")`

          - `Inactive("inactive")`

    - `required BetaUserProfileEfsProgram? Efs`

      The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

      - `required IReadOnlyDictionary<string, BetaUserProfileEfsFeature> Features`

        The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

        - `required BetaUserProfileEfsFeatureStatus Status`

          `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

          - `Active("active")`

          - `Inactive("inactive")`

      - `required BetaUserProfileProgramStatus Status`

        Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

  - `required DateTimeOffset UpdatedAt`

    When this user profile was last modified, in RFC 3339 format. It normally also updates shortly after Anthropic gives the profile an approval or withdraws one. Other changes to the statuses that Anthropic reports do not always update it, so read the status itself rather than watching this timestamp.

    format: date-time

### Beta User Profile Cyber Program

- `class BetaUserProfileCyberProgram`

  A user profile's standing in the Cyber Verification Program, which relaxes cyber safeguards for requests that name the profile.

  - `required BetaUserProfileCyberRequirements? Requirements`

    What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

    - `required bool DataRetention`

      Whether Anthropic must be able to retain the request's inference data.

    - `required bool HumanReview`

      Whether Anthropic personnel must be allowed to review the data retained from the request.

  - `required BetaUserProfileProgramStatus Status`

    `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

    - `Active("active")`

      The profile is in the program.

    - `Pending("pending")`

      The profile is not in the program yet, and something is still awaited.

    - `Rejected("rejected")`

      The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

  - `required IReadOnlyDictionary<string, BetaUserProfileCyberTier> Tiers`

    The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

    - `required Status Status`

      `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

      - `Active("active")`

      - `Inactive("inactive")`

### Beta User Profile Cyber Requirements

- `class BetaUserProfileCyberRequirements`

  What a request that names the profile must allow to get the relaxed safeguards of the profile's `active` tiers. A field reads `true` when at least one of those tiers has the requirement and Anthropic has not waived it on that tier for the profile. A request that does not meet a requirement is still served, without the relaxed safeguards of the tiers that have it. The values differ between profiles and can change, so read them rather than assuming them.

  - `required bool DataRetention`

    Whether Anthropic must be able to retain the request's inference data.

  - `required bool HumanReview`

    Whether Anthropic personnel must be allowed to review the data retained from the request.

### Beta User Profile Cyber Tier

- `class BetaUserProfileCyberTier`

  One tier of the Cyber Verification Program.

  - `required Status Status`

    `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

    - `Active("active")`

    - `Inactive("inactive")`

### Beta User Profile Efs Feature

- `class BetaUserProfileEfsFeature`

  One feature of Enterprise Frontier Safeguards.

  - `required BetaUserProfileEfsFeatureStatus Status`

    `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

    - `Active("active")`

    - `Inactive("inactive")`

### Beta User Profile Efs Program

- `class BetaUserProfileEfsProgram`

  A user profile's standing in Enterprise Frontier Safeguards, a program under which Anthropic approves the entity the profile represents and may approve any of the program's features.

  - `required IReadOnlyDictionary<string, BetaUserProfileEfsFeature> Features`

    The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

    - `required BetaUserProfileEfsFeatureStatus Status`

      `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

      - `Active("active")`

      - `Inactive("inactive")`

  - `required BetaUserProfileProgramStatus Status`

    Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

    - `Active("active")`

      The profile is in the program.

    - `Pending("pending")`

      The profile is not in the program yet, and something is still awaited.

    - `Rejected("rejected")`

      The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

### Beta User Profile Enforcement Action

- `class BetaUserProfileEnforcementAction: union`

  A limit Anthropic has placed on the entity this profile represents and not yet resolved, discriminated by `type`: `restriction` or `ban`. More types may be added; read a `type` you do not recognize as `restriction`.

  - `class BetaUserProfileEnforcementActionRestriction`

    Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

    - `JsonElement Type = "restriction"`

    - `required string ID`

      The action's ID (`enac_...`), stable while the action is open.

    - `required BetaUserProfileEnforcementActionNextStep? Action`

      The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

    - `required DateTimeOffset? ExpiresAt`

      When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

      format: date-time

    - `required DateTimeOffset OpenedAt`

      When Anthropic opened the action, in RFC 3339 format.

      format: date-time

    - `required BetaUserProfileEnforcementActionReason Reason`

      Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

      - `UnsupportedRegion("unsupported_region")`

      - `FraudOrAbuse("fraud_or_abuse")`

      - `HighHarm("high_harm")`

      - `UsagePolicyViolation("usage_policy_violation")`

      - `AccountCompromise("account_compromise")`

      - `Unspecified("unspecified")`

  - `class BetaUserProfileEnforcementActionBan`

    Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

    - `JsonElement Type = "ban"`

    - `required string ID`

      The action's ID (`enac_...`), stable while the action is open.

    - `required BetaUserProfileEnforcementActionNextStep? Action`

      Always `null`: the end user cannot clear a ban.

    - `required DateTimeOffset? ExpiresAt`

      Always `null`: a ban has no end date.

      format: date-time

    - `required DateTimeOffset OpenedAt`

      When Anthropic opened the action, in RFC 3339 format.

      format: date-time

    - `required BetaUserProfileEnforcementActionReason Reason`

      Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

### Beta User Profile Enforcement Action Ban

- `class BetaUserProfileEnforcementActionBan`

  Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

  - `JsonElement Type = "ban"`

  - `required string ID`

    The action's ID (`enac_...`), stable while the action is open.

  - `required BetaUserProfileEnforcementActionNextStep? Action`

    Always `null`: the end user cannot clear a ban.

  - `required DateTimeOffset? ExpiresAt`

    Always `null`: a ban has no end date.

    format: date-time

  - `required DateTimeOffset OpenedAt`

    When Anthropic opened the action, in RFC 3339 format.

    format: date-time

  - `required BetaUserProfileEnforcementActionReason Reason`

    Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

    - `UnsupportedRegion("unsupported_region")`

    - `FraudOrAbuse("fraud_or_abuse")`

    - `HighHarm("high_harm")`

    - `UsagePolicyViolation("usage_policy_violation")`

    - `AccountCompromise("account_compromise")`

    - `Unspecified("unspecified")`

### Beta User Profile Enforcement Action Next Step

- `enum BetaUserProfileEnforcementActionNextStep`

  The next step on this enforcement action: `verify` means the end user can clear the action by passing an identity check. More values may be added; read a value you do not recognize as `null`.

  - `Verify("verify")`

### Beta User Profile Enforcement Action Reason

- `enum BetaUserProfileEnforcementActionReason`

  Why Anthropic placed this enforcement action: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`. More values may be added; read a value you do not recognize as `unspecified`.

  - `UnsupportedRegion("unsupported_region")`

  - `FraudOrAbuse("fraud_or_abuse")`

  - `HighHarm("high_harm")`

  - `UsagePolicyViolation("usage_policy_violation")`

  - `AccountCompromise("account_compromise")`

  - `Unspecified("unspecified")`

### Beta User Profile Enforcement Action Restriction

- `class BetaUserProfileEnforcementActionRestriction`

  Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

  - `JsonElement Type = "restriction"`

  - `required string ID`

    The action's ID (`enac_...`), stable while the action is open.

  - `required BetaUserProfileEnforcementActionNextStep? Action`

    The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

  - `required DateTimeOffset? ExpiresAt`

    When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

    format: date-time

  - `required DateTimeOffset OpenedAt`

    When Anthropic opened the action, in RFC 3339 format.

    format: date-time

  - `required BetaUserProfileEnforcementActionReason Reason`

    Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

    - `UnsupportedRegion("unsupported_region")`

    - `FraudOrAbuse("fraud_or_abuse")`

    - `HighHarm("high_harm")`

    - `UsagePolicyViolation("usage_policy_violation")`

    - `AccountCompromise("account_compromise")`

    - `Unspecified("unspecified")`

### Beta User Profile Enforcement Status

- `enum BetaUserProfileEnforcementStatus`

  Anthropic's enforcement status of this profile: `unrestricted`, `pending`, `restricted` or `banned`. More values may be added; read a value you do not recognize as `restricted`.

  - `Unrestricted("unrestricted")`

  - `Pending("pending")`

  - `Restricted("restricted")`

  - `Banned("banned")`

### Beta User Profile Enrollment URL

- `class BetaUserProfileEnrollmentUrl`

  A URL to give to the entity that a user profile represents, so that the entity can enroll in a program.

  - `JsonElement Type = "enrollment_url"`

    Object type. Always `enrollment_url`.

  - `required DateTimeOffset ExpiresAt`

    When this enrollment URL expires, in RFC 3339 format.

    format: date-time

  - `required string Url`

    Enrollment URL to send to the end user. Valid until `expires_at`.

### Beta User Profile External User Details

- `class BetaUserProfileExternalUserDetails`

  Details about the entity this profile represents, as the platform states them. Anthropic does not verify them. Every field is present, `null` until the platform supplies a value.

  - `required AccountStatus? AccountStatus`

    The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

    - `Active("active")`

      The platform has neither restricted nor barred the account of the entity that the user profile represents.

    - `Suspended("suspended")`

      The platform has restricted the account of the entity that the user profile represents and may restore it.

    - `Blocked("blocked")`

      The platform has barred the account of the entity that the user profile represents.

  - `required string? Country`

    The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

  - `required string? EmailHash`

    The platform-computed hash of the entity's email address. `null` until the platform supplies one.

  - `required EntityType? EntityType`

    What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

    - `Individual("individual")`

    - `Business("business")`

    - `NonProfit("non_profit")`

    - `Government("government")`

  - `required string? NameHash`

    The platform-computed hash of the entity's name. `null` until the platform supplies one.

  - `required DateTimeOffset? OnboardedAt`

    When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

    format: date-time

  - `required string? ReferenceID`

    The platform's own reference for the entity. `null` until the platform supplies one.

### Beta User Profile External User Details Params

- `class BetaUserProfileExternalUserDetailsParams`

  - `BetaUserProfileExternalUserDetailsParamsAccountStatus? AccountStatus`

    The status of the entity's account on the platform: `active`, `suspended` or `blocked`.

    - `Active("active")`

      The platform has neither restricted nor barred the account of the entity that the user profile represents.

    - `Suspended("suspended")`

      The platform has restricted the account of the entity that the user profile represents and may restore it.

    - `Blocked("blocked")`

      The platform has barred the account of the entity that the user profile represents.

  - `string? Country`

    The country of the entity (not of the platform), as the platform determines it: an ISO 3166-1 alpha-2 code in upper case, for example `US`. Only the form, two uppercase ASCII letters, is checked.

    pattern: ^[A-Z]{2}$

  - `string? EmailHash`

    A hash of the entity's email address, computed by the platform. Anthropic treats it as an opaque string and does not prescribe the hash function. 1 to 255 characters.

    minLength: 1, maxLength: 255

  - `BetaUserProfileExternalUserDetailsParamsEntityType? EntityType`

    What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`.

    - `Individual("individual")`

    - `Business("business")`

    - `NonProfit("non_profit")`

    - `Government("government")`

  - `string? NameHash`

    A hash of the entity's name, computed by the platform. Anthropic treats it as an opaque string and does not prescribe the hash function. 1 to 255 characters.

    minLength: 1, maxLength: 255

  - `DateTimeOffset OnboardedAt`

    When the entity opened its account with the platform, in RFC 3339 format: for an `application` profile, when the end-user signed up; for a `passthrough` profile, when the company became the platform's customer. Must be a complete timestamp no more than 1 minute in the future.

    format: date-time

  - `string? ReferenceID`

    The platform's own reference for the entity, for example the key of the end-user's row in the platform's database. Not interpreted by Anthropic and not enforced unique. 1 to 255 characters.

    minLength: 1, maxLength: 255

### Beta User Profile Policy Attestation

- `class BetaUserProfilePolicyAttestation: union`

  A recorded policy attestation and how the platform established it, discriminated by `type`: `list`, `policy` or `unspecified`. Treat a `type` you do not recognize as `unspecified`; more may be added.

  - `class BetaUserProfilePolicyAttestationListMatch`

    The platform found the end customer in a version of the attestation key's eligibility list.

    - `JsonElement Type = "list"`

    - `required string EligibilityListID`

      ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

  - `class BetaUserProfilePolicyAttestationDefinition`

    The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

    - `JsonElement Type = "policy"`

  - `class BetaUserProfilePolicyAttestationUnspecified`

    The attestation was recorded without saying how it was established.

    - `JsonElement Type = "unspecified"`

### Beta User Profile Policy Attestation Definition

- `class BetaUserProfilePolicyAttestationDefinition`

  The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

  - `JsonElement Type = "policy"`

### Beta User Profile Policy Attestation List Match

- `class BetaUserProfilePolicyAttestationListMatch`

  The platform found the end customer in a version of the attestation key's eligibility list.

  - `JsonElement Type = "list"`

  - `required string EligibilityListID`

    ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

### Beta User Profile Policy Attestation Params

- `class BetaUserProfilePolicyAttestationParams: union`

  A policy attestation to record and how the platform established it, discriminated by `type`: `list` or `policy`.

  - `class BetaUserProfilePolicyAttestationListMatch`

    The platform found the end customer in a version of the attestation key's eligibility list.

    - `JsonElement Type = "list"`

    - `required string EligibilityListID`

      ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

  - `class BetaUserProfilePolicyAttestationDefinition`

    The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

    - `JsonElement Type = "policy"`

### Beta User Profile Policy Attestation Unspecified

- `class BetaUserProfilePolicyAttestationUnspecified`

  The attestation was recorded without saying how it was established.

  - `JsonElement Type = "unspecified"`

### Beta User Profile Program Status

- `enum BetaUserProfileProgramStatus`

  A user profile's status in a program. Each program's `status` field says what the values mean there.

  - `Active("active")`

    The profile is in the program.

  - `Pending("pending")`

    The profile is not in the program yet, and something is still awaited.

  - `Rejected("rejected")`

    The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

### Beta User Profile Programs

- `class BetaUserProfilePrograms`

  A user profile's standing in each program. A program is a set of capabilities or exemptions that Anthropic approves for the entity the profile represents. A program reads `null` when the profile has no status in it, when the caller's organization is not entitled to read programs, or when the response does not report that program. Retrieving the profile reports every program. Anthropic may add programs; ignore a key you do not recognize.

  - `required BetaUserProfileCyberProgram? Cyber`

    The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

    - `required BetaUserProfileCyberRequirements? Requirements`

      What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

      - `required bool DataRetention`

        Whether Anthropic must be able to retain the request's inference data.

      - `required bool HumanReview`

        Whether Anthropic personnel must be allowed to review the data retained from the request.

    - `required BetaUserProfileProgramStatus Status`

      `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

      - `Active("active")`

        The profile is in the program.

      - `Pending("pending")`

        The profile is not in the program yet, and something is still awaited.

      - `Rejected("rejected")`

        The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

    - `required IReadOnlyDictionary<string, BetaUserProfileCyberTier> Tiers`

      The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

      - `required Status Status`

        `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

        - `Active("active")`

        - `Inactive("inactive")`

  - `required BetaUserProfileEfsProgram? Efs`

    The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

    - `required IReadOnlyDictionary<string, BetaUserProfileEfsFeature> Features`

      The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

      - `required BetaUserProfileEfsFeatureStatus Status`

        `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

        - `Active("active")`

        - `Inactive("inactive")`

    - `required BetaUserProfileProgramStatus Status`

      Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

## User Profiles › Action URLs

### Create Action URL

`BetaUserProfileActionUrl Beta.UserProfiles.ActionUrls.Create(parameters, cancellationToken = default)`

**POST** `/v1/user_profiles/{user_profile_id}/action_urls`

Create a link that sends the profile's end customer to the Verification Portal.

See [Send an end customer a link to the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal?sdk_languages=csharp) for when to create the link and what the end customer sees.

#### Parameters

- `ActionUrlCreateParams parameters`

  - `required string userProfileID` (path parameter)

    The ID of the user profile the action is for (`uprof_...`).

  - `required BetaUserProfileEnrollEndUserAction action`

    The action that the person who opens the URL takes.

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    Optional header to specify the beta version(s) you want to use.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `class BetaUserProfileActionUrl`

  A URL to give to the person who takes the requested action.

  - `JsonElement Type = "user_profile_action_url"`

    Object type. Always `user_profile_action_url`.

  - `required DateTimeOffset ExpiresAt`

    When the URL stops working, in RFC 3339 format.

    format: date-time

  - `required string Url`

    The URL to give to the person who takes the action. Anyone who holds it can open it until `expires_at`.

#### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles.ActionUrls;

ActionUrlCreateParams parameters = new()
{
    UserProfileID = "uprof_011CZkZCu8hGbp5mYRQgUmz9",
    Action = new(),
};

var betaUserProfileActionUrl = await client.Beta.UserProfiles.ActionUrls.Create(parameters);

Console.WriteLine(betaUserProfileActionUrl);
```

##### Response (200)

```json
{
  "expires_at": "2026-03-15T10:15:00Z",
  "type": "user_profile_action_url",
  "url": "https://platform.claude.com/user-profiles/enrollment/M3J0bGJxZ2ppMnptbnB1"
}
```

## User Profiles › Eligibility Lists

### List Eligibility Lists

`EligibilityListListPage Beta.UserProfiles.EligibilityLists.List(parameters, cancellationToken = default)`

**GET** `/v1/user_profiles/eligibility_lists`

List the versions of the eligibility list that `policy` names, newest first. To learn whether the newest version has changed from the one you hold, send `limit=1` and compare the `id`. Only platforms that Anthropic has approved for this can call it.

#### Parameters

- `EligibilityListListParams parameters`

  - `required string policy` (query parameter)

    The policy attestation key that names the list. A value that names no list returns no versions.

  - `int limit` (query parameter)

    The maximum number of versions to return, from 1 to 1000. Defaults to 20.

    format: int32

  - `string page` (query parameter)

    The cursor for the page to return, taken from `next_page` in a previous response.

    Leave it out to get the first page.

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    This endpoint is in beta: requests must send `platform-efs-attestation-2026-11-05` in this header.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `class BetaEligibilityList`

  One version of an eligibility list: the organizations that Anthropic has determined meet the definition in one of its policies. Each version is complete, is one file, and never changes.

  - `JsonElement Type = "eligibility_list"`

    Object type. Always `eligibility_list`.

  - `required string ID`

    Unique identifier for this version, prefixed `elst_`. Each version of a list has a new one.

  - `required DateTimeOffset CreatedAt`

    When Anthropic published this version, in RFC 3339 format.

    format: date-time

  - `required BetaEligibilityListFile File`

    The length and hash of this version's file, for checking a downloaded copy.

    - `required string Sha256`

      The SHA-256 of the file's bytes, as 64 lowercase hexadecimal characters.

    - `required int SizeBytes`

      The file's length in bytes.

      format: int32

  - `required string Policy`

    The policy attestation key that names this version's list.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=csharp).

- `AnthropicBetaAuthorizationCheckUnavailableException` (HTTP status 503, error code `authorization_check_unavailable`)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

#### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles.EligibilityLists;

EligibilityListListParams parameters = new() { Policy = "policy" };

var page = await client.Beta.UserProfiles.EligibilityLists.List(parameters);
await foreach (var item in page.Paginate())
{
    Console.WriteLine(item);
}
```

##### Response (200)

```json
{
  "data": [
    {
      "id": "elst_011CZkZEw1jJdr7oATSiWoB2",
      "created_at": "2026-11-20T17:00:00Z",
      "file": {
        "sha256": "9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08",
        "size_bytes": 5641440
      },
      "policy": "efs_edc_20261119",
      "type": "eligibility_list"
    }
  ],
  "next_page": "next_page"
}
```

### Get Eligibility List

`BetaEligibilityList Beta.UserProfiles.EligibilityLists.Retrieve(parameters, cancellationToken = default)`

**GET** `/v1/user_profiles/eligibility_lists/{eligibility_list_id}`

Read one version of an eligibility list. Only platforms that Anthropic has approved for this can call it.

#### Parameters

- `EligibilityListRetrieveParams parameters`

  - `required string eligibilityListID` (path parameter)

    The ID of the version to read (`elst_...`).

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    This endpoint is in beta: requests must send `platform-efs-attestation-2026-11-05` in this header.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `class BetaEligibilityList`

  One version of an eligibility list: the organizations that Anthropic has determined meet the definition in one of its policies. Each version is complete, is one file, and never changes.

  - `JsonElement Type = "eligibility_list"`

    Object type. Always `eligibility_list`.

  - `required string ID`

    Unique identifier for this version, prefixed `elst_`. Each version of a list has a new one.

  - `required DateTimeOffset CreatedAt`

    When Anthropic published this version, in RFC 3339 format.

    format: date-time

  - `required BetaEligibilityListFile File`

    The length and hash of this version's file, for checking a downloaded copy.

    - `required string Sha256`

      The SHA-256 of the file's bytes, as 64 lowercase hexadecimal characters.

    - `required int SizeBytes`

      The file's length in bytes.

      format: int32

  - `required string Policy`

    The policy attestation key that names this version's list.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=csharp).

- `AnthropicBetaEligibilityListNotFoundException` (HTTP status 404, error code `eligibility_list_not_found`)

  No version of an eligibility list that the organization can read has this ID.

- `AnthropicBetaAuthorizationCheckUnavailableException` (HTTP status 503, error code `authorization_check_unavailable`)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

#### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles.EligibilityLists;

EligibilityListRetrieveParams parameters = new()
{
    EligibilityListID = "elst_011CZkZEw1jJdr7oATSiWoB2"
};

var betaEligibilityList = await client.Beta.UserProfiles.EligibilityLists.Retrieve(parameters);

Console.WriteLine(betaEligibilityList);
```

##### Response (200)

```json
{
  "id": "elst_011CZkZEw1jJdr7oATSiWoB2",
  "created_at": "2026-11-20T17:00:00Z",
  "file": {
    "sha256": "9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08",
    "size_bytes": 5641440
  },
  "policy": "efs_edc_20261119",
  "type": "eligibility_list"
}
```

### Download Eligibility List

`HttpResponse Beta.UserProfiles.EligibilityLists.Download(parameters, cancellationToken = default)`

**GET** `/v1/user_profiles/eligibility_lists/{eligibility_list_id}/content`

Download the file of one version of an eligibility list. Compare the copy's length and SHA-256 with the version's `file.size_bytes` and `file.sha256`, and download again if either differs. Only platforms that Anthropic has approved for this can call it.

#### Parameters

- `EligibilityListDownloadParams parameters`

  - `required string eligibilityListID` (path parameter)

    The ID of the version whose file to download (`elst_...`).

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    This endpoint is in beta: requests must send `platform-efs-attestation-2026-11-05` in this header.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=csharp).

- `AnthropicBetaEligibilityListFileRetiredException` (HTTP status 404, error code `eligibility_list_file_retired`)

  The version's file has been retired. List the versions again and download the newest.

- `AnthropicBetaEligibilityListNotFoundException` (HTTP status 404, error code `eligibility_list_not_found`)

  No version of an eligibility list that the organization can read has this ID.

- `AnthropicBetaAuthorizationCheckUnavailableException` (HTTP status 503, error code `authorization_check_unavailable`)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

#### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles.EligibilityLists;

EligibilityListDownloadParams parameters = new()
{
    EligibilityListID = "elst_011CZkZEw1jJdr7oATSiWoB2"
};

var response = await client.Beta.UserProfiles.EligibilityLists.Download(parameters);

Console.WriteLine(response);
```

## User Profiles › Providers › Google › Data Controls

### Get Google-Managed Data Controls

`BetaGoogleManagedDataControls Beta.UserProfiles.Providers.Google.DataControls.Retrieve(parameters, cancellationToken = default)`

**GET** `/v1/user_profiles/{user_profile_id}/providers/google/data_controls`

Get the profile's encryption keys and storage buckets for Claude on Google Cloud's Agent Platform, with each region's status.

#### Parameters

- `DataControlRetrieveParams parameters`

  - `required string userProfileID` (path parameter)

    The ID of the user profile whose Google-managed data controls to retrieve (`uprof_...`).

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    This endpoint is in beta: requests must send `google-managed-data-controls-2026-09-01` in this header.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `class BetaGoogleManagedDataControls`

  A user profile's encryption key and storage bucket settings for Claude on Google Cloud's Agent Platform. Every user profile has one of these objects. You can read and update it, but not create or delete it. Keys and buckets are set for each region. A request's region depends on the Google endpoint it is sent to: `us` is the US multi-region endpoint and the regional endpoint of every location whose name starts with `us-`, `eu` is the EU multi-region endpoint and the regional endpoint of every location whose name starts with `europe-`, `sg` is the `asia-southeast1` regional endpoint, and `global` is the global endpoint, wherever Google serves the request. Anthropic may add regions.

  - `JsonElement Type = "google_managed_data_controls"`

    Object type. Always `google_managed_data_controls`.

  - `required string BucketLabelValue`

    The label value that every bucket set up for this profile must have. It never changes.

  - `required BetaGoogleManagedCmekControl Cmek`

    The customer-managed encryption key control: the key in the end customer's Google Cloud KMS that is set for each region.

    - `class BetaGoogleManagedCmekDisabled`

      The control is off and has no keys.

      - `JsonElement Type = "disabled"`

      - `required IReadOnlyList<BetaGoogleManagedRetiredKey> RetiredKeys`

        Keys that a region has retired, earliest `expires_at` first.

        - `required DateTimeOffset ExpiresAt`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `required string ExternalKeyID`

          The ID of the retired External Key (`ekey_...`).

        - `required string Region`

          The code of the region that retired the key.

    - `class BetaGoogleManagedCmekEnabled`

      The control is on and has a key for at least one region.

      - `JsonElement Type = "enabled"`

      - `required IReadOnlyDictionary<string, string> ExternalKeyIds`

        The ID of the External Key configured for each region (`ekey_...`), keyed by region code. A region with no key is left out.

      - `required IReadOnlyList<BetaGoogleManagedRetiredKey> RetiredKeys`

        Keys that a region has retired, earliest `expires_at` first.

        - `required DateTimeOffset ExpiresAt`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `required string ExternalKeyID`

          The ID of the retired External Key (`ekey_...`).

        - `required string Region`

          The code of the region that retired the key.

      - `required IReadOnlyDictionary<string, BetaGoogleManagedCmekRegionStatus> Status`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `class BetaGoogleManagedCmekRegionNotConfigured`

          No key is set for this region.

          - `JsonElement Type = "not_configured"`

          - `required string? EffectiveExternalKeyID`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

        - `class BetaGoogleManagedCmekRegionPending`

          The region is validating the configured key, or the key has passed validation and the region has not started to apply it.

          - `JsonElement Type = "pending"`

          - `required string? EffectiveExternalKeyID`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `required string? Error`

            Why the latest validation attempt failed. `null` when no attempt has failed.

        - `class BetaGoogleManagedCmekRegionActive`

          The configured key passed validation, and the region applies it.

          - `JsonElement Type = "active"`

          - `required string? EffectiveExternalKeyID`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `required string? Error`

            Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works.

          - `required DateTimeOffset? LastCheckedAt`

            When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report.

            format: date-time

          - `required DateTimeOffset ValidatedAt`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `class BetaGoogleManagedCmekRegionFailed`

          The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key.

          - `JsonElement Type = "failed"`

          - `required string? EffectiveExternalKeyID`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `required string Error`

            Why the region cannot use the configured key.

        - `class BetaGoogleManagedCmekRegionSuspended`

          Anthropic has withdrawn or paused its approval of customer-managed keys for this profile, so the region does not apply the control.

          - `JsonElement Type = "suspended"`

          - `required string? EffectiveExternalKeyID`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

  - `required BetaGoogleManagedStorageControl Storage`

    The customer-owned storage control: the end customer's Cloud Storage bucket that is set for each region.

    - `class BetaGoogleManagedStorageDisabled`

      The control is off and has no buckets.

      - `JsonElement Type = "disabled"`

      - `required IReadOnlyList<BetaGoogleManagedRetiredBucket> RetiredBuckets`

        Buckets that a region has retired, earliest `expires_at` first.

        - `required string BucketName`

          The bucket's Cloud Storage name.

        - `required DateTimeOffset ExpiresAt`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `required string ProjectNumber`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `required string Region`

          The code of the region that retired the bucket.

    - `class BetaGoogleManagedStorageEnabled`

      The control is on and has a bucket for at least one region.

      - `JsonElement Type = "enabled"`

      - `required IReadOnlyDictionary<string, BetaGoogleManagedStorageBucket> Buckets`

        The bucket configured for each region, keyed by region code. A region with no bucket is left out.

        - `required string BucketName`

          The bucket's Cloud Storage name.

        - `required string? KmsKeyName`

          The resource name of the Cloud KMS key that the bucket encrypts objects under by default. `null` until the region has confirmed the bucket, and when the bucket has no default key.

        - `required string? Location`

          The bucket's location, as Cloud Storage reports it. `null` until the region has confirmed the bucket.

        - `required string? ProjectID`

          The ID of the project that holds the bucket. `null` until the region has confirmed the bucket.

        - `required string ProjectNumber`

          The number of the Google Cloud project that holds the bucket, in decimal.

      - `required IReadOnlyList<BetaGoogleManagedRetiredBucket> RetiredBuckets`

        Buckets that a region has retired, earliest `expires_at` first.

        - `required string BucketName`

          The bucket's Cloud Storage name.

        - `required DateTimeOffset ExpiresAt`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `required string ProjectNumber`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `required string Region`

          The code of the region that retired the bucket.

      - `required IReadOnlyDictionary<string, BetaGoogleManagedStorageRegionStatus> Status`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `class BetaGoogleManagedStorageRegionNotConfigured`

          No bucket is set for this region.

          - `JsonElement Type = "not_configured"`

          - `required BetaGoogleManagedBucketReference? EffectiveBucket`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

            - `required string BucketName`

              The bucket's Cloud Storage name.

            - `required string ProjectNumber`

              The number of the Google Cloud project that holds the bucket, in decimal.

        - `class BetaGoogleManagedStorageRegionPending`

          The region is verifying the configured bucket.

          - `JsonElement Type = "pending"`

          - `required BetaGoogleManagedBucketReference? EffectiveBucket`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `required IReadOnlyList<BetaGoogleManagedStorageFailedCheck> FailedChecks`

            The checks that the latest reported verification attempt failed. Empty when none has failed.

            - `required Check Check`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

              - `LabelMismatch("label_mismatch")`

              - `LocationMismatch("location_mismatch")`

              - `Encryption("encryption")`

              - `Versioning("versioning")`

              - `BucketSettings("bucket_settings")`

              - `LifecycleRules("lifecycle_rules")`

              - `DeletionPolicy("deletion_policy")`

              - `GrantMismatch("grant_mismatch")`

              - `KmsKeyRefused("kms_key_refused")`

              - `ProbeFailed("probe_failed")`

              - `ProjectNotVerified("project_not_verified")`

            - `required string Message`

              What failed and, where the end customer can fix it, what to change.

            - `required Role? Role`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

              - `Ingest("ingest")`

              - `Read("read")`

              - `Maintenance("maintenance")`

              - `MediaErasure("media_erasure")`

              - `Verify("verify")`

        - `class BetaGoogleManagedStorageRegionActive`

          The configured bucket passed verification, and the region applies it.

          - `JsonElement Type = "active"`

          - `required BetaGoogleManagedBucketReference? EffectiveBucket`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `required IReadOnlyList<BetaGoogleManagedStorageFailedCheck> FailedChecks`

            The checks that the latest reported daily verification failed. Empty when it passed.

            - `required Check Check`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `required string Message`

              What failed and, where the end customer can fix it, what to change.

            - `required Role? Role`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

          - `required DateTimeOffset ValidatedAt`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `class BetaGoogleManagedStorageRegionFailed`

          The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket.

          - `JsonElement Type = "failed"`

          - `required BetaGoogleManagedBucketReference? EffectiveBucket`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `required IReadOnlyList<BetaGoogleManagedStorageFailedCheck> FailedChecks`

            The checks that the last reported verification attempt failed.

            - `required Check Check`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `required string Message`

              What failed and, where the end customer can fix it, what to change.

            - `required Role? Role`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

        - `class BetaGoogleManagedStorageRegionSuspended`

          Anthropic has withdrawn or paused its approval of customer-owned storage for this profile, so the region does not apply the control.

          - `JsonElement Type = "suspended"`

          - `required BetaGoogleManagedBucketReference? EffectiveBucket`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

  - `required DateTimeOffset UpdatedAt`

    When an update last changed a control, or a region's status last changed, in RFC 3339 format. A region that starts or stops reading `suspended`, a change to `last_checked_at` alone, and the removal of a retired entry do not count.

    format: date-time

  - `required string UserProfileID`

    The ID of the user profile that these controls belong to (`uprof_...`).

#### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles.Providers.Google.DataControls;

DataControlRetrieveParams parameters = new()
{
    UserProfileID = "uprof_011CZkZCu8hGbp5mYRQgUmz9"
};

var betaGoogleManagedDataControls = await client.Beta.UserProfiles.Providers.Google.DataControls.Retrieve(parameters);

Console.WriteLine(betaGoogleManagedDataControls);
```

##### Response (200)

```json
{
  "bucket_label_value": "2f6d8c3a-91b4-4e57-8a0c-d5e1f7b3a924",
  "cmek": {
    "retired_keys": [
      {
        "expires_at": "2026-09-29T09:14:03Z",
        "external_key_id": "ekey_01SDCCSbTxrXDpWc1phhtcfK",
        "region": "us"
      }
    ],
    "type": "disabled"
  },
  "storage": {
    "retired_buckets": [],
    "type": "disabled"
  },
  "type": "google_managed_data_controls",
  "updated_at": "2026-08-30T09:14:03Z",
  "user_profile_id": "uprof_011CZkZCu8hGbp5mYRQgUmz9"
}
```

### Update Google-Managed Data Controls

`BetaGoogleManagedDataControls Beta.UserProfiles.Providers.Google.DataControls.Update(parameters, cancellationToken = default)`

**POST** `/v1/user_profiles/{user_profile_id}/providers/google/data_controls`

Turn a control on or off, or change the key or bucket set for a region. Controls and regions that you leave out stay as they are.

#### Parameters

- `DataControlUpdateParams parameters`

  - `required string userProfileID` (path parameter)

    The ID of the user profile whose Google-managed data controls to update (`uprof_...`).

  - `BetaGoogleManagedCmekControlParams cmek`

    The customer-managed encryption key control. Leave it out to keep the control as it is. Send `cmek`, `storage`, or both.

  - `BetaGoogleManagedStorageControlParams storage`

    The customer-owned storage control. Leave it out to keep the control as it is. Send `cmek`, `storage`, or both.

  - `IReadOnlyList<AnthropicBeta> betas` (header parameter)

    This endpoint is in beta: requests must send `google-managed-data-controls-2026-09-01` in this header.

    - `ComputerUse2024_10_22("computer-use-2024-10-22")`

    - `ComputerUse2025_01_24("computer-use-2025-01-24")`

    - `Output128k2025_02_19("output-128k-2025-02-19")`

    - `McpClient2025_04_04("mcp-client-2025-04-04")`

    - `McpClient2025_11_20("mcp-client-2025-11-20")`

    - `DevFullThinking2025_05_14("dev-full-thinking-2025-05-14")`

    - `InterleavedThinking2025_05_14("interleaved-thinking-2025-05-14")`

    - `CodeExecution2025_05_22("code-execution-2025-05-22")`

    - `Context1m2025_08_07("context-1m-2025-08-07")`

    - `ContextManagement2025_06_27("context-management-2025-06-27")`

    - `ModelContextWindowExceeded2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FastMode2026_02_01("fast-mode-2026-02-01")`

    - `Output300k2026_03_24("output-300k-2026-03-24")`

    - `UserProfiles2026_03_24("user-profiles-2026-03-24")`

    - `UserProfiles2026_08_18("user-profiles-2026-08-18")`

    - `UserProfiles2026_09_04("user-profiles-2026-09-04")`

    - `AdvisorTool2026_03_01("advisor-tool-2026-03-01")`

    - `ManagedAgents2026_04_01("managed-agents-2026-04-01")`

    - `Dreaming2026_04_21("dreaming-2026-04-21")`

    - `ThinkingTokenCount2026_05_13("thinking-token-count-2026-05-13")`

    - `ServerSideFallback2026_06_01("server-side-fallback-2026-06-01")`

    - `ServerSideFallback2026_07_01("server-side-fallback-2026-07-01")`

    - `FallbackCredit2026_06_01("fallback-credit-2026-06-01")`

    - `FallbackCredit2026_07_01("fallback-credit-2026-07-01")`

    - `AgentMemory2026_07_22("agent-memory-2026-07-22")`

    - `MidConversationToolChanges2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `Compact2026_01_12("compact-2026-01-12")`

    - `ComputerUse2025_11_24("computer-use-2025-11-24")`

    - `McpTunnels2026_06_22("mcp-tunnels-2026-06-22")`

    - `StructuredOutputs2025_11_13("structured-outputs-2025-11-13")`

    - `TaskBudgets2026_03_13("task-budgets-2026-03-13")`

    - `ThinkingDisplayUpdates2026_08_18("thinking-display-updates-2026-08-18")`

    - `MidConversationOutputConfig2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `ThinkingBindingControls2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MidConversationSystemClearAt2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `Compact2026_09_04("compact-2026-09-04")`

    - `InlineTools2026_09_15("inline-tools-2026-09-15")`

    - `McpClient2026_09_15("mcp-client-2026-09-15")`

    - `CEPlugins2026_09_01("ce-plugins-2026-09-01")`

    - `SpendLimitReads2026_09_26("spend-limit-reads-2026-09-26")`

    - `TelemetryDestinations2026_08_11("telemetry-destinations-2026-08-11")`

    - `Webhooks2026_10_07("webhooks-2026-10-07")`

    - `AdminUserSignOut2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MessageThreads2026_08_12("message-threads-2026-08-12")`

    - `AnalyticsUsageCost2026_08_24("analytics-usage-cost-2026-08-24")`

    - `ExperimentalClaudeTag2026_10_21("experimental-claude-tag-2026-10-21")`

    - `AdminIPAllowlist2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CEClaudeCodeManagedSettings2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CEConnectors2026_09_16("ce-connectors-2026-09-16")`

    - `CEProjectTags2026_10_09("ce-project-tags-2026-10-09")`

    - `Efs2026_10_01("efs-2026-10-01")`

    - `GoogleManagedDataControls2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PlatformEfsAttestation2026_11_05("platform-efs-attestation-2026-11-05")`

    - `UserProfilesBilling2026_10_01("user-profiles-billing-2026-10-01")`

    - `MessageBatches2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PromptCaching2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Pdfs2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenCounting2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TokenEfficientTools2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FilesApi2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `ExtendedCacheTtl2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `Skills2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CacheDiagnosis2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CEUserManagement2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `string workspaceID` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `class BetaGoogleManagedDataControls`

  A user profile's encryption key and storage bucket settings for Claude on Google Cloud's Agent Platform. Every user profile has one of these objects. You can read and update it, but not create or delete it. Keys and buckets are set for each region. A request's region depends on the Google endpoint it is sent to: `us` is the US multi-region endpoint and the regional endpoint of every location whose name starts with `us-`, `eu` is the EU multi-region endpoint and the regional endpoint of every location whose name starts with `europe-`, `sg` is the `asia-southeast1` regional endpoint, and `global` is the global endpoint, wherever Google serves the request. Anthropic may add regions.

  - `JsonElement Type = "google_managed_data_controls"`

    Object type. Always `google_managed_data_controls`.

  - `required string BucketLabelValue`

    The label value that every bucket set up for this profile must have. It never changes.

  - `required BetaGoogleManagedCmekControl Cmek`

    The customer-managed encryption key control: the key in the end customer's Google Cloud KMS that is set for each region.

    - `class BetaGoogleManagedCmekDisabled`

      The control is off and has no keys.

      - `JsonElement Type = "disabled"`

      - `required IReadOnlyList<BetaGoogleManagedRetiredKey> RetiredKeys`

        Keys that a region has retired, earliest `expires_at` first.

        - `required DateTimeOffset ExpiresAt`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `required string ExternalKeyID`

          The ID of the retired External Key (`ekey_...`).

        - `required string Region`

          The code of the region that retired the key.

    - `class BetaGoogleManagedCmekEnabled`

      The control is on and has a key for at least one region.

      - `JsonElement Type = "enabled"`

      - `required IReadOnlyDictionary<string, string> ExternalKeyIds`

        The ID of the External Key configured for each region (`ekey_...`), keyed by region code. A region with no key is left out.

      - `required IReadOnlyList<BetaGoogleManagedRetiredKey> RetiredKeys`

        Keys that a region has retired, earliest `expires_at` first.

        - `required DateTimeOffset ExpiresAt`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `required string ExternalKeyID`

          The ID of the retired External Key (`ekey_...`).

        - `required string Region`

          The code of the region that retired the key.

      - `required IReadOnlyDictionary<string, BetaGoogleManagedCmekRegionStatus> Status`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `class BetaGoogleManagedCmekRegionNotConfigured`

          No key is set for this region.

          - `JsonElement Type = "not_configured"`

          - `required string? EffectiveExternalKeyID`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

        - `class BetaGoogleManagedCmekRegionPending`

          The region is validating the configured key, or the key has passed validation and the region has not started to apply it.

          - `JsonElement Type = "pending"`

          - `required string? EffectiveExternalKeyID`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `required string? Error`

            Why the latest validation attempt failed. `null` when no attempt has failed.

        - `class BetaGoogleManagedCmekRegionActive`

          The configured key passed validation, and the region applies it.

          - `JsonElement Type = "active"`

          - `required string? EffectiveExternalKeyID`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `required string? Error`

            Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works.

          - `required DateTimeOffset? LastCheckedAt`

            When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report.

            format: date-time

          - `required DateTimeOffset ValidatedAt`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `class BetaGoogleManagedCmekRegionFailed`

          The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key.

          - `JsonElement Type = "failed"`

          - `required string? EffectiveExternalKeyID`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `required string Error`

            Why the region cannot use the configured key.

        - `class BetaGoogleManagedCmekRegionSuspended`

          Anthropic has withdrawn or paused its approval of customer-managed keys for this profile, so the region does not apply the control.

          - `JsonElement Type = "suspended"`

          - `required string? EffectiveExternalKeyID`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

  - `required BetaGoogleManagedStorageControl Storage`

    The customer-owned storage control: the end customer's Cloud Storage bucket that is set for each region.

    - `class BetaGoogleManagedStorageDisabled`

      The control is off and has no buckets.

      - `JsonElement Type = "disabled"`

      - `required IReadOnlyList<BetaGoogleManagedRetiredBucket> RetiredBuckets`

        Buckets that a region has retired, earliest `expires_at` first.

        - `required string BucketName`

          The bucket's Cloud Storage name.

        - `required DateTimeOffset ExpiresAt`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `required string ProjectNumber`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `required string Region`

          The code of the region that retired the bucket.

    - `class BetaGoogleManagedStorageEnabled`

      The control is on and has a bucket for at least one region.

      - `JsonElement Type = "enabled"`

      - `required IReadOnlyDictionary<string, BetaGoogleManagedStorageBucket> Buckets`

        The bucket configured for each region, keyed by region code. A region with no bucket is left out.

        - `required string BucketName`

          The bucket's Cloud Storage name.

        - `required string? KmsKeyName`

          The resource name of the Cloud KMS key that the bucket encrypts objects under by default. `null` until the region has confirmed the bucket, and when the bucket has no default key.

        - `required string? Location`

          The bucket's location, as Cloud Storage reports it. `null` until the region has confirmed the bucket.

        - `required string? ProjectID`

          The ID of the project that holds the bucket. `null` until the region has confirmed the bucket.

        - `required string ProjectNumber`

          The number of the Google Cloud project that holds the bucket, in decimal.

      - `required IReadOnlyList<BetaGoogleManagedRetiredBucket> RetiredBuckets`

        Buckets that a region has retired, earliest `expires_at` first.

        - `required string BucketName`

          The bucket's Cloud Storage name.

        - `required DateTimeOffset ExpiresAt`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `required string ProjectNumber`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `required string Region`

          The code of the region that retired the bucket.

      - `required IReadOnlyDictionary<string, BetaGoogleManagedStorageRegionStatus> Status`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `class BetaGoogleManagedStorageRegionNotConfigured`

          No bucket is set for this region.

          - `JsonElement Type = "not_configured"`

          - `required BetaGoogleManagedBucketReference? EffectiveBucket`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

            - `required string BucketName`

              The bucket's Cloud Storage name.

            - `required string ProjectNumber`

              The number of the Google Cloud project that holds the bucket, in decimal.

        - `class BetaGoogleManagedStorageRegionPending`

          The region is verifying the configured bucket.

          - `JsonElement Type = "pending"`

          - `required BetaGoogleManagedBucketReference? EffectiveBucket`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `required IReadOnlyList<BetaGoogleManagedStorageFailedCheck> FailedChecks`

            The checks that the latest reported verification attempt failed. Empty when none has failed.

            - `required Check Check`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

              - `LabelMismatch("label_mismatch")`

              - `LocationMismatch("location_mismatch")`

              - `Encryption("encryption")`

              - `Versioning("versioning")`

              - `BucketSettings("bucket_settings")`

              - `LifecycleRules("lifecycle_rules")`

              - `DeletionPolicy("deletion_policy")`

              - `GrantMismatch("grant_mismatch")`

              - `KmsKeyRefused("kms_key_refused")`

              - `ProbeFailed("probe_failed")`

              - `ProjectNotVerified("project_not_verified")`

            - `required string Message`

              What failed and, where the end customer can fix it, what to change.

            - `required Role? Role`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

              - `Ingest("ingest")`

              - `Read("read")`

              - `Maintenance("maintenance")`

              - `MediaErasure("media_erasure")`

              - `Verify("verify")`

        - `class BetaGoogleManagedStorageRegionActive`

          The configured bucket passed verification, and the region applies it.

          - `JsonElement Type = "active"`

          - `required BetaGoogleManagedBucketReference? EffectiveBucket`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `required IReadOnlyList<BetaGoogleManagedStorageFailedCheck> FailedChecks`

            The checks that the latest reported daily verification failed. Empty when it passed.

            - `required Check Check`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `required string Message`

              What failed and, where the end customer can fix it, what to change.

            - `required Role? Role`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

          - `required DateTimeOffset ValidatedAt`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `class BetaGoogleManagedStorageRegionFailed`

          The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket.

          - `JsonElement Type = "failed"`

          - `required BetaGoogleManagedBucketReference? EffectiveBucket`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `required IReadOnlyList<BetaGoogleManagedStorageFailedCheck> FailedChecks`

            The checks that the last reported verification attempt failed.

            - `required Check Check`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `required string Message`

              What failed and, where the end customer can fix it, what to change.

            - `required Role? Role`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

        - `class BetaGoogleManagedStorageRegionSuspended`

          Anthropic has withdrawn or paused its approval of customer-owned storage for this profile, so the region does not apply the control.

          - `JsonElement Type = "suspended"`

          - `required BetaGoogleManagedBucketReference? EffectiveBucket`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

  - `required DateTimeOffset UpdatedAt`

    When an update last changed a control, or a region's status last changed, in RFC 3339 format. A region that starts or stops reading `suspended`, a change to `last_checked_at` alone, and the removal of a retired entry do not count.

    format: date-time

  - `required string UserProfileID`

    The ID of the user profile that these controls belong to (`uprof_...`).

#### Example

```csharp
using System;
using Anthropic.Models.Beta.UserProfiles.Providers.Google.DataControls;

DataControlUpdateParams parameters = new()
{
    UserProfileID = "uprof_011CZkZCu8hGbp5mYRQgUmz9"
};

var betaGoogleManagedDataControls = await client.Beta.UserProfiles.Providers.Google.DataControls.Update(parameters);

Console.WriteLine(betaGoogleManagedDataControls);
```

##### Response (200)

```json
{
  "bucket_label_value": "2f6d8c3a-91b4-4e57-8a0c-d5e1f7b3a924",
  "cmek": {
    "retired_keys": [
      {
        "expires_at": "2026-09-29T09:14:03Z",
        "external_key_id": "ekey_01SDCCSbTxrXDpWc1phhtcfK",
        "region": "us"
      }
    ],
    "type": "disabled"
  },
  "storage": {
    "retired_buckets": [],
    "type": "disabled"
  },
  "type": "google_managed_data_controls",
  "updated_at": "2026-08-30T09:14:03Z",
  "user_profile_id": "uprof_011CZkZCu8hGbp5mYRQgUmz9"
}
```
