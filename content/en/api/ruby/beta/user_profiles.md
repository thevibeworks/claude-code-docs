---
title: User Profiles
url: https://platform.claude.com/docs/en/api/ruby/beta/user_profiles
---

# User Profiles

Register the end customers that your platform serves, so each request can name who it's for. To get started, see the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=ruby).

## Create User Profile

`beta.user_profiles.create(**kwargs) -> BetaUserProfile`

**POST** `/v1/user_profiles`

Register one of your end customers and get the ID to send on the requests you make for them.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=ruby#create-a-profile-for-each-end-customer) for what to send.

### Parameters

- `access_type: optional :application | :passthrough`

  How the platform uses the API for this entity. `application` (default): the profile represents an individual end-user of the platform's product. `passthrough`: the profile identifies a company the platform resells Claude access to.

  - `:application`

    The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

  - `:passthrough`

    The user profile represents a company that the platform resells Claude access to.

- `external_user_details: optional BetaUserProfileExternalUserDetailsParams`

  Details about the entity this profile represents, as the platform states them. Every field is optional. Not accepted under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which take the top-level `external_id` (and, under `user-profiles-2026-08-18`, `external_user_onboarded_at`) instead.

  - `account_status: optional :active | :suspended | :blocked | nil`

    The status of the entity's account on the platform: `active`, `suspended` or `blocked`.

    - `:active`

      The platform has neither restricted nor barred the account of the entity that the user profile represents.

    - `:suspended`

      The platform has restricted the account of the entity that the user profile represents and may restore it.

    - `:blocked`

      The platform has barred the account of the entity that the user profile represents.

  - `country: optional String | nil`

    The country of the entity (not of the platform), as the platform determines it: an ISO 3166-1 alpha-2 code in upper case, for example `US`. Only the form, two uppercase ASCII letters, is checked.

    pattern: ^[A-Z]{2}$

  - `email_hash: optional String | nil`

    A hash of the entity's email address, computed by the platform. Anthropic treats it as an opaque string and does not prescribe the hash function. 1 to 255 characters.

    minLength: 1, maxLength: 255

  - `entity_type: optional :individual | :business | :non_profit | :government | nil`

    What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`.

    - `:individual`

    - `:business`

    - `:non_profit`

    - `:government`

  - `name_hash: optional String | nil`

    A hash of the entity's name, computed by the platform. Anthropic treats it as an opaque string and does not prescribe the hash function. 1 to 255 characters.

    minLength: 1, maxLength: 255

  - `onboarded_at: optional Time`

    When the entity opened its account with the platform, in RFC 3339 format: for an `application` profile, when the end-user signed up; for a `passthrough` profile, when the company became the platform's customer. Must be a complete timestamp no more than 1 minute in the future.

    format: date-time

  - `reference_id: optional String | nil`

    The platform's own reference for the entity, for example the key of the end-user's row in the platform's database. Not interpreted by Anthropic and not enforced unique. 1 to 255 characters.

    minLength: 1, maxLength: 255

- `metadata: optional Hash[Symbol, String]`

  Free-form key-value data to attach to this user profile. Maximum 16 keys, with keys up to 64 characters and values up to 512 characters. Values must be non-empty strings.

- `name: optional String | nil`

  Optional for all profiles. Real-world name of the entity this profile represents (company or individual); for a company the platform resells Claude access to (`access_type` `passthrough`), that company's name where known. Maximum 255 characters.

  minLength: 1, maxLength: 255

- `policy_attestations: optional Hash[Symbol, BetaUserProfilePolicyAttestationParams | nil]`

  Policy attestations to record on the new profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. A key sent with `null` records nothing. Keys must be attestation keys that Anthropic has published; any other key is rejected. Needs the `platform-efs-attestation-2026-11-05` beta header, and only platforms that Anthropic has approved for this can send it.

  - `class BetaUserProfilePolicyAttestationListMatch`

    The platform found the end customer in a version of the attestation key's eligibility list.

    - `type: :list`

    - `eligibility_list_id: String`

      ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

  - `class BetaUserProfilePolicyAttestationDefinition`

    The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

    - `type: :policy`

- `betas: optional Array[AnthropicBeta]` (header parameter)

  Optional header to specify the beta version(s) you want to use.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaUserProfile`

  A record of an entity that the platform serves through the API, such as an end-user of the platform's product or a company that the platform resells Claude access to.

  A Messages, Message Batches or token counting request can send a profile's `id` in the `anthropic-user-profile-id` header to attribute the request to that entity.

  - `type: :user_profile`

    Object type. Always `user_profile`.

  - `id: String`

    Unique identifier for this user profile, prefixed `uprof_`.

  - `access_type: :application | :passthrough`

    How the platform uses the API for this entity: `application` (default) or `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.

    - `:application`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `:passthrough`

      The user profile represents a company that the platform resells Claude access to.

  - `created_at: Time`

    When this user profile was created, in RFC 3339 format.

    format: date-time

  - `enforcement_actions: Array[BetaUserProfileEnforcementAction]`

    The enforcement actions open on this profile; empty when none is open. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `class BetaUserProfileEnforcementActionRestriction`

      Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

      - `type: :restriction`

      - `id: String`

        The action's ID (`enac_...`), stable while the action is open.

      - `action: BetaUserProfileEnforcementActionNextStep | nil`

        The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

      - `expires_at: Time | nil`

        When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

        format: date-time

      - `opened_at: Time`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `reason: BetaUserProfileEnforcementActionReason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

        - `:unsupported_region`

        - `:fraud_or_abuse`

        - `:high_harm`

        - `:usage_policy_violation`

        - `:account_compromise`

        - `:unspecified`

    - `class BetaUserProfileEnforcementActionBan`

      Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

      - `type: :ban`

      - `id: String`

        The action's ID (`enac_...`), stable while the action is open.

      - `action: BetaUserProfileEnforcementActionNextStep | nil`

        Always `null`: the end user cannot clear a ban.

      - `expires_at: Time | nil`

        Always `null`: a ban has no end date.

        format: date-time

      - `opened_at: Time`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `reason: BetaUserProfileEnforcementActionReason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

  - `enforcement_status: BetaUserProfileEnforcementStatus`

    Anthropic's enforcement status of this profile, from its open enforcement actions and any identity check under review, by the first rule that applies: `banned` while any open action is a `ban`; `pending` while a restriction that an identity check can clear is open, the end user has submitted that check, Anthropic's review of it has not ended, and no open action's `reason` is `account_compromise`; `restricted` while any action is open; `unrestricted` while none is. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `:unrestricted`

    - `:pending`

    - `:restricted`

    - `:banned`

  - `external_user_details: BetaUserProfileExternalUserDetails`

    Details about the entity this profile represents, as the platform states them; not verified by Anthropic. Every field is present, `null` until the platform supplies a value. Absent under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as `external_user_onboarded_at`.

    - `account_status: :active | :suspended | :blocked | nil`

      The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

      - `:active`

        The platform has neither restricted nor barred the account of the entity that the user profile represents.

      - `:suspended`

        The platform has restricted the account of the entity that the user profile represents and may restore it.

      - `:blocked`

        The platform has barred the account of the entity that the user profile represents.

    - `country: String | nil`

      The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

    - `email_hash: String | nil`

      The platform-computed hash of the entity's email address. `null` until the platform supplies one.

    - `entity_type: :individual | :business | :non_profit | :government | nil`

      What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

      - `:individual`

      - `:business`

      - `:non_profit`

      - `:government`

    - `name_hash: String | nil`

      The platform-computed hash of the entity's name. `null` until the platform supplies one.

    - `onboarded_at: Time | nil`

      When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

      format: date-time

    - `reference_id: String | nil`

      The platform's own reference for the entity. `null` until the platform supplies one.

  - `metadata: Hash[Symbol, String]`

    Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

  - `name: String | nil`

    Real-world name of the entity this profile represents (company or individual). For a company the platform resells Claude access to (`access_type` `passthrough`) this is that company's name. `null` until the platform supplies one.

  - `policy_attestations: Hash[Symbol, BetaUserProfilePolicyAttestation]`

    Policy attestations recorded on this profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read these; without that header this can be `{}` whatever the profile holds.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `type: :list`

      - `eligibility_list_id: String`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `type: :policy`

    - `class BetaUserProfilePolicyAttestationUnspecified`

      The attestation was recorded without saying how it was established.

      - `type: :unspecified`

  - `programs: BetaUserProfilePrograms`

    The profile's standing in each Anthropic program, such as the Cyber Verification Program. Present when the request sends no user-profiles beta header; absent under the `user-profiles-2026-09-04` and earlier beta headers, which serve `trust_grants` instead.

    - `cyber: BetaUserProfileCyberProgram | nil`

      The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

      - `requirements: BetaUserProfileCyberRequirements | nil`

        What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

        - `data_retention: bool`

          Whether Anthropic must be able to retain the request's inference data.

        - `human_review: bool`

          Whether Anthropic personnel must be allowed to review the data retained from the request.

      - `status: BetaUserProfileProgramStatus`

        `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

        - `:active`

          The profile is in the program.

        - `:pending`

          The profile is not in the program yet, and something is still awaited.

        - `:rejected`

          The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

      - `tiers: Hash[Symbol, BetaUserProfileCyberTier]`

        The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

        - `status: :active | :inactive`

          `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

          - `:active`

          - `:inactive`

    - `efs: BetaUserProfileEfsProgram | nil`

      The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

      - `features: Hash[Symbol, BetaUserProfileEfsFeature]`

        The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

        - `status: :active | :inactive`

          `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

          - `:active`

          - `:inactive`

      - `status: BetaUserProfileProgramStatus`

        Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

  - `updated_at: Time`

    When this user profile was last modified, in RFC 3339 format. It normally also updates shortly after Anthropic gives the profile an approval or withdraws one. Other changes to the statuses that Anthropic reports do not always update it, so read the status itself rather than watching this timestamp.

    format: date-time

### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

beta_user_profile = anthropic.beta.user_profiles.create

puts(beta_user_profile)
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

`beta.user_profiles.list(**kwargs) -> PageCursor<BetaUserProfile>`

**GET** `/v1/user_profiles`

List the user profiles in your organization, newest first by default.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=ruby) for how to set up and manage profiles.

### Parameters

- `enforcement_status: optional Array[BetaUserProfileEnforcementStatus]` (query parameter)

  Return only the user profiles whose `enforcement_status` is one of these values: `unrestricted`, `pending`, `restricted` or `banned`. Repeat the parameter to match any of several. With it set, a page may hold fewer than `limit` profiles, or none, and still carry a `next_page`: the service examines a bounded number of profiles per request, and only a null `next_page` means the listing is complete. Rejected with `invalid_request_error` under the `user-profiles-2026-09-04` and earlier beta headers. Fails with `overloaded_error` when a profile's enforcement actions cannot be read for the moment.

  - `:unrestricted`

  - `:pending`

  - `:restricted`

  - `:banned`

