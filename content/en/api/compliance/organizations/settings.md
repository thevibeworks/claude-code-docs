---
title: Settings
url: https://platform.claude.com/docs/en/api/compliance/organizations/settings
---

# Settings

## Get effective organization settings

**GET** `/v1/compliance/organizations/{organization_id}/settings`

Retrieve the effective settings for an organization.

Returns the settings currently in force for the given organization — the
enforced state after all policies are applied, which may differ from what
is configured in the admin console. Limits from a member's role are not
reflected. Settings an organization's
administrators cannot change (for example, ones controlled by Anthropic
policy or not available to the organization) are omitted from the list.
Settings that report a compliance arrangement with Anthropic are the
exception: the HIPAA and Access Transparency settings are always included;
the API zero data retention setting is reported for Claude Console
organizations, and the Claude Code zero data retention and customer-managed
encryption keys (CMEK) settings for Claude Enterprise organizations. Each
reports whether the arrangement is in place at the organization level; a
retention setting on an individual workspace is not reflected.

The organization must belong to the API key's organization hierarchy;
unknown organizations and organizations outside the hierarchy return 404.
The verified_domains and identity_providers settings describe the whole
parent organization and are returned only to API keys that are not
restricted to a single organization.

### Path parameters

- `organization_id: string`

  The organization's UUID

### Headers

- `"anthropic-version": string`

  The version of the Claude API to use. Send an available version on every request. A request that sends any other value, including an empty one, returns a 400 error. This endpoint treats a request that omits this header as version `2023-06-01`; some other Compliance API endpoints return a 400 error instead.

  See [API versions](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http) for the available versions.

- `"x-api-key": optional string`

### Returns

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

- `settings: array of Boolean or Integer or String or 5 more`

  - `Boolean object`

    A setting whose enforced value is a single true/false flag.

    - `type: optional "boolean"`

      default: boolean

    - `name: "access_transparency_enabled" or "ai_powered_artifacts_enabled" or "api_workbench_feedback_collection_enabled" or 76 more`

      - `"access_transparency_enabled"`

      - `"ai_powered_artifacts_enabled"`

      - `"api_workbench_feedback_collection_enabled"`

      - `"api_zero_data_retention_enabled"`

      - `"artifact_app_full_access_enabled"`

      - `"artifact_app_permissions_enabled"`

      - `"artifact_connectors_enabled"`

      - `"artifact_install_as_app_enabled"`

      - `"ask_your_org_enabled"`

      - `"chat_cowork_unified_enabled"`

      - `"chat_enabled"`

      - `"claude_academy_inference_enabled"`

      - `"claude_ai_ccr_support_sharing_enabled"`

      - `"claude_ai_chat_external_sharing_enabled"`

      - `"claude_ai_chat_org_sharing_enabled"`

      - `"claude_ai_chat_sharing_enabled"`

      - `"claude_ai_feedback_collection_enabled"`

      - `"claude_ai_integration_sharing_enabled"`

      - `"claude_ai_skill_plugins_scanning_enabled"`

      - `"claude_code_desktop_bypass_permissions_enabled"`

      - `"claude_code_desktop_enabled"`

      - `"claude_code_fast_mode_enabled"`

      - `"claude_code_metrics_logging_enabled"`

      - `"claude_code_remote_control_enabled"`

      - `"claude_code_review_enabled"`

      - `"claude_code_routines_enabled"`

      - `"claude_code_security_enabled"`

      - `"claude_code_trusted_devices_required"`

      - `"claude_code_web_enabled"`

      - `"claude_code_workflows_enabled"`

      - `"claude_design_enabled"`

      - `"claude_enterprise_claude_code_zero_data_retention_enabled"`

      - `"claude_for_apple_watch_enabled"`

      - `"claude_in_slack_enabled"`

      - `"claude_science_auto_mode_enabled"`

      - `"claude_science_custom_connectors_enabled"`

      - `"claude_science_custom_skills_enabled"`

      - `"claude_science_enabled"`

      - `"claude_science_local_work_import_enabled"`

      - `"claude_science_managed_network_allowlist_enabled"`

      - `"claude_science_memory_enabled"`

      - `"claude_science_modal_enabled"`

      - `"claude_science_scientific_model_endpoints_enabled"`

      - `"claude_science_ssh_hosts_enabled"`

      - `"cmek_enabled"`

      - `"code_execution_enabled"`

      - `"code_execution_network_egress_enabled"`

      - `"connector_tools_default_always_allow"`

      - `"content_redaction_enabled"`

      - `"cowork_act_without_asking_mode_enabled"`

      - `"cowork_auto_mode_enabled"`

      - `"cowork_mcp_always_allow_enabled"`

      - `"cowork_otlp_export_configured"`

      - `"desktop_extension_allowlist_enabled"`

      - `"directory_sync_enabled"`

      - `"frontier_data_use_enabled"`

      - `"group_skill_sharing_enabled"`

      - `"hipaa_compliance_enabled"`

      - `"inline_visualizations_enabled"`

      - `"ip_allowlist_enabled"`

      - `"location_metadata_enabled"`

      - `"managed_mobile_apps_enabled"`

      - `"member_usage_dashboard_visible"`

      - `"memory_enabled"`

      - `"office_agents_otlp_export_configured"`

      - `"org_wide_skill_sharing_enabled"`

      - `"project_sharing_enabled"`

      - `"public_mobile_apps_enabled"`

      - `"public_projects_enabled"`

      - `"skill_sharing_enabled"`

      - `"skills_enabled"`

      - `"skills_over_mcp_enabled"`

      - `"sso_claude_ai_enforced"`

      - `"sso_console_enforced"`

      - `"sso_enabled"`

      - `"third_party_interactive_content_enabled"`

      - `"user_skill_creation_enabled"`

      - `"web_search_enabled"`

      - `"work_across_apps_enabled"`

    - `value: boolean`

  - `Integer object`

    A setting whose enforced value is a whole number; null means no limit
    is in force.

    - `type: optional "integer"`

      default: integer

    - `name: "account_session_duration_seconds"`

    - `value: number or null`

  - `String object`

    A setting whose enforced value is a single string; null means no value
    is configured.

    - `type: optional "string"`

      default: string

    - `name: "claude_code_default_worker_environment_id" or "claude_code_default_worker_pool_id"`

      - `"claude_code_default_worker_environment_id"`

      - `"claude_code_default_worker_pool_id"`

    - `value: string or null`

  - `StringList object`

    A setting whose enforced value is a list of strings.

    - `type: optional "string_list"`

      default: string_list

    - `name: "allowed_invite_domains" or "disabled_admin_request_types" or "ip_allowlist_ip_ranges"`

      - `"allowed_invite_domains"`

      - `"disabled_admin_request_types"`

      - `"ip_allowlist_ip_ranges"`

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

  - `VerifiedDomains object`

    The domains verified for the organization's parent organization. The
    same for every organization under that parent, and returned only to API
    keys that are not restricted to a single organization.

    - `type: optional "verified_domains"`

      default: verified_domains

    - `value: array of object`

      - `domain: string`

        The verified domain name.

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

      - `sso_enabled: boolean`

        Whether single sign-on through this IdP connection is enabled.

    - `name: optional "identity_providers"`

      default: identity_providers

