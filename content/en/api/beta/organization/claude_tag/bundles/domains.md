---
title: Domains
url: https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles/domains
---

# Domains

## List Bundle Domains

**GET** `/v1/organizations/claude_tag/bundles/{bundle_id}/domains`

List the hosts that a Bundle allows or blocks, newest first by `created_at`.

### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

### Query parameters

- `limit: optional number`

  Number of items to return per page, between 1 and 100. Defaults to 20.

  format: int32

- `page: optional string`

  Opaque cursor from a previous response's `next_page`.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

  - `"mcp-client-2026-11-21"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"resumption-2026-10-08"`

  - `"thinking-display-titles-2026-12-01"`

  - `"user-profiles-billing-2026-10-01"`

### Returns

- `data: array of BetaClaudeTagBundleDomain`

  Bundle Domains on this page, newest first.

  - `type: "bundle_domain"`

  - `id: string`

    The Bundle Domain's identifier. Starts with `apr_`.

  - `action: BetaClaudeTagBundleDomainAction`

    What happens to those requests.

    - `BetaClaudeTagBundleDomainAllow object`

      Let the requests through.

      - `type: "allow"`

    - `BetaClaudeTagBundleDomainBlock object`

      Refuse the requests.

      - `type: "block"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle Domain was created.

    format: date-time

  - `match: BetaClaudeTagBundleDomainMatch`

    The requests it covers.

    - `condition: string or null`

      A CEL expression that the requests also fit. Null when there is none. This API cannot set it.

    - `hosts: array of string`

      The hosts. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. `["*"]` covers every host. Never empty.

    - `methods: array of BetaClaudeTagBundleDomainMethod or null`

      The HTTP methods. Null for every method.

      - `"GET"`

      - `"HEAD"`

      - `"POST"`

      - `"PUT"`

      - `"PATCH"`

      - `"DELETE"`

      - `"OPTIONS"`

    - `path_patterns: array of string or null`

      RE2 regular expressions for the paths. Null for every path.

    - `ports: array of number or null`

      The ports. Null for every port.

  - `read_only: boolean`

    True when this API cannot update or delete the Bundle Domain.

  - `updated_at: string`

    Time of the last change to the Bundle Domain.

    format: date-time

- `next_page: string or null`

  Cursor for the next page. Null on the last page.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/domains \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "apr_01SvpyRQK3nN6eH9uhRA7n1q",
      "action": {
        "type": "allow"
      },
      "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
      "created_at": "2026-12-01T17:00:00Z",
      "match": {
        "condition": null,
        "hosts": [
          "example.com"
        ],
        "methods": [
          "GET",
          "HEAD",
          "OPTIONS"
        ],
        "path_patterns": [
          "^/docs(/|$)"
        ],
        "ports": [
          443
        ]
      },
      "read_only": false,
      "type": "bundle_domain",
      "updated_at": "2026-12-01T17:00:00Z"
    }
  ],
  "next_page": "next_page"
}
```

## Create Bundle Domain

**POST** `/v1/organizations/claude_tag/bundles/{bundle_id}/domains`

Allow or block requests in the sessions that can use a Bundle. In an Anthropic-hosted environment, this does not apply to Claude's fetch tool or to API requests and Git operations on GitHub. A Bundle attached closer to the channel can override a block. Allowing a named host covers only `GET`, `HEAD`, and `OPTIONS` by default and stops other methods that only the environment allowed. The request can be sent again after a timeout or a 5xx: it returns 409 if the Bundle Domain was stored.

### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

  - `"mcp-client-2026-11-21"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"resumption-2026-10-08"`

  - `"thinking-display-titles-2026-12-01"`

  - `"user-profiles-billing-2026-10-01"`

### Body parameters

- `action: BetaClaudeTagBundleDomainAction`

  What happens to those requests.

  - `BetaClaudeTagBundleDomainAllow object`

    Let the requests through.

    - `type: "allow"`

  - `BetaClaudeTagBundleDomainBlock object`

    Refuse the requests.

    - `type: "block"`

