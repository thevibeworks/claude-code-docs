---
title: User Profiles
url: https://platform.claude.com/docs/en/api/typescript/beta/user_profiles
---

# User Profiles

Register the end customers that your platform serves, so each request can name who it's for. To get started, see the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=typescript).

## Create User Profile

- Signature: `client.beta.userProfiles.create(params: UserProfileCreateParams, options?: RequestOptions): BetaUserProfile`
- Endpoint: `POST /v1/user_profiles`

Register one of your end customers and get the ID to send on the requests you make for them.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=typescript#create-a-profile-for-each-end-customer) for what to send.

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaUserProfile = await client.beta.userProfiles.create({});

console.log(betaUserProfile.id);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaUserProfile = await client.beta.userProfiles.create({});

console.log(betaUserProfile.id);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaUserProfile = await client.beta.userProfiles.create({});

console.log(betaUserProfile.id);
```

### Example response (200)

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

### Parameters

```ts
// This page declares each type one time, in the first method that uses it.

interface UserProfileCreateParams {
  /**
   * How the platform uses the API for this entity. `application` (default): the profile represents an individual end-user of the platform's product. `passthrough`: the profile identifies a company the platform resells Claude access to.
   * - `"application"`: The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.
   * - `"passthrough"`: The user profile represents a company that the platform resells Claude access to.
   */
  access_type?: "application" | "passthrough";
  /** Details about the entity this profile represents, as the platform states them. Every field is optional. Not accepted under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which take the top-level `external_id` (and, under `user-profiles-2026-08-18`, `external_user_onboarded_at`) instead. */
  external_user_details?: BetaUserProfileExternalUserDetailsParams;
  /** Free-form key-value data to attach to this user profile. Maximum 16 keys, with keys up to 64 characters and values up to 512 characters. Values must be non-empty strings. */
  metadata?: Record<string, string>;
  /** Optional for all profiles. Real-world name of the entity this profile represents (company or individual); for a company the platform resells Claude access to (`access_type` `passthrough`), that company's name where known. Maximum 255 characters. */
  name?: string | null; // minLength: 1, maxLength: 255
  /** Policy attestations to record on the new profile, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation. A key sent with `null` records nothing. Keys must be attestation keys that Anthropic has published; any other key is rejected. Needs the `platform-efs-attestation-2026-11-05` beta header, and only platforms that Anthropic has approved for this can send it. */
  policy_attestations?: Record<string, BetaUserProfilePolicyAttestationParams | null>;
  /** Optional header to specify the beta version(s) you want to use. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

### Returns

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

### Types

```ts
interface BetaUserProfileExternalUserDetailsParams {
  /**
   * The status of the entity's account on the platform: `active`, `suspended` or `blocked`.
   * - `"active"`: The platform has neither restricted nor barred the account of the entity that the user profile represents.
   * - `"suspended"`: The platform has restricted the account of the entity that the user profile represents and may restore it.
   * - `"blocked"`: The platform has barred the account of the entity that the user profile represents.
   */
  account_status?: "active" | "suspended" | "blocked" | null;
  /** The country of the entity (not of the platform), as the platform determines it: an ISO 3166-1 alpha-2 code in upper case, for example `US`. Only the form, two uppercase ASCII letters, is checked. */
  country?: string | null; // pattern: ^[A-Z]{2}$
  /** A hash of the entity's email address, computed by the platform. Anthropic treats it as an opaque string and does not prescribe the hash function. 1 to 255 characters. */
  email_hash?: string | null; // minLength: 1, maxLength: 255
  /** What kind of entity the profile represents: `individual`, `business`, `non_profit` or `government`. */
  entity_type?: "individual" | "business" | "non_profit" | "government" | null;
  /** A hash of the entity's name, computed by the platform. Anthropic treats it as an opaque string and does not prescribe the hash function. 1 to 255 characters. */
  name_hash?: string | null; // minLength: 1, maxLength: 255
  /** When the entity opened its account with the platform, in RFC 3339 format: for an `application` profile, when the end-user signed up; for a `passthrough` profile, when the company became the platform's customer. Must be a complete timestamp no more than 1 minute in the future. */
  onboarded_at?: string; // format: date-time
  /** The platform's own reference for the entity, for example the key of the end-user's row in the platform's database. Not interpreted by Anthropic and not enforced unique. 1 to 255 characters. */
  reference_id?: string | null; // minLength: 1, maxLength: 255
}

/** A policy attestation to record and how the platform established it, discriminated by `type`: `list` or `policy`. */
type BetaUserProfilePolicyAttestationParams = BetaUserProfilePolicyAttestationListMatch | BetaUserProfilePolicyAttestationDefinition;