### Example

```bash
curl https://api.anthropic.com/v1/compliance/organizations/$ORGANIZATION_ID/settings \
    -H 'anthropic-version: 2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_COMPLIANCE_API_KEY"
```

#### Response (200)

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

## Domain types

### Setting Retrieve Response

- `SettingRetrieveResponse object`

  The resolved settings in force for one organization at read time.

  Settings appear at most once each, in a fixed relative order, and values
  reflect the enforced state. Limits from a member's role are not reflected.
  A setting the organization's administrators
  cannot change — for example, one controlled by Anthropic policy or not
  available to the organization — is omitted from the list. Settings that
  report a compliance arrangement with Anthropic are the exception: the
  HIPAA and Access Transparency settings are always included; the API zero
  data retention setting is reported for Claude Console organizations, and
  the Claude Code zero data retention and customer-managed encryption keys
  (CMEK) settings for Claude Enterprise organizations. Each reports whether
  the arrangement is in place at the organization level; a retention setting
  on an individual workspace is not reflected.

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

  - `settings: array of Boolean or Integer or String or 5 more`

    - `Boolean object`

      A setting whose enforced value is a single true/false flag.

      - `type: optional "boolean"`

        default: boolean

      - `name: "access_transparency_enabled" or "ai_powered_artifacts_enabled" or "api_workbench_feedback_collection_enabled" or 76 more`

        - `"access_transparency_enabled"`

        - `"ai_powered_artifacts_enabled"`

        - `"api_workbench_feedback_collection_enabled"`

        - `"api_zero_data_retention_enabled"`

        - `"artifact_app_full_access_enabled"`

        - `"artifact_app_permissions_enabled"`

        - `"artifact_connectors_enabled"`

        - `"artifact_install_as_app_enabled"`

        - `"ask_your_org_enabled"`

        - `"chat_cowork_unified_enabled"`

        - `"chat_enabled"`

        - `"claude_academy_inference_enabled"`

        - `"claude_ai_ccr_support_sharing_enabled"`

        - `"claude_ai_chat_external_sharing_enabled"`

        - `"claude_ai_chat_org_sharing_enabled"`

        - `"claude_ai_chat_sharing_enabled"`

        - `"claude_ai_feedback_collection_enabled"`

        - `"claude_ai_integration_sharing_enabled"`

        - `"claude_ai_skill_plugins_scanning_enabled"`

        - `"claude_code_desktop_bypass_permissions_enabled"`

        - `"claude_code_desktop_enabled"`

        - `"claude_code_fast_mode_enabled"`

        - `"claude_code_metrics_logging_enabled"`

        - `"claude_code_remote_control_enabled"`

        - `"claude_code_review_enabled"`

        - `"claude_code_routines_enabled"`

        - `"claude_code_security_enabled"`

        - `"claude_code_trusted_devices_required"`

        - `"claude_code_web_enabled"`

        - `"claude_code_workflows_enabled"`

        - `"claude_design_enabled"`

        - `"claude_enterprise_claude_code_zero_data_retention_enabled"`

        - `"claude_for_apple_watch_enabled"`

        - `"claude_in_slack_enabled"`

        - `"claude_science_auto_mode_enabled"`

        - `"claude_science_custom_connectors_enabled"`

        - `"claude_science_custom_skills_enabled"`

        - `"claude_science_enabled"`

        - `"claude_science_local_work_import_enabled"`

        - `"claude_science_managed_network_allowlist_enabled"`

        - `"claude_science_memory_enabled"`

        - `"claude_science_modal_enabled"`

        - `"claude_science_scientific_model_endpoints_enabled"`

        - `"claude_science_ssh_hosts_enabled"`

        - `"cmek_enabled"`

        - `"code_execution_enabled"`

        - `"code_execution_network_egress_enabled"`

        - `"connector_tools_default_always_allow"`

        - `"content_redaction_enabled"`

        - `"cowork_act_without_asking_mode_enabled"`

        - `"cowork_auto_mode_enabled"`

        - `"cowork_mcp_always_allow_enabled"`

        - `"cowork_otlp_export_configured"`

        - `"desktop_extension_allowlist_enabled"`

        - `"directory_sync_enabled"`

        - `"frontier_data_use_enabled"`

        - `"group_skill_sharing_enabled"`

        - `"hipaa_compliance_enabled"`

        - `"inline_visualizations_enabled"`

        - `"ip_allowlist_enabled"`

        - `"location_metadata_enabled"`

        - `"managed_mobile_apps_enabled"`

        - `"member_usage_dashboard_visible"`

        - `"memory_enabled"`

        - `"office_agents_otlp_export_configured"`

        - `"org_wide_skill_sharing_enabled"`

        - `"project_sharing_enabled"`

        - `"public_mobile_apps_enabled"`

        - `"public_projects_enabled"`

        - `"skill_sharing_enabled"`

        - `"skills_enabled"`

        - `"skills_over_mcp_enabled"`

        - `"sso_claude_ai_enforced"`

        - `"sso_console_enforced"`

        - `"sso_enabled"`

        - `"third_party_interactive_content_enabled"`

        - `"user_skill_creation_enabled"`

        - `"web_search_enabled"`

        - `"work_across_apps_enabled"`

      - `value: boolean`

    - `Integer object`

      A setting whose enforced value is a whole number; null means no limit
      is in force.

      - `type: optional "integer"`

        default: integer

      - `name: "account_session_duration_seconds"`

      - `value: number or null`

    - `String object`

      A setting whose enforced value is a single string; null means no value
      is configured.

      - `type: optional "string"`

        default: string

      - `name: "claude_code_default_worker_environment_id" or "claude_code_default_worker_pool_id"`

        - `"claude_code_default_worker_environment_id"`

        - `"claude_code_default_worker_pool_id"`

      - `value: string or null`

    - `StringList object`

      A setting whose enforced value is a list of strings.

      - `type: optional "string_list"`

        default: string_list

      - `name: "allowed_invite_domains" or "disabled_admin_request_types" or "ip_allowlist_ip_ranges"`

        - `"allowed_invite_domains"`

        - `"disabled_admin_request_types"`

        - `"ip_allowlist_ip_ranges"`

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

    - `VerifiedDomains object`

      The domains verified for the organization's parent organization. The
      same for every organization under that parent, and returned only to API
      keys that are not restricted to a single organization.

      - `type: optional "verified_domains"`

        default: verified_domains

      - `value: array of object`

        - `domain: string`

          The verified domain name.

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

        - `sso_enabled: boolean`

          Whether single sign-on through this IdP connection is enabled.

      - `name: optional "identity_providers"`

        default: identity_providers