- `match: BetaClaudeTagBundleDomainMatchParam`

  The requests to cover.

  - `hosts: array of string`

    The hosts. An entry is a hostname, or `*.` followed by a domain. `*.example.com` does not cover `example.com` itself. To allow every host, send `["*"]`. You cannot use `*` in a block or with other hosts.

  - `methods: optional array of BetaClaudeTagBundleDomainMethod or null`

    The HTTP methods. Null covers every method, including `POST` and `DELETE`. Defaults to `GET`, `HEAD`, and `OPTIONS` for an allow and to every method for a block.

    - `"GET"`

    - `"HEAD"`

    - `"POST"`

    - `"PUT"`

    - `"PATCH"`

    - `"DELETE"`

    - `"OPTIONS"`

  - `path_patterns: optional array of string or null`

    RE2 regular expressions for the paths. A pattern can match anywhere in the path. Null, the default, covers every path.

  - `ports: optional array of number or null`

    The port numbers. Defaults to `[443]` for an allow, and to null, which covers every port, for a block. It cannot be null for an allow.

### Returns

- `BetaClaudeTagBundleDomain object`

  A network rule of a Bundle. It allows or blocks requests in the sessions that can use the Bundle.

  - `type: "bundle_domain"`

  - `id: string`

    The Bundle Domain's identifier. Starts with `apr_`.

  - `action: BetaClaudeTagBundleDomainAction`

    What happens to those requests.

    - `BetaClaudeTagBundleDomainAllow object`

      Let the requests through.

      - `type: "allow"`

    - `BetaClaudeTagBundleDomainBlock object`

      Refuse the requests.

      - `type: "block"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle Domain was created.

    format: date-time

  - `match: BetaClaudeTagBundleDomainMatch`

    The requests it covers.

    - `condition: string or null`

      A CEL expression that the requests also fit. Null when there is none. This API cannot set it.

    - `hosts: array of string`

      The hosts. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. `["*"]` covers every host. Never empty.

    - `methods: array of BetaClaudeTagBundleDomainMethod or null`

      The HTTP methods. Null for every method.

      - `"GET"`

      - `"HEAD"`

      - `"POST"`

      - `"PUT"`

      - `"PATCH"`

      - `"DELETE"`

      - `"OPTIONS"`

    - `path_patterns: array of string or null`

      RE2 regular expressions for the paths. Null for every path.

    - `ports: array of number or null`

      The ports. Null for every port.

  - `read_only: boolean`

    True when this API cannot update or delete the Bundle Domain.

  - `updated_at: string`

    Time of the last change to the Bundle Domain.

    format: date-time

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `cmek_not_ruled_out` (HTTP status 400)

  The request is not supported for an organization that may use customer-managed encryption keys.

- `cmek_operation_unsupported` (HTTP status 400)

  The request is not supported for an organization that uses customer-managed encryption keys.

- `credential_host_restricted` (HTTP status 400)

  The organization has a network rule that blocks requests to a host in the request or requires approval for them.

- `domain_limit_exceeded` (HTTP status 400)

  The Bundle holds as many Bundle Domains as it can. Only a create returns this.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `remote_sessions_not_enabled` (HTTP status 403)

  Remote sessions are not enabled for the organization.

- `domain_already_exists` (HTTP status 409)

  Another Bundle Domain of the Bundle has the same `match` and `action`.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/domains \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "action": {
            "type": "allow"
          },
          "match": {
            "hosts": [
              "example.com"
            ]
          }
        }'
```

#### Response (200)

```json
{
  "id": "apr_01SvpyRQK3nN6eH9uhRA7n1q",
  "action": {
    "type": "allow"
  },
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "created_at": "2026-12-01T17:00:00Z",
  "match": {
    "condition": null,
    "hosts": [
      "example.com"
    ],
    "methods": [
      "GET",
      "HEAD",
      "OPTIONS"
    ],
    "path_patterns": [
      "^/docs(/|$)"
    ],
    "ports": [
      443
    ]
  },
  "read_only": false,
  "type": "bundle_domain",
  "updated_at": "2026-12-01T17:00:00Z"
}
```

