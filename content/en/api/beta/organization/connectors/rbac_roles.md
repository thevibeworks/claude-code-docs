---
title: RBAC Roles
url: https://platform.claude.com/docs/en/api/beta/organization/connectors/rbac_roles
---

# RBAC Roles

## List Connector RBAC Roles

**GET** `/v1/organizations/connectors/{connector_id}/rbac_roles`

List what each of the organization's RBAC Roles grants for one Connector.

There is one entry per RBAC Role the organization has, whether or not the role grants
the connector, in the order the List RBAC Roles endpoint returns the roles. RBAC Roles
limit only members whose organization role is `managed`. Such a member may use the
connector when any RBAC Role they hold grants it, and the Connector's `enabled` switch
and `tool_policies` still apply. An organization with no RBAC Roles gets an empty
list. Read a role's `display_name` with the Get RBAC Role endpoint, which needs its
own scopes.

An entry's `permission` is `unknown` when this endpoint did not determine that role's
access, because the role holds more permissions than this endpoint reads or was no
longer found when its permissions were read. Do not read `unknown` as `blocked`. Read
the page again, and if the value persists, list that role's permissions with the List
RBAC Role Permissions endpoint, which needs one of its own scopes, such as
`read:org_audit`.

**Accepted credentials:** an Admin API key with the `read:connectors` or `read:org_audit` scope, or a Compliance Access Key with the `read:compliance_org_data` scope.

Every request must include the beta header `anthropic-beta: ce-connectors-2026-09-16`. A request without it returns `404`, exactly as if the endpoint did not exist. The Connectors API is in beta and is available to Claude Enterprise organizations only. It is not available to Claude Platform (Claude Console) organizations, or to organizations with HIPAA readiness enabled.

### Path parameters

- `connector_id: string`

  ID of the Connector (prefixed `mcpsrv_`).

### Query parameters

- `limit: optional number`

  Page size; default 20, max 100.

  default: 20, minimum: 1, maximum: 100

- `organization_id: optional string`

  For a `read:compliance_org_data` or `read:org_audit` key created for all of a parent organization's linked organizations: a child organization of that parent to read instead of the organization the key was created in, given as the organization's UUID or its `org_`-prefixed ID. A value that is neither returns a 400; an organization that is not a child of the key's parent, or where the Connectors API is not available, returns a 404. Any other key may pass only its own organization's ID here; another organization returns a 404. A key with no organization of its own must always pass `organization_id`.

- `page: optional string`

  Opaque cursor from a previous response's `next_page`.

### Headers

- `"anthropic-beta": array of AnthropicBeta`

  This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this header.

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

- `data: array of BetaConnectorRBACRole`

  - `type: "connector_rbac_role"`

    Object type. Always `connector_rbac_role`.

    default: connector_rbac_role

  - `connector_id: string`

    Tagged ID of the connector (`mcpsrv_` prefix).

  - `granted_via: "all_connectors" or "connector" or null`

    null when `permission` is `blocked` or `unknown`; otherwise `connector` when a tool-access grant of the role is on this connector or one of its tools, and `all_connectors` when only the role's grant on all connectors grants it. It says where a grant exists, not which grant set the level.

    - `"all_connectors"`

    - `"connector"`

  - `permission: "allow" or "ask" or "blocked" or 2 more`

    `allow` (members need not approve each tool call), `ask` (members approve tool calls), `blocked` (the role does not grant the connector), `custom` (the role grants some of the connector's tools individually) or `unknown` (this endpoint did not read the role's grants, because the role holds more permissions than this endpoint reads or was no longer found when its grants were read; list them with the List RBAC Role Permissions endpoint).

    - `"allow"`

    - `"ask"`

    - `"blocked"`

    - `"custom"`

    - `"unknown"`

  - `rbac_role_id: string`

    Tagged ID of the RBAC Role (`rbac_role_` prefix), as the RBAC Roles endpoints list it.

- `next_page: string or null`

  Token to provide in as `page` in the subsequent request to retrieve the next page of data.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/connectors/$CONNECTOR_ID/rbac_roles \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: ce-connectors-2026-09-16' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "data": [
    {
      "connector_id": "connector_id",
      "granted_via": "all_connectors",
      "permission": "allow",
      "rbac_role_id": "rbac_role_id",
      "type": "connector_rbac_role"
    }
  ],
  "next_page": "next_page"
}
```

## Domain types

### Beta Connector RBAC Role

- `BetaConnectorRBACRole object`

  One of the organization's RBAC Roles paired with what it grants for the connector.
  RBAC Roles limit only members whose organization role is `managed`, who can use the
  connector when any RBAC Role they hold grants it, and the connector's `enabled`
  switch and `tool_policies` still apply.

  - `type: "connector_rbac_role"`

    Object type. Always `connector_rbac_role`.

    default: connector_rbac_role

  - `connector_id: string`

    Tagged ID of the connector (`mcpsrv_` prefix).

  - `granted_via: "all_connectors" or "connector" or null`

    null when `permission` is `blocked` or `unknown`; otherwise `connector` when a tool-access grant of the role is on this connector or one of its tools, and `all_connectors` when only the role's grant on all connectors grants it. It says where a grant exists, not which grant set the level.

    - `"all_connectors"`

    - `"connector"`

  - `permission: "allow" or "ask" or "blocked" or 2 more`

    `allow` (members need not approve each tool call), `ask` (members approve tool calls), `blocked` (the role does not grant the connector), `custom` (the role grants some of the connector's tools individually) or `unknown` (this endpoint did not read the role's grants, because the role holds more permissions than this endpoint reads or was no longer found when its grants were read; list them with the List RBAC Role Permissions endpoint).

    - `"allow"`

    - `"ask"`

    - `"blocked"`

    - `"custom"`

    - `"unknown"`

  - `rbac_role_id: string`

    Tagged ID of the RBAC Role (`rbac_role_` prefix), as the RBAC Roles endpoints list it.
