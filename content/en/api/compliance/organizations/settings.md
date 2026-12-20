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

- `settings: array of Boolean or Integer or String or 9 more`

  - `Boolean object`

    A setting whose enforced value is a single true/false flag.

    `claude_science_enabled` is the setting for the standalone Claude Science
    desktop app. It can be false while members use Claude Science in Claude.

    - `type: optional "boolean"`

      default: boolean

    - `name: "access_transparency_enabled" or "ai_powered_artifacts_enabled" or "analytics_api_enabled" or 119 more`

      - `"access_transparency_enabled"`

      - `"ai_powered_artifacts_enabled"`

      - `"analytics_api_enabled"`

      - `"api_workbench_feedback_collection_enabled"`

      - `"api_zero_data_retention_enabled"`

      - `"artifact_app_full_access_enabled"`

      - `"artifact_app_permissions_enabled"`

      - `"artifact_connectors_enabled"`

      - `"artifact_external_sharing_enabled"`

      - `"artifact_install_as_app_enabled"`

      - `"artifact_organization_wide_sharing_enabled"`

      - `"artifact_outside_organization_invites_enabled"`

      - `"artifact_presence_enabled"`

      - `"artifact_publishing_enabled"`

      - `"artifact_type_dashboards_enabled"`

      - `"artifact_type_design_enabled"`

      - `"artifact_type_docs_enabled"`

      - `"artifact_type_slides_enabled"`

      - `"ask_your_org_enabled"`

      - `"browser_captcha_attempts_enabled"`

      - `"browser_sign_in_code_lookup_enabled"`

      - `"built_in_browser_data_import_enabled"`

      - `"built_in_browser_enabled"`

      - `"centralized_management_enabled"`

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

      - `"claude_code_managed_settings_group_based"`

      - `"claude_code_metrics_logging_enabled"`

      - `"claude_code_remote_control_enabled"`

      - `"claude_code_review_enabled"`

      - `"claude_code_review_tips_enabled"`

      - `"claude_code_routines_enabled"`

      - `"claude_code_security_enabled"`

      - `"claude_code_trusted_devices_required"`

      - `"claude_code_web_enabled"`

      - `"claude_code_workflows_enabled"`

      - `"claude_design_enabled"`

      - `"claude_enterprise_claude_code_zero_data_retention_enabled"`

      - `"claude_for_apple_watch_enabled"`

      - `"claude_in_chrome_enabled"`

      - `"claude_in_slack_direct_messages_enabled"`

      - `"claude_in_slack_enabled"`

      - `"claude_in_slack_verified_domain_required"`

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

      - `"compliance_api_logging_enabled"`

      - `"computer_access_enabled"`

      - `"connector_domain_guard_enabled"`

      - `"connector_file_downloads_enabled"`

      - `"connector_file_uploads_enabled"`

      - `"connector_requests_enabled"`

      - `"connector_tools_default_always_allow"`

      - `"content_redaction_enabled"`

      - `"cowork_act_without_asking_mode_enabled"`

      - `"cowork_auto_mode_enabled"`

      - `"cowork_enabled"`

      - `"cowork_live_artifacts_enabled"`

      - `"cowork_mcp_always_allow_enabled"`

      - `"cowork_otlp_export_configured"`

      - `"desktop_extension_allowlist_enabled"`

      - `"directory_sync_enabled"`

      - `"discoverability_enabled"`

      - `"efficient_mode_enabled"`

      - `"frontier_data_use_enabled"`

      - `"group_skill_sharing_enabled"`

      - `"hipaa_claude_code_cowork_restrictions_enabled"`

      - `"hipaa_compliance_enabled"`

      - `"inference_hooks_enabled"`

      - `"inline_visualizations_enabled"`

      - `"invite_link_enabled"`

      - `"ip_allowlist_enabled"`

      - `"join_request_auto_approval_enabled"`

      - `"location_metadata_enabled"`

      - `"managed_mobile_apps_enabled"`

      - `"member_invites_enabled"`

      - `"member_usage_dashboard_visible"`

      - `"memory_enabled"`

      - `"office_agents_otlp_export_configured"`

      - `"org_wide_skill_sharing_enabled"`

      - `"organization_creation_blocked"`

      - `"organization_instructions_configured"`

      - `"project_sharing_enabled"`

      - `"public_mobile_apps_enabled"`

      - `"public_projects_enabled"`

      - `"scim_welcome_email_enabled"`

      - `"skill_sharing_enabled"`

      - `"skills_enabled"`

      - `"skills_over_mcp_enabled"`

      - `"smart_reports_enabled"`

      - `"sso_claude_ai_enforced"`

      - `"sso_console_enforced"`

      - `"sso_enabled"`

      - `"sso_seat_tier_assignment_enabled"`

      - `"support_contact_always_include_admins_owners"`

      - `"support_contacts_enabled"`

      - `"third_party_interactive_content_enabled"`

      - `"us_only_inference_enabled"`

      - `"user_skill_creation_enabled"`

      - `"web_search_enabled"`

      - `"work_across_apps_enabled"`

    - `value: boolean`

  - `Integer object`

    A setting whose enforced value is a whole number; null means no limit
    or value is in force.

    - `type: optional "integer"`

      default: integer

    - `name: "account_session_duration_seconds" or "claude_code_managed_settings_version"`

      - `"account_session_duration_seconds"`

      - `"claude_code_managed_settings_version"`

    - `value: number or null`

  - `String object`

    A setting whose enforced value is a single string; null means no value
    is configured.

    - `type: optional "string"`

      default: string

    - `name: "claude_code_default_worker_environment_id" or "claude_code_default_worker_pool_id" or "claude_code_review_level" or 3 more`

      - `"claude_code_default_worker_environment_id"`

      - `"claude_code_default_worker_pool_id"`

      - `"claude_code_review_level"`

      - `"claude_in_chrome_default_site_policy"`

      - `"claude_in_slack_access_mode"`

      - `"code_execution_domain_allowlist_template"`

    - `value: string or null`

  - `StringList object`

    A setting whose enforced value is a list of strings.

    - `type: optional "string_list"`

      default: string_list

    - `name: "allowed_invite_domains" or "claude_in_chrome_allowed_sites" or "claude_in_chrome_blocked_sites" or 5 more`

      - `"allowed_invite_domains"`

      - `"claude_in_chrome_allowed_sites"`

      - `"claude_in_chrome_blocked_sites"`

      - `"code_execution_domain_allowlist"`

      - `"disabled_admin_request_types"`

      - `"discoverable_domains"`

      - `"ip_allowlist_ip_ranges"`

      - `"support_contact_designated_groups"`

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
    approval, and `off` refuses it. A member's role can limit this further.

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
  report a compliance arrangement with Anthropic are the exception. The HIPAA
  compliance and Access Transparency settings are always included. The API
  zero data retention setting is reported for Claude Console organizations.
  The Claude Code zero data retention, customer-managed encryption keys (CMEK)
  and US-only inference settings are reported for Claude Enterprise
  organizations, as is the HIPAA configuration for Claude Code and Cowork.
  Each reports whether the arrangement is in place at the organization level;
  a retention setting on an individual workspace is not reflected.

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

      `claude_science_enabled` is the setting for the standalone Claude Science
      desktop app. It can be false while members use Claude Science in Claude.

      - `type: optional "boolean"`

        default: boolean

      - `name: "access_transparency_enabled" or "ai_powered_artifacts_enabled" or "analytics_api_enabled" or 119 more`

        - `"access_transparency_enabled"`

        - `"ai_powered_artifacts_enabled"`

        - `"analytics_api_enabled"`

        - `"api_workbench_feedback_collection_enabled"`

        - `"api_zero_data_retention_enabled"`

        - `"artifact_app_full_access_enabled"`

        - `"artifact_app_permissions_enabled"`

        - `"artifact_connectors_enabled"`

        - `"artifact_external_sharing_enabled"`

        - `"artifact_install_as_app_enabled"`

        - `"artifact_organization_wide_sharing_enabled"`

        - `"artifact_outside_organization_invites_enabled"`

        - `"artifact_presence_enabled"`

        - `"artifact_publishing_enabled"`

        - `"artifact_type_dashboards_enabled"`

        - `"artifact_type_design_enabled"`

        - `"artifact_type_docs_enabled"`

        - `"artifact_type_slides_enabled"`

        - `"ask_your_org_enabled"`

        - `"browser_captcha_attempts_enabled"`

        - `"browser_sign_in_code_lookup_enabled"`

        - `"built_in_browser_data_import_enabled"`

        - `"built_in_browser_enabled"`

        - `"centralized_management_enabled"`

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

        - `"claude_code_managed_settings_group_based"`

        - `"claude_code_metrics_logging_enabled"`

        - `"claude_code_remote_control_enabled"`

        - `"claude_code_review_enabled"`

        - `"claude_code_review_tips_enabled"`

        - `"claude_code_routines_enabled"`

        - `"claude_code_security_enabled"`

        - `"claude_code_trusted_devices_required"`

        - `"claude_code_web_enabled"`

        - `"claude_code_workflows_enabled"`

        - `"claude_design_enabled"`

        - `"claude_enterprise_claude_code_zero_data_retention_enabled"`

        - `"claude_for_apple_watch_enabled"`

        - `"claude_in_chrome_enabled"`

        - `"claude_in_slack_direct_messages_enabled"`

        - `"claude_in_slack_enabled"`

        - `"claude_in_slack_verified_domain_required"`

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

        - `"compliance_api_logging_enabled"`

        - `"computer_access_enabled"`

        - `"connector_domain_guard_enabled"`

        - `"connector_file_downloads_enabled"`

        - `"connector_file_uploads_enabled"`

        - `"connector_requests_enabled"`

        - `"connector_tools_default_always_allow"`

        - `"content_redaction_enabled"`

        - `"cowork_act_without_asking_mode_enabled"`

        - `"cowork_auto_mode_enabled"`

        - `"cowork_enabled"`

        - `"cowork_live_artifacts_enabled"`

        - `"cowork_mcp_always_allow_enabled"`

        - `"cowork_otlp_export_configured"`

        - `"desktop_extension_allowlist_enabled"`

        - `"directory_sync_enabled"`

        - `"discoverability_enabled"`

        - `"efficient_mode_enabled"`

        - `"frontier_data_use_enabled"`

        - `"group_skill_sharing_enabled"`

        - `"hipaa_claude_code_cowork_restrictions_enabled"`

        - `"hipaa_compliance_enabled"`

        - `"inference_hooks_enabled"`

        - `"inline_visualizations_enabled"`

        - `"invite_link_enabled"`

        - `"ip_allowlist_enabled"`

        - `"join_request_auto_approval_enabled"`

        - `"location_metadata_enabled"`

        - `"managed_mobile_apps_enabled"`

        - `"member_invites_enabled"`

        - `"member_usage_dashboard_visible"`

        - `"memory_enabled"`

        - `"office_agents_otlp_export_configured"`

        - `"org_wide_skill_sharing_enabled"`

        - `"organization_creation_blocked"`

        - `"organization_instructions_configured"`

        - `"project_sharing_enabled"`

        - `"public_mobile_apps_enabled"`

        - `"public_projects_enabled"`

        - `"scim_welcome_email_enabled"`

        - `"skill_sharing_enabled"`

        - `"skills_enabled"`

        - `"skills_over_mcp_enabled"`

        - `"smart_reports_enabled"`

        - `"sso_claude_ai_enforced"`

        - `"sso_console_enforced"`

        - `"sso_enabled"`

        - `"sso_seat_tier_assignment_enabled"`

        - `"support_contact_always_include_admins_owners"`

        - `"support_contacts_enabled"`

        - `"third_party_interactive_content_enabled"`

        - `"us_only_inference_enabled"`

        - `"user_skill_creation_enabled"`

        - `"web_search_enabled"`

        - `"work_across_apps_enabled"`

      - `value: boolean`

    - `Integer object`

      A setting whose enforced value is a whole number; null means no limit
      or value is in force.

      - `type: optional "integer"`

        default: integer

      - `name: "account_session_duration_seconds" or "claude_code_managed_settings_version"`

        - `"account_session_duration_seconds"`

        - `"claude_code_managed_settings_version"`

      - `value: number or null`

    - `String object`

      A setting whose enforced value is a single string; null means no value
      is configured.

      - `type: optional "string"`

        default: string

      - `name: "claude_code_default_worker_environment_id" or "claude_code_default_worker_pool_id" or "claude_code_review_level" or 3 more`

        - `"claude_code_default_worker_environment_id"`

        - `"claude_code_default_worker_pool_id"`

        - `"claude_code_review_level"`

        - `"claude_in_chrome_default_site_policy"`

        - `"claude_in_slack_access_mode"`

        - `"code_execution_domain_allowlist_template"`

      - `value: string or null`

    - `StringList object`

      A setting whose enforced value is a list of strings.

      - `type: optional "string_list"`

        default: string_list

      - `name: "allowed_invite_domains" or "claude_in_chrome_allowed_sites" or "claude_in_chrome_blocked_sites" or 5 more`

        - `"allowed_invite_domains"`

        - `"claude_in_chrome_allowed_sites"`

        - `"claude_in_chrome_blocked_sites"`

        - `"code_execution_domain_allowlist"`

        - `"disabled_admin_request_types"`

        - `"discoverable_domains"`

        - `"ip_allowlist_ip_ranges"`

        - `"support_contact_designated_groups"`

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
      approval, and `off` refuses it. A member's role can limit this further.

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
