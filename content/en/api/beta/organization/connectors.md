---
title: Connectors
url: https://platform.claude.com/docs/en/api/beta/organization/connectors
---

# Connectors

## List Connectors

**GET** `/v1/organizations/connectors`

List the organization's Connectors, the most recently added first.

A Connector is a remote MCP server the organization has added for its members: from
the connector directory in claude.ai, as a custom connector by URL, by approving a
Connector Request, or added by Anthropic (see `created_by`). A removed connector is not
listed. `enabled` is the owner's on/off switch, and `tool_policies` are the most the
owner lets members allow for each tool, with `*` as the connector-wide default. What
each RBAC Role grants for a connector is on the List Connector RBAC Roles endpoint.

**Accepted credentials:** an Admin API key with the `read:connectors` or `read:org_audit` scope, or a Compliance Access Key with the `read:compliance_org_data` scope.

Every request must include the beta header `anthropic-beta: ce-connectors-2026-09-16`. A request without it returns `404`, exactly as if the endpoint did not exist. The Connectors API is in beta and is available to Claude Enterprise organizations only. It is not available to Claude Platform (Claude Console) organizations, or to organizations with HIPAA readiness enabled.

### Query parameters

- `"created_at[gt]": optional string`

  RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].

  format: date-time

- `"created_at[gte]": optional string`

  RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].

  format: date-time

- `"created_at[lt]": optional string`

  RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].

  format: date-time

- `"created_at[lte]": optional string`

  RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].

  format: date-time

- `"directory_connector_ids[]": optional array of string`

  Only connectors added from these directory listings (prefixed `mcpd_`); at most 100.

- `enabled: optional boolean`

  Only connectors whose `enabled` switch has this value.

- `installation_source: optional "custom" or "directory"`

  Only connectors added this way: `directory` or `custom`.

  - `"custom"`

  - `"directory"`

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