## Get Bundle Domain

**GET** `/v1/organizations/claude_tag/bundles/{bundle_id}/domains/{domain_id}`

Get one Bundle Domain.

### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `domain_id: string`

  The Bundle Domain's identifier, starting with `apr_`.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

  - `"mcp-client-2026-11-21"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"resumption-2026-10-08"`

  - `"thinking-display-titles-2026-12-01"`

  - `"user-profiles-billing-2026-10-01"`

### Returns

- `BetaClaudeTagBundleDomain object`

  A network rule of a Bundle. It allows or blocks requests in the sessions that can use the Bundle.

  - `type: "bundle_domain"`

  - `id: string`

    The Bundle Domain's identifier. Starts with `apr_`.

  - `action: BetaClaudeTagBundleDomainAction`

    What happens to those requests.

    - `BetaClaudeTagBundleDomainAllow object`

      Let the requests through.

      - `type: "allow"`

    - `BetaClaudeTagBundleDomainBlock object`

      Refuse the requests.

      - `type: "block"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle Domain was created.

    format: date-time

  - `match: BetaClaudeTagBundleDomainMatch`

    The requests it covers.

    - `condition: string or null`

      A CEL expression that the requests also fit. Null when there is none. This API cannot set it.

    - `hosts: array of string`

      The hosts. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. `["*"]` covers every host. Never empty.

    - `methods: array of BetaClaudeTagBundleDomainMethod or null`

      The HTTP methods. Null for every method.

      - `"GET"`

      - `"HEAD"`

      - `"POST"`

      - `"PUT"`

      - `"PATCH"`

      - `"DELETE"`

      - `"OPTIONS"`

    - `path_patterns: array of string or null`

      RE2 regular expressions for the paths. Null for every path.

    - `ports: array of number or null`

      The ports. Null for every port.

  - `read_only: boolean`

    True when this API cannot update or delete the Bundle Domain.

  - `updated_at: string`

    Time of the last change to the Bundle Domain.

    format: date-time

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/domains/$DOMAIN_ID \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "id": "apr_01SvpyRQK3nN6eH9uhRA7n1q",
  "action": {
    "type": "allow"
  },
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "created_at": "2026-12-01T17:00:00Z",
  "match": {
    "condition": null,
    "hosts": [
      "example.com"
    ],
    "methods": [
      "GET",
      "HEAD",
      "OPTIONS"
    ],
    "path_patterns": [
      "^/docs(/|$)"
    ],
    "ports": [
      443
    ]
  },
  "read_only": false,
  "type": "bundle_domain",
  "updated_at": "2026-12-01T17:00:00Z"
}
```

## Update Bundle Domain

**POST** `/v1/organizations/claude_tag/bundles/{bundle_id}/domains/{domain_id}`

Change a Bundle Domain. It keeps its identifier. A field left out is unchanged, also inside `match`. A change of `action` must also send `ports`, `methods`, and `path_patterns`.

### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `domain_id: string`

  The Bundle Domain's identifier, starting with `apr_`.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

  - `"mcp-client-2026-11-21"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"resumption-2026-10-08"`

  - `"thinking-display-titles-2026-12-01"`

  - `"user-profiles-billing-2026-10-01"`

### Body parameters

- `action: optional BetaClaudeTagBundleDomainAction`

  What happens to those requests.

  - `BetaClaudeTagBundleDomainAllow object`

    Let the requests through.

    - `type: "allow"`

  - `BetaClaudeTagBundleDomainBlock object`

    Refuse the requests.

    - `type: "block"`

- `match: optional BetaClaudeTagBundleDomainMatchUpdate`

  The requests to cover.

  - `hosts: optional array of string`

    The hosts, as the whole list. An entry is a hostname, or `*.` followed by a domain. `*.example.com` does not cover `example.com` itself. To allow every host, send `["*"]`. You cannot use `*` in a block or with other hosts.

  - `methods: optional array of BetaClaudeTagBundleDomainMethod or null`

    The HTTP methods, as the whole list. Null covers every method, including `POST` and `DELETE`.

    - `"GET"`

    - `"HEAD"`

    - `"POST"`

    - `"PUT"`

    - `"PATCH"`

    - `"DELETE"`

    - `"OPTIONS"`

  - `path_patterns: optional array of string or null`

    RE2 regular expressions for the paths, as the whole list. A pattern can match anywhere in the path. Null covers every path.

  - `ports: optional array of number or null`

    The port numbers, as the whole list. Null covers every port. It cannot be null for an allow.