type AnthropicBeta = (string & {}) | "computer-use-2024-10-22" | "computer-use-2025-01-24" | "output-128k-2025-02-19" | "mcp-client-2025-04-04" | "mcp-client-2025-11-20" | "dev-full-thinking-2025-05-14" | "interleaved-thinking-2025-05-14" | "code-execution-2025-05-22" | "context-1m-2025-08-07" | "context-management-2025-06-27" | "model-context-window-exceeded-2025-08-26" | "fast-mode-2026-02-01" | "output-300k-2026-03-24" | "user-profiles-2026-03-24" | "user-profiles-2026-08-18" | "user-profiles-2026-09-04" | "advisor-tool-2026-03-01" | "managed-agents-2026-04-01" | "dreaming-2026-04-21" | "thinking-token-count-2026-05-13" | "server-side-fallback-2026-06-01" | "server-side-fallback-2026-07-01" | "fallback-credit-2026-06-01" | "fallback-credit-2026-07-01" | "agent-memory-2026-07-22" | "mid-conversation-tool-changes-2026-07-01" | "compact-2026-01-12" | "computer-use-2025-11-24" | "mcp-tunnels-2026-06-22" | "structured-outputs-2025-11-13" | "task-budgets-2026-03-13" | "thinking-display-updates-2026-08-18" | "mid-conversation-output-config-2026-07-01" | "thinking-binding-controls-2026-08-01" | "mid-conversation-system-clear-at-2026-08-21" | "compact-2026-09-04" | "inline-tools-2026-09-15" | "mcp-client-2026-09-15" | "ce-plugins-2026-09-01" | "spend-limit-reads-2026-09-26" | "telemetry-destinations-2026-08-11" | "webhooks-2026-10-07" | "admin-user-sign-out-2026-10-08" | "message-threads-2026-08-12" | "analytics-usage-cost-2026-08-24" | "experimental-claude-tag-2026-10-21" | "admin-ip-allowlist-2026-10-22" | "ce-claude-code-managed-settings-2026-10-06" | "ce-connectors-2026-09-16" | "ce-project-tags-2026-10-09" | "efs-2026-10-01" | "google-managed-data-controls-2026-09-01" | "mcp-client-2026-11-21" | "platform-efs-attestation-2026-11-05" | "resumption-2026-10-08" | "thinking-display-titles-2026-12-01" | "user-profiles-billing-2026-10-01";

/** A limit Anthropic has placed on the entity this profile represents and not yet resolved, discriminated by `type`: `restriction` or `ban`. More types may be added; read a `type` you do not recognize as `restriction`. */
type BetaUserProfileEnforcementAction = BetaUserProfileEnforcementActionRestriction | BetaUserProfileEnforcementActionBan;

/** Anthropic's enforcement status of this profile: `unrestricted`, `pending`, `restricted` or `banned`. More values may be added; read a value you do not recognize as `restricted`. */
type BetaUserProfileEnforcementStatus = "unrestricted" | "pending" | "restricted" | "banned";

/** Details about the entity this profile represents, as the platform states them. Anthropic does not verify them. Every field is present, `null` until the platform supplies a value. */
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

/** A recorded policy attestation and how the platform established it, discriminated by `type`: `list`, `policy` or `unspecified`. Treat a `type` you do not recognize as `unspecified`; more may be added. */
type BetaUserProfilePolicyAttestation = BetaUserProfilePolicyAttestationListMatch | BetaUserProfilePolicyAttestationDefinition | BetaUserProfilePolicyAttestationUnspecified;

/** A user profile's standing in each program. A program is a set of capabilities or exemptions that Anthropic approves for the entity the profile represents. A program reads `null` when the profile has no status in it, when the caller's organization is not entitled to read programs, or when the response does not report that program. Retrieving the profile reports every program. Anthropic may add programs; ignore a key you do not recognize. */
interface BetaUserProfilePrograms {
  /** The profile's standing in the Cyber Verification Program. `null` when the profile has no status in it. Only retrieving the profile gives the full answer: a list or update response can show `null`, or a status other than `active`, for a profile that reads `active` when retrieved. */
  cyber: BetaUserProfileCyberProgram | null;
  /** The profile's standing in Enterprise Frontier Safeguards. `null` unless the platform's attestation for the program is in place on this profile, or the entity it represents has applied to the program. A list of user profiles does not report this program: there it reads `null` for every profile, so retrieve the profile to read it. */
  efs: BetaUserProfileEfsProgram | null;
}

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

/** The next step on this enforcement action: `verify` means the end user can clear the action by passing an identity check. More values may be added; read a value you do not recognize as `null`. */
type BetaUserProfileEnforcementActionNextStep = "verify";

/** Why Anthropic placed this enforcement action: `unsupported_region`, `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or `unspecified`. More values may be added; read a value you do not recognize as `unspecified`. */
type BetaUserProfileEnforcementActionReason = "unsupported_region" | "fraud_or_abuse" | "high_harm" | "usage_policy_violation" | "account_compromise" | "unspecified";

/** The attestation was recorded without saying how it was established. */
interface BetaUserProfilePolicyAttestationUnspecified {
  type: "unspecified";
}

/** A user profile's standing in the Cyber Verification Program, which relaxes cyber safeguards for requests that name the profile. */
interface BetaUserProfileCyberProgram {
  /** What a request that names the profile must allow to get the relaxed safeguards of every `active` tier. `null` when no tier is `active`, and wherever `tiers` is `{}`. */
  requirements: BetaUserProfileCyberRequirements | null;
  /** `active` when at least one tier is `active`, or when the profile has the program's access to earlier models. That access is not a tier: a profile that has it alone reads `active` with every tier `inactive`, or with `tiers` `{}` on a response that does not report tiers. When nothing is `active`, `pending` means that an application or enrollment is under review, or that what Anthropic approved does not yet apply to this profile, and `rejected` means that the application or enrollment was declined. */
  status: BetaUserProfileProgramStatus;
  /** The program's tiers, keyed by tier: `a` (Specialized Access), `b` (Red Team Access) and `c` (Defense Access). A response reports either every tier or none. When it reports them, as retrieving the profile normally does, every tier has a key, whether or not it applies to the profile. When it does not, as in the list of user profiles, `tiers` is `{}`, which does not mean that the tiers are inactive. No tier implies another, so read the tier you need. Anthropic may add tiers; ignore a key you do not recognize. */
  tiers: Record<string, BetaUserProfileCyberTier>;
}

