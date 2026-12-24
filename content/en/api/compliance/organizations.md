---
title: Organizations
url: https://platform.claude.com/docs/en/api/compliance/organizations
---

# Organizations

## List organizations

**GET** `/v1/compliance/organizations`

List organizations under the parent organization.

Returns organizations sorted by creation date in ascending order. Use
`limit` and `page` to paginate: each response includes `has_more` and a
`next_page` token to pass on the next request.

### Query parameters

- `limit: optional number`

  Maximum results (default: 1000, max: 1000)

  default: 1000, minimum: 1, maximum: 1000

- `page: optional string`

  Opaque pagination token from a previous response's `next_page` field. Pass this to retrieve the next page of results. Clients should treat this value as an opaque string and not attempt to parse or interpret its contents, as the format may change without notice.

### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

### Returns

- `data: array of object`

  List of organizations sorted by creation date, ascending

  - `created_at: string`

    Organization creation time (RFC 3339 format)

  - `name: string`

    Organization name

  - `uuid: string`

    Unique identifier for the organization (UUID format)

  - `organization_type: optional "claude_enterprise" or "claude_platform" or "claude_team" or null`

    The kind of organization: `claude_enterprise` for a claude.ai organization on the Enterprise plan, `claude_team` for a claude.ai organization on the Team plan, or `claude_platform` for a Claude Console organization. Null for an organization of any other kind. More values can be added; treat a value you don't recognize as you would null.

    - `"claude_enterprise"`

    - `"claude_platform"`

    - `"claude_team"`

- `has_more: boolean`

  Whether more records exist beyond the current result set

- `next_page: optional string or null`

  Token to retrieve the next page. Use this as the 'page' parameter in your next request

### Example