- `limit: optional Integer` (query parameter)

  The maximum number of user profiles to return, from 1 to 100. Defaults to 20.

  format: int32

- `order: optional :asc | :desc` (query parameter)

  The sort direction, applied to the field that `order_by` selects. Defaults to `desc`.

  - `:asc`

    Oldest first when `order_by` is `created_at`, or names in ascending order when `order_by` is `name`.

  - `:desc`

    Newest first when `order_by` is `created_at`, or names in descending order when `order_by` is `name`. This is the default.

- `order_by: optional :created_at | :name` (query parameter)

  The field to sort user profiles by, in the direction that `order` sets. Defaults to `created_at`.

  - `:created_at`

    Sort by when each user profile was created. This is the default.

  - `:name`

    Sort by `name`, ignoring the case of ASCII letters. Profiles without a name come last in either direction.

- `page: optional String` (query parameter)

  The cursor for the page to return, taken from `next_page` in a previous response.

  Leave it out to get the first page.

- `betas: optional Array[AnthropicBeta]` (header parameter)

  Optional header to specify the beta version(s) you want to use.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaUserProfile`

  A record of an entity that the platform serves through the API, such as an end-user of the platform's product or a company that the platform resells Claude access to.

  A Messages, Message Batches or token counting request can send a profile's `id` in the `anthropic-user-profile-id` header to attribute the request to that entity.

  - `type: :user_profile`

    Object type. Always `user_profile`.

  - `id: String`

    Unique identifier for this user profile, prefixed `uprof_`.

  - `access_type: :application | :passthrough`

    How the platform uses the API for this entity: `application` (default) or `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.

    - `:application`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `:passthrough`

      The user profile represents a company that the platform resells Claude access to.

  - `created_at: Time`

    When this user profile was created, in RFC 3339 format.

    format: date-time

  - `enforcement_actions: Array[BetaUserProfileEnforcementAction]`

    The enforcement actions open on this profile; empty when none is open. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `class BetaUserProfileEnforcementActionRestriction`

      Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

      - `type: :restriction`

      - `id: String`

        The action's ID (`enac_...`), stable while the action is open.

      - `action: BetaUserProfileEnforcementActionNextStep | nil`

        The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

      - `expires_at: Time | nil`

        When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

        format: date-time

      - `opened_at: Time`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `reason: BetaUserProfileEnforcementActionReason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

        - `:unsupported_region`

        - `:fraud_or_abuse`

        - `:high_harm`

        - `:usage_policy_violation`

        - `:account_compromise`

        - `:unspecified`

    - `class BetaUserProfileEnforcementActionBan`

      Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

      - `type: :ban`

      - `id: String`

        The action's ID (`enac_...`), stable while the action is open.

      - `action: BetaUserProfileEnforcementActionNextStep | nil`

        Always `null`: the end user cannot clear a ban.

      - `expires_at: Time | nil`

        Always `null`: a ban has no end date.

        format: date-time

      - `opened_at: Time`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `reason: BetaUserProfileEnforcementActionReason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

  - `enforcement_status: BetaUserProfileEnforcementStatus`

    Anthropic's enforcement status of this profile, from its open enforcement actions and any identity check under review, by the first rule that applies: `banned` while any open action is a `ban`; `pending` while a restriction that an identity check can clear is open, the end user has submitted that check, Anthropic's review of it has not ended, and no open action's `reason` is `account_compromise`; `restricted` while any action is open; `unrestricted` while none is. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `:unrestricted`

    - `:pending`

    - `:restricted`

    - `:banned`

  - `external_user_details: BetaUserProfileExternalUserDetails`

    Details about the entity this profile represents, as the platform states them; not verified by Anthropic. Every field is present, `null` until the platform supplies a value. Absent under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as `external_user_onboarded_at`.

    - `account_status: :active | :suspended | :blocked | nil`

      The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

      - `:active`

        The platform has neither restricted nor barred the account of the entity that the user profile represents.

      - `:suspended`

        The platform has restricted the account of the entity that the user profile represents and may restore it.

      - `:blocked`

        The platform has barred the account of the entity that the user profile represents.

    - `country: String | nil`

      The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

    - `email_hash: String | nil`

      The platform-computed hash of the entity's email address. `null` until the platform supplies one.

    - `entity_type: :individual | :business | :non_profit | :government | nil`

      What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

      - `:individual`

      - `:business`

      - `:non_profit`

      - `:government`

    - `name_hash: String | nil`

      The platform-computed hash of the entity's name. `null` until the platform supplies one.

    - `onboarded_at: Time | nil`

      When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

      format: date-time

    - `reference_id: String | nil`

      The platform's own reference for the entity. `null` until the platform supplies one.

  - `metadata: Hash[Symbol, String]`

    Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

  - `name: String | nil`

    Real-world name of the entity this profile represents (company or individual). For a company the platform resells Claude access to (`access_type` `passthrough`) this is that company's name. `null` until the platform supplies one.

  - `policy_attestations: Hash[Symbol, BetaUserProfilePolicyAttestation]`

    Policy attestations recorded on this profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read these; without that header this can be `{}` whatever the profile holds.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `type: :list`

      - `eligibility_list_id: String`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `type: :policy`

    - `class BetaUserProfilePolicyAttestationUnspecified`

      The attestation was recorded without saying how it was established.

      - `type: :unspecified`

  - `programs: BetaUserProfilePrograms`

    The profile's standing in each Anthropic program, such as the Cyber Verification Program. Present when the request sends no user-profiles beta header; absent under the `user-profiles-2026-09-04` and earlier beta headers, which serve `trust_grants` instead.

    - `cyber: BetaUserProfileCyberProgram | nil`

      The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

      - `requirements: BetaUserProfileCyberRequirements | nil`

        What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

        - `data_retention: bool`

          Whether Anthropic must be able to retain the request's inference data.

        - `human_review: bool`

          Whether Anthropic personnel must be allowed to review the data retained from the request.

      - `status: BetaUserProfileProgramStatus`

        `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

        - `:active`

          The profile is in the program.

        - `:pending`

          The profile is not in the program yet, and something is still awaited.

        - `:rejected`

          The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

      - `tiers: Hash[Symbol, BetaUserProfileCyberTier]`

        The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

        - `status: :active | :inactive`

          `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

          - `:active`

          - `:inactive`

    - `efs: BetaUserProfileEfsProgram | nil`

      The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

      - `features: Hash[Symbol, BetaUserProfileEfsFeature]`

        The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

        - `status: :active | :inactive`

          `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

          - `:active`

          - `:inactive`

      - `status: BetaUserProfileProgramStatus`

        Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

  - `updated_at: Time`

    When this user profile was last modified, in RFC 3339 format. It normally also updates shortly after Anthropic gives the profile an approval or withdraws one. Other changes to the statuses that Anthropic reports do not always update it, so read the status itself rather than watching this timestamp.

    format: date-time

### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

page = anthropic.beta.user_profiles.list

puts(page)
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

`beta.user_profiles.retrieve(user_profile_id, **kwargs) -> BetaUserProfile`

**GET** `/v1/user_profiles/{user_profile_id}`

Get a user profile by ID to check the details stored for it.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=ruby) for how to set up and manage profiles.

### Parameters

- `user_profile_id: String` (path parameter)

  The ID of the user profile to get (`uprof_...`).

- `betas: optional Array[AnthropicBeta]` (header parameter)

  Optional header to specify the beta version(s) you want to use.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaUserProfile`

  A record of an entity that the platform serves through the API, such as an end-user of the platform's product or a company that the platform resells Claude access to.

  A Messages, Message Batches or token counting request can send a profile's `id` in the `anthropic-user-profile-id` header to attribute the request to that entity.

  - `type: :user_profile`

    Object type. Always `user_profile`.

  - `id: String`

    Unique identifier for this user profile, prefixed `uprof_`.

  - `access_type: :application | :passthrough`

    How the platform uses the API for this entity: `application` (default) or `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.

    - `:application`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `:passthrough`

      The user profile represents a company that the platform resells Claude access to.

  - `created_at: Time`

    When this user profile was created, in RFC 3339 format.

    format: date-time

  - `enforcement_actions: Array[BetaUserProfileEnforcementAction]`

    The enforcement actions open on this profile; empty when none is open. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `class BetaUserProfileEnforcementActionRestriction`

      Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

      - `type: :restriction`

      - `id: String`

        The action's ID (`enac_...`), stable while the action is open.

      - `action: BetaUserProfileEnforcementActionNextStep | nil`

        The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

      - `expires_at: Time | nil`

        When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

        format: date-time

      - `opened_at: Time`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `reason: BetaUserProfileEnforcementActionReason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

        - `:unsupported_region`

        - `:fraud_or_abuse`

        - `:high_harm`

        - `:usage_policy_violation`

        - `:account_compromise`

        - `:unspecified`

    - `class BetaUserProfileEnforcementActionBan`

      Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

      - `type: :ban`

      - `id: String`

        The action's ID (`enac_...`), stable while the action is open.

      - `action: BetaUserProfileEnforcementActionNextStep | nil`

        Always `null`: the end user cannot clear a ban.

      - `expires_at: Time | nil`

        Always `null`: a ban has no end date.

        format: date-time

      - `opened_at: Time`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `reason: BetaUserProfileEnforcementActionReason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

  - `enforcement_status: BetaUserProfileEnforcementStatus`

    Anthropic's enforcement status of this profile, from its open enforcement actions and any identity check under review, by the first rule that applies: `banned` while any open action is a `ban`; `pending` while a restriction that an identity check can clear is open, the end user has submitted that check, Anthropic's review of it has not ended, and no open action's `reason` is `account_compromise`; `restricted` while any action is open; `unrestricted` while none is. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `:unrestricted`

    - `:pending`

    - `:restricted`

    - `:banned`

  - `external_user_details: BetaUserProfileExternalUserDetails`

    Details about the entity this profile represents, as the platform states them; not verified by Anthropic. Every field is present, `null` until the platform supplies a value. Absent under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as `external_user_onboarded_at`.

    - `account_status: :active | :suspended | :blocked | nil`

      The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

      - `:active`

        The platform has neither restricted nor barred the account of the entity that the user profile represents.

      - `:suspended`

        The platform has restricted the account of the entity that the user profile represents and may restore it.

      - `:blocked`

        The platform has barred the account of the entity that the user profile represents.

    - `country: String | nil`

      The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

    - `email_hash: String | nil`

      The platform-computed hash of the entity's email address. `null` until the platform supplies one.

    - `entity_type: :individual | :business | :non_profit | :government | nil`

      What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

      - `:individual`

      - `:business`

      - `:non_profit`

      - `:government`

    - `name_hash: String | nil`

      The platform-computed hash of the entity's name. `null` until the platform supplies one.

    - `onboarded_at: Time | nil`

      When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

      format: date-time

    - `reference_id: String | nil`

      The platform's own reference for the entity. `null` until the platform supplies one.

  - `metadata: Hash[Symbol, String]`

    Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

  - `name: String | nil`

    Real-world name of the entity this profile represents (company or individual). For a company the platform resells Claude access to (`access_type` `passthrough`) this is that company's name. `null` until the platform supplies one.

  - `policy_attestations: Hash[Symbol, BetaUserProfilePolicyAttestation]`

    Policy attestations recorded on this profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read these; without that header this can be `{}` whatever the profile holds.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `type: :list`

      - `eligibility_list_id: String`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `type: :policy`

    - `class BetaUserProfilePolicyAttestationUnspecified`

      The attestation was recorded without saying how it was established.

      - `type: :unspecified`

  - `programs: BetaUserProfilePrograms`

    The profile's standing in each Anthropic program, such as the Cyber Verification Program. Present when the request sends no user-profiles beta header; absent under the `user-profiles-2026-09-04` and earlier beta headers, which serve `trust_grants` instead.

    - `cyber: BetaUserProfileCyberProgram | nil`

      The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

      - `requirements: BetaUserProfileCyberRequirements | nil`

        What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

        - `data_retention: bool`

          Whether Anthropic must be able to retain the request's inference data.

        - `human_review: bool`

          Whether Anthropic personnel must be allowed to review the data retained from the request.

      - `status: BetaUserProfileProgramStatus`

        `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

        - `:active`

          The profile is in the program.

        - `:pending`

          The profile is not in the program yet, and something is still awaited.

        - `:rejected`

          The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

      - `tiers: Hash[Symbol, BetaUserProfileCyberTier]`

        The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

        - `status: :active | :inactive`

          `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

          - `:active`

          - `:inactive`

    - `efs: BetaUserProfileEfsProgram | nil`

      The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

      - `features: Hash[Symbol, BetaUserProfileEfsFeature]`

        The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

        - `status: :active | :inactive`

          `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

          - `:active`

          - `:inactive`

      - `status: BetaUserProfileProgramStatus`

        Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

  - `updated_at: Time`

    When this user profile was last modified, in RFC 3339 format. It normally also updates shortly after Anthropic gives the profile an approval or withdraws one. Other changes to the statuses that Anthropic reports do not always update it, so read the status itself rather than watching this timestamp.

    format: date-time

### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

beta_user_profile = anthropic.beta.user_profiles.retrieve("uprof_011CZkZCu8hGbp5mYRQgUmz9")

puts(beta_user_profile)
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

`beta.user_profiles.update(user_profile_id, **kwargs) -> BetaUserProfile`

**POST** `/v1/user_profiles/{user_profile_id}`

Change the details of a user profile, leaving the fields that you don't send as they are.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=ruby#update-a-profile) for how each field is updated.

### Parameters

- `user_profile_id: String` (path parameter)

  The ID of the user profile to update (`uprof_...`).

- `access_type: optional :application | :passthrough | nil`

  If present, replaces the stored access type. Omit to leave unchanged.

  - `:application`

    The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

  - `:passthrough`

    The user profile represents a company that the platform resells Claude access to.

- `external_user_details: optional BetaUserProfileExternalUserDetailsParams`

  Details about the entity this profile represents, as the platform states them. Each field sent replaces the stored value; omit a field to leave it unchanged. Once set, a value cannot be cleared and `null` is rejected. Not accepted under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers.

  - `account_status: optional :active | :suspended | :blocked | nil`

    The status of the entity's account on the platform: `active`, `suspended` or `blocked`.

    - `:active`

      The platform has neither restricted nor barred the account of the entity that the user profile represents.

    - `:suspended`

      The platform has restricted the account of the entity that the user profile represents and may restore it.

    - `:blocked`

      The platform has barred the account of the entity that the user profile represents.

  - `country: optional String | nil`

    The country of the entity (not of the platform), as the platform determines it: an ISO 3166-1 alpha-2 code in upper case, for example `US`. Only the form, two uppercase ASCII letters, is checked.

    pattern: ^[A-Z]{2}$

  - `email_hash: optional String | nil`

    A hash of the entity's email address, computed by the platform. Anthropic treats it as an opaque string and does not prescribe the hash function. 1 to 255 characters.

    minLength: 1, maxLength: 255

  - `entity_type: optional :individual | :business | :non_profit | :government | nil`

    What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`.

    - `:individual`

    - `:business`

    - `:non_profit`

    - `:government`

  - `name_hash: optional String | nil`

    A hash of the entity's name, computed by the platform. Anthropic treats it as an opaque string and does not prescribe the hash function. 1 to 255 characters.

    minLength: 1, maxLength: 255

  - `onboarded_at: optional Time`

    When the entity opened its account with the platform, in RFC 3339 format: for an `application` profile, when the end-user signed up; for a `passthrough` profile, when the company became the platform's customer. Must be a complete timestamp no more than 1 minute in the future.

    format: date-time

  - `reference_id: optional String | nil`

    The platform's own reference for the entity, for example the key of the end-user's row in the platform's database. Not interpreted by Anthropic and not enforced unique. 1 to 255 characters.

    minLength: 1, maxLength: 255

- `metadata: optional Hash[Symbol, String]`

  Key-value pairs to merge into the stored metadata. Keys provided overwrite existing values. To remove a key, set its value to an empty string. Keys not provided are left unchanged. Maximum 16 keys, with keys up to 64 characters and values up to 512 characters.

- `name: optional String | nil`

  If present, replaces the stored name. Omit to leave unchanged. Maximum 255 characters.

  minLength: 1, maxLength: 255

- `policy_attestations: optional Hash[Symbol, BetaUserProfilePolicyAttestationParams | nil]`

  Policy attestations to merge into the stored set, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation, and replaces the stored value whole. A key sent with `null` is withdrawn. Keys not provided are left unchanged. Keys must be attestation keys that Anthropic has published; any other key is rejected. Needs the `platform-efs-attestation-2026-11-05` beta header, and only platforms that Anthropic has approved for this can send it.

  - `class BetaUserProfilePolicyAttestationListMatch`

    The platform found the end customer in a version of the attestation key's eligibility list.

    - `type: :list`

    - `eligibility_list_id: String`

      ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

  - `class BetaUserProfilePolicyAttestationDefinition`

    The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

    - `type: :policy`

- `betas: optional Array[AnthropicBeta]` (header parameter)

  Optional header to specify the beta version(s) you want to use.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaUserProfile`

  A record of an entity that the platform serves through the API, such as an end-user of the platform's product or a company that the platform resells Claude access to.

  A Messages, Message Batches or token counting request can send a profile's `id` in the `anthropic-user-profile-id` header to attribute the request to that entity.

  - `type: :user_profile`

    Object type. Always `user_profile`.

  - `id: String`

    Unique identifier for this user profile, prefixed `uprof_`.

  - `access_type: :application | :passthrough`

    How the platform uses the API for this entity: `application` (default) or `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.

    - `:application`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `:passthrough`

      The user profile represents a company that the platform resells Claude access to.

  - `created_at: Time`

    When this user profile was created, in RFC 3339 format.

    format: date-time

  - `enforcement_actions: Array[BetaUserProfileEnforcementAction]`

    The enforcement actions open on this profile; empty when none is open. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `class BetaUserProfileEnforcementActionRestriction`

      Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

      - `type: :restriction`

      - `id: String`

        The action's ID (`enac_...`), stable while the action is open.

      - `action: BetaUserProfileEnforcementActionNextStep | nil`

        The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

      - `expires_at: Time | nil`

        When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

        format: date-time

      - `opened_at: Time`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `reason: BetaUserProfileEnforcementActionReason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

        - `:unsupported_region`

        - `:fraud_or_abuse`

        - `:high_harm`

        - `:usage_policy_violation`

        - `:account_compromise`

        - `:unspecified`

    - `class BetaUserProfileEnforcementActionBan`

      Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

      - `type: :ban`

      - `id: String`

        The action's ID (`enac_...`), stable while the action is open.

      - `action: BetaUserProfileEnforcementActionNextStep | nil`

        Always `null`: the end user cannot clear a ban.

      - `expires_at: Time | nil`

        Always `null`: a ban has no end date.

        format: date-time

      - `opened_at: Time`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `reason: BetaUserProfileEnforcementActionReason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

  - `enforcement_status: BetaUserProfileEnforcementStatus`

    Anthropic's enforcement status of this profile, from its open enforcement actions and any identity check under review, by the first rule that applies: `banned` while any open action is a `ban`; `pending` while a restriction that an identity check can clear is open, the end user has submitted that check, Anthropic's review of it has not ended, and no open action's `reason` is `account_compromise`; `restricted` while any action is open; `unrestricted` while none is. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `:unrestricted`

    - `:pending`

    - `:restricted`

    - `:banned`

  - `external_user_details: BetaUserProfileExternalUserDetails`

    Details about the entity this profile represents, as the platform states them; not verified by Anthropic. Every field is present, `null` until the platform supplies a value. Absent under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as `external_user_onboarded_at`.

    - `account_status: :active | :suspended | :blocked | nil`

      The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

      - `:active`

        The platform has neither restricted nor barred the account of the entity that the user profile represents.

      - `:suspended`

        The platform has restricted the account of the entity that the user profile represents and may restore it.

      - `:blocked`

        The platform has barred the account of the entity that the user profile represents.

    - `country: String | nil`

      The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

    - `email_hash: String | nil`

      The platform-computed hash of the entity's email address. `null` until the platform supplies one.

    - `entity_type: :individual | :business | :non_profit | :government | nil`

      What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

      - `:individual`

      - `:business`

      - `:non_profit`

      - `:government`

    - `name_hash: String | nil`

      The platform-computed hash of the entity's name. `null` until the platform supplies one.

    - `onboarded_at: Time | nil`

      When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

      format: date-time

    - `reference_id: String | nil`

      The platform's own reference for the entity. `null` until the platform supplies one.

  - `metadata: Hash[Symbol, String]`

    Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

  - `name: String | nil`

    Real-world name of the entity this profile represents (company or individual). For a company the platform resells Claude access to (`access_type` `passthrough`) this is that company's name. `null` until the platform supplies one.

  - `policy_attestations: Hash[Symbol, BetaUserProfilePolicyAttestation]`

    Policy attestations recorded on this profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read these; without that header this can be `{}` whatever the profile holds.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `type: :list`

      - `eligibility_list_id: String`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `type: :policy`

    - `class BetaUserProfilePolicyAttestationUnspecified`

      The attestation was recorded without saying how it was established.

      - `type: :unspecified`

  - `programs: BetaUserProfilePrograms`

    The profile's standing in each Anthropic program, such as the Cyber Verification Program. Present when the request sends no user-profiles beta header; absent under the `user-profiles-2026-09-04` and earlier beta headers, which serve `trust_grants` instead.

    - `cyber: BetaUserProfileCyberProgram | nil`

      The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

      - `requirements: BetaUserProfileCyberRequirements | nil`

        What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

        - `data_retention: bool`

          Whether Anthropic must be able to retain the request's inference data.

        - `human_review: bool`

          Whether Anthropic personnel must be allowed to review the data retained from the request.

      - `status: BetaUserProfileProgramStatus`

        `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

        - `:active`

          The profile is in the program.

        - `:pending`

          The profile is not in the program yet, and something is still awaited.

        - `:rejected`

          The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

      - `tiers: Hash[Symbol, BetaUserProfileCyberTier]`

        The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

        - `status: :active | :inactive`

          `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

          - `:active`

          - `:inactive`

    - `efs: BetaUserProfileEfsProgram | nil`

      The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

      - `features: Hash[Symbol, BetaUserProfileEfsFeature]`

        The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

        - `status: :active | :inactive`

          `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

          - `:active`

          - `:inactive`

      - `status: BetaUserProfileProgramStatus`

        Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

  - `updated_at: Time`

    When this user profile was last modified, in RFC 3339 format. It normally also updates shortly after Anthropic gives the profile an approval or withdraws one. Other changes to the statuses that Anthropic reports do not always update it, so read the status itself rather than watching this timestamp.

    format: date-time

### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

beta_user_profile = anthropic.beta.user_profiles.update("uprof_011CZkZCu8hGbp5mYRQgUmz9")

puts(beta_user_profile)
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

`beta.user_profiles.delete(user_profile_id, **kwargs) -> BetaDeletedUserProfile`

**DELETE** `/v1/user_profiles/{user_profile_id}`

Delete a user profile, for example when the end customer closes their account.

Stop sending the profile's ID first. See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=ruby#delete-a-profile) for what happens after a delete.

### Parameters

- `user_profile_id: String` (path parameter)

  The ID of the user profile to delete (`uprof_...`).

- `betas: optional Array[AnthropicBeta]` (header parameter)

  Optional header to specify the beta version(s) you want to use.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaDeletedUserProfile`

  - `type: :user_profile_deleted`

    Object type. Always `user_profile_deleted`.

  - `id: String`

    Identifier of the deleted user profile, prefixed `uprof_`.

### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

beta_deleted_user_profile = anthropic.beta.user_profiles.delete("uprof_011CZkZCu8hGbp5mYRQgUmz9")

puts(beta_deleted_user_profile)
```

#### Response (200)

```json
{
  "id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  "type": "user_profile_deleted"
}
```

## Create Enrollment URL

`beta.user_profiles.create_enrollment_url(user_profile_id, **kwargs) -> BetaUserProfileEnrollmentURL`

**POST** `/v1/user_profiles/{user_profile_id}/enrollment_url`

Create a link that sends the profile's end customer to the Verification Portal from Claude Platform on AWS.

On the Claude API, create an action URL instead. See [Send an end customer a link to the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal?sdk_languages=ruby) for when to create the link and what the end customer sees.

### Parameters

- `user_profile_id: String` (path parameter)

  The ID of the user profile to create an enrollment URL for (`uprof_...`).

- `betas: optional Array[AnthropicBeta]` (header parameter)

  Optional header to specify the beta version(s) you want to use.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaUserProfileEnrollmentURL`

  A URL to give to the entity that a user profile represents, so that the entity can enroll in a program.

  - `type: :enrollment_url`

    Object type. Always `enrollment_url`.

  - `expires_at: Time`

    When this enrollment URL expires, in RFC 3339 format.

    format: date-time

  - `url: String`

    Enrollment URL to send to the end user. Valid until `expires_at`.

### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

beta_user_profile_enrollment_url = anthropic.beta.user_profiles.create_enrollment_url("uprof_011CZkZCu8hGbp5mYRQgUmz9")

puts(beta_user_profile_enrollment_url)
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

  - `type: :user_profile_deleted`

    Object type. Always `user_profile_deleted`.

  - `id: String`

    Identifier of the deleted user profile, prefixed `uprof_`.

### Beta User Profile

- `class BetaUserProfile`

  A record of an entity that the platform serves through the API, such as an end-user of the platform's product or a company that the platform resells Claude access to.

  A Messages, Message Batches or token counting request can send a profile's `id` in the `anthropic-user-profile-id` header to attribute the request to that entity.

  - `type: :user_profile`

    Object type. Always `user_profile`.

  - `id: String`

    Unique identifier for this user profile, prefixed `uprof_`.

  - `access_type: :application | :passthrough`

    How the platform uses the API for this entity: `application` (default) or `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.

    - `:application`

      The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.

    - `:passthrough`

      The user profile represents a company that the platform resells Claude access to.

  - `created_at: Time`

    When this user profile was created, in RFC 3339 format.

    format: date-time

  - `enforcement_actions: Array[BetaUserProfileEnforcementAction]`

    The enforcement actions open on this profile; empty when none is open. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `class BetaUserProfileEnforcementActionRestriction`

      Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

      - `type: :restriction`

      - `id: String`

        The action's ID (`enac_...`), stable while the action is open.

      - `action: BetaUserProfileEnforcementActionNextStep | nil`

        The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

      - `expires_at: Time | nil`

        When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

        format: date-time

      - `opened_at: Time`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `reason: BetaUserProfileEnforcementActionReason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

        - `:unsupported_region`

        - `:fraud_or_abuse`

        - `:high_harm`

        - `:usage_policy_violation`

        - `:account_compromise`

        - `:unspecified`

    - `class BetaUserProfileEnforcementActionBan`

      Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

      - `type: :ban`

      - `id: String`

        The action's ID (`enac_...`), stable while the action is open.

      - `action: BetaUserProfileEnforcementActionNextStep | nil`

        Always `null`: the end user cannot clear a ban.

      - `expires_at: Time | nil`

        Always `null`: a ban has no end date.

        format: date-time

      - `opened_at: Time`

        When Anthropic opened the action, in RFC 3339 format.

        format: date-time

      - `reason: BetaUserProfileEnforcementActionReason`

        Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

  - `enforcement_status: BetaUserProfileEnforcementStatus`

    Anthropic's enforcement status of this profile, from its open enforcement actions and any identity check under review, by the first rule that applies: `banned` while any open action is a `ban`; `pending` while a restriction that an identity check can clear is open, the end user has submitted that check, Anthropic's review of it has not ended, and no open action's `reason` is `account_compromise`; `restricted` while any action is open; `unrestricted` while none is. Absent under the `user-profiles-2026-09-04` and earlier beta headers.

    - `:unrestricted`

    - `:pending`

    - `:restricted`

    - `:banned`

  - `external_user_details: BetaUserProfileExternalUserDetails`

    Details about the entity this profile represents, as the platform states them; not verified by Anthropic. Every field is present, `null` until the platform supplies a value. Absent under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as `external_user_onboarded_at`.

    - `account_status: :active | :suspended | :blocked | nil`

      The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

      - `:active`

        The platform has neither restricted nor barred the account of the entity that the user profile represents.

      - `:suspended`

        The platform has restricted the account of the entity that the user profile represents and may restore it.

      - `:blocked`

        The platform has barred the account of the entity that the user profile represents.

    - `country: String | nil`

      The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

    - `email_hash: String | nil`

      The platform-computed hash of the entity's email address. `null` until the platform supplies one.

    - `entity_type: :individual | :business | :non_profit | :government | nil`

      What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

      - `:individual`

      - `:business`

      - `:non_profit`

      - `:government`

    - `name_hash: String | nil`

      The platform-computed hash of the entity's name. `null` until the platform supplies one.

    - `onboarded_at: Time | nil`

      When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

      format: date-time

    - `reference_id: String | nil`

      The platform's own reference for the entity. `null` until the platform supplies one.

  - `metadata: Hash[Symbol, String]`

    Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars.

  - `name: String | nil`

    Real-world name of the entity this profile represents (company or individual). For a company the platform resells Claude access to (`access_type` `passthrough`) this is that company's name. `null` until the platform supplies one.

  - `policy_attestations: Hash[Symbol, BetaUserProfilePolicyAttestation]`

    Policy attestations recorded on this profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read these; without that header this can be `{}` whatever the profile holds.

    - `class BetaUserProfilePolicyAttestationListMatch`

      The platform found the end customer in a version of the attestation key's eligibility list.

      - `type: :list`

      - `eligibility_list_id: String`

        ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

    - `class BetaUserProfilePolicyAttestationDefinition`

      The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

      - `type: :policy`

    - `class BetaUserProfilePolicyAttestationUnspecified`

      The attestation was recorded without saying how it was established.

      - `type: :unspecified`

  - `programs: BetaUserProfilePrograms`

    The profile's standing in each Anthropic program, such as the Cyber Verification Program. Present when the request sends no user-profiles beta header; absent under the `user-profiles-2026-09-04` and earlier beta headers, which serve `trust_grants` instead.

    - `cyber: BetaUserProfileCyberProgram | nil`

      The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

      - `requirements: BetaUserProfileCyberRequirements | nil`

        What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

        - `data_retention: bool`

          Whether Anthropic must be able to retain the request's inference data.

        - `human_review: bool`

          Whether Anthropic personnel must be allowed to review the data retained from the request.

      - `status: BetaUserProfileProgramStatus`

        `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

        - `:active`

          The profile is in the program.

        - `:pending`

          The profile is not in the program yet, and something is still awaited.

        - `:rejected`

          The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

      - `tiers: Hash[Symbol, BetaUserProfileCyberTier]`

        The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

        - `status: :active | :inactive`

          `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

          - `:active`

          - `:inactive`

    - `efs: BetaUserProfileEfsProgram | nil`

      The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

      - `features: Hash[Symbol, BetaUserProfileEfsFeature]`

        The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

        - `status: :active | :inactive`

          `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

          - `:active`

          - `:inactive`

      - `status: BetaUserProfileProgramStatus`

        Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

  - `updated_at: Time`

    When this user profile was last modified, in RFC 3339 format. It normally also updates shortly after Anthropic gives the profile an approval or withdraws one. Other changes to the statuses that Anthropic reports do not always update it, so read the status itself rather than watching this timestamp.

    format: date-time

### Beta User Profile Cyber Program