### Returns

- `BetaClaudeTagBundleDomain object`

  A network rule of a Bundle. It allows or blocks requests in the sessions that can use the Bundle.

  - `type: "bundle_domain"`

  - `id: string`

    The Bundle Domain's identifier. Starts with `apr_`.

  - `action: BetaClaudeTagBundleDomainAction`

    What happens to those requests.

    - `BetaClaudeTagBundleDomainAllow object`

      Let the requests through.

      - `type: "allow"`

    - `BetaClaudeTagBundleDomainBlock object`

      Refuse the requests.

      - `type: "block"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle Domain was created.

    format: date-time

  - `match: BetaClaudeTagBundleDomainMatch`

    The requests it covers.

    - `condition: string or null`

      A CEL expression that the requests also fit. Null when there is none. This API cannot set it.

    - `hosts: array of string`

      The hosts. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. `["*"]` covers every host. Never empty.

    - `methods: array of BetaClaudeTagBundleDomainMethod or null`

      The HTTP methods. Null for every method.

      - `"GET"`

      - `"HEAD"`

      - `"POST"`

      - `"PUT"`

      - `"PATCH"`

      - `"DELETE"`

      - `"OPTIONS"`

    - `path_patterns: array of string or null`

      RE2 regular expressions for the paths. Null for every path.

    - `ports: array of number or null`

      The ports. Null for every port.

  - `read_only: boolean`

    True when this API cannot update or delete the Bundle Domain.

  - `updated_at: string`

    Time of the last change to the Bundle Domain.

    format: date-time

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `cmek_not_ruled_out` (HTTP status 400)

  The request is not supported for an organization that may use customer-managed encryption keys.

- `cmek_operation_unsupported` (HTTP status 400)

  The request is not supported for an organization that uses customer-managed encryption keys.

- `credential_host_restricted` (HTTP status 400)

  The organization has a network rule that blocks requests to a host in the request or requires approval for them.

- `domain_limit_exceeded` (HTTP status 400)

  The Bundle holds as many Bundle Domains as it can. Only a create returns this.

- `domain_read_only` (HTTP status 400)

  The Bundle Domain is read-only.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `remote_sessions_not_enabled` (HTTP status 403)

  Remote sessions are not enabled for the organization.

- `domain_already_exists` (HTTP status 409)

  Another Bundle Domain of the Bundle has the same `match` and `action`.

- `slack_channel_set_up_settings_conflict` (HTTP status 409)

  The request set the channel up, and something else then changed the channel or removed it. Nothing of `settings` was stored.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/domains/$DOMAIN_ID \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "match": {
            "hosts": [
              "example.com",
              "*.example.com"
            ]
          }
        }'
```

#### Response (200)

```json
{
  "id": "apr_01SvpyRQK3nN6eH9uhRA7n1q",
  "action": {
    "type": "allow"
  },
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "created_at": "2026-12-01T17:00:00Z",
  "match": {
    "condition": null,
    "hosts": [
      "example.com"
    ],
    "methods": [
      "GET",
      "HEAD",
      "OPTIONS"
    ],
    "path_patterns": [
      "^/docs(/|$)"
    ],
    "ports": [
      443
    ]
  },
  "read_only": false,
  "type": "bundle_domain",
  "updated_at": "2026-12-01T17:00:00Z"
}
```

## Delete Bundle Domain

**DELETE** `/v1/organizations/claude_tag/bundles/{bundle_id}/domains/{domain_id}`

Delete a Bundle Domain. Requests that it allowed or blocked are then decided by what else covers them.

### Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `domain_id: string`

  The Bundle Domain's identifier, starting with `apr_`.

### Headers

