---
title: Get IP Allowlist
url: https://platform.claude.com/docs/en/api/beta/organization/ip_allowlist/retrieve
---

# Get IP Allowlist

**GET** `/v1/organizations/ip_allowlist`

Retrieve the organization's IP allowlist and whether it is enforced.

**Accepted credentials:** in a Claude Enterprise organization, an organization-level Admin API key with the `read:ip_allowlist`, `write:ip_allowlist` or `read:org_audit` scope. In a Claude Console organization, an Admin API key, an OAuth access token with the `org:admin` scope, or a personal key or service account key that isn't scoped to a workspace and whose linked account has the admin role.

While the list is enforced and holds a range, a request from an address outside it returns `403`.

Every request must include the beta header `anthropic-beta: admin-ip-allowlist-2026-10-22`. A request without it, or from an organization not enabled for this beta, returns `404`. The IP Allowlist API is in beta and is available to Claude Enterprise and Claude Console organizations. It is not available to organizations managed through a cloud provider.

## Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": array of AnthropicBeta`

  This endpoint is in beta: requests must send `admin-ip-allowlist-2026-10-22` in this header.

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

- `BetaIPAllowlist object`

  The organization's IP allowlist.

  - `type: "ip_allowlist"`

    default: ip_allowlist

  - `enforcement: BetaIPAllowlistEnforcement`

    Whether the list is enforced. Read-only: turn enforcement on or off in the organization's settings.

    - `BetaIPAllowlistEnforcementEnabled object`

      The organization's allowlist is enforced.

      - `type: "enabled"`

        default: enabled

      - `admin_access: BetaIPAllowlistAdminAccess`

        Whether people who manage the list may open its settings page from an address outside it, where that page is available. This does not exempt API keys.

        - `BetaIPAllowlistAdminAccessAnyAddress object`

          People who manage the list may open its settings page from any address.

          - `type: "any_address"`

            default: any_address

        - `BetaIPAllowlistAdminAccessListedAddressesOnly object`

          People who manage the list must open its settings page from a listed address.

          - `type: "listed_addresses_only"`

            default: listed_addresses_only

    - `BetaIPAllowlistEnforcementDisabled object`

      The organization's allowlist is not enforced.

      - `type: "disabled"`

        default: disabled

  - `ip_ranges: array of string`

    The allowed ranges in CIDR notation, sorted by their text.

  - `ip_ranges_version: string`

    An opaque version of `ip_ranges`. Send it with a replace, so that the replace cannot overwrite a change made since this read.

## Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `organization_type_not_supported` (HTTP status 400)

  The endpoint does not support the organization's type. Each endpoint's description says which organization types it supports.

- `ip_not_in_allowed_range` (HTTP status 403)

  The organization's IP allowlist is enforced, and the request came from an address outside it or from an unknown address.

- `sandbox_egress_restricted` (HTTP status 403)

  The request came from a Claude sandbox with restricted network access, which is not allowed to make this request. Send it from outside the sandbox, or from a sandbox with unrestricted network access.

## Example

```bash
curl https://api.anthropic.com/v1/organizations/ip_allowlist \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: admin-ip-allowlist-2026-10-22' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

### Response (200)

```json
{
  "enforcement": {
    "admin_access": {
      "type": "any_address"
    },
    "type": "enabled"
  },
  "ip_ranges": [
    "192.0.2.0/24",
    "2001:db8::/48"
  ],
  "ip_ranges_version": "308c1d686d21b8f5ba8ad995ce27a5c68ffb2278b0979e6446406b4fdb02a5ae",
  "type": "ip_allowlist"
}
```
