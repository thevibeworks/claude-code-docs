---
title: List User Profiles
url: https://platform.claude.com/docs/en/api/typescript/beta/user_profiles/list
---

# List User Profiles

- Signature: `client.beta.userProfiles.list(params?: UserProfileListParams, options?: RequestOptions): PageCursor<BetaUserProfile>`
- Endpoint: `GET /v1/user_profiles`

List the user profiles in your organization, newest first by default.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=typescript) for how to set up and manage profiles.

## Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

// Automatically fetches more pages as needed.
for await (const betaUserProfile of client.beta.userProfiles.list()) {
  console.log(betaUserProfile.id);
}
```

## Example response (200)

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

## Parameters

```ts
interface UserProfileListParams {
  /** Return only the user profiles whose `enforcement_status` is one of these values: `unrestricted`, `pending`, `restricted` or `banned`. Repeat the parameter to match any of several. With it set, a page may hold fewer than `limit` profiles, or none, and still carry a `next_page`: the service examines a bounded number of profiles per request, and only a null `next_page` means the listing is complete. Rejected with `invalid_request_error` under the `user-profiles-2026-09-04` and earlier beta headers. Fails with `overloaded_error` when a profile's enforcement actions cannot be read for the moment. */
  enforcement_status?: Array<BetaUserProfileEnforcementStatus>; // query parameter
  /** The maximum number of user profiles to return, from 1 to 100. Defaults to 20. */
  limit?: number; // query parameter, format: int32
  /**
   * The sort direction, applied to the field that `order_by` selects. Defaults to `desc`.
   * - `"asc"`: Oldest first when `order_by` is `created_at`, or names in ascending order when `order_by` is `name`.
   * - `"desc"`: Newest first when `order_by` is `created_at`, or names in descending order when `order_by` is `name`. This is the default.
   */
  order?: "asc" | "desc"; // query parameter
  /**
   * The field to sort user profiles by, in the direction that `order` sets. Defaults to `created_at`.
   * - `"created_at"`: Sort by when each user profile was created. This is the default.
   * - `"name"`: Sort by `name`, ignoring the case of ASCII letters. Profiles without a name come last in either direction.
   */
  order_by?: "created_at" | "name"; // query parameter
  /** The cursor for the page to return, taken from `next_page` in a previous response. Leave it out to get the first page. */
  page?: string; // query parameter
  /** Optional header to specify the beta version(s) you want to use. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

## Returns

```ts
/** A record of an entity that the platform serves through the API, such as an end-user of the platform's product or a company that the platform resells Claude access to. A Messages, Message Batches or token counting request can send a profile's `id` in the `anthropic-user-profile-id` header to attribute the request to that entity. */
interface BetaUserProfile {
  /** Object type. Always `user_profile`. */
  type: "user_profile";
  /** Unique identifier for this user profile, prefixed `uprof_`. */
  id: string;
  /**
   * How the platform uses the API for this entity: `application` (default) or `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.
   * - `"application"`: The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.
   * - `"passthrough"`: The user profile represents a company that the platform resells Claude access to.
   */
  access_type: "application" | "passthrough";
  /** When this user profile was created, in RFC 3339 format. */
  created_at: string; // format: date-time
  /** The enforcement actions open on this profile; empty when none is open. Absent under the `user-profiles-2026-09-04` and earlier beta headers. */
  enforcement_actions: Array<BetaUserProfileEnforcementAction>;
  /** Anthropic's enforcement status of this profile, from its open enforcement actions and any identity check under review, by the first rule that applies: `banned` while any open action is a `ban`; `pending` while a restriction that an identity check can clear is open, the end user has submitted that check, Anthropic's review of it has not ended, and no open action's `reason` is `account_compromise`; `restricted` while any action is open; `unrestricted` while none is. Absent under the `user-profiles-2026-09-04` and earlier beta headers. */
  enforcement_status: BetaUserProfileEnforcementStatus;
  /** Details about the entity this profile represents, as the platform states them; not verified by Anthropic. Every field is present, `null` until the platform supplies a value. Absent under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as `external_user_onboarded_at`. */
  external_user_details: BetaUserProfileExternalUserDetails;
  /** Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up to 512 chars. */
  metadata: Record<string, string>;
  /** Real-world name of the entity this profile represents (company or individual). For a company the platform resells Claude access to (`access_type` `passthrough`) this is that company's name. `null` until the platform supplies one. */
  name: string | null;
  /** Policy attestations recorded on this profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read these; without that header this can be `{}` whatever the profile holds. */
  policy_attestations: Record<string, BetaUserProfilePolicyAttestation>;
  /** The profile's standing in each Anthropic program, such as the Cyber Verification Program. Present when the request sends no user-profiles beta header; absent under the `user-profiles-2026-09-04` and earlier beta headers, which serve `trust_grants` instead. */
  programs: BetaUserProfilePrograms;
  /** When this user profile was last modified, in RFC 3339 format. It normally also updates shortly after Anthropic gives the profile an approval or withdraws one. Other changes to the statuses that Anthropic reports do not always update it, so read the status itself rather than watching this timestamp. */
  updated_at: string; // format: date-time
}
```

## Types

```ts
type BetaUserProfileEnforcementStatus = "unrestricted" | "pending" | "restricted" | "banned";

type AnthropicBeta =
  | (string & {})
  | "computer-use-2024-10-22"
  | "computer-use-2025-01-24"
  | "output-128k-2025-02-19"
  | "mcp-client-2025-04-04"
  | "mcp-client-2025-11-20"
  | "dev-full-thinking-2025-05-14"
  | "interleaved-thinking-2025-05-14"
  | "code-execution-2025-05-22"
  | "context-1m-2025-08-07"
  | "context-management-2025-06-27"
  | "model-context-window-exceeded-2025-08-26"
  | "fast-mode-2026-02-01"
  | "output-300k-2026-03-24"
  | "user-profiles-2026-03-24"
  | "user-profiles-2026-08-18"
  | "user-profiles-2026-09-04"
  | "advisor-tool-2026-03-01"
  | "managed-agents-2026-04-01"
  | "dreaming-2026-04-21"
  | "thinking-token-count-2026-05-13"
  | "server-side-fallback-2026-06-01"
  | "server-side-fallback-2026-07-01"
  | "fallback-credit-2026-06-01"
  | "fallback-credit-2026-07-01"
  | "agent-memory-2026-07-22"
  | "mid-conversation-tool-changes-2026-07-01"
  | "compact-2026-01-12"
  | "computer-use-2025-11-24"
  | "mcp-tunnels-2026-06-22"
  | "structured-outputs-2025-11-13"
  | "task-budgets-2026-03-13"
  | "thinking-display-updates-2026-08-18"
  | "mid-conversation-output-config-2026-07-01"
  | "thinking-binding-controls-2026-08-01"
  | "mid-conversation-system-clear-at-2026-08-21"
  | "compact-2026-09-04"
  | "inline-tools-2026-09-15"
  | "mcp-client-2026-09-15"
  | "ce-plugins-2026-09-01"
  | "spend-limit-reads-2026-09-26"
  | "telemetry-destinations-2026-08-11"
  | "webhooks-2026-10-07"
  | "admin-user-sign-out-2026-10-08"
  | "message-threads-2026-08-12"
  | "analytics-usage-cost-2026-08-24"
  | "experimental-claude-tag-2026-10-21"
  | "admin-ip-allowlist-2026-10-22"
  | "ce-claude-code-managed-settings-2026-10-06"
  | "ce-connectors-2026-09-16"
  | "ce-project-tags-2026-10-09"
  | "efs-2026-10-01"
  | "google-managed-data-controls-2026-09-01"
  | "platform-efs-attestation-2026-11-05"
  | "user-profiles-billing-2026-10-01"
  /** @deprecated This value is no longer needed. Remove it from your requests. */
  | "message-batches-2024-09-24"
  /** @deprecated This value is no longer needed. Remove it from your requests. */
  | "prompt-caching-2024-07-31"
  /** @deprecated This value is no longer needed. Remove it from your requests. */
  | "pdfs-2024-09-25"
  /** @deprecated This value is no longer needed. Remove it from your requests. */
  | "token-counting-2024-11-01"
  /** @deprecated This value is no longer needed. Remove it from your requests. */
  | "token-efficient-tools-2025-02-19"
  /** @deprecated Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14 */
  | "files-api-2025-04-14"
  /** @deprecated This value is no longer needed. Remove it from your requests. */
  | "extended-cache-ttl-2025-04-11"
  /** @deprecated Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02 */
  | "skills-2025-10-02"
  /** @deprecated This value is no longer needed. Remove it from your requests. */
  | "cache-diagnosis-2026-04-07"
  /** @deprecated This value is no longer needed. Remove it from your requests. */
  | "ce-user-management-2026-07-13";

type BetaUserProfileEnforcementAction = BetaUserProfileEnforcementActionRestriction | BetaUserProfileEnforcementActionBan;

interface BetaUserProfileExternalUserDetails {
  /**
   * The status of the entity's account on the platform: `active`, `suspended` or `blocked`. `null` until the platform supplies one.
   * - `"active"`: The platform has neither restricted nor barred the account of the entity that the user profile represents.
   * - `"suspended"`: The platform has restricted the account of the entity that the user profile represents and may restore it.
   * - `"blocked"`: The platform has barred the account of the entity that the user profile represents.
   */
  account_status: "active" | "suspended" | "blocked" | null;
  /** The country the platform associates with the entity, as an ISO 3166-1 alpha-2 code. `null` until the platform supplies one. */
  country: string | null;
  /** The platform-computed hash of the entity's email address. `null` until the platform supplies one. */
  email_hash: string | null;
  /** What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. `null` until the platform supplies one. */
  entity_type: "individual" | "business" | "non_profit" | "government" | null;
  /** The platform-computed hash of the entity's name. `null` until the platform supplies one. */
  name_hash: string | null;
  /** When the entity opened its account with the platform, as stated by the platform, in RFC 3339 format (UTC). `null` until the platform supplies one. */
  onboarded_at: string | null; // format: date-time
  /** The platform's own reference for the entity. `null` until the platform supplies one. */
  reference_id: string | null;
}

type BetaUserProfilePolicyAttestation = BetaUserProfilePolicyAttestationListMatch | BetaUserProfilePolicyAttestationDefinition | BetaUserProfilePolicyAttestationUnspecified;

interface BetaUserProfilePrograms {
  /** The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved. */
  cyber: BetaUserProfileCyberProgram | null;
  /** The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it. */
  efs: BetaUserProfileEfsProgram | null;
}

/** Anthropic has limited how it serves the end user until the action is resolved. The end user may still be served in part. */
interface BetaUserProfileEnforcementActionRestriction {
  type: "restriction";
  /** The action's ID (`enac_...`), stable while the action is open. */
  id: string;
  /** The next step on the action: `verify` or `null`. `verify`: the end user can clear it now by passing an identity check. `null`: there is nothing the end user can do now to clear it, including while Anthropic reviews an identity check the end user submitted. */
  action: BetaUserProfileEnforcementActionNextStep | null;
  /** When the action ends on its own, in RFC 3339 format; it stops showing once this time has passed. `null` when it has no end date, and always `null` when `reason` is `account_compromise`. */
  expires_at: string | null; // format: date-time
  /** When Anthropic opened the action, in RFC 3339 format. */
  opened_at: string; // format: date-time
  /** Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`. */
  reason: BetaUserProfileEnforcementActionReason;
}

/** Anthropic has stopped serving the end user where the ban applies and does not plan to serve them there again. */
interface BetaUserProfileEnforcementActionBan {
  type: "ban";
  /** The action's ID (`enac_...`), stable while the action is open. */
  id: string;
  /** Always `null`: the end user cannot clear a ban. */
  action: BetaUserProfileEnforcementActionNextStep | null;
  /** Always `null`: a ban has no end date. */
  expires_at: string | null; // format: date-time
  /** When Anthropic opened the action, in RFC 3339 format. */
  opened_at: string; // format: date-time
  /** Why Anthropic placed the limit: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`. */
  reason: BetaUserProfileEnforcementActionReason;
}

type BetaUserProfileEnforcementActionNextStep = "verify";

type BetaUserProfileEnforcementActionReason = "unsupported_region" | "fraud_or_abuse" | "high_harm" | "usage_policy_violation" | "account_compromise" | "unspecified";

/** The platform found the end customer in a version of the attestation key's eligibility list. */
interface BetaUserProfilePolicyAttestationListMatch {
  type: "list";
  /** ID of the version of the attestation key's eligibility list in which the platform found the end customer, prefixed `elst_`. */
  eligibility_list_id: string;
}

/** The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`. */
interface BetaUserProfilePolicyAttestationDefinition {
  type: "policy";
}

/** The attestation was recorded without saying how it was established. */
interface BetaUserProfilePolicyAttestationUnspecified {
  type: "unspecified";
}

interface BetaUserProfileCyberProgram {
  /** What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`. */
  requirements: BetaUserProfileCyberRequirements | null;
  /** `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined. */
  status: BetaUserProfileProgramStatus;
  /** The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize. */
  tiers: Record<string, BetaUserProfileCyberTier>;
}

interface BetaUserProfileEfsProgram {
  /** The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize. */
  features: Record<string, BetaUserProfileEfsFeature>;
  /** Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`. */
  status: BetaUserProfileProgramStatus;
}

interface BetaUserProfileEfsFeature {
  /** `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step. */
  status: "active" | "inactive";
}

interface BetaUserProfileCyberRequirements {
  /** Whether Anthropic must be able to retain the request's inference data. */
  data_retention: boolean;
  /** Whether Anthropic personnel must be allowed to review the data retained from the request. */
  human_review: boolean;
}

type BetaUserProfileProgramStatus =
  /** The profile is in the program. */
  | "active"
  /** The profile is not in the program yet, and something is still awaited. */
  | "pending"
  /** The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval. */
  | "rejected";

interface BetaUserProfileCyberTier {
  /** `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile. */
  status: "active" | "inactive";
}
```