- `data: array of BetaConnector`

  - `type: "connector"`

    Object type. Always `connector`.

    default: connector

  - `id: string`

    Tagged ID of the connector (`mcpsrv_` prefix).

  - `created_at: string`

    RFC 3339 datetime string: when the organization added the connector.

    format: date-time

  - `created_by: BetaConnectorUserActor or BetaConnectorAPIActor or BetaConnectorSystemActor or null`

    Who added the connector: a `user_actor` for a member, an `api_actor` for an Admin API key, or a `system_actor` for an automated Anthropic process (see its `service`). null when this is not known: a connector at the URL of one of the default connectors Anthropic adds to organizations, added before 2026-07-01 UTC, when either Anthropic or a member may have added it; or, rarely, one added by an account that no longer exists. A `user_actor`'s `name` and `email_address` are null once the person has left the organization or deleted their account.

    - `BetaConnectorUserActor object`

      A member of the organization, by identity only: their user ID, name and
      email address.

      - `type: "user_actor"`

        Actor type. Always `user_actor`.

        default: user_actor

      - `email_address: string or null`

        The member's email address; null if the account was deleted.

      - `name: string or null`

        The member's full name; null if not set or the account was deleted.

      - `user_id: string`

        Tagged ID of the user (`user_` prefix).

    - `BetaConnectorAPIActor object`

      The Admin API key that acted, identified by its ID.

      - `type: "api_actor"`

        Actor type. Always `api_actor`.

        default: api_actor

      - `api_key_id: string`

        Tagged ID of the API key (`apikey_` prefix).

    - `BetaConnectorSystemActor object`

      An automated Anthropic process, acting without a member or an API key.

      - `type: "system_actor"`

        Actor type. Always `system_actor`.

        default: system_actor

      - `service: string or null`

        Which Anthropic process acted: `default-connectors`, which adds an organization's default connectors, or `connector-migration`, which turned the organization's earlier Google integrations (Gmail, Google Calendar, Google Drive) into connectors. Always set on a Connector.

  - `directory_connector: BetaDirectoryConnector or null`

    The directory listing the connector was added from; null for a custom connector.

    - `type: "directory_connector"`

      Object type. Always `directory_connector`.

      default: directory_connector

    - `id: string`

      Tagged ID of the directory listing (`mcpd_` prefix). The same for every organization; distinct from the `mcpsrv_` ID an organization's enabled connector has.

    - `description: string or null`

      The listing's one-line description; null when the listing gives none, or once delisted.

    - `directory_url: string or null`

      The listing's page in the connector directory on claude.ai; null when the listing has no page yet, or once delisted.

    - `name: string or null`

      The listing's display name as members see it; when the directory no longer lists the connector, the name it last gave it, or null.

    - `url: string or null`

      The origin (scheme://host[:port]) of the server's URL, never its path or query; null when the listing has no fixed URL (none, or one chosen at enable time), or once delisted.

  - `enabled: boolean`

    The owner's on/off switch: false exactly when `tool_policies` has a `*` entry of `blocked`.

  - `installation_source: "custom" or "directory"`

    `directory` when added from a directory listing, otherwise `custom`.

    - `"custom"`

    - `"directory"`

  - `managed_auth: boolean`

    Whether managed sign-in through the organization's identity provider is on.

  - `name: string or null`

    Display name; null when it cannot currently be read.

  - `tool_policies: array of BetaConnectorToolPolicy`

    The most the owner lets members allow for each tool. A tool without an entry is unrestricted; `*` comes first, then entries by `tool_name`, each name once.

    - `max_permission: "allow" or "ask" or "blocked"`

      The most a member may choose for the tool: `allow` (Claude calls it without asking), `ask` (the member approves each call) or `blocked` (the tool cannot be used).

      - `"allow"`

      - `"ask"`

      - `"blocked"`

    - `tool_name: string`

      The tool's name, or `*` for the connector-wide default.

  - `updated_at: string`

    RFC 3339 datetime string: when the connector's name, URL or other settings last changed. Setting a tool restriction alone does not change it.

    format: date-time

  - `updated_by: BetaConnectorUserActor or BetaConnectorAPIActor or null`

    Who last changed the connector's own settings; null until someone has, or when the last change was Anthropic's. A `user_actor`'s `name` and `email_address` follow the same rule as on `created_by`.

    - `BetaConnectorUserActor object`

      A member of the organization, by identity only: their user ID, name and
      email address.

    - `BetaConnectorAPIActor object`

      The Admin API key that acted, identified by its ID.

  - `url: string or null`

    The origin (scheme://host[:port]) of the connector's URL, never its path or query; null when the stored URL has no publishable origin.

- `next_page: string or null`

  Token to provide in as `page` in the subsequent request to retrieve the next page of data.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `too_many_connectors` (HTTP status 400)

  The organization has more connectors than this endpoint can list or, with the `enabled` filter, more connector tool restrictions than it can filter by, and retrying will not help. The message says whether listing without `enabled` will.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/connectors \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: ce-connectors-2026-09-16' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "id",
      "created_at": "2019-12-27T18:11:19.117Z",
      "created_by": {
        "email_address": "email_address",
        "name": "name",
        "type": "user_actor",
        "user_id": "user_id"
      },
      "directory_connector": {
        "id": "id",
        "description": "description",
        "directory_url": "directory_url",
        "name": "name",
        "type": "directory_connector",
        "url": "url"
      },
      "enabled": true,
      "installation_source": "custom",
      "managed_auth": true,
      "name": "name",
      "tool_policies": [
        {
          "max_permission": "allow",
          "tool_name": "tool_name"
        }
      ],
      "type": "connector",
      "updated_at": "2019-12-27T18:11:19.117Z",
      "updated_by": {
        "email_address": "email_address",
        "name": "name",
        "type": "user_actor",
        "user_id": "user_id"
      },
      "url": "url"
    }
  ],
  "next_page": "next_page"
}
```

## Get Connector

**GET** `/v1/organizations/connectors/{connector_id}`

Retrieve one of the organization's Connectors by ID.

A connector the organization has removed returns `404`.

**Accepted credentials:** an Admin API key with the `read:connectors` or `read:org_audit` scope, or a Compliance Access Key with the `read:compliance_org_data` scope.

Every request must include the beta header `anthropic-beta: ce-connectors-2026-09-16`. A request without it returns `404`, exactly as if the endpoint did not exist. The Connectors API is in beta and is available to Claude Enterprise organizations only. It is not available to Claude Platform (Claude Console) organizations, or to organizations with HIPAA readiness enabled.

### Path parameters

- `connector_id: string`

  ID of the Connector (prefixed `mcpsrv_`).

### Query parameters

- `organization_id: optional string`

  For a `read:compliance_org_data` or `read:org_audit` key created for all of a parent organization's linked organizations: a child organization of that parent to read instead of the organization the key was created in, given as the organization's UUID or its `org_`-prefixed ID. A value that is neither returns a 400; an organization that is not a child of the key's parent, or where the Connectors API is not available, returns a 404. Any other key may pass only its own organization's ID here; another organization returns a 404. A key with no organization of its own must always pass `organization_id`.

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

- `BetaConnector object`

  A remote MCP server the organization has added. `enabled` is false exactly when
  `tool_policies` has a `*` entry of `blocked`, and `installation_source` is
  `directory` exactly when `directory_connector` is set.

  - `type: "connector"`

    Object type. Always `connector`.

    default: connector

  - `id: string`

    Tagged ID of the connector (`mcpsrv_` prefix).

  - `created_at: string`

    RFC 3339 datetime string: when the organization added the connector.

    format: date-time

  - `created_by: BetaConnectorUserActor or BetaConnectorAPIActor or BetaConnectorSystemActor or null`

    Who added the connector: a `user_actor` for a member, an `api_actor` for an Admin API key, or a `system_actor` for an automated Anthropic process (see its `service`). null when this is not known: a connector at the URL of one of the default connectors Anthropic adds to organizations, added before 2026-07-01 UTC, when either Anthropic or a member may have added it; or, rarely, one added by an account that no longer exists. A `user_actor`'s `name` and `email_address` are null once the person has left the organization or deleted their account.

    - `BetaConnectorUserActor object`

      A member of the organization, by identity only: their user ID, name and
      email address.

      - `type: "user_actor"`

        Actor type. Always `user_actor`.

        default: user_actor

      - `email_address: string or null`

        The member's email address; null if the account was deleted.

      - `name: string or null`

        The member's full name; null if not set or the account was deleted.

      - `user_id: string`

        Tagged ID of the user (`user_` prefix).

    - `BetaConnectorAPIActor object`

      The Admin API key that acted, identified by its ID.

      - `type: "api_actor"`

        Actor type. Always `api_actor`.

        default: api_actor

      - `api_key_id: string`

        Tagged ID of the API key (`apikey_` prefix).

    - `BetaConnectorSystemActor object`

      An automated Anthropic process, acting without a member or an API key.

      - `type: "system_actor"`

        Actor type. Always `system_actor`.

        default: system_actor

      - `service: string or null`

        Which Anthropic process acted: `default-connectors`, which adds an organization's default connectors, or `connector-migration`, which turned the organization's earlier Google integrations (Gmail, Google Calendar, Google Drive) into connectors. Always set on a Connector.

  - `directory_connector: BetaDirectoryConnector or null`

    The directory listing the connector was added from; null for a custom connector.

    - `type: "directory_connector"`

      Object type. Always `directory_connector`.

      default: directory_connector

    - `id: string`

      Tagged ID of the directory listing (`mcpd_` prefix). The same for every organization; distinct from the `mcpsrv_` ID an organization's enabled connector has.

    - `description: string or null`

      The listing's one-line description; null when the listing gives none, or once delisted.

    - `directory_url: string or null`

      The listing's page in the connector directory on claude.ai; null when the listing has no page yet, or once delisted.

    - `name: string or null`

      The listing's display name as members see it; when the directory no longer lists the connector, the name it last gave it, or null.

    - `url: string or null`

      The origin (scheme://host[:port]) of the server's URL, never its path or query; null when the listing has no fixed URL (none, or one chosen at enable time), or once delisted.

  - `enabled: boolean`

    The owner's on/off switch: false exactly when `tool_policies` has a `*` entry of `blocked`.

  - `installation_source: "custom" or "directory"`

    `directory` when added from a directory listing, otherwise `custom`.

    - `"custom"`

    - `"directory"`

  - `managed_auth: boolean`

    Whether managed sign-in through the organization's identity provider is on.

  - `name: string or null`

    Display name; null when it cannot currently be read.

  - `tool_policies: array of BetaConnectorToolPolicy`

    The most the owner lets members allow for each tool. A tool without an entry is unrestricted; `*` comes first, then entries by `tool_name`, each name once.

    - `max_permission: "allow" or "ask" or "blocked"`

      The most a member may choose for the tool: `allow` (Claude calls it without asking), `ask` (the member approves each call) or `blocked` (the tool cannot be used).

      - `"allow"`

      - `"ask"`

      - `"blocked"`

    - `tool_name: string`

      The tool's name, or `*` for the connector-wide default.

  - `updated_at: string`

    RFC 3339 datetime string: when the connector's name, URL or other settings last changed. Setting a tool restriction alone does not change it.

    format: date-time

  - `updated_by: BetaConnectorUserActor or BetaConnectorAPIActor or null`

    Who last changed the connector's own settings; null until someone has, or when the last change was Anthropic's. A `user_actor`'s `name` and `email_address` follow the same rule as on `created_by`.

    - `BetaConnectorUserActor object`

      A member of the organization, by identity only: their user ID, name and
      email address.

    - `BetaConnectorAPIActor object`

      The Admin API key that acted, identified by its ID.

  - `url: string or null`

    The origin (scheme://host[:port]) of the connector's URL, never its path or query; null when the stored URL has no publishable origin.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/connectors/$CONNECTOR_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: ce-connectors-2026-09-16' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "id": "id",
  "created_at": "2019-12-27T18:11:19.117Z",
  "created_by": {
    "email_address": "email_address",
    "name": "name",
    "type": "user_actor",
    "user_id": "user_id"
  },
  "directory_connector": {
    "id": "id",
    "description": "description",
    "directory_url": "directory_url",
    "name": "name",
    "type": "directory_connector",
    "url": "url"
  },
  "enabled": true,
  "installation_source": "custom",
  "managed_auth": true,
  "name": "name",
  "tool_policies": [
    {
      "max_permission": "allow",
      "tool_name": "tool_name"
    }
  ],
  "type": "connector",
  "updated_at": "2019-12-27T18:11:19.117Z",
  "updated_by": {
    "email_address": "email_address",
    "name": "name",
    "type": "user_actor",
    "user_id": "user_id"
  },
  "url": "url"
}
```

