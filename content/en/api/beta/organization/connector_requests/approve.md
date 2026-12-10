---
title: Approve Connector Request
url: https://platform.claude.com/docs/en/api/beta/organization/connector_requests/approve
---

# Approve Connector Request

**POST** `/v1/organizations/connector_requests/{directory_connector_id}/approve`

Approve the organization's Connector Request for one directory connector: enable the
connector for the organization and approve every member waiting on it.

The connector is enabled exactly as when an owner enables it in claude.ai with no
options: under the listing's name and URL, without managed sign-in, and with no RBAC
Role assignment, so members whose role grants all connectors can use it at once. Every
waiting member is approved, with this key as `resolved_by` and one new `resolution_id`,
any Connector Request Block on the connector is removed, and the returned Connector
Request's `connector_id` is the enabled Connector's ID. If the organization already has
a Connector for the listing, nothing is created and the members are approved against it.

The call is accepted while the Connector Request is `pending` or `approved`. While it is
`approved` and the organization still has the Connector, the call enables nothing and
only removes any block. While it is `denied`, the call returns a `400` with error code
`connector_request_denied`, because enabling a connector with nobody waiting would
leave the status `denied`. Enable the connector in claude.ai's settings instead, or
remove any Connector Request Block and approve after a member asks again.

Some connectors cannot be enabled through this API while the organization has no
Connector for the listing, and return a `400`: one that needs input at enable time that
only claude.ai's settings can take (`connector_requires_setup`, whose `details.setup`
says which input), one the organization enabled earlier and has since removed
(`connector_previously_removed`), any connector while the organization must accept
legal terms each time it enables one (`legal_attestation_required`), and one that
cannot be enabled in claude.ai either (`connector_unavailable`). In the first three
cases an owner can enable the connector in claude.ai, which approves this request; in
the last, deny the request so that the members waiting on it are answered. Approvals
that enable a connector are also rate limited for each organization, beyond the Admin
API's request limits, and a `429` means nothing changed.

Approving is done in steps that each take effect on their own. A `503` means the call
may have stopped part of the way: a Connector it enabled stays enabled, members it
approved stay approved, and repeating the call finishes it. A `503` with error code
`block_not_removed` means that everything but removing the block was done. Repeat the
call, or delete the Connector Request Block, to finish.

**Accepted credentials:** an Admin API key with the `write:connector_requests` scope.

Every request must include the beta header `anthropic-beta: ce-connectors-2026-09-16`. A request without it returns `404`, exactly as if the endpoint did not exist. The Connectors API is in beta and is available to Claude Enterprise organizations only. It is not available to Claude Platform (Claude Console) organizations, or to organizations with HIPAA readiness enabled.

## Path parameters

- `directory_connector_id: string`

  ID of the connector's listing in the connector directory (prefixed `mcpd_`), the same ID as `directory_connector.id` on Connector Requests and Connector Request Blocks.

## Headers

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

## Returns

- `BetaConnectorRequest object`

  The requests the organization's current members made for one directory connector,
  gathered into one object. It has no ID of its own and is addressed by
  `directory_connector.id`.

  - `type: "connector_request"`

    Object type. Always `connector_request`.

    default: connector_request

  - `blocked: boolean`

    Whether a Connector Request Block is set on the connector, so that members cannot ask for it.

  - `connector_id: string or null`

    ID of the organization's Connector for this listing (prefixed `mcpsrv_`), however it was added. null while the organization has none, including after it removed one.

  - `created_at: string`

    RFC 3339 datetime string: when the earliest of its current requesters asked.

    format: date-time

  - `directory_connector: BetaDirectoryConnector`

    The directory connector the members asked for.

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

  - `latest_requested_at: string`

    RFC 3339 datetime string: when a member most recently asked.

    format: date-time

  - `resolution_id: string or null`

    Identifies the decision that `status` reports (prefixed `rsln_`); the same on every requester that decision answered. null while `pending`, or when that decision was made before decisions had identifiers.

  - `resolved_at: string or null`

    RFC 3339 datetime string: when the decision that `status` reports was made; null while `pending`.

    format: date-time

  - `resolved_by: BetaConnectorRequestResolvedBy or null`

    Who made the decision that `status` reports: an `api_actor` for an Admin API key, named even after the key is deleted, or a `user_actor` for an owner in claude.ai. null while `pending`, when the deciding owner has left the organization or deleted their account, or when Anthropic enabled the connector.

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

  - `status: BetaConnectorRequestStatus`

    `pending` while any member is waiting for a decision; otherwise the most recent decision, `approved` or `denied`, whether made through this API or in claude.ai. It reports the requests, not whether the connector is enabled now.

    - `"approved"`

    - `"denied"`

    - `"pending"`

## Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `cmek_key_disabled` (HTTP status 400)

  The workspace's customer-managed encryption key is disabled or revoked. Re-enable the key, then retry.

- `connector_previously_removed` (HTTP status 400)

  The organization enabled this connector earlier and has since removed it, and only an owner in claude.ai can enable it again, which approves the Connector Request.

- `connector_request_denied` (HTTP status 400)

  The Connector Request was denied and no member is waiting on it, so it cannot be approved. Enable the connector in claude.ai's settings, or remove any Connector Request Block and approve after a member asks again.

- `connector_requires_setup` (HTTP status 400)

  Enabling the connector needs input that only claude.ai's settings can take, so it cannot be enabled through this API. An owner who enables it in claude.ai approves the Connector Request.

- `connector_unavailable` (HTTP status 400)

  The connector cannot be enabled for the organization, through this API or in claude.ai: for example, the connector directory no longer lists it or does not offer it to the organization. Deny the Connector Request so that the members waiting on it are answered.

- `legal_attestation_required` (HTTP status 400)

  The organization must accept legal terms each time it enables a connector, which only a signed-in owner can do, so the connector cannot be enabled through this API. An owner who enables it in claude.ai approves the Connector Request.

- `too_many_connector_requests` (HTTP status 400)

  There are more connector requests than this endpoint can read in one call, and retrying will not help. The message says which filter, if any, narrows the call.

- `sandbox_egress_restricted` (HTTP status 403)

  The request came from a Claude sandbox with restricted network access, which is not allowed to make this request. Send it from outside the sandbox, or from a sandbox with unrestricted network access.

- `block_not_removed` (HTTP status 503)

  The connector was enabled and the Connector Request approved, but its Connector Request Block could not be removed. Repeat the request, or delete the block, to finish.

## Example

```bash
curl https://api.anthropic.com/v1/organizations/connector_requests/$DIRECTORY_CONNECTOR_ID/approve \
    -X POST \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: ce-connectors-2026-09-16' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

### Response (200)

```json
{
  "blocked": true,
  "connector_id": "connector_id",
  "created_at": "2019-12-27T18:11:19.117Z",
  "directory_connector": {
    "id": "id",
    "description": "description",
    "directory_url": "directory_url",
    "name": "name",
    "type": "directory_connector",
    "url": "url"
  },
  "latest_requested_at": "2019-12-27T18:11:19.117Z",
  "resolution_id": "resolution_id",
  "resolved_at": "2019-12-27T18:11:19.117Z",
  "resolved_by": {
    "email_address": "email_address",
    "name": "name",
    "type": "user_actor",
    "user_id": "user_id"
  },
  "status": "approved",
  "type": "connector_request"
}
```