- `class BetaUserProfileCyberProgram`

  A user profile's standing in the Cyber Verification Program, which relaxes cyber safeguards for requests that name the profile.

  - `requirements: BetaUserProfileCyberRequirements | nil`

    What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

    - `data_retention: bool`

      Whether Anthropic must be able to retain the request's inference data.

    - `human_review: bool`

      Whether Anthropic personnel must be allowed to review the data retained from the request.

  - `status: BetaUserProfileProgramStatus`

    `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

    - `:active`

      The profile is in the program.

    - `:pending`

      The profile is not in the program yet, and something is still awaited.

    - `:rejected`

      The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

  - `tiers: Hash[Symbol, BetaUserProfileCyberTier]`

    The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

    - `status: :active | :inactive`

      `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

      - `:active`

      - `:inactive`

### Beta User Profile Cyber Requirements

- `class BetaUserProfileCyberRequirements`

  What a request that names the profile must allow to get the relaxed safeguards of the profile's `active` tiers. A field reads `true` when at least one of those tiers has the requirement and Anthropic has not waived it on that tier for the profile. A request that does not meet a requirement is still served, without the relaxed safeguards of the tiers that have it. The values differ between profiles and can change, so read them rather than assuming them.

  - `data_retention: bool`

    Whether Anthropic must be able to retain the request's inference data.

  - `human_review: bool`

    Whether Anthropic personnel must be allowed to review the data retained from the request.

### Beta User Profile Cyber Tier

- `class BetaUserProfileCyberTier`

  One tier of the Cyber Verification Program.

  - `status: :active | :inactive`

    `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

    - `:active`

    - `:inactive`

### Beta User Profile Efs Feature

- `class BetaUserProfileEfsFeature`

  One feature of Enterprise Frontier Safeguards.

  - `status: :active | :inactive`

    `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

    - `:active`

    - `:inactive`

### Beta User Profile Efs Program

- `class BetaUserProfileEfsProgram`

  A user profile's standing in Enterprise Frontier Safeguards, a program under which Anthropic approves the entity the profile represents and may approve any of the program's features.

  - `features: Hash[Symbol, BetaUserProfileEfsFeature]`

    The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

    - `status: :active | :inactive`

      `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

      - `:active`

      - `:inactive`

  - `status: BetaUserProfileProgramStatus`

    Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

    - `:active`

      The profile is in the program.

    - `:pending`

      The profile is not in the program yet, and something is still awaited.

    - `:rejected`

      The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

### Beta User Profile Enforcement Action

- `type BetaUserProfileEnforcementAction = BetaUserProfileEnforcementActionRestriction | BetaUserProfileEnforcementActionBan`

  A limit Anthropic has placed on the entity this profile represents and not yet resolved, discriminated by `type`: `restriction` or `ban`. More types may be added; read a `type` you do not recognize as `restriction`.

  - `class BetaUserProfileEnforcementActionRestriction`

    Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

    - `type: :restriction`

    - `id: String`

      The action's ID (`enac_...`), stable while the action is open.

    - `action: BetaUserProfileEnforcementActionNextStep | nil`

      The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

    - `expires_at: Time | nil`

      When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

      format: date-time

    - `opened_at: Time`

      When Anthropic opened the action, in RFC 3339 format.

      format: date-time

    - `reason: BetaUserProfileEnforcementActionReason`

      Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

      - `:unsupported_region`

      - `:fraud_or_abuse`

      - `:high_harm`

      - `:usage_policy_violation`

      - `:account_compromise`

      - `:unspecified`

  - `class BetaUserProfileEnforcementActionBan`

    Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

    - `type: :ban`

    - `id: String`

      The action's ID (`enac_...`), stable while the action is open.

    - `action: BetaUserProfileEnforcementActionNextStep | nil`

      Always `null`: the end user cannot clear a ban.

    - `expires_at: Time | nil`

      Always `null`: a ban has no end date.

      format: date-time

    - `opened_at: Time`

      When Anthropic opened the action, in RFC 3339 format.

      format: date-time

    - `reason: BetaUserProfileEnforcementActionReason`

      Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

### Beta User Profile Enforcement Action Ban

- `class BetaUserProfileEnforcementActionBan`

  Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again.

  - `type: :ban`

  - `id: String`

    The action's ID (`enac_...`), stable while the action is open.

  - `action: BetaUserProfileEnforcementActionNextStep | nil`

    Always `null`: the end user cannot clear a ban.

  - `expires_at: Time | nil`

    Always `null`: a ban has no end date.

    format: date-time

  - `opened_at: Time`

    When Anthropic opened the action, in RFC 3339 format.

    format: date-time

  - `reason: BetaUserProfileEnforcementActionReason`

    Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

    - `:unsupported_region`

    - `:fraud_or_abuse`

    - `:high_harm`

    - `:usage_policy_violation`

    - `:account_compromise`

    - `:unspecified`

### Beta User Profile Enforcement Action Next Step

- `type BetaUserProfileEnforcementActionNextStep = :verify`

  The next step on this enforcement action: `verify` means the end user can clear the action by passing an identity check. More values may be added; read a value you do not recognize as `null`.

### Beta User Profile Enforcement Action Reason

- `type BetaUserProfileEnforcementActionReason = :unsupported_region | :fraud_or_abuse | :high_harm | 3 more`

  Why Anthropic placed this enforcement action: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`. More values may be added; read a value you do not recognize as `unspecified`.

  - `:unsupported_region`

  - `:fraud_or_abuse`

  - `:high_harm`

  - `:usage_policy_violation`

  - `:account_compromise`

  - `:unspecified`

### Beta User Profile Enforcement Action Restriction

- `class BetaUserProfileEnforcementActionRestriction`

  Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part.

  - `type: :restriction`

  - `id: String`

    The action's ID (`enac_...`), stable while the action is open.

  - `action: BetaUserProfileEnforcementActionNextStep | nil`

    The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted.

  - `expires_at: Time | nil`

    When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`.

    format: date-time

  - `opened_at: Time`

    When Anthropic opened the action, in RFC 3339 format.

    format: date-time

  - `reason: BetaUserProfileEnforcementActionReason`

    Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`.

    - `:unsupported_region`

    - `:fraud_or_abuse`

    - `:high_harm`

    - `:usage_policy_violation`

    - `:account_compromise`

    - `:unspecified`

### Beta User Profile Enforcement Status

- `type BetaUserProfileEnforcementStatus = :unrestricted | :pending | :restricted | :banned`

  Anthropic's enforcement status of this profile: `unrestricted`, `pending`, `restricted` or `banned`. More values may be added; read a value you do not recognize as `restricted`.

  - `:unrestricted`

  - `:pending`

  - `:restricted`

  - `:banned`

### Beta User Profile Enrollment URL

- `class BetaUserProfileEnrollmentURL`

  A URL to give to the entity that a user profile represents, so that the entity can enroll in a program.

  - `type: :enrollment_url`

    Object type. Always `enrollment_url`.

  - `expires_at: Time`

    When this enrollment URL expires, in RFC 3339 format.

    format: date-time

  - `url: String`

    Enrollment URL to send to the end user. Valid until `expires_at`.

### Beta User Profile External User Details

- `class BetaUserProfileExternalUserDetails`

  Details about the entity this profile represents, as the platform states them. Anthropic does not verify them. Every field is present, `null` until the platform supplies a value.

  - `account_status: :active | :suspended | :blocked | nil`

    The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.

    - `:active`

      The platform has neither restricted nor barred the account of the entity that the user profile represents.

    - `:suspended`

      The platform has restricted the account of the entity that the user profile represents and may restore it.

    - `:blocked`

      The platform has barred the account of the entity that the user profile represents.

  - `country: String | nil`

    The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one.

  - `email_hash: String | nil`

    The platform-computed hash of the entity's email address. `null` until the platform supplies one.

  - `entity_type: :individual | :business | :non_profit | :government | nil`

    What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one.

    - `:individual`

    - `:business`

    - `:non_profit`

    - `:government`

  - `name_hash: String | nil`

    The platform-computed hash of the entity's name. `null` until the platform supplies one.

  - `onboarded_at: Time | nil`

    When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one.

    format: date-time

  - `reference_id: String | nil`

    The platform's own reference for the entity. `null` until the platform supplies one.

### Beta User Profile External User Details Params

- `class BetaUserProfileExternalUserDetailsParams`

  - `account_status: optional :active | :suspended | :blocked | nil`

    The status of the entity's account on the platform: `active`, `suspended` or `blocked`.

    - `:active`

      The platform has neither restricted nor barred the account of the entity that the user profile represents.

    - `:suspended`

      The platform has restricted the account of the entity that the user profile represents and may restore it.

    - `:blocked`

      The platform has barred the account of the entity that the user profile represents.

  - `country: optional String | nil`

    The country of the entity (not of the platform), as the platform determines it: an ISO 3166-1 alpha-2 code in upper case, for example `US`. Only the form, two uppercase ASCII letters, is checked.

    pattern: ^[A-Z]{2}$

  - `email_hash: optional String | nil`

    A hash of the entity's email address, computed by the platform. Anthropic treats it as an opaque string and does not prescribe the hash function. 1 to 255 characters.

    minLength: 1, maxLength: 255

  - `entity_type: optional :individual | :business | :non_profit | :government | nil`

    What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`.

    - `:individual`

    - `:business`

    - `:non_profit`

    - `:government`

  - `name_hash: optional String | nil`

    A hash of the entity's name, computed by the platform. Anthropic treats it as an opaque string and does not prescribe the hash function. 1 to 255 characters.

    minLength: 1, maxLength: 255

  - `onboarded_at: optional Time`

    When the entity opened its account with the platform, in RFC 3339 format: for an `application` profile, when the end-user signed up; for a `passthrough` profile, when the company became the platform's customer. Must be a complete timestamp no more than 1 minute in the future.

    format: date-time

  - `reference_id: optional String | nil`

    The platform's own reference for the entity, for example the key of the end-user's row in the platform's database. Not interpreted by Anthropic and not enforced unique. 1 to 255 characters.

    minLength: 1, maxLength: 255

### Beta User Profile Policy Attestation

- `type BetaUserProfilePolicyAttestation = BetaUserProfilePolicyAttestationListMatch | BetaUserProfilePolicyAttestationDefinition | BetaUserProfilePolicyAttestationUnspecified`

  A recorded policy attestation and how the platform established it, discriminated by `type`: `list`, `policy` or `unspecified`. Treat a `type` you do not recognize as `unspecified`; more may be added.

  - `class BetaUserProfilePolicyAttestationListMatch`

    The platform found the end customer in a version of the attestation key's eligibility list.

    - `type: :list`

    - `eligibility_list_id: String`

      ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

  - `class BetaUserProfilePolicyAttestationDefinition`

    The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

    - `type: :policy`

  - `class BetaUserProfilePolicyAttestationUnspecified`

    The attestation was recorded without saying how it was established.

    - `type: :unspecified`

### Beta User Profile Policy Attestation Definition

- `class BetaUserProfilePolicyAttestationDefinition`

  The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

  - `type: :policy`

### Beta User Profile Policy Attestation List Match

- `class BetaUserProfilePolicyAttestationListMatch`

  The platform found the end customer in a version of the attestation key's eligibility list.

  - `type: :list`

  - `eligibility_list_id: String`

    ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

### Beta User Profile Policy Attestation Params

- `type BetaUserProfilePolicyAttestationParams = BetaUserProfilePolicyAttestationListMatch | BetaUserProfilePolicyAttestationDefinition`

  A policy attestation to record and how the platform established it, discriminated by `type`: `list` or `policy`.

  - `class BetaUserProfilePolicyAttestationListMatch`

    The platform found the end customer in a version of the attestation key's eligibility list.

    - `type: :list`

    - `eligibility_list_id: String`

      ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`.

  - `class BetaUserProfilePolicyAttestationDefinition`

    The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.

    - `type: :policy`