## Domain types

### Beta Connector

- `BetaConnector object`

  A remote MCP server the organization has added. `enabled` is false exactly when
  `tool_policies` has a `*` entry of `blocked`, and `installation_source` is
  `directory` exactly when `directory_connector` is set.

  - `type: "connector"`

    Object type. Always `connector`.

    default: connector

  - `id: string`

    Tagged ID of the connector (`mcpsrv_` prefix).

  - `created_at: string`

    RFC 3339 datetime string: when the organization added the connector.

    format: date-time

  - `created_by: BetaConnectorUserActor or BetaConnectorAPIActor or BetaConnectorSystemActor or null`

    Who added the connector: a `user_actor` for a member, an `api_actor` for an Admin API key, or a `system_actor` for an automated Anthropic process (see its `service`). null when this is not known: a connector at the URL of one of the default connectors Anthropic adds to organizations, added before 2026-07-01 UTC, when either Anthropic or a member may have added it; or, rarely, one added by an account that no longer exists. A `user_actor`'s `name` and `email_address` are null once the person has left the organization or deleted their account.

    - `BetaConnectorUserActor object`

      A member of the organization, by identity only: their user ID, name and
      email address.

      - `type: "user_actor"`

        Actor type. Always `user_actor`.

        default: user_actor

      - `email_address: string or null`

        The member's email address; null if the account was deleted.

      - `name: string or null`

        The member's full name; null if not set or the account was deleted.

      - `user_id: string`

        Tagged ID of the user (`user_` prefix).

    - `BetaConnectorAPIActor object`

      The Admin API key that acted, identified by its ID.

      - `type: "api_actor"`

        Actor type. Always `api_actor`.

        default: api_actor

      - `api_key_id: string`

        Tagged ID of the API key (`apikey_` prefix).

    - `BetaConnectorSystemActor object`

      An automated Anthropic process, acting without a member or an API key.

      - `type: "system_actor"`

        Actor type. Always `system_actor`.

        default: system_actor

      - `service: string or null`

        Which Anthropic process acted: `default-connectors`, which adds an organization's default connectors, or `connector-migration`, which turned the organization's earlier Google integrations (Gmail, Google Calendar, Google Drive) into connectors. Always set on a Connector.

  - `directory_connector: BetaDirectoryConnector or null`

    The directory listing the connector was added from; null for a custom connector.

    - `type: "directory_connector"`

      Object type. Always `directory_connector`.

      default: directory_connector

    - `id: string`

      Tagged ID of the directory listing (`mcpd_` prefix). The same for every organization; distinct from the `mcpsrv_` ID an organization's enabled connector has.

    - `description: string or null`

      The listing's one-line description; null when the listing gives none, or once delisted.

    - `directory_url: string or null`

      The listing's page in the connector directory on claude.ai; null when the listing has no page yet, or once delisted.

    - `name: string or null`

      The listing's display name as members see it; when the directory no longer lists the connector, the name it last gave it, or null.

    - `url: string or null`

      The origin (scheme://host[:port]) of the server's URL, never its path or query; null when the listing has no fixed URL (none, or one chosen at enable time), or once delisted.

  - `enabled: boolean`

    The owner's on/off switch: false exactly when `tool_policies` has a `*` entry of `blocked`.

  - `installation_source: "custom" or "directory"`

    `directory` when added from a directory listing, otherwise `custom`.

    - `"custom"`

    - `"directory"`

  - `managed_auth: boolean`

    Whether managed sign-in through the organization's identity provider is on.

  - `name: string or null`

    Display name; null when it cannot currently be read.

  - `tool_policies: array of BetaConnectorToolPolicy`

    The most the owner lets members allow for each tool. A tool without an entry is unrestricted; `*` comes first, then entries by `tool_name`, each name once.

    - `max_permission: "allow" or "ask" or "blocked"`

      The most a member may choose for the tool: `allow` (Claude calls it without asking), `ask` (the member approves each call) or `blocked` (the tool cannot be used).

      - `"allow"`

      - `"ask"`

      - `"blocked"`

    - `tool_name: string`

      The tool's name, or `*` for the connector-wide default.

  - `updated_at: string`

    RFC 3339 datetime string: when the connector's name, URL or other settings last changed. Setting a tool restriction alone does not change it.

    format: date-time

  - `updated_by: BetaConnectorUserActor or BetaConnectorAPIActor or null`

    Who last changed the connector's own settings; null until someone has, or when the last change was Anthropic's. A `user_actor`'s `name` and `email_address` follow the same rule as on `created_by`.

    - `BetaConnectorUserActor object`

      A member of the organization, by identity only: their user ID, name and
      email address.

    - `BetaConnectorAPIActor object`

      The Admin API key that acted, identified by its ID.

  - `url: string or null`

    The origin (scheme://host[:port]) of the connector's URL, never its path or query; null when the stored URL has no publishable origin.

### Beta Connector API Actor

- `BetaConnectorAPIActor object`

  The Admin API key that acted, identified by its ID.

  - `type: "api_actor"`

    Actor type. Always `api_actor`.

    default: api_actor

  - `api_key_id: string`

    Tagged ID of the API key (`apikey_` prefix).

### Beta Connector Previously Removed Error Details

- `BetaConnectorPreviouslyRemovedErrorDetails object`

  - `error_code: "connector_previously_removed"`

### Beta Connector Requires Setup Error Details

- `BetaConnectorRequiresSetupErrorDetails object`

  - `error_code: "connector_requires_setup"`

  - `setup: "install_settings" or "oauth_client" or "organization_url" or 3 more`

    The input the connector needs: `url_choice`, a choice of URL; `organization_url`, an organization-specific URL; `oauth_client`, the organization's own OAuth client; `install_settings`, a choice of sign-in method or other install settings; `publisher_confirmation`, an owner's confirmation of its unverified publisher; `owner_account`, a signed-in owner's account. Values may be added, and any value means that an owner must enable the connector in claude.ai.

    - `"install_settings"`

    - `"oauth_client"`

    - `"organization_url"`

    - `"owner_account"`

    - `"publisher_confirmation"`

    - `"url_choice"`

### Beta Connector System Actor

- `BetaConnectorSystemActor object`

  An automated Anthropic process, acting without a member or an API key.

  - `type: "system_actor"`

    Actor type. Always `system_actor`.

    default: system_actor

  - `service: string or null`

    Which Anthropic process acted: `default-connectors`, which adds an organization's default connectors, or `connector-migration`, which turned the organization's earlier Google integrations (Gmail, Google Calendar, Google Drive) into connectors. Always set on a Connector.

### Beta Connector Tool Policy

- `BetaConnectorToolPolicy object`

  The most that members may allow for one tool, set by an owner. The `*` entry
  applies to tools without their own entry.

  - `max_permission: "allow" or "ask" or "blocked"`

    The most a member may choose for the tool: `allow` (Claude calls it without asking), `ask` (the member approves each call) or `blocked` (the tool cannot be used).

    - `"allow"`

    - `"ask"`

    - `"blocked"`

  - `tool_name: string`

    The tool's name, or `*` for the connector-wide default.

### Beta Connector Unavailable Error Details

- `BetaConnectorUnavailableErrorDetails object`

  - `error_code: "connector_unavailable"`

### Beta Connector User Actor

- `BetaConnectorUserActor object`

  A member of the organization, by identity only: their user ID, name and
  email address.

  - `type: "user_actor"`

    Actor type. Always `user_actor`.

    default: user_actor

  - `email_address: string or null`

    The member's email address; null if the account was deleted.

  - `name: string or null`

    The member's full name; null if not set or the account was deleted.

  - `user_id: string`

    Tagged ID of the user (`user_` prefix).

### Beta Directory Connector

- `BetaDirectoryConnector object`

  A connector's listing in the connector directory, embedded to identify a
  Connector Request, a Connector Request Block or the listing a Connector was added
  from. Not a resource of this API.

  - `type: "directory_connector"`

    Object type. Always `directory_connector`.

    default: directory_connector

  - `id: string`

    Tagged ID of the directory listing (`mcpd_` prefix). The same for every organization; distinct from the `mcpsrv_` ID an organization's enabled connector has.

  - `description: string or null`

    The listing's one-line description; null when the listing gives none, or once delisted.

  - `directory_url: string or null`

    The listing's page in the connector directory on claude.ai; null when the listing has no page yet, or once delisted.

  - `name: string or null`

    The listing's display name as members see it; when the directory no longer lists the connector, the name it last gave it, or null.

  - `url: string or null`

    The origin (scheme://host[:port]) of the server's URL, never its path or query; null when the listing has no fixed URL (none, or one chosen at enable time), or once delisted.

### Beta Too Many Connectors Error Details

- `BetaTooManyConnectorsErrorDetails object`

  - `error_code: "too_many_connectors"`

## Errors

### connector_previously_removed

HTTP status 400

- `error_code: "connector_previously_removed"`

  The organization enabled this connector earlier and has since removed it, and only an owner in claude.ai can enable it again, which approves the Connector Request.

  - `details: BetaConnectorPreviouslyRemovedErrorDetails`

    - `error_code: "connector_previously_removed"`

### connector_requires_setup

HTTP status 400

- `error_code: "connector_requires_setup"`

  Enabling the connector needs input that only claude.ai's settings can take, so it cannot be enabled through this API. An owner who enables it in claude.ai approves the Connector Request.

  - `details: BetaConnectorRequiresSetupErrorDetails`

    - `error_code: "connector_requires_setup"`

    - `setup: "install_settings" or "oauth_client" or "organization_url" or 3 more`

      The input the connector needs: `url_choice`, a choice of URL; `organization_url`, an organization-specific URL; `oauth_client`, the organization's own OAuth client; `install_settings`, a choice of sign-in method or other install settings; `publisher_confirmation`, an owner's confirmation of its unverified publisher; `owner_account`, a signed-in owner's account. Values may be added, and any value means that an owner must enable the connector in claude.ai.

      - `"install_settings"`

      - `"oauth_client"`

      - `"organization_url"`

      - `"owner_account"`

      - `"publisher_confirmation"`

      - `"url_choice"`

### connector_unavailable

HTTP status 400

- `error_code: "connector_unavailable"`

  The connector cannot be enabled for the organization, through this API or in claude.ai: for example, the connector directory no longer lists it or does not offer it to the organization. Deny the Connector Request so that the members waiting on it are answered.

  - `details: BetaConnectorUnavailableErrorDetails`

    - `error_code: "connector_unavailable"`

### too_many_connectors

HTTP status 400

- `error_code: "too_many_connectors"`

  The organization has more connectors than this endpoint can list or, with the `enabled` filter, more connector tool restrictions than it can filter by, and retrying will not help. The message says whether listing without `enabled` will.

  - `details: BetaTooManyConnectorsErrorDetails`

    - `error_code: "too_many_connectors"`

## Connectors › RBAC Roles

### List Connector RBAC Roles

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

#### Path parameters

- `connector_id: string`

  ID of the Connector (prefixed `mcpsrv_`).

#### Query parameters

- `limit: optional number`

  Page size; default 20, max 100.

  default: 20, minimum: 1, maximum: 100

- `organization_id: optional string`

  For a `read:compliance_org_data` or `read:org_audit` key created for all of a parent organization's linked organizations: a child organization of that parent to read instead of the organization the key was created in, given as the organization's UUID or its `org_`-prefixed ID. A value that is neither returns a 400; an organization that is not a child of the key's parent, or where the Connectors API is not available, returns a 404. Any other key may pass only its own organization's ID here; another organization returns a 404. A key with no organization of its own must always pass `organization_id`.

- `page: optional string`

  Opaque cursor from a previous response's `next_page`.

#### Headers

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

#### Returns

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

#### Example

```bash
curl https://api.anthropic.com/v1/organizations/connectors/$CONNECTOR_ID/rbac_roles \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: ce-connectors-2026-09-16' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

##### Response (200)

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