- `"anthropic-version": optional string`

  The version of the Claude API you want to use.

  Read more about versioning and our version history [here](https://platform.claude.com/docs/en/api/versioning?sdk_languages=http).

- `"anthropic-beta": optional array of AnthropicBeta`

  This endpoint is in beta: requests must send `experimental-claude-tag-2026-10-21` in this header.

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

  - `"mcp-client-2026-11-21"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"resumption-2026-10-08"`

  - `"thinking-display-titles-2026-12-01"`

  - `"user-profiles-billing-2026-10-01"`

### Returns

- `BetaClaudeTagDeletedBundleDomain object`

  Confirms that a Bundle Domain was deleted.

  - `type: "bundle_domain_deleted"`

  - `bundle_domain_id: string`

    The identifier the Bundle Domain had.

### Errors

Any method can also return the general [HTTP errors](https://platform.claude.com/docs/en/api/errors?sdk_languages=http).

Each code below is the value of `error.details.error_code` in the response body.

- `bundle_attachment_not_supported` (HTTP status 400)

  The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.

- `bundle_on_call` (HTTP status 400)

  This Bundle is managed in claude.ai and can't be changed through the API.

- `domain_read_only` (HTTP status 400)

  The Bundle Domain is read-only.

- `api_key_scope_missing` (HTTP status 403)

  The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.

- `claude_tag_writes_not_enabled` (HTTP status 403)

  Changes through the Claude Tag API are not enabled for the organization.

- `compliance_configuration_restricted` (HTTP status 403)

  The organization's compliance configuration does not let Claude Tag store anything new.

- `organization_level_scoped_api_key_required` (HTTP status 403)

  The credential is not a scoped API key that is bound at the organization level.

- `slack_channel_set_up_settings_conflict` (HTTP status 409)

  The request set the channel up, and something else then changed the channel or removed it. Nothing of `settings` was stored.

### Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/domains/$DOMAIN_ID \
    -X DELETE \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY"
```

#### Response (200)

```json
{
  "bundle_domain_id": "bundle_domain_id",
  "type": "bundle_domain_deleted"
}
```

## Domain types

### Beta Claude Tag Bundle Domain

- `BetaClaudeTagBundleDomain object`

  A network rule of a Bundle. It allows or blocks requests in the sessions that can use the Bundle.

  - `type: "bundle_domain"`

  - `id: string`

    The Bundle Domain's identifier. Starts with `apr_`.

  - `action: BetaClaudeTagBundleDomainAction`

    What happens to those requests.

    - `BetaClaudeTagBundleDomainAllow object`

      Let the requests through.

      - `type: "allow"`

    - `BetaClaudeTagBundleDomainBlock object`

      Refuse the requests.

      - `type: "block"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the Bundle Domain was created.

    format: date-time

  - `match: BetaClaudeTagBundleDomainMatch`

    The requests it covers.

    - `condition: string or null`

      A CEL expression that the requests also fit. Null when there is none. This API cannot set it.

    - `hosts: array of string`

      The hosts. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. `["*"]` covers every host. Never empty.

    - `methods: array of BetaClaudeTagBundleDomainMethod or null`

      The HTTP methods. Null for every method.

      - `"GET"`

      - `"HEAD"`

      - `"POST"`

      - `"PUT"`

      - `"PATCH"`

      - `"DELETE"`

      - `"OPTIONS"`

    - `path_patterns: array of string or null`

      RE2 regular expressions for the paths. Null for every path.

    - `ports: array of number or null`

      The ports. Null for every port.

  - `read_only: boolean`

    True when this API cannot update or delete the Bundle Domain.

  - `updated_at: string`

    Time of the last change to the Bundle Domain.

    format: date-time

### Beta Claude Tag Bundle Domain Action

- `BetaClaudeTagBundleDomainAction = BetaClaudeTagBundleDomainAllow or BetaClaudeTagBundleDomainBlock`

  What happens to the requests. More types can be added.

  - `BetaClaudeTagBundleDomainAllow object`

    Let the requests through.

    - `type: "allow"`

  - `BetaClaudeTagBundleDomainBlock object`

    Refuse the requests.

    - `type: "block"`

### Beta Claude Tag Bundle Domain Allow

- `BetaClaudeTagBundleDomainAllow object`

  Let the requests through.

  - `type: "allow"`

### Beta Claude Tag Bundle Domain Block

- `BetaClaudeTagBundleDomainBlock object`

  Refuse the requests.

  - `type: "block"`

### Beta Claude Tag Bundle Domain Match

- `BetaClaudeTagBundleDomainMatch object`

  The requests that a Bundle Domain covers: those that fit every field.

  - `condition: string or null`

    A CEL expression that the requests also fit. Null when there is none. This API cannot set it.

  - `hosts: array of string`

    The hosts. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. `["*"]` covers every host. Never empty.

  - `methods: array of BetaClaudeTagBundleDomainMethod or null`

    The HTTP methods. Null for every method.

    - `"GET"`

    - `"HEAD"`

    - `"POST"`

    - `"PUT"`

    - `"PATCH"`

    - `"DELETE"`

    - `"OPTIONS"`

  - `path_patterns: array of string or null`

    RE2 regular expressions for the paths. Null for every path.

  - `ports: array of number or null`

    The ports. Null for every port.

### Beta Claude Tag Bundle Domain Match Param

- `BetaClaudeTagBundleDomainMatchParam object`

  The requests to cover.

  - `hosts: array of string`

    The hosts. An entry is a hostname, or `*.` followed by a domain. `*.example.com` does not cover `example.com` itself. To allow every host, send `["*"]`. You cannot use `*` in a block or with other hosts.

  - `methods: optional array of BetaClaudeTagBundleDomainMethod or null`

    The HTTP methods. Null covers every method, including `POST` and `DELETE`. Defaults to `GET`, `HEAD`, and `OPTIONS` for an allow and to every method for a block.

    - `"GET"`

    - `"HEAD"`

    - `"POST"`

    - `"PUT"`

    - `"PATCH"`

    - `"DELETE"`

    - `"OPTIONS"`

  - `path_patterns: optional array of string or null`

    RE2 regular expressions for the paths. A pattern can match anywhere in the path. Null, the default, covers every path.

  - `ports: optional array of number or null`

    The port numbers. Defaults to `[443]` for an allow, and to null, which covers every port, for a block. It cannot be null for an allow.

### Beta Claude Tag Bundle Domain Match Update

- `BetaClaudeTagBundleDomainMatchUpdate object`

  The requests to cover. A field left out is unchanged.

  - `hosts: optional array of string`

    The hosts, as the whole list. An entry is a hostname, or `*.` followed by a domain. `*.example.com` does not cover `example.com` itself. To allow every host, send `["*"]`. You cannot use `*` in a block or with other hosts.

  - `methods: optional array of BetaClaudeTagBundleDomainMethod or null`

    The HTTP methods, as the whole list. Null covers every method, including `POST` and `DELETE`.

    - `"GET"`

    - `"HEAD"`

    - `"POST"`

    - `"PUT"`

    - `"PATCH"`

    - `"DELETE"`

    - `"OPTIONS"`

  - `path_patterns: optional array of string or null`

    RE2 regular expressions for the paths, as the whole list. A pattern can match anywhere in the path. Null covers every path.

  - `ports: optional array of number or null`

    The port numbers, as the whole list. Null covers every port. It cannot be null for an allow.

### Beta Claude Tag Bundle Domain Method

- `BetaClaudeTagBundleDomainMethod = "GET" or "HEAD" or "POST" or 4 more`

  An HTTP method.

  - `"GET"`

  - `"HEAD"`

  - `"POST"`

  - `"PUT"`

  - `"PATCH"`

  - `"DELETE"`

  - `"OPTIONS"`

### Beta Claude Tag Deleted Bundle Domain

- `BetaClaudeTagDeletedBundleDomain object`

  Confirms that a Bundle Domain was deleted.

  - `type: "bundle_domain_deleted"`

  - `bundle_domain_id: string`

    The identifier the Bundle Domain had.