/** A user profile's standing in Enterprise Frontier Safeguards, a program under which Anthropic approves the entity the profile represents and may approve any of the program's features. */
interface BetaUserProfileEfsProgram {
  /** The program's features, keyed by feature: `data_retention_exemption` (use of models that normally require data retention, without the data being retained), `cmek` (customer-managed encryption keys) and `storage` (customer-owned storage). Every feature that the caller's organization may read has a key, whether or not it is approved; a missing key does not mean that the feature is inactive. Anthropic may add features; ignore a key you do not recognize. */
  features: Record<string, BetaUserProfileEfsFeature>;
  /** Anthropic's decision on the entity the profile represents: `pending` while it is awaited, `active` once Anthropic has approved the entity for the program, or `rejected` once Anthropic has declined or has removed the entity from the program. `active` does not mean that any one feature is approved: read the feature you need in `features`. */
  status: BetaUserProfileProgramStatus;
}

/** One feature of Enterprise Frontier Safeguards. */
interface BetaUserProfileEfsFeature {
  /** `active` when Anthropic has approved the entity the profile represents to use the feature, otherwise `inactive`. `active` does not mean that the feature is set up or switched on, which is a separate step. */
  status: "active" | "inactive";
}

/** What a request that names the profile must allow to get the relaxed safeguards of the profile's `active` tiers. A field reads `true` when at least one of those tiers has the requirement and Anthropic has not waived it on that tier for the profile. A request that does not meet a requirement is still served, without the relaxed safeguards of the tiers that have it. The values differ between profiles and can change, so read them rather than assuming them. */
interface BetaUserProfileCyberRequirements {
  /** Whether Anthropic must be able to retain the request's inference data. */
  data_retention: boolean;
  /** Whether Anthropic personnel must be allowed to review the data retained from the request. */
  human_review: boolean;
}

/** A user profile's status in a program. Each program's `status` field says what the values mean there. */
type BetaUserProfileProgramStatus =
  /** The profile is in the program. */
  | "active"
  /** The profile is not in the program yet, and something is still awaited. */
  | "pending"
  /** The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval. */
  | "rejected";

/** One tier of the Cyber Verification Program. */
interface BetaUserProfileCyberTier {
  /** `active` when the tier applies to the profile, otherwise `inactive`. The response does not say why a tier is `inactive`: it can be in review, declined, withdrawn, never applied for, or approved but not applied to this profile. */
  status: "active" | "inactive";
}
```

## List User Profiles

- Signature: `client.beta.userProfiles.list(params?: UserProfileListParams, options?: RequestOptions): PageCursor<BetaUserProfile>`
- Endpoint: `GET /v1/user_profiles`

List the user profiles in your organization, newest first by default.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=typescript) for how to set up and manage profiles.

### Example request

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

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

// Automatically fetches more pages as needed.
for await (const betaUserProfile of client.beta.userProfiles.list()) {
  console.log(betaUserProfile.id);
}
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

// Automatically fetches more pages as needed.
for await (const betaUserProfile of client.beta.userProfiles.list()) {
  console.log(betaUserProfile.id);
}
```

### Example response (200)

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

### Parameters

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

## Get User Profile

- Signature: `client.beta.userProfiles.retrieve(userProfileID: string, params?: UserProfileRetrieveParams, options?: RequestOptions): BetaUserProfile`
- Endpoint: `GET /v1/user_profiles/{user_profile_id}`

Get a user profile by ID to check the details stored for it.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=typescript) for how to set up and manage profiles.

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaUserProfile = await client.beta.userProfiles.retrieve(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9"
);

console.log(betaUserProfile.id);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaUserProfile = await client.beta.userProfiles.retrieve(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9"
);

console.log(betaUserProfile.id);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaUserProfile = await client.beta.userProfiles.retrieve(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9"
);

console.log(betaUserProfile.id);
```

### Example response (200)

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

### Parameters

```ts
/** The ID of the user profile to get (`uprof_...`). */
userProfileID: string; // path parameter