```bash
curl https://api.anthropic.com/v1/compliance/organizations \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

#### Response (200)

```json
{
  "data": [
    {
      "created_at": "2025-03-12T18:22:41.123456+00:00",
      "name": "Acme Corp",
      "uuid": "a1b2c3d4-e5f6-4789-a012-3456789abcde",
      "organization_type": "claude_enterprise"
    }
  ],
  "has_more": true,
  "next_page": "cGFnZV90b2tlbl9leGFtcGxlXzE3MzQ1Njc4OTA="
}
```

## Domain types

### Organization List Response

- `OrganizationListResponse object`

  Information about an organization.

  - `created_at: string`

    Organization creation time (RFC 3339 format)

  - `name: string`

    Organization name

  - `uuid: string`

    Unique identifier for the organization (UUID format)

  - `organization_type: optional "claude_enterprise" or "claude_platform" or "claude_team" or null`

    The kind of organization: `claude_enterprise` for a claude.ai organization on the Enterprise plan, `claude_team` for a claude.ai organization on the Team plan, or `claude_platform` for a Claude Console organization. Null for an organization of any other kind. More values can be added; treat a value you don't recognize as you would null.

    - `"claude_enterprise"`

    - `"claude_platform"`

    - `"claude_team"`

## Organizations › Users

### List organization users

**GET** `/v1/compliance/organizations/{org_uuid}/users`

List current user members of an organization.

#### Path parameters

- `org_uuid: string`

  The organization UUID

#### Query parameters

- `limit: optional number`

  Maximum results (default: 500, max: 1000)

  default: 500, minimum: 1, maximum: 1000

- `page: optional string`

  Opaque pagination token from a previous response's `next_page` field. Pass this to retrieve the next page of results. Clients should treat this value as an opaque string and not attempt to parse or interpret its contents, as the format may change without notice.

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

- `data: array of object`

  List of current organization members sorted by organization join date ascending

  - `id: string`

    User identifier (tagged ID)

  - `created_at: string`

    User account creation timestamp

    format: date-time

  - `email: string`

    User's current email address

  - `full_name: string`

    User's current full name

  - `organization_role: "admin" or "billing" or "claude_code_user" or 8 more`

    User's built-in role within the organization. This is distinct from any custom RBAC roles that may also be assigned.

    - `"admin"`

    - `"billing"`

    - `"claude_code_user"`

    - `"developer"`

    - `"managed"`

    - `"membership_admin"`

    - `"owner"`

    - `"parent_org_admin"`

    - `"parent_org_owner"`

    - `"primary_owner"`

    - `"user"`

- `has_more: boolean`

  Whether more records exist beyond the current result set

- `next_page: string or null`

  Token to retrieve the next page. Use this as the 'page' parameter in your next request

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/organizations/$ORG_UUID/users \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

```json
{
  "data": [
    {
      "id": "user_01WxYzAbCdEfGhJkMnPqRsTu",
      "created_at": "2025-03-12T18:22:41.123456Z",
      "email": "jane.doe@example.com",
      "full_name": "Jane Doe",
      "organization_role": "admin"
    }
  ],
  "has_more": true,
  "next_page": "cGFnZV90b2tlbl9leGFtcGxlXzE3MzQ1Njc4OTA="
}
```

## Organizations › User Preferences

### List organization members' personal preferences

**GET** `/v1/compliance/organizations/{org_uuid}/user_preferences`

This endpoint is in beta.

List the personal preferences of an organization's current members.

Returns each member's "Instructions for Claude" and Cowork "Global
instructions" text. Both are account-level settings: the same text is
returned under every Enterprise organization the member belongs to.
Any other organization, such as a Console organization or one on the
Team plan, returns a 404. Members are
listed in the order they joined the organization, oldest first; use
`limit` and `page` to paginate. A page may hold fewer than `limit`
rows, or none at all, without being the last page: the server bounds
the work it does per request. Follow `next_page` until it is `null`.

#### Path parameters

- `org_uuid: string`

  The organization's UUID

#### Query parameters

- `include_unset: optional boolean`

  When true, list every current member, with `null` for each value they have not set. By default only members with at least one value set are listed.

  default: false

- `limit: optional number`

  Maximum results (default: 20, max: 100)

  default: 20, minimum: 1, maximum: 100

- `page: optional string`

  Opaque pagination token from a previous response's `next_page` field. Pass this to retrieve the next page of results. Clients should treat this value as an opaque string and not attempt to parse or interpret its contents, as the format may change without notice.

- `"user_ids[]": optional array of string`

  Restrict the list to these users (max 10 per request). An entry that does not name a current member of the organization matches nothing. Omit to list every eligible member. Enumerate IDs via `GET /v1/compliance/organizations/{org_uuid}/users`.

  maxItems: 10

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

- `data: array of object`

  Current organization members in the order they joined the organization, oldest first. By default only members with at least one value set are listed; with `include_unset=true` every member is.

  - `conversation_preferences: string or null`

    The member's "Instructions for Claude" text from their personal settings, with leading and trailing whitespace removed. `null` when the member has never set it or has cleared it.

  - `cowork_global_instructions: string or null`

    The member's "Global instructions" text for Cowork, Claude's desktop agent, with leading and trailing whitespace removed. `null` when the member has never set it or has cleared it.

  - `user: object`

    The organization member.

    - `id: string`

      User identifier

    - `email_address: string`

      User's current email address

- `has_more: boolean`

  Whether there is a further page to request. A page can hold fewer records than `limit`, or none, and still have more: the server bounds the work it does per request.

- `next_page: string or null`

  Token to retrieve the next page. Use this as the 'page' parameter in your next request; `null` on the last page.

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/organizations/$ORG_UUID/user_preferences \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

```json
{
  "data": [
    {
      "conversation_preferences": "Always answer in British English.",
      "cowork_global_instructions": "Prefer short status updates.",
      "user": {
        "id": "user_01WxYzAbCdEfGhJkMnPqRsTu",
        "email_address": "jane.doe@example.com"
      }
    }
  ],
  "has_more": true,
  "next_page": "cGFnZV90b2tlbl9leGFtcGxlXzE3MzQ1Njc4OTA="
}
```

## Organizations › Roles

### List Compliance Roles

**GET** `/v1/compliance/organizations/{org_uuid}/roles`

List Compliance Roles

#### Path parameters

- `org_uuid: string`

  The organization UUID

#### Query parameters

- `limit: optional number`

  Maximum results (default: 500, max: 1000)

  default: 500, minimum: 1, maximum: 1000

- `page: optional string`

  Opaque pagination token from a previous response's `next_page` field. Pass this to retrieve the next page of results. Clients should treat this value as an opaque string and not attempt to parse or interpret its contents, as the format may change without notice.

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

- `data: array of object`

  List of roles

  - `id: string`

    Role identifier (tagged ID)

  - `created_at: string or null`

    Role creation timestamp (RFC 3339)

    format: date-time

  - `description: string`

    Role description

  - `name: string`

    Role name

  - `updated_at: string or null`

    Role last-updated timestamp (RFC 3339)

    format: date-time

- `has_more: boolean`

  Whether more records exist beyond the current result set

- `next_page: string or null`

  Token to retrieve the next page. Use this as the 'page' parameter in your next request

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/organizations/$ORG_UUID/roles \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

```json
{
  "data": [
    {
      "id": "rbac_role_01SGBg3kEnZrdsVR2QmyJbvD",
      "created_at": "2025-03-12T18:22:41.123456Z",
      "description": "Full administrative access to organization settings and members",
      "name": "Organization Admin",
      "updated_at": "2025-03-14T09:05:17.456789Z"
    }
  ],
  "has_more": true,
  "next_page": "cGFnZV90b2tlbl9leGFtcGxlXzE3MzQ1Njc4OTA="
}
```

### Get Compliance Role

**GET** `/v1/compliance/organizations/{org_uuid}/roles/{role_id}`

Get Compliance Role

#### Path parameters

- `org_uuid: string`

  The organization UUID

- `role_id: string`

  The role ID (tagged ID, e.g., rbac_role_abc123)

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

- `id: string`

  Role identifier (tagged ID)

- `created_at: string or null`

  Role creation timestamp (RFC 3339)

  format: date-time

- `description: string`

  Role description

- `name: string`

  Role name

- `updated_at: string or null`

  Role last-updated timestamp (RFC 3339)

  format: date-time

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/organizations/$ORG_UUID/roles/$ROLE_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

```json
{
  "id": "rbac_role_01SGBg3kEnZrdsVR2QmyJbvD",
  "created_at": "2025-03-12T18:22:41.123456Z",
  "description": "Full administrative access to organization settings and members",
  "name": "Organization Admin",
  "updated_at": "2025-03-14T09:05:17.456789Z"
}
```

## Organizations › Roles › Permissions

### List Compliance Role Permissions

**GET** `/v1/compliance/organizations/{org_uuid}/roles/{role_id}/permissions`

List Compliance Role Permissions

#### Path parameters

- `org_uuid: string`

  The organization UUID

- `role_id: string`

  The role ID (tagged ID, e.g., rbac_role_abc123)

#### Query parameters

- `limit: optional number`

  Maximum results (default: 500, max: 1000)

  default: 500, minimum: 1, maximum: 1000

- `page: optional string`

  Opaque pagination token from a previous response's `next_page` field. Pass this to retrieve the next page of results. Clients should treat this value as an opaque string and not attempt to parse or interpret its contents, as the format may change without notice.

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

- `data: array of object`

  List of permissions

  - `action: string`

    Action permitted on the resource

  - `resource_id: string`

    Identifier of the resource the permission applies to

  - `resource_type: string`

    Type of resource the permission applies to

- `has_more: boolean`

  Whether more records exist beyond the current result set

- `next_page: string or null`

  Token to retrieve the next page. Use this as the 'page' parameter in your next request

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/organizations/$ORG_UUID/roles/$ROLE_ID/permissions \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

```json
{
  "data": [
    {
      "action": "claude_code",
      "resource_id": "a1b2c3d4-e5f6-4789-a012-3456789abcde",
      "resource_type": "organization"
    }
  ],
  "has_more": true,
  "next_page": "cGFnZV90b2tlbl9leGFtcGxlXzE3MzQ1Njc4OTA="
}
```

## Organizations › Settings

### Get effective organization settings

**GET** `/v1/compliance/organizations/{organization_id}/settings`

Retrieve the effective settings for an organization.

Returns the settings currently in force for the given organization — the
enforced state after all policies are applied, which may differ from what
is configured in the admin console. Limits from a member's role are not
reflected. Settings an organization's
administrators cannot change (for example, ones controlled by Anthropic
policy or not available to the organization) are omitted from the list.
Settings that report a compliance arrangement with Anthropic are the
exception. The HIPAA compliance and Access Transparency settings are always
included. The API zero data retention setting is reported for Claude Console
organizations. The Claude Code zero data retention, customer-managed
encryption keys (CMEK) and US-only inference settings are reported for
Claude Enterprise organizations, as is the HIPAA configuration for Claude
Code and Cowork. Each reports whether the arrangement is in place at the
organization level; a retention setting on an individual workspace is not
reflected.

The organization must belong to the API key's organization hierarchy;
unknown organizations and organizations outside the hierarchy return 404.
The verified_domains, identity_providers, organization_creation_blocked,
connector_domain_guard_enabled and centralized_management_enabled settings
describe the whole parent organization and are returned only to API keys
that are not restricted to a single organization. The
organization_creation_blocked and connector_domain_guard_enabled settings are
true only while the parent organization has a verified domain. The
compliance_api_logging_enabled setting reports whether compliance logging is
on for this organization, and is omitted on plans without the Compliance API.

#### Path parameters

- `organization_id: string`

  The organization's UUID

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

- `type: optional "effective_organization_settings"`

  default: effective_organization_settings

- `api_keys: array of object`

  Compliance API keys configured for the organization hierarchy, ordered by creation time ascending. Key secret values are never included.

  - `type: optional "compliance_api_key"`

    default: compliance_api_key

  - `id: string`

    Unique identifier for the API key.

  - `created_at: string`

    When the key was created.

    format: date-time

  - `created_by_id: string or null`

    Identifier of the user who created the key, or null when the key was created by automation or its creator's account no longer exists.

  - `is_active: boolean`

    Whether the key is currently active. A deactivated key is listed for audit visibility but cannot authenticate requests.

  - `name: string`

    The name given to the API key when it was created.

  - `scopes: array of string`

    The permission scopes granted to the key.

  - `expires_at: optional string or null`

    When the key will stop authenticating, or null when the key does not expire.

    format: date-time

- `organization_id: string`

- `settings: array of Boolean or Integer or String or 9 more`

  - `Boolean object`

    A setting whose enforced value is a single true/false flag.

    The words in quotes after "Admin setting" are the setting's label in organization
    settings. Labels can change, and can differ between organizations.

    - `type: optional "boolean"`

      default: boolean

    - `name: "access_transparency_enabled" or "ai_powered_artifacts_enabled" or "analytics_api_enabled" or 119 more`

      - `"access_transparency_enabled"`

        Whether Access Transparency is on for the whole organization. When false, it can still be on for individual workspaces.

      - `"ai_powered_artifacts_enabled"`

        Whether artifacts can use Claude. Admin setting: "AI-powered artifacts".

      - `"analytics_api_enabled"`

        Whether the Analytics API is on. Admin setting: "Analytics API".

      - `"api_workbench_feedback_collection_enabled"`

        Whether members of a Claude Console organization can rate responses in the Workbench and share that feedback with Anthropic.

      - `"api_zero_data_retention_enabled"`

        Whether Anthropic has turned on zero data retention for the Claude Console organization. This value might not apply to workspaces that have their own retention setting.

      - `"artifact_app_full_access_enabled"`

        Whether artifacts installed as apps can ask members for full access to their computer.

      - `"artifact_app_permissions_enabled"`

        Whether artifacts installed as apps can ask members for permission to use desktop features, such as notifications and keyboard shortcuts.

      - `"artifact_connectors_enabled"`

        Whether artifacts can use connectors. Admin setting: "Enable artifact connectors".

      - `"artifact_external_sharing_enabled"`

        Whether members can share artifacts by public link. When false, an admin can still allow a public link for a single artifact. Admin setting: "External sharing".

      - `"artifact_install_as_app_enabled"`

        Whether members can install artifacts as apps in Claude Desktop.

      - `"artifact_organization_wide_sharing_enabled"`

        Whether members can share artifacts with the whole organization. Admin setting: "Organization-wide sharing".

      - `"artifact_outside_organization_invites_enabled"`

        Whether members can invite people outside the organization to an artifact by email. A separate setting controls invitations within the parent organization. Admin setting: "Email invitations outside your organization".

      - `"artifact_presence_enabled"`

        Whether people can see who is viewing an artifact. Admin setting: "Viewer activity".

      - `"artifact_publishing_enabled"`

        Whether members can create, edit, and share artifacts. When false, some existing artifacts and links still work. Admin setting: "Artifacts".

      - `"artifact_type_dashboards_enabled"`

        Whether members can create artifacts of Anthropic's built-in Data type, such as dashboards. Admin setting: "Data", under "Artifact types".

      - `"artifact_type_design_enabled"`

        Whether members can create artifacts of Anthropic's built-in Design type. For standalone Claude Design, see `claude_design_enabled`. Admin setting: "Design", under "Artifact types".

      - `"artifact_type_docs_enabled"`

        Whether members can create artifacts of Anthropic's built-in Docs type. Admin setting: "Docs", under "Artifact types".

      - `"artifact_type_slides_enabled"`

        Whether members can create artifacts of Anthropic's built-in Slides type. Admin setting: "Slides", under "Artifact types".

      - `"ask_your_org_enabled"`

        Whether members can search across the organization's connected sources. Admin setting: "Ask your org", or the organization's own name for it.

      - `"browser_captcha_attempts_enabled"`

        Whether members can have Claude try to solve CAPTCHAs and other human verification challenges when it works in a browser.

      - `"browser_sign_in_code_lookup_enabled"`

        Whether members can have Claude find one-time sign-in codes and ask for approval to use them when it works in a browser.

      - `"built_in_browser_data_import_enabled"`

        Whether members can import cookies and site data from other browsers into the built-in browser. Admin setting: "Import cookies from other browsers".

      - `"built_in_browser_enabled"`

        Whether Claude can use the built-in browser of the Claude desktop app to open websites. Admin setting: "Built-in browser".

      - `"centralized_management_enabled"`

        Whether the parent organization is enrolled in Centralized Management.

      - `"chat_cowork_unified_enabled"`

        Whether unified Chat and Cowork is on. Admin setting: "Chat and Cowork unified".

      - `"chat_enabled"`

        Whether members can use chat. This setting also controls whether they can use projects outside Cowork. Admin setting: "Chat".

      - `"claude_academy_inference_enabled"`

        Whether members can use Claude in Claude Academy. Admin setting: "Claude in Academy".

      - `"claude_ai_ccr_support_sharing_enabled"`

        Whether the Anthropic support access setting for Claude Code sessions is on.

      - `"claude_ai_chat_external_sharing_enabled"`

        Whether members can share chats with people outside the organization.

      - `"claude_ai_chat_org_sharing_enabled"`

        Whether members can share a chat with everyone in the organization, unless another restriction prevents it. Admin setting: "Share chats with everyone in your organization".

      - `"claude_ai_chat_sharing_enabled"`

        Whether members can share chats. Admin setting: "Share chats".

      - `"claude_ai_feedback_collection_enabled"`

        Whether members can rate Claude's responses and share that feedback with Anthropic. Admin setting: "Rate chats".

      - `"claude_ai_integration_sharing_enabled"`

        Whether members can share chats that use connectors. Admin setting: "Share chats that use connectors".

      - `"claude_ai_skill_plugins_scanning_enabled"`

        Whether skills and plugins are scanned for security concerns when they are uploaded. A member's own uploads are not scanned if their custom role does not include scanning.

      - `"claude_code_desktop_bypass_permissions_enabled"`

        A former admin setting for Claude Code's bypass permissions mode. False does not mean that the mode is blocked. To block it, set `permissions.disableBypassPermissionsMode` to `disable` in Claude Code's managed settings.

      - `"claude_code_desktop_enabled"`

        Whether members can use Claude Code in the Claude desktop app. Admin setting: "Desktop", for Claude Code.

      - `"claude_code_fast_mode_enabled"`

        Whether members can use fast mode in Claude Code. Admin setting: "Fast mode".

      - `"claude_code_managed_settings_group_based"`

        Whether groups of members have their own Claude Code managed settings, in place of one configuration for the organization.

      - `"claude_code_metrics_logging_enabled"`

        Whether Claude Code sends usage metrics for the organization's analytics. Admin setting: "Claude Code analytics".

      - `"claude_code_remote_control_enabled"`

        Whether members can use claude.ai or the Claude mobile app to continue Claude Code sessions that run on their computer. Admin setting: "Remote Control".

      - `"claude_code_review_enabled"`

        Whether Claude can review the organization's pull requests through Code Review. When false, members can still start reviews from Claude Code. Admin setting: "Allow code review".

      - `"claude_code_review_tips_enabled"`

        Whether Claude adds tips about Code Review to pull requests. Admin setting: "Show tips on pull requests".

      - `"claude_code_routines_enabled"`

        Whether members can create scheduled and webhook-triggered tasks that run Claude Code in the cloud. Turning this setting off also turns off Cowork's scheduled tasks in the cloud. Claude Tag's scheduled tasks can still run. Admin setting: "Scheduled tasks".

      - `"claude_code_security_enabled"`

        Whether Claude Security is on. Admin setting: "Turn on for your organization", for Claude Security.

      - `"claude_code_trusted_devices_required"`

        Whether members must verify each new device before it can connect remotely to Claude on their computer. Admin setting: "Require trusted devices".

      - `"claude_code_web_enabled"`

        Whether members can use Claude Code in cloud sessions. Admin setting: "Cloud sessions".

      - `"claude_code_workflows_enabled"`

        Whether members can run dynamic workflows in Claude Code. Admin setting: "Dynamic workflows".

      - `"claude_design_enabled"`

        Whether members can access the projects that they have in standalone Claude Design. For designs that are artifacts, see `artifact_type_design_enabled`. Admin setting: "Enable for your organization", for Claude Design.

      - `"claude_enterprise_claude_code_zero_data_retention_enabled"`

        Whether zero data retention applies to Claude Code.

      - `"claude_for_apple_watch_enabled"`

        Whether members can use Claude for Apple Watch. Admin setting: "Claude for Apple Watch".

      - `"claude_in_chrome_enabled"`

        Whether members can use Claude in Chrome. Admin setting: "Claude in Chrome".

      - `"claude_in_slack_direct_messages_enabled"`

        Whether members can send direct messages to Claude Tag. Admin setting: "Allow direct messages", for Claude Tag.

      - `"claude_in_slack_enabled"`

        Whether members can use Claude Tag. Admin setting: "Claude Tag".

      - `"claude_in_slack_verified_domain_required"`

        Whether a member's Slack email address must be on a verified domain before they can connect Slack to their Claude account in this organization. Admin setting: "Restrict to your verified domains", for Claude Tag.

      - `"claude_science_auto_mode_enabled"`

        Whether members can use auto mode in the standalone Claude Science desktop app. In auto mode, Claude approves its own actions.

      - `"claude_science_custom_connectors_enabled"`

        Whether members can add custom connectors in the standalone Claude Science desktop app.

      - `"claude_science_custom_skills_enabled"`

        Whether members can add custom skills in the standalone Claude Science desktop app.

      - `"claude_science_enabled"`

        Whether the standalone Claude Science desktop app is on. Even when false, members might be able to use Claude Science in Claude.

      - `"claude_science_local_work_import_enabled"`

        Whether members can import Claude Science work into their account in the organization. This setting applies to work saved on their computer under another sign-in.

      - `"claude_science_managed_network_allowlist_enabled"`

        Whether the organization manages the network allowlist for the standalone Claude Science desktop app. If false, each member manages their own allowlist.

      - `"claude_science_memory_enabled"`

        Whether memory is on in the standalone Claude Science desktop app.

      - `"claude_science_modal_enabled"`

        Whether members can connect Modal cloud compute in the standalone Claude Science desktop app.

      - `"claude_science_scientific_model_endpoints_enabled"`

        Whether members can use scientific model endpoints in the standalone Claude Science desktop app.

      - `"claude_science_ssh_hosts_enabled"`

        Whether members can use SSH hosts with Claude Science.

      - `"cmek_enabled"`

        Whether the organization uses a customer-managed encryption key (CMEK). Admin setting: "Encryption keys".

      - `"code_execution_enabled"`

        Whether Claude can run code in the cloud and create files in chats. Cowork and Claude Code have their own settings. Admin setting: "Cloud code execution and file creation".

      - `"code_execution_network_egress_enabled"`

        Whether code that Claude runs in chats has network access. The value is false when code execution is off for chats, even if Cowork has network access. Admin setting: "Allow network egress".

      - `"compliance_api_logging_enabled"`

        Whether the organization's activities are recorded for the Compliance API. Admin setting: "Compliance API".

      - `"computer_access_enabled"`

        Whether members can let Claude access their computer's files, apps, and browser from scheduled tasks, Claude on the web, or the Claude mobile apps. For Claude Code Remote Control, see `claude_code_remote_control_enabled`. Admin setting: "Computer access".

      - `"connector_domain_guard_enabled"`

        Whether only the enterprise's Claude accounts can connect a service by signing in to it with an email address on a verified domain. This restriction applies to supported connectors. Admin setting: "Restrict verified-domain connectors to your enterprise".

      - `"connector_file_downloads_enabled"`

        Whether members can get files from connectors.

      - `"connector_file_uploads_enabled"`

        Whether members can send files to connectors.

      - `"connector_requests_enabled"`

        Whether members can ask for connectors that the organization does not have. Admin setting: "Let members request connectors".

      - `"connector_tools_default_always_allow"`

        Whether members can choose "Always allow" for a connector tool. Even when false, connector tools can run without approval in some places, such as scheduled tasks. Some organizations do not have an admin switch for this setting. For Cowork and cloud sessions, see also `cowork_mcp_always_allow_enabled`.

      - `"content_redaction_enabled"`

        Whether content redaction applies to the organization. This does not mean that Claude removes sensitive data from conversations. Admins cannot change this setting directly. It depends on arrangements with Anthropic, such as the HIPAA configuration or organization-wide zero data retention.

      - `"cowork_act_without_asking_mode_enabled"`

        Whether members can let Claude act without asking for approval in Cowork. In unified Chat and Cowork, this setting applies to scheduled tasks and the built-in browser. Admin setting: "Allow 'Skip all approvals' mode".

      - `"cowork_auto_mode_enabled"`

        Whether members can let Claude approve its own actions after a safety check. This setting applies to Cowork and to unified Chat and Cowork. Admin setting: "Allow Auto mode".

      - `"cowork_enabled"`

        Whether members can use Cowork as a separate product. For unified Chat and Cowork, see `chat_cowork_unified_enabled`. Admin setting: "Enable for your organization", for Cowork.

      - `"cowork_live_artifacts_enabled"`

        Whether members can use and share Live Artifacts, which are pages that Cowork saves on a member's computer. Admin setting: "Live Artifacts in Cowork".

      - `"cowork_mcp_always_allow_enabled"`

        Whether members can choose "Always allow" for connector tools that can make changes. This setting applies to Cowork, cloud sessions, and unified Chat and Cowork. Even when false, scheduled tasks can run these tools without approval. Admin setting: "Allow 'Always allow' for connector tools".

      - `"cowork_otlp_export_configured"`

        Whether an OpenTelemetry endpoint is set for Cowork monitoring.

      - `"desktop_extension_allowlist_enabled"`

        Whether members can install only the desktop extensions on the organization's allowlist. Admin setting: "Desktop extension allowlist".

      - `"directory_sync_enabled"`

        Whether directory sync (SCIM) is on.

      - `"discoverability_enabled"`

        Whether people can find the organization by their email domain and either join or ask to join. `discoverable_domains` lists the eligible domains. Admin setting: "Discoverable", in the list of domains.

      - `"efficient_mode_enabled"`

        Whether efficient mode is on for unified Chat and Cowork.

      - `"frontier_data_use_enabled"`

        Whether the frontier services data use setting is on.

      - `"group_skill_sharing_enabled"`

        Whether members can share skills and plugins with groups.

      - `"hipaa_claude_code_cowork_restrictions_enabled"`

        Whether the HIPAA configuration also applies to Claude Code and Cowork in local mode.

      - `"hipaa_compliance_enabled"`

        Whether the organization has the HIPAA configuration. Admin setting: "HIPAA configuration".

      - `"inference_hooks_enabled"`

        Whether Inference hooks are allowed for the organization. To see whether prompts are inspected, check `inference_hooks_configuration`. Admin setting: "Allow for your organization", under "Inference hooks".

      - `"inline_visualizations_enabled"`

        Whether Claude can show interactive charts and diagrams in a conversation. Admin setting: "Inline visualizations".

      - `"invite_link_enabled"`

        Whether people can join with an invite link. Admin setting: "Invite link".

      - `"ip_allowlist_enabled"`

        Whether access is limited to the addresses in `ip_allowlist_ip_ranges`. Admin setting: "IP allowlist".

      - `"join_request_auto_approval_enabled"`

        Whether people can join without an admin's approval when a member invites them or when they find the organization. Admin setting: "New member approval".

      - `"location_metadata_enabled"`

        Whether Claude can use members' approximate location (city or region). Admin setting: "Location metadata".

      - `"managed_mobile_apps_enabled"`

        Whether the organization allows Claude for Intune. True does not mean that the app is set up. Admin setting: "Mobile app restriction".

      - `"member_invites_enabled"`

        Whether members can invite people by email. Admin setting: "Member invites".

      - `"member_usage_dashboard_visible"`

        Whether members can see their own spend by product, model, and skill. Admin setting: "Member analytics".

      - `"memory_enabled"`

        Whether Claude remembers context from each member's own past chats. This setting does not apply to searching past chats. Admin setting: "Enable memory for your team".

      - `"office_agents_otlp_export_configured"`

        Whether an OpenTelemetry endpoint is set for Office agents monitoring.

      - `"org_wide_skill_sharing_enabled"`

        Whether members can share skills with the whole organization. If the response has `claude_ai_skill_publish_policy`, use that setting instead.

      - `"organization_creation_blocked"`

        Whether people with an email address on a verified domain are blocked from creating organizations, including personal accounts. Admin setting: "Restrict organization creation".

      - `"organization_instructions_configured"`

        Whether the organization has saved instructions for Claude that apply to every member. The response does not include the instructions. Admin setting: "Organization instructions".

      - `"project_sharing_enabled"`

        Whether members can share projects. Admin setting: "Share projects".

      - `"public_mobile_apps_enabled"`

        Whether the organization allows Claude's mobile apps, such as Claude for iOS and Claude for Android. This value does not apply to Claude for Intune. Admin setting: "Mobile app restriction".

      - `"public_projects_enabled"`

        Whether members can share projects with everyone in the organization. Admin setting: "Public projects".

      - `"scim_welcome_email_enabled"`

        Whether members get a welcome email when directory sync adds them. Admin setting: "Send a welcome email to new members".

      - `"skill_sharing_enabled"`

        Whether members can share skills and plugins with specific people.

      - `"skills_enabled"`

        Whether members can use skills in Claude, and whether Claude Code can sync skills and plugins from Claude. When false, Claude Code can still use skills and plugins on a member's computer, and plugins can still work in some organizations.

      - `"skills_over_mcp_enabled"`

        Whether members can use the skills that connectors serve.

      - `"smart_reports_enabled"`

        Whether Smart Reports are on. These reports show how the organization uses Claude.

      - `"sso_claude_ai_enforced"`

        Whether single sign-on is required for Claude on every verified domain. Admin setting: "Require SSO for Claude".

      - `"sso_console_enforced"`

        Whether single sign-on is required for the Claude Console on every verified domain. Admin setting: "Require SSO for Console".

      - `"sso_enabled"`

        Whether single sign-on (SSO) is on. Admin setting: "Single sign-on (SSO)".

      - `"sso_seat_tier_assignment_enabled"`

        Whether members get their seat tier from their identity provider groups. Admin setting: "Assign seat tiers to IdP groups".

      - `"support_contact_always_include_admins_owners"`

        Whether admins and owners are automatically included among the members who can contact Anthropic's support team. Admin setting: "Always include admins and owners".

      - `"support_contacts_enabled"`

        Whether designated members can contact Anthropic's support team when the AI support agent cannot help. Admin setting: "Message the Anthropic team".

      - `"third_party_interactive_content_enabled"`

        Whether Claude can show maps, images, and other visual content from third-party services. Admin setting: "Interactive content".

      - `"us_only_inference_enabled"`

        Whether inference runs only in the United States. Admin setting: "US-only inference".

      - `"user_skill_creation_enabled"`

        Whether members can upload or create their own skills and plugins in Claude. This setting does not apply to Claude Code skills and plugins stored on a member's computer. Admin setting: "User-created skills".

      - `"web_search_enabled"`

        Whether Claude can search the web in chat and Cowork. This setting does not apply to Claude Code. Admin setting: "Web search".

      - `"work_across_apps_enabled"`

        Whether Claude can share context between apps such as Excel and PowerPoint. Admin setting: "Let Claude work across apps".

    - `value: boolean`

  - `Integer object`

    A setting whose enforced value is a whole number; null means no limit
    or value is in force.

    - `type: optional "integer"`

      default: integer

    - `name: "account_session_duration_seconds" or "claude_code_managed_settings_version"`

      - `"account_session_duration_seconds"`

        The number of seconds after which members must sign in again. Admin setting: "Shortened session length".

      - `"claude_code_managed_settings_version"`

        The version number of the organization's Claude Code managed settings. The response does not include the managed settings themselves. Admin setting: "Managed settings".

    - `value: number or null`

  - `String object`

    A setting whose enforced value is a single string; null means no value
    is configured.

    - `type: optional "string"`

      default: string

    - `name: "claude_code_default_worker_environment_id" or "claude_code_default_worker_pool_id" or "claude_code_review_level" or 3 more`

      - `"claude_code_default_worker_environment_id"`

        The ID of the default environment for Claude Code cloud sessions. Admin setting: "Default environment".

      - `"claude_code_default_worker_pool_id"`

        The ID of the default pool of self-hosted runners for Claude Code cloud sessions. Admin setting: "Default environment".

      - `"claude_code_review_level"`

        The default level for Claude's code reviews (`low`, `medium`, or `high`). It applies to repositories that do not have their own review level.

      - `"claude_in_chrome_default_site_policy"`

        Whether sites are allowed or blocked by default when Claude uses a browser. With `allow`, Claude can use all sites except those in `claude_in_chrome_blocked_sites`. With `block`, Claude can use only the sites in `claude_in_chrome_allowed_sites`. Admin setting: "Default for all sites".

      - `"claude_in_slack_access_mode"`

        Who can use Claude Tag: anyone in a connected workspace, such as Slack (`open`), members who linked their Claude account (`require_linked`), or members whose role allows it (`require_permission`).

      - `"code_execution_domain_allowlist_template"`

        Which domains code execution can reach in chats and Cowork. `custom` allows the domains in `code_execution_domain_allowlist`. `package_managers` allows those domains and package managers. `full_egress` allows all domains. The value is null while network egress is off. Admin setting: "Domain allowlist".

    - `value: string or null`

  - `StringList object`

    A setting whose enforced value is a list of strings.

    - `type: optional "string_list"`

      default: string_list

    - `name: "allowed_invite_domains" or "claude_in_chrome_allowed_sites" or "claude_in_chrome_blocked_sites" or 5 more`

      - `"allowed_invite_domains"`

        The email domains allowed for invitations. Some Claude Console organizations can also invite people from other domains. Admin setting in Claude Team and Enterprise: "Allowed email domains".

      - `"claude_in_chrome_allowed_sites"`

        The sites that Claude's browsers can use while `claude_in_chrome_default_site_policy` is `block`. Admin setting: "Allowed sites".

      - `"claude_in_chrome_blocked_sites"`

        The sites that Claude's browsers cannot use. `claude_in_chrome_default_site_policy` can block other sites too. Admin setting: "Blocked sites".

      - `"code_execution_domain_allowlist"`

        The domains that admins added to the allowlist for code execution in chats and Cowork. This list is empty while network egress is off. Admin setting: "Additional allowed domains".

      - `"disabled_admin_request_types"`

        The kinds of request that members cannot send to their admins, such as `enable_connector`.

      - `"discoverable_domains"`

        The email domains whose users can find the organization. These users can join or ask to join. Admin setting: "Discoverable", in the list of domains.

      - `"ip_allowlist_ip_ranges"`

        The IP addresses and ranges that can access the organization. Empty while the allowlist is off. Admin setting: "IP allowlist".

      - `"support_contact_designated_groups"`

        The IDs of the groups whose members can contact Anthropic's support team. Admin setting: "Message the Anthropic team".

    - `value: array of string`

  - `ProvisioningMode object`

    How organization members are provisioned, resolved to the enforced mode.

    A configured mode is reported only while the mechanism that enforces it is
    active: just-in-time modes require single sign-on to be enabled, and SCIM
    modes require directory sync to be enabled. Otherwise `login_only` is
    reported, regardless of any stored configuration.

    - `type: optional "provisioning_mode"`

      default: provisioning_mode

    - `value: "jit_advanced" or "jit_permissive" or "login_only" or 2 more`

      How organization members are provisioned under SSO.

      - `"jit_advanced"`

      - `"jit_permissive"`

      - `"login_only"`

      - `"scim_advanced"`

      - `"scim_permissive"`

    - `name: optional "sso_provisioning_mode"`

      default: sso_provisioning_mode

  - `SkillPublishPolicy object`

    What happens when a member publishes a skill or plugin to the organization:
    `open` publishes it without review, `review` holds it for an administrator's
    approval, and `off` refuses it. A member's role can limit this further. Admin
    setting: "Publishing".

    - `type: optional "skill_publish_policy"`

      default: skill_publish_policy

    - `value: "off" or "open" or "review"`

      - `"off"`

      - `"open"`

      - `"review"`

    - `name: optional "claude_ai_skill_publish_policy"`

      default: claude_ai_skill_publish_policy

  - `DataRetention object`

    The data retention periods in force, keyed by the type of data they
    apply to.

    A key of `all` covers every data type and is exclusive: when present it
    is the only key. A missing key means no organization-level
    administrator-configured retention period is in force for that data type;
    Anthropic's service defaults may still apply.

    - `type: optional "data_retention"`

      default: data_retention

    - `value: map[Fixed or Indefinite]`

      - `Fixed object`

        A fixed retention window measured from each item's last activity.

        - `type: optional "fixed"`

          default: fixed

        - `duration: number`

        - `timescale: "day" or "month"`

          - `"day"`

          - `"month"`

      - `Indefinite object`

        An indefinite retention period: data is kept with no time limit.

        - `type: optional "indefinite"`

          default: indefinite

    - `name: optional "data_retention_periods"`

      default: data_retention_periods

  - `InferenceHooksConfiguration object`

    The organization's Inference hooks configuration. Present only while
    `inference_hooks_enabled` is true and an endpoint has been saved. When it is
    absent, no prompt is inspected.

    - `type: optional "inference_hooks_configuration"`

      default: inference_hooks_configuration

    - `value: object`

      How Inference hooks inspect the organization's prompts. Roles excluded from
      inspection are not reflected here. The endpoint address, request headers,
      signing secret and blocked prompt message are never included.

      - `circuit_breaker_tripped: boolean`

        Whether repeated endpoint failures have paused calls to the endpoint. While true, each prompt that would be inspected is handled as one that got no verdict.

      - `deny_message_enabled: boolean`

        Whether the blocked prompt message is turned on. When on, the administrator's message, or a default when none is configured, is added to the error shown for a denied request.

      - `enabled: boolean`

        Whether the organization's endpoint is asked for verdicts. Prompts are inspected only while `validate_prompts` is also true. False while the circuit breaker is tripped.

      - `fail_mode: "fail_closed" or "fail_open"`

        Whether a request that gets no verdict is allowed (`fail_open`) or blocked (`fail_closed`).

        - `"fail_closed"`

        - `"fail_open"`

      - `prompt_verdict_timeout_ms: number`

        The longest wait for a verdict on a prompt, in milliseconds.

      - `rbac_inclusion_enabled: boolean`

        Whether only members of selected custom roles are inspected. While true, requests not tied to a member, such as those made with an API key, are not inspected.

      - `rollout_percentage: number`

        The percentage of requests that are inspected, from 0 to 100.

      - `shadow_mode: boolean`

        Whether verdicts are only recorded. While true, requests are never blocked, whatever `fail_mode` says.

      - `validate_prompts: boolean`

        Whether prompts are inspected while `enabled` is true.

      - `validate_tool_calls: boolean`

        Whether the tool calls of an inspected request also wait for a verdict before they run. False while `validate_prompts` is false.

    - `name: optional "inference_hooks_configuration"`

      default: inference_hooks_configuration

  - `VerifiedDomains object`

    The domains verified for the organization's parent organization. The
    same for every organization under that parent, and returned only to API
    keys that are not restricted to a single organization.

    - `type: optional "verified_domains"`

      default: verified_domains

    - `value: array of object`

      - `domain: string`

        The verified domain name.

      - `idp_connection_ids: array of string`

        IDs of the IdP connections this domain routes single sign-on to, in the order they were added to the domain. Each matches an `id` in the identity_providers setting, and can be used only while its single sign-on is enabled. Empty if the domain routes to none.

      - `sso_claude_ai_enforced: boolean`

        Whether single sign-on is required to sign in to Claude.ai with an email address on this domain.

      - `sso_console_enforced: boolean`

        Whether single sign-on is required to sign in to the Claude Console with an email address on this domain.

    - `name: optional "verified_domains"`

      default: verified_domains

  - `IdentityProviders object`

    The IdP connections of the organization's parent organization, oldest
    first. The same for every organization under that parent, and returned
    only to API keys that are not restricted to a single organization.

    - `type: optional "identity_providers"`

      default: identity_providers

    - `value: array of object`

      - `id: string`

        Unique identifier for the IdP connection.

      - `directory_sync_enabled: boolean`

        Whether directory sync through this IdP connection is enabled.

      - `shown_at_sign_in: boolean`

        Whether the sign-in page lists this IdP connection while its single sign-on is enabled. When false, people can still sign in by starting from the identity provider.

      - `sso_enabled: boolean`

        Whether single sign-on through this IdP connection is enabled.

      - `sso_restricted_to_scim_directory_members: boolean`

        Whether sign-in with this IdP connection is limited to the people its SCIM directory lists as active, apart from primary owners and parent organization owners.

    - `name: optional "identity_providers"`

      default: identity_providers

  - `DefaultModel object`

    The organization-wide default model. A custom role's own default replaces it for
    that role's members, and efficient mode replaces it in unified Chat and Cowork.
    Omitted when there is no single organization-wide default or it is not a publicly
    available model.

    - `type: optional "default_model"`

      default: default_model

    - `value: object`

      The model and effort level that new conversations start with.

      - `api_name: string or null`

        The default model, or null when the organization uses the model Anthropic recommends.

      - `effort_level: "high" or "low" or "max" or 2 more or null`

        The effort level set for the default model, or null when the model's own default applies.

        - `"high"`

        - `"low"`

        - `"max"`

        - `"medium"`

        - `"xhigh"`

      - `effort_level_enforced: boolean`

        Whether every new conversation on the default model starts at this effort level, even for members who chose another level before.

      - `enforced: boolean`

        Whether every new conversation starts on the default model, even for members who chose another model before.

    - `name: optional "default_model"`

      default: default_model

  - `ModelAccess object`

    The organization-wide access setting for each model that is publicly available
    without separate approval. What a member can use also depends on their custom
    roles, on offers the organization redeemed, and on efficient mode in unified Chat
    and Cowork.

    - `type: optional "model_access"`

      default: model_access

    - `value: array of object`

      - `api_name: string`

        The model.

      - `enabled: boolean`

        Whether the model is turned on for the organization.

      - `max_effort_level: "high" or "low" or "max" or 2 more or null`

        The organization-wide limit on the effort level for the model, or null when none is set.

        - `"high"`

        - `"low"`

        - `"max"`

        - `"medium"`

        - `"xhigh"`

    - `name: optional "model_access"`

      default: model_access

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/organizations/$ORGANIZATION_ID/settings \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

```json
{
  "api_keys": [
    {
      "id": "id",
      "created_at": "2019-12-27T18:11:19.117Z",
      "created_by_id": "created_by_id",
      "is_active": true,
      "name": "name",
      "scopes": [
        "string"
      ],
      "expires_at": "2019-12-27T18:11:19.117Z",
      "type": "compliance_api_key"
    }
  ],
  "organization_id": "organization_id",
  "settings": [
    {
      "name": "access_transparency_enabled",
      "value": true,
      "type": "boolean"
    }
  ],
  "type": "effective_organization_settings"
}
```

## Organizations › Security Posture

### Get an organization's security posture

**GET** `/v1/compliance/organizations/{organization_id}/security_posture`

Get an organization's security controls and their current results.

Returns the organization's security controls, evaluated at the time of the
request, each with its attestation when this endpoint returns one. The controls come
in one `controls` list, which is not paginated. A control can have no entry, for
example when it is about a feature that the organization cannot have, so a missing
control is not a pass.

The `anthropic-version` header is required: a request without it, or with a value
that is not an available version, returns 400.
The endpoint takes no query parameters, so there is no filter, and a request with
any query parameter also returns 400. A request also returns 400 when the Compliance
API is not enabled for the API key's parent organization.
The request returns 404 when `organization_id` names no organization, names one
that the API key cannot read, or names one whose security controls are not
available. A request over a rate limit returns 429.

One error has an `error_code` in `error.details`. A 503 with
`posture_evaluation_failed` means that the evaluation could not be completed.
Wait for the time in the `Retry-After` header before trying again. A 504 means
that the evaluation did not finish in time, and the request can be tried again.

#### Path parameters

- `organization_id: string`

  The organization's UUID

#### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. A request that omits this header, or sends a value that is not an available version, returns a 400 error.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

#### Returns

- `type: "security_posture"`

  Always `security_posture`.

- `comments_status: "available" or "not_enabled" or "not_permitted" or 2 more`

  Whether attestation comments were read. More values can be added; read an unknown one as `unavailable`.

  - `"available"`

    Comments were read, so a null `comment` means that there is none, or that the attestation was saved moments ago.

  - `"not_enabled"`

    This endpoint does not return comments for the organization, so every `comment` is null.

  - `"not_permitted"`

    The API key holds neither `read:compliance_user_data` nor `read:org_audit`, so every `comment` and every `attested_by` is null.

  - `"requires_organization_key"`

    The API key was not created in the organization, for example because it was created for the parent organization, so no comment is read and every `comment` is null. `attested_by` is returned as it is to a key created in the organization. This value does not say whether this endpoint returns comments for the organization. Retrying does not help: only a key created in the organization can read its comments.

  - `"unavailable"`

    Comments could not be read for this response. A later request may succeed, but some causes persist, for example when the organization's customer-managed encryption key cannot be used.

- `controls: array of object`

  The organization's controls, never empty. A control can have no entry, for example when it is about a feature that the organization cannot have, so a missing control is not a pass.

  - `id: string`

    The control's identifier, which is the same for every organization and never changes.

  - `attestation: object or null`

    The attestation of this control. It is still returned after it stops being in effect; see its `state`. Null when nobody has attested, when attestations of this kind are not enabled for the organization, and while the status is `descriptive`, `not_applicable` or `not_evaluated`. It is also null when the attestation stored for the control is of a kind that this endpoint does not return, so null does not prove that nobody has attested.

    - `attested_at: string`

      When the attestation was made.

      format: date-time

    - `attested_by: object or null`

      Who made the attestation. Null when the response's `comments_status` is `not_permitted`, when showing who attested is not enabled for the organization, when the person's account has been deleted, or while Anthropic holds back who attested for every organization.

      - `type: "user_actor"`

        Always `user_actor`.

      - `user_id: string`

        User identifier (tagged ID, prefixed `user_`).

    - `comment: string or null`

      The comment saved with the attestation, of at most 2,000 characters. It is the text of the last save, which can keep words that an earlier administrator wrote. Null if there is none, or if the response's `comments_status` is not `available`.

    - `state: "check_passing" or "in_force" or "review_due" or "setting_changed" or null`

      Whether the attestation is still in effect. The API does not send null. More values can be added; read an unknown one as not in effect.

      - `"check_passing"`

        Not in effect: the automatic check passes.

      - `"in_force"`

        The attestation is in effect.

      - `"review_due"`

        Not in effect: the attestation's end date, also called its review date, has come, so it is due for review.

      - `"setting_changed"`

        Not in effect: the automatic check fails, either on a different value from the one whose risk was accepted, or after the accepted risk was recorded as ended.

  - `current_value: string or null`

    The value read for the control, as display text whose wording can change. It is in English, apart from values taken from the organization's settings, such as its allowed email domains. A list names only the entries that this endpoint recognizes, followed by the number of other entries, if any. Null on a manual control, while the status is `not_evaluated`, and while the status is `not_applicable` because the control applies only when another setting has a certain value.

  - `desired_state: string or null`

    The recommended value, as display text whose wording can change. It is in English, apart from values such as the organization's ID. Null when there is none for this organization.

  - `display_name: string`

    The control's display name, in English.

  - `rating: "descriptive" or "failed" or "not_attested" or "passed"`

    The control's overall result, which follows from `status`. More values can be added; read an unknown one as not passed.

    - `"descriptive"`

      Descriptive: not rated, which includes controls that do not apply or could not be read.

    - `"failed"`

      Failed. Because of an attestation that this endpoint does not return, a control can have this rating while the Security posture page shows it as Passed.

    - `"not_attested"`

      Not attested: a manual control with no attestation in effect.

    - `"passed"`

      Passed. This includes a control with an accepted risk in effect, whether automatic or manual.

  - `section: "capabilities" or "chats_desktop_mdm" or "claude_code_admin_console" or 7 more`

    The section that this control belongs to. More values can be added; treat an unknown one as a section of its own.

    - `"capabilities"`

      Capabilities

    - `"chats_desktop_mdm"`

      Chats: desktop device management

    - `"claude_code_admin_console"`

      Claude Code: admin console

    - `"claude_code_managed_settings"`

      Claude Code: managed settings

    - `"connectors_integrations"`

      Connectors and integrations

    - `"cowork_admin_console"`

      Cowork: admin console

    - `"cowork_desktop_mdm"`

      Cowork: desktop device management

    - `"data_privacy"`

      Data and privacy

    - `"healthy_adoption"`

      Healthy adoption

    - `"identity_access"`

      Identity and access

  - `setting_name: string or null`

    The `name` of the entry in the organization's effective settings that this control reads. Null when it reads no such entry.

  - `status: "attestation_not_enabled" or "attested_accepted_risk" or "attested_completed" or 10 more`

    Why the control has its rating. A manual control is one that only a person can check. An automatic control reads a value from the organization, usually one of its settings, and some are checked against a recommended value. The recommended values are those of the standard profile, which every organization is rated under. More values can be added; count a control with an unknown one by its `rating`.

    - `"attestation_not_enabled"`

      A manual control that nobody in the organization can attest to.

    - `"attested_accepted_risk"`

      A manual control attested as Accepted risk, with the attestation in effect.

    - `"attested_completed"`

      A manual control attested as Completed, with the attestation in effect.

    - `"descriptive"`

      The control is reported for information only.

    - `"exceeds_baseline"`

      The current value is stricter than the recommended value.

    - `"failed"`

      The current value does not meet the recommended value. An attestation that this endpoint does not return can also give a control this status.

    - `"failed_check_accepted_risk"`

      The automatic check fails, and an accepted risk is in effect.

    - `"matches_profile"`

      The current value equals the recommended value.

    - `"not_applicable"`

      The control does not apply to the organization.

    - `"not_attested"`

      A manual control that can be attested to, with no attestation in effect.

    - `"not_evaluated"`

      The setting behind the control, or another setting that decides whether the control applies, could not be read.

    - `"passed"`

      The current value meets the recommended value.

    - `"review"`

      The current value is looser than the recommended value.

- `evaluated_at: string`

  The time at which every control was evaluated.

  format: date-time

- `organization_id: string`

  The organization's UUID.

#### Example

```bash
curl https://api.anthropic.com/v1/compliance/organizations/$ORGANIZATION_ID/security_posture \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

##### Response (200)

```json
{
  "comments_status": "not_enabled",
  "controls": [
    {
      "id": "sso_enabled",
      "attestation": {
        "attested_at": "2025-03-12T18:22:41.123456Z",
        "attested_by": {
          "type": "user_actor",
          "user_id": "user_01WxYzAbCdEfGhJkMnPqRsTu"
        },
        "comment": null,
        "state": "in_force"
      },
      "current_value": "On",
      "desired_state": "On",
      "display_name": "Single sign-on (SSO)",
      "rating": "passed",
      "section": "identity_access",
      "setting_name": "sso_enabled",
      "status": "passed"
    }
  ],
  "evaluated_at": "2025-03-12T18:22:41.123456Z",
  "organization_id": "a1b2c3d4-e5f6-4789-a012-3456789abcde",
  "type": "security_posture"
}
```