### Beta User Profile Policy Attestation Unspecified

- `class BetaUserProfilePolicyAttestationUnspecified`

  The attestation was recorded without saying how it was established.

  - `type: :unspecified`

### Beta User Profile Program Status

- `type BetaUserProfileProgramStatus = :active | :pending | :rejected`

  A user profile's status in a program. Each program's `status` field says what the values mean there.

  - `:active`

    The profile is in the program.

  - `:pending`

    The profile is not in the program yet, and something is still awaited.

  - `:rejected`

    The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

### Beta User Profile Programs

- `class BetaUserProfilePrograms`

  A user profile's standing in each program. A program is a set of capabilities or exemptions that Anthropic approves for the entity the profile represents. A program reads `null` when the profile has no status in it, when the caller's organization is not entitled to read programs, or when the response does not report that program. Retrieving the profile reports every program. Anthropic may add programs; ignore a key you do not recognize.

  - `cyber: BetaUserProfileCyberProgram | nil`

    The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved.

    - `requirements: BetaUserProfileCyberRequirements | nil`

      What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`.

      - `data_retention: bool`

        Whether Anthropic must be able to retain the request's inference data.

      - `human_review: bool`

        Whether Anthropic personnel must be allowed to review the data retained from the request.

    - `status: BetaUserProfileProgramStatus`

      `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined.

      - `:active`

        The profile is in the program.

      - `:pending`

        The profile is not in the program yet, and something is still awaited.

      - `:rejected`

        The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.

    - `tiers: Hash[Symbol, BetaUserProfileCyberTier]`

      The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize.

      - `status: :active | :inactive`

        `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile.

        - `:active`

        - `:inactive`

  - `efs: BetaUserProfileEfsProgram | nil`

    The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it.

    - `features: Hash[Symbol, BetaUserProfileEfsFeature]`

      The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize.

      - `status: :active | :inactive`

        `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step.

        - `:active`

        - `:inactive`

    - `status: BetaUserProfileProgramStatus`

      Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`.

## User Profiles › Action URLs

### Create Action URL

`beta.user_profiles.action_urls.create(user_profile_id, **kwargs) -> BetaUserProfileActionURL`

**POST** `/v1/user_profiles/{user_profile_id}/action_urls`

Create a link that sends the profile's end customer to the Verification Portal.

See [Send an end customer a link to the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal?sdk_languages=ruby) for when to create the link and what the end customer sees.

#### Parameters

- `user_profile_id: String` (path parameter)

  The ID of the user profile the action is for (`uprof_...`).

- `action: BetaUserProfileEnrollEndUserAction`

  The action that the person who opens the URL takes.

  - `type: :enroll_end_user`

- `betas: optional Array[AnthropicBeta]` (header parameter)

  Optional header to specify the beta version(s) you want to use.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `class BetaUserProfileActionURL`

  A URL to give to the person who takes the requested action.

  - `type: :user_profile_action_url`

    Object type. Always `user_profile_action_url`.

  - `expires_at: Time`

    When the URL stops working, in RFC 3339 format.

    format: date-time

  - `url: String`

    The URL to give to the person who takes the action. Anyone who holds it can open it until `expires_at`.

#### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

beta_user_profile_action_url = anthropic.beta.user_profiles.action_urls.create(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  action: {type: :enroll_end_user}
)

puts(beta_user_profile_action_url)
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

`beta.user_profiles.eligibility_lists.list(**kwargs) -> PageCursor<BetaEligibilityList>`

**GET** `/v1/user_profiles/eligibility_lists`

List the versions of the eligibility list that `policy` names, newest first. To learn whether the newest version has changed from the one you hold, send `limit=1` and compare the `id`. Only platforms that Anthropic has approved for this can call it.

#### Parameters

- `policy: String` (query parameter)

  The policy attestation key that names the list. A value that names no list returns no versions.

- `limit: optional Integer` (query parameter)

  The maximum number of versions to return, from 1 to 1000. Defaults to 20.

  format: int32

- `page: optional String` (query parameter)

  The cursor for the page to return, taken from `next_page` in a previous response.

  Leave it out to get the first page.

- `betas: optional Array[AnthropicBeta]` (header parameter)

  This endpoint is in beta: requests must send `platform-efs-attestation-2026-11-05` in this header.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `class BetaEligibilityList`

  One version of an eligibility list: the organizations that Anthropic has determined meet the definition in one of its policies. Each version is complete, is one file, and never changes.

  - `type: :eligibility_list`

    Object type. Always `eligibility_list`.

  - `id: String`

    Unique identifier for this version, prefixed `elst_`. Each version of a list has a new one.

  - `created_at: Time`

    When Anthropic published this version, in RFC 3339 format.

    format: date-time

  - `file: BetaEligibilityListFile`

    The length and hash of this version's file, for checking a downloaded copy.

    - `sha256: String`

      The SHA-256 of the file's bytes, as 64 lowercase hexadecimal characters.

    - `size_bytes: Integer`

      The file's length in bytes.

      format: int32

  - `policy: String`

    The policy attestation key that names this version's list.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=ruby).

- `BetaAuthorizationCheckUnavailableError` (HTTP status 503, error code `authorization_check_unavailable`)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

#### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

page = anthropic.beta.user_profiles.eligibility_lists.list(policy: "policy")

puts(page)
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

`beta.user_profiles.eligibility_lists.retrieve(eligibility_list_id, **kwargs) -> BetaEligibilityList`

**GET** `/v1/user_profiles/eligibility_lists/{eligibility_list_id}`

Read one version of an eligibility list. Only platforms that Anthropic has approved for this can call it.

#### Parameters

- `eligibility_list_id: String` (path parameter)

  The ID of the version to read (`elst_...`).

- `betas: optional Array[AnthropicBeta]` (header parameter)

  This endpoint is in beta: requests must send `platform-efs-attestation-2026-11-05` in this header.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `class BetaEligibilityList`

  One version of an eligibility list: the organizations that Anthropic has determined meet the definition in one of its policies. Each version is complete, is one file, and never changes.

  - `type: :eligibility_list`

    Object type. Always `eligibility_list`.

  - `id: String`

    Unique identifier for this version, prefixed `elst_`. Each version of a list has a new one.

  - `created_at: Time`

    When Anthropic published this version, in RFC 3339 format.

    format: date-time

  - `file: BetaEligibilityListFile`

    The length and hash of this version's file, for checking a downloaded copy.

    - `sha256: String`

      The SHA-256 of the file's bytes, as 64 lowercase hexadecimal characters.

    - `size_bytes: Integer`

      The file's length in bytes.

      format: int32

  - `policy: String`

    The policy attestation key that names this version's list.

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=ruby).

- `BetaEligibilityListNotFoundError` (HTTP status 404, error code `eligibility_list_not_found`)

  No version of an eligibility list that the organization can read has this ID.

- `BetaAuthorizationCheckUnavailableError` (HTTP status 503, error code `authorization_check_unavailable`)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

#### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

beta_eligibility_list = anthropic.beta.user_profiles.eligibility_lists.retrieve("elst_011CZkZEw1jJdr7oATSiWoB2")

puts(beta_eligibility_list)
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

`beta.user_profiles.eligibility_lists.download(eligibility_list_id, **kwargs) -> StringIO`

**GET** `/v1/user_profiles/eligibility_lists/{eligibility_list_id}/content`

Download the file of one version of an eligibility list. Compare the copy's length and SHA-256 with the version's `file.size_bytes` and `file.sha256`, and download again if either differs. Only platforms that Anthropic has approved for this can call it.

#### Parameters

- `eligibility_list_id: String` (path parameter)

  The ID of the version whose file to download (`elst_...`).

- `betas: optional Array[AnthropicBeta]` (header parameter)

  This endpoint is in beta: requests must send `platform-efs-attestation-2026-11-05` in this header.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `StringIO`

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=ruby).

- `BetaEligibilityListFileRetiredError` (HTTP status 404, error code `eligibility_list_file_retired`)

  The version's file has been retired. List the versions again and download the newest.

- `BetaEligibilityListNotFoundError` (HTTP status 404, error code `eligibility_list_not_found`)

  No version of an eligibility list that the organization can read has this ID.

- `BetaAuthorizationCheckUnavailableError` (HTTP status 503, error code `authorization_check_unavailable`)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

#### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

response = anthropic.beta.user_profiles.eligibility_lists.download("elst_011CZkZEw1jJdr7oATSiWoB2")

puts(response)
```

## User Profiles › Providers › Google › Data Controls

### Get Google-Managed Data Controls

`beta.user_profiles.providers.google.data_controls.retrieve(user_profile_id, **kwargs) -> BetaGoogleManagedDataControls`

**GET** `/v1/user_profiles/{user_profile_id}/providers/google/data_controls`

Get the profile's encryption keys and storage buckets for Claude on Google Cloud's Agent Platform, with each region's status.

#### Parameters

- `user_profile_id: String` (path parameter)

  The ID of the user profile whose Google-managed data controls to retrieve (`uprof_...`).