interface UserProfileRetrieveParams {
  /** Optional header to specify the beta version(s) you want to use. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

## Update User Profile

- Signature: `client.beta.userProfiles.update(userProfileID: string, params: UserProfileUpdateParams, options?: RequestOptions): BetaUserProfile`
- Endpoint: `POST /v1/user_profiles/{user_profile_id}`

Change the details of a user profile, leaving the fields that you don't send as they are.

See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=typescript#update-a-profile) for how each field is updated.

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaUserProfile = await client.beta.userProfiles.update(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  {}
);

console.log(betaUserProfile.id);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaUserProfile = await client.beta.userProfiles.update(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  {}
);

console.log(betaUserProfile.id);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaUserProfile = await client.beta.userProfiles.update(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  {}
);

console.log(betaUserProfile.id);
```

### Example response (200)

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

### Parameters

```ts
/** The ID of the user profile to update (`uprof_...`). */
userProfileID: string; // path parameter

interface UserProfileUpdateParams {
  /**
   * If present, replaces the stored access type. Omit to leave unchanged.
   * - `"application"`: The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.
   * - `"passthrough"`: The user profile represents a company that the platform resells Claude access to.
   */
  access_type?: "application" | "passthrough" | null;
  /** Details about the entity this profile represents, as the platform states them. Each field sent replaces the stored value; omit a field to leave it unchanged. Once set, a value cannot be cleared and `null` is rejected. Not accepted under the legacy `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers. */
  external_user_details?: BetaUserProfileExternalUserDetailsParams;
  /** Key-value pairs to merge into the stored metadata. Keys provided overwrite existing values. To remove a key, set its value to an empty string. Keys not provided are left unchanged. Maximum 16 keys, with keys up to 64 characters and values up to 512 characters. */
  metadata?: Record<string, string>;
  /** If present, replaces the stored name. Omit to leave unchanged. Maximum 255 characters. */
  name?: string | null; // minLength: 1, maxLength: 255
  /** Policy attestations to merge into the stored set, keyed by attestation key (for example `efs_edc_20261119`). Each value says how the platform established the attestation, and replaces the stored value whole. A key sent with `null` is withdrawn. Keys not provided are left unchanged. Keys must be attestation keys that Anthropic has published; any other key is rejected. Needs the `platform-efs-attestation-2026-11-05` beta header, and only platforms that Anthropic has approved for this can send it. */
  policy_attestations?: Record<string, BetaUserProfilePolicyAttestationParams | null>;
  /** Optional header to specify the beta version(s) you want to use. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

## Delete User Profile

- Signature: `client.beta.userProfiles.delete(userProfileID: string, params?: UserProfileDeleteParams, options?: RequestOptions): BetaDeletedUserProfile`
- Endpoint: `DELETE /v1/user_profiles/{user_profile_id}`

Delete a user profile, for example when the end customer closes their account.

Stop sending the profile's ID first. See the [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles?sdk_languages=typescript#delete-a-profile) for what happens after a delete.

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaDeletedUserProfile = await client.beta.userProfiles.delete(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9"
);

console.log(betaDeletedUserProfile.id);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaDeletedUserProfile = await client.beta.userProfiles.delete(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9"
);

console.log(betaDeletedUserProfile.id);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaDeletedUserProfile = await client.beta.userProfiles.delete(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9"
);

console.log(betaDeletedUserProfile.id);
```

### Example response (200)

```json
{
  "id": "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  "type": "user_profile_deleted",
  "user_profile_id": "uprof_011CZkZCu8hGbp5mYRQgUmz9"
}
```

### Parameters

```ts
/** The ID of the user profile to delete (`uprof_...`). */
userProfileID: string; // path parameter

interface UserProfileDeleteParams {
  /** Optional header to specify the beta version(s) you want to use. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

### Returns

```ts
interface BetaDeletedUserProfile {
  /** Object type. Always `user_profile_deleted`. */
  type: "user_profile_deleted";
  /** Identifier of the deleted user profile, prefixed `uprof_`. */
  user_profile_id: string;
  /**
   * Identifier of the deleted user profile, prefixed `uprof_`.
   * @deprecated Use `user_profile_id` instead; `id` always has the same value.
   */
  id: string;
}
```

## Create Enrollment URL

- Signature: `client.beta.userProfiles.createEnrollmentURL(userProfileID: string, params?: UserProfileCreateEnrollmentURLParams, options?: RequestOptions): BetaUserProfileEnrollmentURL`
- Endpoint: `POST /v1/user_profiles/{user_profile_id}/enrollment_url`

Create a link that sends the profile's end customer to the Verification Portal from Claude Platform on AWS.

On the Claude API, create an action URL instead. See [Send an end customer a link to the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal?sdk_languages=typescript) for when to create the link and what the end customer sees.

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaUserProfileEnrollmentURL = await client.beta.userProfiles.createEnrollmentURL(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9"
);

console.log(betaUserProfileEnrollmentURL.expires_at);
```

### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaUserProfileEnrollmentURL = await client.beta.userProfiles.createEnrollmentURL(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9"
);

console.log(betaUserProfileEnrollmentURL.expires_at);
```

### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaUserProfileEnrollmentURL = await client.beta.userProfiles.createEnrollmentURL(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9"
);

console.log(betaUserProfileEnrollmentURL.expires_at);
```

### Example response (200)

```json
{
  "expires_at": "2026-03-15T10:15:00Z",
  "type": "enrollment_url",
  "url": "https://platform.claude.com/user-profiles/enrollment/M3J0bGJxZ2ppMnptbnB1"
}
```

### Parameters

```ts
/** The ID of the user profile to create an enrollment URL for (`uprof_...`). */
userProfileID: string; // path parameter

interface UserProfileCreateEnrollmentURLParams {
  /** Optional header to specify the beta version(s) you want to use. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

### Returns

```ts
/** A URL to give to the entity that a user profile represents, so that the entity can enroll in a program. */
interface BetaUserProfileEnrollmentURL {
  /** Object type. Always `enrollment_url`. */
  type: "enrollment_url";
  /** When this enrollment URL expires, in RFC 3339 format. */
  expires_at: string; // format: date-time
  /** Enrollment URL to send to the end user. Valid until `expires_at`. */
  url: string;
}
```

## User Profiles › Action URLs

### Create Action URL

- Signature: `client.beta.userProfiles.actionURLs.create(userProfileID: string, params: ActionURLCreateParams, options?: RequestOptions): BetaUserProfileActionURL`
- Endpoint: `POST /v1/user_profiles/{user_profile_id}/action_urls`

Create a link that sends the profile's end customer to the Verification Portal.

See [Send an end customer a link to the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal?sdk_languages=typescript) for when to create the link and what the end customer sees.

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaUserProfileActionURL = await client.beta.userProfiles.actionURLs.create(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  { action: { type: "enroll_end_user" } }
);

console.log(betaUserProfileActionURL.expires_at);
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaUserProfileActionURL = await client.beta.userProfiles.actionURLs.create(
  "uprof_011CZkZCu8hGbp5mYRQgUmz9",
  { action: { type: "enroll_end_user" } }
);

console.log(betaUserProfileActionURL.expires_at);
```

#### Example response (200)

```json
{
  "expires_at": "2026-03-15T10:15:00Z",
  "type": "user_profile_action_url",
  "url": "https://platform.claude.com/user-profiles/enrollment/M3J0bGJxZ2ppMnptbnB1"
}
```

#### Parameters

```ts
/** The ID of the user profile the action is for (`uprof_...`). */
userProfileID: string; // path parameter

interface ActionURLCreateParams {
  /** The action that the person who opens the URL takes. */
  action: BetaUserProfileEnrollEndUserAction;
  /** Optional header to specify the beta version(s) you want to use. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Returns

```ts
/** A URL to give to the person who takes the requested action. */
interface BetaUserProfileActionURL {
  /** Object type. Always `user_profile_action_url`. */
  type: "user_profile_action_url";
  /** When the URL stops working, in RFC 3339 format. */
  expires_at: string; // format: date-time
  /** The URL to give to the person who takes the action. Anyone who holds it can open it until `expires_at`. */
  url: string;
}
```

#### Types

```ts
interface BetaUserProfileEnrollEndUserAction {
  type: "enroll_end_user";
}
```

## User Profiles › Eligibility Lists

### List Eligibility Lists

- Signature: `client.beta.userProfiles.eligibilityLists.list(params: EligibilityListListParams, options?: RequestOptions): PageCursor<BetaEligibilityList>`
- Endpoint: `GET /v1/user_profiles/eligibility_lists`
- Beta header: `anthropic-beta: platform-efs-attestation-2026-11-05`

List the versions of the eligibility list that `policy` names, newest first. To learn whether the newest version has changed from the one you hold, send `limit=1` and compare the `id`. Only platforms that Anthropic has approved for this can call it.

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

// Automatically fetches more pages as needed.
for await (const betaEligibilityList of client.beta.userProfiles.eligibilityLists.list({
  policy: "policy"
})) {
  console.log(betaEligibilityList.id);
}
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

// Automatically fetches more pages as needed.
for await (const betaEligibilityList of client.beta.userProfiles.eligibilityLists.list({
  policy: "policy"
})) {
  console.log(betaEligibilityList.id);
}
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

// Automatically fetches more pages as needed.
for await (const betaEligibilityList of client.beta.userProfiles.eligibilityLists.list({
  policy: "policy"
})) {
  console.log(betaEligibilityList.id);
}
```

#### Example response (200)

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

#### Parameters

```ts
interface EligibilityListListParams {
  /** The policy attestation key that names the list. A value that names no list returns no versions. */
  policy: string; // query parameter
  /** The maximum number of versions to return, from 1 to 1000. Defaults to 20. */
  limit?: number; // query parameter, format: int32
  /** The cursor for the page to return, taken from `next_page` in a previous response. Leave it out to get the first page. */
  page?: string; // query parameter
  /** This endpoint is in beta: requests must send `platform-efs-attestation-2026-11-05` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Returns

```ts
/** One version of an eligibility list: the organizations that Anthropic has determined meet the definition in one of its policies. Each version is complete, is one file, and never changes. */
interface BetaEligibilityList {
  /** Object type. Always `eligibility_list`. */
  type: "eligibility_list";
  /** Unique identifier for this version, prefixed `elst_`. Each version of a list has a new one. */
  id: string;
  /** When Anthropic published this version, in RFC 3339 format. */
  created_at: string; // format: date-time
  /** The length and hash of this version's file, for checking a downloaded copy. */
  file: BetaEligibilityListFile;
  /** The policy attestation key that names this version's list. */
  policy: string;
}
```

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=typescript).

- `AuthorizationCheckUnavailableError` (HTTP status 503, error code `authorization_check_unavailable`)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

#### Types

```ts
interface BetaEligibilityListFile {
  /** The SHA-256 of the file's bytes, as 64 lowercase hexadecimal characters. */
  sha256: string;
  /** The file's length in bytes. */
  size_bytes: number; // format: int32
}
```

### Get Eligibility List

- Signature: `client.beta.userProfiles.eligibilityLists.retrieve(eligibilityListID: string, params?: EligibilityListRetrieveParams, options?: RequestOptions): BetaEligibilityList`
- Endpoint: `GET /v1/user_profiles/eligibility_lists/{eligibility_list_id}`
- Beta header: `anthropic-beta: platform-efs-attestation-2026-11-05`

Read one version of an eligibility list. Only platforms that Anthropic has approved for this can call it.

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaEligibilityList = await client.beta.userProfiles.eligibilityLists.retrieve(
  "elst_011CZkZEw1jJdr7oATSiWoB2"
);

console.log(betaEligibilityList.id);
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const betaEligibilityList = await client.beta.userProfiles.eligibilityLists.retrieve(
  "elst_011CZkZEw1jJdr7oATSiWoB2"
);

console.log(betaEligibilityList.id);
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const betaEligibilityList = await client.beta.userProfiles.eligibilityLists.retrieve(
  "elst_011CZkZEw1jJdr7oATSiWoB2"
);

console.log(betaEligibilityList.id);
```

#### Example response (200)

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

#### Parameters

```ts
/** The ID of the version to read (`elst_...`). */
eligibilityListID: string; // path parameter

interface EligibilityListRetrieveParams {
  /** This endpoint is in beta: requests must send `platform-efs-attestation-2026-11-05` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=typescript).

- `BetaEligibilityListNotFoundError` (HTTP status 404, error code `eligibility_list_not_found`)

  No version of an eligibility list that the organization can read has this ID.

- `AuthorizationCheckUnavailableError` (HTTP status 503, error code `authorization_check_unavailable`)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

### Download Eligibility List

- Signature: `client.beta.userProfiles.eligibilityLists.download(eligibilityListID: string, params?: EligibilityListDownloadParams, options?: RequestOptions): Response`
- Endpoint: `GET /v1/user_profiles/eligibility_lists/{eligibility_list_id}/content`
- Beta header: `anthropic-beta: platform-efs-attestation-2026-11-05`

Download the file of one version of an eligibility list. Compare the copy's length and SHA-256 with the version's `file.size_bytes` and `file.sha256`, and download again if either differs. Only platforms that Anthropic has approved for this can call it.

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const response = await client.beta.userProfiles.eligibilityLists.download(
  "elst_011CZkZEw1jJdr7oATSiWoB2"
);

console.log(response);

const content = await response.blob();
console.log(content);
```

#### Example request (Claude Platform on AWS)

```ts
import { AnthropicAws } from "@anthropic-ai/aws-sdk";

const client = new AnthropicAws();

const response = await client.beta.userProfiles.eligibilityLists.download(
  "elst_011CZkZEw1jJdr7oATSiWoB2"
);

console.log(response);

const content = await response.blob();
console.log(content);
```

#### Example request (Google Cloud, Anthropic managed)

```ts
import { AnthropicGoogleCloud } from "@anthropic-ai/google-cloud-sdk";

const client = new AnthropicGoogleCloud();

const response = await client.beta.userProfiles.eligibilityLists.download(
  "elst_011CZkZEw1jJdr7oATSiWoB2"
);

console.log(response);

const content = await response.blob();
console.log(content);
```

#### Parameters

```ts
/** The ID of the version whose file to download (`elst_...`). */
eligibilityListID: string; // path parameter

interface EligibilityListDownloadParams {
  /** This endpoint is in beta: requests must send `platform-efs-attestation-2026-11-05` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=typescript).

- `BetaEligibilityListFileRetiredError` (HTTP status 404, error code `eligibility_list_file_retired`)

  The version's file has been retired. List the versions again and download the newest.

- `BetaEligibilityListNotFoundError` (HTTP status 404, error code `eligibility_list_not_found`)

  No version of an eligibility list that the organization can read has this ID.

- `AuthorizationCheckUnavailableError` (HTTP status 503, error code `authorization_check_unavailable`)

  One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.

## User Profiles › Providers › Google › Data Controls

### Get Google-Managed Data Controls

- Signature: `client.beta.userProfiles.providers.google.dataControls.retrieve(userProfileID: string, params?: DataControlRetrieveParams, options?: RequestOptions): BetaGoogleManagedDataControls`
- Endpoint: `GET /v1/user_profiles/{user_profile_id}/providers/google/data_controls`
- Beta header: `anthropic-beta: google-managed-data-controls-2026-09-01`

Get the profile's encryption keys and storage buckets for Claude on Google Cloud's Agent Platform, with each region's status.

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaGoogleManagedDataControls =
  await client.beta.userProfiles.providers.google.dataControls.retrieve(
    "uprof_011CZkZCu8hGbp5mYRQgUmz9"
  );

console.log(betaGoogleManagedDataControls.user_profile_id);
```

#### Example response (200)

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

#### Parameters

```ts
/** The ID of the user profile whose Google-managed data controls to retrieve (`uprof_...`). */
userProfileID: string; // path parameter

interface DataControlRetrieveParams {
  /** This endpoint is in beta: requests must send `google-managed-data-controls-2026-09-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Returns

```ts
/** A user profile's encryption key and storage bucket settings for Claude on Google Cloud's Agent Platform. Every user profile has one of these objects. You can read and update it, but not create or delete it. Keys and buckets are set for each region. A request's region depends on the Google endpoint it is sent to: `us` is the US multi-region endpoint and the regional endpoint of every location whose name starts with `us-`, `eu` is the EU multi-region endpoint and the regional endpoint of every location whose name starts with `europe-`, `sg` is the `asia-southeast1` regional endpoint, and `global` is the global endpoint, wherever Google serves the request. Anthropic may add regions. */
interface BetaGoogleManagedDataControls {
  /** Object type. Always `google_managed_data_controls`. */
  type: "google_managed_data_controls";
  /** The label value that every bucket set up for this profile must have. It never changes. */
  bucket_label_value: string;
  /** The customer-managed encryption key control: the key in the end customer's Google Cloud KMS that is set for each region. */
  cmek: BetaGoogleManagedCMEKControl;
  /** The customer-owned storage control: the end customer's Cloud Storage bucket that is set for each region. */
  storage: BetaGoogleManagedStorageControl;
  /** When an update last changed a control, or a region's status last changed, in RFC 3339 format. A region that starts or stops reading `suspended`, a change to `last_checked_at` alone, and the removal of a retired entry do not count. */
  updated_at: string; // format: date-time
  /** The ID of the user profile that these controls belong to (`uprof_...`). */
  user_profile_id: string;
}
```

#### Types

```ts
type BetaGoogleManagedCMEKControl = BetaGoogleManagedCMEKDisabled | BetaGoogleManagedCMEKEnabled;

type BetaGoogleManagedStorageControl = BetaGoogleManagedStorageDisabled | BetaGoogleManagedStorageEnabled;

/** The control is off and has no keys. */
interface BetaGoogleManagedCMEKDisabled {
  type: "disabled";
  /** Keys that a region has retired, earliest `expires_at` first. */
  retired_keys: Array<BetaGoogleManagedRetiredKey>;
}

/** The control is on and has a key for at least one region. */
interface BetaGoogleManagedCMEKEnabled {
  type: "enabled";
  /** The ID of the External Key configured for each region (`ekey_...`), keyed by region code. A region with no key is left out. */
  external_key_ids: Record<string, string>;
  /** Keys that a region has retired, earliest `expires_at` first. */
  retired_keys: Array<BetaGoogleManagedRetiredKey>;
  /** Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions. */
  status: Record<string, BetaGoogleManagedCMEKRegionStatus>;
}

interface BetaGoogleManagedRetiredKey {
  /** When this entry is removed, in RFC 3339 format. */
  expires_at: string; // format: date-time
  /** The ID of the retired External Key (`ekey_...`). */
  external_key_id: string;
  /** The code of the region that retired the key. */
  region: string;
}

type BetaGoogleManagedCMEKRegionStatus = BetaGoogleManagedCMEKRegionNotConfigured | BetaGoogleManagedCMEKRegionPending | BetaGoogleManagedCMEKRegionActive | BetaGoogleManagedCMEKRegionFailed | BetaGoogleManagedCMEKRegionSuspended;

/** No key is set for this region. */
interface BetaGoogleManagedCMEKRegionNotConfigured {
  type: "not_configured";
  /** The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key. */
  effective_external_key_id: string | null;
}

/** The region is validating the configured key, or the key has passed validation and the region has not started to apply it. */
interface BetaGoogleManagedCMEKRegionPending {
  type: "pending";
  /** The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key. */
  effective_external_key_id: string | null;
  /** Why the latest validation attempt failed. `null` when no attempt has failed. */
  error: string | null;
}

/** The configured key passed validation, and the region applies it. */
interface BetaGoogleManagedCMEKRegionActive {
  type: "active";
  /** The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key. */
  effective_external_key_id: string | null;
  /** Why Google Cloud KMS refused the region's latest use of the key. `null` when the region has no refusal to report. A `null` does not mean that the key works. */
  error: string | null;
  /** When the region last got a successful answer from Google Cloud KMS for the key, in RFC 3339 format. `null` when it has none to report. */
  last_checked_at: string | null; // format: date-time
  /** When the status last became `active`, in RFC 3339 format. */
  validated_at: string; // format: date-time
}

/** The region stopped retrying validation before the configured key passed. To restart validation, send the region a key again. It can be the same key. */
interface BetaGoogleManagedCMEKRegionFailed {
  type: "failed";
  /** The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key. */
  effective_external_key_id: string | null;
  /** Why the region cannot use the configured key. */
  error: string;
}

/** Anthropic has withdrawn or paused its approval of customer-managed keys for this profile, so the region does not apply the control. */
interface BetaGoogleManagedCMEKRegionSuspended {
  type: "suspended";
  /** The ID of the External Key that the region applies now (`ekey_...`). While a replacement key is `pending` or `failed`, this is the previous key. `null` when the region applies no key. */
  effective_external_key_id: string | null;
}

/** The control is off and has no buckets. */
interface BetaGoogleManagedStorageDisabled {
  type: "disabled";
  /** Buckets that a region has retired, earliest `expires_at` first. */
  retired_buckets: Array<BetaGoogleManagedRetiredBucket>;
}

/** The control is on and has a bucket for at least one region. */
interface BetaGoogleManagedStorageEnabled {
  type: "enabled";
  /** The bucket configured for each region, keyed by region code. A region with no bucket is left out. */
  buckets: Record<string, BetaGoogleManagedStorageBucket>;
  /** Buckets that a region has retired, earliest `expires_at` first. */
  retired_buckets: Array<BetaGoogleManagedRetiredBucket>;
  /** Each region's status for the control, keyed by region code. A region that your organization is not offered may have no entry, and Anthropic may add regions. */
  status: Record<string, BetaGoogleManagedStorageRegionStatus>;
}

interface BetaGoogleManagedRetiredBucket {
  /** The bucket's Cloud Storage name. */
  bucket_name: string;
  /** When this entry is removed, in RFC 3339 format. */
  expires_at: string; // format: date-time
  /** The number of the Google Cloud project that holds the bucket, in decimal. */
  project_number: string;
  /** The code of the region that retired the bucket. */
  region: string;
}

interface BetaGoogleManagedStorageBucket {
  /** The bucket's Cloud Storage name. */
  bucket_name: string;
  /** The resource name of the Cloud KMS key that the bucket encrypts objects under by default. `null` until the region has confirmed the bucket, and when the bucket has no default key. */
  kms_key_name: string | null;
  /** The bucket's location, as Cloud Storage reports it. `null` until the region has confirmed the bucket. */
  location: string | null;
  /** The ID of the project that holds the bucket. `null` until the region has confirmed the bucket. */
  project_id: string | null;
  /** The number of the Google Cloud project that holds the bucket, in decimal. */
  project_number: string;
}

type BetaGoogleManagedStorageRegionStatus = BetaGoogleManagedStorageRegionNotConfigured | BetaGoogleManagedStorageRegionPending | BetaGoogleManagedStorageRegionActive | BetaGoogleManagedStorageRegionFailed | BetaGoogleManagedStorageRegionSuspended;

/** No bucket is set for this region. */
interface BetaGoogleManagedStorageRegionNotConfigured {
  type: "not_configured";
  /** The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket. */
  effective_bucket: BetaGoogleManagedBucketReference | null;
}

/** The region is verifying the configured bucket. */
interface BetaGoogleManagedStorageRegionPending {
  type: "pending";
  /** The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket. */
  effective_bucket: BetaGoogleManagedBucketReference | null;
  /** The checks that the latest reported verification attempt failed. Empty when none has failed. */
  failed_checks: Array<BetaGoogleManagedStorageFailedCheck>;
}

/** The configured bucket passed verification, and the region applies it. */
interface BetaGoogleManagedStorageRegionActive {
  type: "active";
  /** The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket. */
  effective_bucket: BetaGoogleManagedBucketReference | null;
  /** The checks that the latest reported daily verification failed. Empty when it passed. */
  failed_checks: Array<BetaGoogleManagedStorageFailedCheck>;
  /** When the status last became `active`, in RFC 3339 format. */
  validated_at: string; // format: date-time
}

/** The region stopped retrying verification before the configured bucket passed. To restart verification, send the region a bucket again. It can be the same bucket. */
interface BetaGoogleManagedStorageRegionFailed {
  type: "failed";
  /** The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket. */
  effective_bucket: BetaGoogleManagedBucketReference | null;
  /** The checks that the last reported verification attempt failed. */
  failed_checks: Array<BetaGoogleManagedStorageFailedCheck>;
}

/** Anthropic has withdrawn or paused its approval of customer-owned storage for this profile, so the region does not apply the control. */
interface BetaGoogleManagedStorageRegionSuspended {
  type: "suspended";
  /** The bucket that the region applies now. While a replacement bucket is `pending` or `failed`, this is the previous bucket. `null` when the region applies no bucket. */
  effective_bucket: BetaGoogleManagedBucketReference | null;
}

interface BetaGoogleManagedBucketReference {
  /** The bucket's Cloud Storage name. */
  bucket_name: string;
  /** The number of the Google Cloud project that holds the bucket, in decimal. */
  project_number: string;
}

interface BetaGoogleManagedStorageFailedCheck {
  /** Which check failed, such as `label_mismatch` or `grant_mismatch`. Anthropic may add values. */
  check: "label_mismatch" | "location_mismatch" | "encryption" | "versioning" | "bucket_settings" | "lifecycle_rules" | "deletion_policy" | "grant_mismatch" | "kms_key_refused" | "probe_failed" | "project_not_verified";
  /** What failed and, where the end customer can fix it, what to change. */
  message: string;
  /** On a check about one of the accounts that Anthropic uses to reach the bucket, that account's kind of access, such as `ingest`. `null` on any other check. Anthropic may add values. */
  role: "ingest" | "read" | "maintenance" | "media_erasure" | "verify" | null;
}
```

### Update Google-Managed Data Controls

- Signature: `client.beta.userProfiles.providers.google.dataControls.update(userProfileID: string, params: DataControlUpdateParams, options?: RequestOptions): BetaGoogleManagedDataControls`
- Endpoint: `POST /v1/user_profiles/{user_profile_id}/providers/google/data_controls`
- Beta header: `anthropic-beta: google-managed-data-controls-2026-09-01`

Turn a control on or off, or change the key or bucket set for a region. Controls and regions that you leave out stay as they are.

#### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

const betaGoogleManagedDataControls =
  await client.beta.userProfiles.providers.google.dataControls.update(
    "uprof_011CZkZCu8hGbp5mYRQgUmz9",
    {}
  );

console.log(betaGoogleManagedDataControls.user_profile_id);
```

#### Example response (200)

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

#### Parameters

```ts
/** The ID of the user profile whose Google-managed data controls to update (`uprof_...`). */
userProfileID: string; // path parameter

interface DataControlUpdateParams {
  /** The customer-managed encryption key control. Leave it out to keep the control as it is. Send `cmek`, `storage`, or both. */
  cmek?: BetaGoogleManagedCMEKControlParams;
  /** The customer-owned storage control. Leave it out to keep the control as it is. Send `cmek`, `storage`, or both. */
  storage?: BetaGoogleManagedStorageControlParams;
  /** This endpoint is in beta: requests must send `google-managed-data-controls-2026-09-01` in this header. */
  betas?: Array<AnthropicBeta>; // header parameter
  /** Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`). Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace. */
  workspace_id?: string; // header parameter
}
```

#### Types

```ts
type BetaGoogleManagedCMEKControlParams = BetaGoogleManagedCMEKDisabledParams | BetaGoogleManagedCMEKEnabledParams;

type BetaGoogleManagedStorageControlParams = BetaGoogleManagedStorageDisabledParams | BetaGoogleManagedStorageEnabledParams;

/** Turns the control off and removes every region's key. */
interface BetaGoogleManagedCMEKDisabledParams {
  type: "disabled";
}

/** Turns the control on, or changes its keys while it is on. */
interface BetaGoogleManagedCMEKEnabledParams {
  type: "enabled";
  /** The External Key to use in each region, keyed by region code, such as `us` or `eu`. An External Key ID (`ekey_...`) sets that region's key, `null` removes it, and a region you leave out keeps its key. While the control is on, at least one region must have a key. */
  external_key_ids?: Record<string, string | null> | null;
}

/** Turns the control off and removes every region's bucket. */
interface BetaGoogleManagedStorageDisabledParams {
  type: "disabled";
}

/** Turns the control on, or changes its buckets while it is on. */
interface BetaGoogleManagedStorageEnabledParams {
  type: "enabled";
  /** The bucket to use in each region, keyed by region code, such as `us` or `eu`. An object with `project_number` and `bucket_name` sets that region's bucket, `null` removes it, and a region you leave out keeps its bucket. A bucket can serve only one region. While the control is on, at least one region must have a bucket. */
  buckets?: Record<string, BetaGoogleManagedBucketReference | null>;
}
```