- `betas: optional Array[AnthropicBeta]` (header parameter)

  This endpoint is in beta: requests must send `google-managed-data-controls-2026-09-01` in this header.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `class BetaGoogleManagedDataControls`

  A user profile's encryption key and storage bucket settings for Claude on Google Cloud's Agent Platform. Every user profile has one of these objects. You can read and update it, but not create or delete it. Keys and buckets are set for each region. A request's region depends on the Google endpoint it is sent to: `us` is the US multi-region endpoint and the regional endpoint of every location whose name starts with `us-`, `eu` is the EU multi-region endpoint and the regional endpoint of every location whose name starts with `europe-`, `sg` is the `asia-southeast1` regional endpoint, and `global` is the global endpoint, wherever Google serves the request. Anthropic may add regions.

  - `type: :google_managed_data_controls`

    Object type. Always `google_managed_data_controls`.

  - `bucket_label_value: String`

    The label value that every bucket set up for this profile must have. It never changes.

  - `cmek: BetaGoogleManagedCMEKControl`

    The customer-managed encryption key control: the key in the end customer's Google Cloud KMS that is set for each region.

    - `class BetaGoogleManagedCMEKDisabled`

      The control is off and has no keys.

      - `type: :disabled`

      - `retired_keys: Array[BetaGoogleManagedRetiredKey]`

        Keys that a region has retired, earliest `expires_at` first.

        - `expires_at: Time`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `external_key_id: String`

          The ID of the retired External Key (`ekey_...`).

        - `region: String`

          The code of the region that retired the key.

    - `class BetaGoogleManagedCMEKEnabled`

      The control is on and has a key for at least one region.

      - `type: :enabled`

      - `external_key_ids: Hash[Symbol, String]`

        The ID of the External Key configured for each region (`ekey_...`), keyed by region code. A region with no key is left out.

      - `retired_keys: Array[BetaGoogleManagedRetiredKey]`

        Keys that a region has retired, earliest `expires_at` first.

        - `expires_at: Time`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `external_key_id: String`

          The ID of the retired External Key (`ekey_...`).

        - `region: String`

          The code of the region that retired the key.

      - `status: Hash[Symbol, BetaGoogleManagedCMEKRegionStatus]`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `class BetaGoogleManagedCMEKRegionNotConfigured`

          No key is set for this region.

          - `type: :not_configured`

          - `effective_external_key_id: String | nil`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

        - `class BetaGoogleManagedCMEKRegionPending`

          The region is validating the configured key, or the key has passed validation and the region has not started to apply it.

          - `type: :pending`

          - `effective_external_key_id: String | nil`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: String | nil`

            Why the latest validation attempt failed. `null` when no attempt has failed.

        - `class BetaGoogleManagedCMEKRegionActive`

          The configured key passed validation, and the region applies it.

          - `type: :active`

          - `effective_external_key_id: String | nil`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: String | nil`

            Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works.

          - `last_checked_at: Time | nil`

            When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report.

            format: date-time

          - `validated_at: Time`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `class BetaGoogleManagedCMEKRegionFailed`

          The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key.

          - `type: :failed`

          - `effective_external_key_id: String | nil`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: String`

            Why the region cannot use the configured key.

        - `class BetaGoogleManagedCMEKRegionSuspended`

          Anthropic has withdrawn or paused its approval of customer-managed keys for this profile, so the region does not apply the control.

          - `type: :suspended`

          - `effective_external_key_id: String | nil`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

  - `storage: BetaGoogleManagedStorageControl`

    The customer-owned storage control: the end customer's Cloud Storage bucket that is set for each region.

    - `class BetaGoogleManagedStorageDisabled`

      The control is off and has no buckets.

      - `type: :disabled`

      - `retired_buckets: Array[BetaGoogleManagedRetiredBucket]`

        Buckets that a region has retired, earliest `expires_at` first.

        - `bucket_name: String`

          The bucket's Cloud Storage name.

        - `expires_at: Time`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `project_number: String`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `region: String`

          The code of the region that retired the bucket.

    - `class BetaGoogleManagedStorageEnabled`

      The control is on and has a bucket for at least one region.

      - `type: :enabled`

      - `buckets: Hash[Symbol, BetaGoogleManagedStorageBucket]`

        The bucket configured for each region, keyed by region code. A region with no bucket is left out.

        - `bucket_name: String`

          The bucket's Cloud Storage name.

        - `kms_key_name: String | nil`

          The resource name of the Cloud KMS key that the bucket encrypts objects under by default. `null` until the region has confirmed the bucket, and when the bucket has no default key.

        - `location: String | nil`

          The bucket's location, as Cloud Storage reports it. `null` until the region has confirmed the bucket.

        - `project_id: String | nil`

          The ID of the project that holds the bucket. `null` until the region has confirmed the bucket.

        - `project_number: String`

          The number of the Google Cloud project that holds the bucket, in decimal.

      - `retired_buckets: Array[BetaGoogleManagedRetiredBucket]`

        Buckets that a region has retired, earliest `expires_at` first.

        - `bucket_name: String`

          The bucket's Cloud Storage name.

        - `expires_at: Time`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `project_number: String`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `region: String`

          The code of the region that retired the bucket.

      - `status: Hash[Symbol, BetaGoogleManagedStorageRegionStatus]`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `class BetaGoogleManagedStorageRegionNotConfigured`

          No bucket is set for this region.

          - `type: :not_configured`

          - `effective_bucket: BetaGoogleManagedBucketReference | nil`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

            - `bucket_name: String`

              The bucket's Cloud Storage name.

            - `project_number: String`

              The number of the Google Cloud project that holds the bucket, in decimal.

        - `class BetaGoogleManagedStorageRegionPending`

          The region is verifying the configured bucket.

          - `type: :pending`

          - `effective_bucket: BetaGoogleManagedBucketReference | nil`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: Array[BetaGoogleManagedStorageFailedCheck]`

            The checks that the latest reported verification attempt failed. Empty when none has failed.

            - `check: :label_mismatch | :location_mismatch | :encryption | 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

              - `:label_mismatch`

              - `:location_mismatch`

              - `:encryption`

              - `:versioning`

              - `:bucket_settings`

              - `:lifecycle_rules`

              - `:deletion_policy`

              - `:grant_mismatch`

              - `:kms_key_refused`

              - `:probe_failed`

              - `:project_not_verified`

            - `message: String`

              What failed and, where the end customer can fix it, what to change.

            - `role: :ingest | :read | :maintenance | 2 more | nil`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

              - `:ingest`

              - `:read`

              - `:maintenance`

              - `:media_erasure`

              - `:verify`

        - `class BetaGoogleManagedStorageRegionActive`

          The configured bucket passed verification, and the region applies it.

          - `type: :active`

          - `effective_bucket: BetaGoogleManagedBucketReference | nil`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: Array[BetaGoogleManagedStorageFailedCheck]`

            The checks that the latest reported daily verification failed. Empty when it passed.

            - `check: :label_mismatch | :location_mismatch | :encryption | 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `message: String`

              What failed and, where the end customer can fix it, what to change.

            - `role: :ingest | :read | :maintenance | 2 more | nil`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

          - `validated_at: Time`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `class BetaGoogleManagedStorageRegionFailed`

          The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket.

          - `type: :failed`

          - `effective_bucket: BetaGoogleManagedBucketReference | nil`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: Array[BetaGoogleManagedStorageFailedCheck]`

            The checks that the last reported verification attempt failed.

            - `check: :label_mismatch | :location_mismatch | :encryption | 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `message: String`

              What failed and, where the end customer can fix it, what to change.

            - `role: :ingest | :read | :maintenance | 2 more | nil`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

        - `class BetaGoogleManagedStorageRegionSuspended`

          Anthropic has withdrawn or paused its approval of customer-owned storage for this profile, so the region does not apply the control.

          - `type: :suspended`

          - `effective_bucket: BetaGoogleManagedBucketReference | nil`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

  - `updated_at: Time`

    When an update last changed a control, or a region's status last changed, in RFC 3339 format. A region that starts or stops reading `suspended`, a change to `last_checked_at` alone, and the removal of a retired entry do not count.

    format: date-time

  - `user_profile_id: String`

    The ID of the user profile that these controls belong to (`uprof_...`).

#### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

beta_google_managed_data_controls = anthropic.beta.user_profiles.providers.google.data_controls.retrieve("uprof_011CZkZCu8hGbp5mYRQgUmz9")

puts(beta_google_managed_data_controls)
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

`beta.user_profiles.providers.google.data_controls.update(user_profile_id, **kwargs) -> BetaGoogleManagedDataControls`

**POST** `/v1/user_profiles/{user_profile_id}/providers/google/data_controls`

Turn a control on or off, or change the key or bucket set for a region. Controls and regions that you leave out stay as they are.

#### Parameters

- `user_profile_id: String` (path parameter)

  The ID of the user profile whose Google-managed data controls to update (`uprof_...`).

- `cmek: optional BetaGoogleManagedCMEKControlParams`

  The customer-managed encryption key control. Leave it out to keep the control as it is. Send `cmek`, `storage`, or both.

  - `class BetaGoogleManagedCMEKDisabledParams`

    Turns the control off and removes every region's key.

    - `type: :disabled`

  - `class BetaGoogleManagedCMEKEnabledParams`

    Turns the control on, or changes its keys while it is on.

    - `type: :enabled`

    - `external_key_ids: optional Hash[Symbol, String | nil] | nil`

      The External Key to use in each region, keyed by region code, such as `us` or `eu`. An External Key ID (`ekey_...`) sets that region's key, `null` removes it, and a region you leave out keeps its key. While the control is on, at least one region must have a key.

- `storage: optional BetaGoogleManagedStorageControlParams`

  The customer-owned storage control. Leave it out to keep the control as it is. Send `cmek`, `storage`, or both.

  - `class BetaGoogleManagedStorageDisabledParams`

    Turns the control off and removes every region's bucket.

    - `type: :disabled`

  - `class BetaGoogleManagedStorageEnabledParams`

    Turns the control on, or changes its buckets while it is on.

    - `type: :enabled`

    - `buckets: optional Hash[Symbol, BetaGoogleManagedBucketReference | nil]`

      The bucket to use in each region, keyed by region code, such as `us` or `eu`. An object with `project_number` and `bucket_name` sets that region's bucket, `null` removes it, and a region you leave out keeps its bucket. A bucket can serve only one region. While the control is on, at least one region must have a bucket.

      - `bucket_name: String`

        The bucket's Cloud Storage name.

      - `project_number: String`

        The number of the Google Cloud project that holds the bucket, in decimal.

- `betas: optional Array[AnthropicBeta]` (header parameter)

  This endpoint is in beta: requests must send `google-managed-data-controls-2026-09-01` in this header.

  - `String = String`

  - `:"computer-use-2024-10-22"`

  - `:"computer-use-2025-01-24"`

  - `:"output-128k-2025-02-19"`

  - `:"mcp-client-2025-04-04"`

  - `:"mcp-client-2025-11-20"`

  - `:"dev-full-thinking-2025-05-14"`

  - `:"interleaved-thinking-2025-05-14"`

  - `:"code-execution-2025-05-22"`

  - `:"context-1m-2025-08-07"`

  - `:"context-management-2025-06-27"`

  - `:"model-context-window-exceeded-2025-08-26"`

  - `:"fast-mode-2026-02-01"`

  - `:"output-300k-2026-03-24"`

  - `:"user-profiles-2026-03-24"`

  - `:"user-profiles-2026-08-18"`

  - `:"user-profiles-2026-09-04"`

  - `:"advisor-tool-2026-03-01"`

  - `:"managed-agents-2026-04-01"`

  - `:"dreaming-2026-04-21"`

  - `:"thinking-token-count-2026-05-13"`

  - `:"server-side-fallback-2026-06-01"`

  - `:"server-side-fallback-2026-07-01"`

  - `:"fallback-credit-2026-06-01"`

  - `:"fallback-credit-2026-07-01"`

  - `:"agent-memory-2026-07-22"`

  - `:"mid-conversation-tool-changes-2026-07-01"`

  - `:"compact-2026-01-12"`

  - `:"computer-use-2025-11-24"`

  - `:"mcp-tunnels-2026-06-22"`

  - `:"structured-outputs-2025-11-13"`

  - `:"task-budgets-2026-03-13"`

  - `:"thinking-display-updates-2026-08-18"`

  - `:"mid-conversation-output-config-2026-07-01"`

  - `:"thinking-binding-controls-2026-08-01"`

  - `:"mid-conversation-system-clear-at-2026-08-21"`

  - `:"compact-2026-09-04"`

  - `:"inline-tools-2026-09-15"`

  - `:"mcp-client-2026-09-15"`

  - `:"ce-plugins-2026-09-01"`

  - `:"spend-limit-reads-2026-09-26"`

  - `:"telemetry-destinations-2026-08-11"`

  - `:"webhooks-2026-10-07"`

  - `:"admin-user-sign-out-2026-10-08"`

  - `:"message-threads-2026-08-12"`

  - `:"analytics-usage-cost-2026-08-24"`

  - `:"experimental-claude-tag-2026-10-21"`

  - `:"admin-ip-allowlist-2026-10-22"`

  - `:"ce-claude-code-managed-settings-2026-10-06"`

  - `:"ce-connectors-2026-09-16"`

  - `:"ce-project-tags-2026-10-09"`

  - `:"efs-2026-10-01"`

  - `:"google-managed-data-controls-2026-09-01"`

  - `:"platform-efs-attestation-2026-11-05"`

  - `:"user-profiles-billing-2026-10-01"`

  - `:"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `:"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `:"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `:"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `workspace_id: optional String` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

#### Returns

- `class BetaGoogleManagedDataControls`

  A user profile's encryption key and storage bucket settings for Claude on Google Cloud's Agent Platform. Every user profile has one of these objects. You can read and update it, but not create or delete it. Keys and buckets are set for each region. A request's region depends on the Google endpoint it is sent to: `us` is the US multi-region endpoint and the regional endpoint of every location whose name starts with `us-`, `eu` is the EU multi-region endpoint and the regional endpoint of every location whose name starts with `europe-`, `sg` is the `asia-southeast1` regional endpoint, and `global` is the global endpoint, wherever Google serves the request. Anthropic may add regions.

  - `type: :google_managed_data_controls`

    Object type. Always `google_managed_data_controls`.

  - `bucket_label_value: String`

    The label value that every bucket set up for this profile must have. It never changes.

  - `cmek: BetaGoogleManagedCMEKControl`

    The customer-managed encryption key control: the key in the end customer's Google Cloud KMS that is set for each region.

    - `class BetaGoogleManagedCMEKDisabled`

      The control is off and has no keys.

      - `type: :disabled`

      - `retired_keys: Array[BetaGoogleManagedRetiredKey]`

        Keys that a region has retired, earliest `expires_at` first.

        - `expires_at: Time`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `external_key_id: String`

          The ID of the retired External Key (`ekey_...`).

        - `region: String`

          The code of the region that retired the key.

    - `class BetaGoogleManagedCMEKEnabled`

      The control is on and has a key for at least one region.

      - `type: :enabled`

      - `external_key_ids: Hash[Symbol, String]`

        The ID of the External Key configured for each region (`ekey_...`), keyed by region code. A region with no key is left out.

      - `retired_keys: Array[BetaGoogleManagedRetiredKey]`

        Keys that a region has retired, earliest `expires_at` first.

        - `expires_at: Time`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `external_key_id: String`

          The ID of the retired External Key (`ekey_...`).

        - `region: String`

          The code of the region that retired the key.

      - `status: Hash[Symbol, BetaGoogleManagedCMEKRegionStatus]`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `class BetaGoogleManagedCMEKRegionNotConfigured`

          No key is set for this region.

          - `type: :not_configured`

          - `effective_external_key_id: String | nil`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

        - `class BetaGoogleManagedCMEKRegionPending`

          The region is validating the configured key, or the key has passed validation and the region has not started to apply it.

          - `type: :pending`

          - `effective_external_key_id: String | nil`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: String | nil`

            Why the latest validation attempt failed. `null` when no attempt has failed.

        - `class BetaGoogleManagedCMEKRegionActive`

          The configured key passed validation, and the region applies it.

          - `type: :active`

          - `effective_external_key_id: String | nil`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: String | nil`

            Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works.

          - `last_checked_at: Time | nil`

            When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report.

            format: date-time

          - `validated_at: Time`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `class BetaGoogleManagedCMEKRegionFailed`

          The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key.

          - `type: :failed`

          - `effective_external_key_id: String | nil`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

          - `error: String`

            Why the region cannot use the configured key.

        - `class BetaGoogleManagedCMEKRegionSuspended`

          Anthropic has withdrawn or paused its approval of customer-managed keys for this profile, so the region does not apply the control.

          - `type: :suspended`

          - `effective_external_key_id: String | nil`

            The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key.

  - `storage: BetaGoogleManagedStorageControl`

    The customer-owned storage control: the end customer's Cloud Storage bucket that is set for each region.

    - `class BetaGoogleManagedStorageDisabled`

      The control is off and has no buckets.

      - `type: :disabled`

      - `retired_buckets: Array[BetaGoogleManagedRetiredBucket]`

        Buckets that a region has retired, earliest `expires_at` first.

        - `bucket_name: String`

          The bucket's Cloud Storage name.

        - `expires_at: Time`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `project_number: String`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `region: String`

          The code of the region that retired the bucket.

    - `class BetaGoogleManagedStorageEnabled`

      The control is on and has a bucket for at least one region.

      - `type: :enabled`

      - `buckets: Hash[Symbol, BetaGoogleManagedStorageBucket]`

        The bucket configured for each region, keyed by region code. A region with no bucket is left out.

        - `bucket_name: String`

          The bucket's Cloud Storage name.

        - `kms_key_name: String | nil`

          The resource name of the Cloud KMS key that the bucket encrypts objects under by default. `null` until the region has confirmed the bucket, and when the bucket has no default key.

        - `location: String | nil`

          The bucket's location, as Cloud Storage reports it. `null` until the region has confirmed the bucket.

        - `project_id: String | nil`

          The ID of the project that holds the bucket. `null` until the region has confirmed the bucket.

        - `project_number: String`

          The number of the Google Cloud project that holds the bucket, in decimal.

      - `retired_buckets: Array[BetaGoogleManagedRetiredBucket]`

        Buckets that a region has retired, earliest `expires_at` first.

        - `bucket_name: String`

          The bucket's Cloud Storage name.

        - `expires_at: Time`

          When this entry is removed, in RFC 3339 format.

          format: date-time

        - `project_number: String`

          The number of the Google Cloud project that holds the bucket, in decimal.

        - `region: String`

          The code of the region that retired the bucket.

      - `status: Hash[Symbol, BetaGoogleManagedStorageRegionStatus]`

        Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions.

        - `class BetaGoogleManagedStorageRegionNotConfigured`

          No bucket is set for this region.

          - `type: :not_configured`

          - `effective_bucket: BetaGoogleManagedBucketReference | nil`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

            - `bucket_name: String`

              The bucket's Cloud Storage name.

            - `project_number: String`

              The number of the Google Cloud project that holds the bucket, in decimal.

        - `class BetaGoogleManagedStorageRegionPending`

          The region is verifying the configured bucket.

          - `type: :pending`

          - `effective_bucket: BetaGoogleManagedBucketReference | nil`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: Array[BetaGoogleManagedStorageFailedCheck]`

            The checks that the latest reported verification attempt failed. Empty when none has failed.

            - `check: :label_mismatch | :location_mismatch | :encryption | 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

              - `:label_mismatch`

              - `:location_mismatch`

              - `:encryption`

              - `:versioning`

              - `:bucket_settings`

              - `:lifecycle_rules`

              - `:deletion_policy`

              - `:grant_mismatch`

              - `:kms_key_refused`

              - `:probe_failed`

              - `:project_not_verified`

            - `message: String`

              What failed and, where the end customer can fix it, what to change.

            - `role: :ingest | :read | :maintenance | 2 more | nil`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

              - `:ingest`

              - `:read`

              - `:maintenance`

              - `:media_erasure`

              - `:verify`

        - `class BetaGoogleManagedStorageRegionActive`

          The configured bucket passed verification, and the region applies it.

          - `type: :active`

          - `effective_bucket: BetaGoogleManagedBucketReference | nil`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: Array[BetaGoogleManagedStorageFailedCheck]`

            The checks that the latest reported daily verification failed. Empty when it passed.

            - `check: :label_mismatch | :location_mismatch | :encryption | 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `message: String`

              What failed and, where the end customer can fix it, what to change.

            - `role: :ingest | :read | :maintenance | 2 more | nil`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

          - `validated_at: Time`

            When the status last became `active`, in RFC 3339 format.

            format: date-time

        - `class BetaGoogleManagedStorageRegionFailed`

          The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket.

          - `type: :failed`

          - `effective_bucket: BetaGoogleManagedBucketReference | nil`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

          - `failed_checks: Array[BetaGoogleManagedStorageFailedCheck]`

            The checks that the last reported verification attempt failed.

            - `check: :label_mismatch | :location_mismatch | :encryption | 8 more`

              Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values.

            - `message: String`

              What failed and, where the end customer can fix it, what to change.

            - `role: :ingest | :read | :maintenance | 2 more | nil`

              On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values.

        - `class BetaGoogleManagedStorageRegionSuspended`

          Anthropic has withdrawn or paused its approval of customer-owned storage for this profile, so the region does not apply the control.

          - `type: :suspended`

          - `effective_bucket: BetaGoogleManagedBucketReference | nil`

            The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket.

  - `updated_at: Time`

    When an update last changed a control, or a region's status last changed, in RFC 3339 format. A region that starts or stops reading `suspended`, a change to `last_checked_at` alone, and the removal of a retired entry do not count.

    format: date-time

  - `user_profile_id: String`

    The ID of the user profile that these controls belong to (`uprof_...`).

#### Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

beta_google_managed_data_controls = anthropic.beta.user_profiles.providers.google.data_controls.update("uprof_011CZkZCu8hGbp5mYRQgUmz9")

puts(beta_google_managed_data_controls)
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
