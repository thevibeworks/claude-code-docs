---
title: Update Bundle Credential
url: https://platform.claude.com/docs/en/api/beta/organization/claude_tag/bundles/credentials/update
---

# Update Bundle Credential

**POST** `/v1/organizations/claude_tag/bundles/{bundle_id}/credentials/{credential_id}`

Change a credential of a Bundle. It keeps its identifier. If any field is refused, no field is stored. A field left out is unchanged. You must include the secret if the update lets the credential match requests that it did not match before or changes a setting in `auth`. A credential whose `read_only` is true is changed in claude.ai.

## Path parameters

- `bundle_id: string`

  The Bundle's identifier, starting with `capp_`.

- `credential_id: string`

  The credential's identifier, starting with `apc_`.

## Headers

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

## Body parameters

- `allowed_hosts: optional array of string`

  The hosts to send the credential to, as the whole list. 1 to 100 entries. An entry is a hostname, or `*.` followed by a domain.

- `auth: optional BetaClaudeTagBundleCredentialAuthUpdate`

  How the credential authenticates. Its `type` must match the credential's. For `bearer` and `basic`, it replaces the whole object. For `gcp_service_account_key` and `oauth2_jwt_bearer`, a field left out is unchanged.

  - `BetaClaudeTagBundleCredentialBearerAuthParam object`

    Send fixed headers. Each replaces a header of the same name that the session sent.

    - `type: "bearer"`

    - `headers: array of BetaClaudeTagBundleCredentialHeaderParam`

      The headers to send, 1 to 16.

      - `name: string`

        An HTTP header name, up to 128 bytes.

      - `value: string`

        The header's whole value, with any scheme, as in `Bearer sk_...`. Up to 8,192 bytes. Never returned.

  - `BetaClaudeTagBundleCredentialBasicAuthParam object`

    Send a username and password by HTTP Basic authentication.

    - `type: "basic"`

    - `password: string`

      The password, up to 8,192 bytes. It can be empty. Never returned.

    - `username: string`

      The username, 1 to 512 bytes. Never returned.

  - `BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate object`

    Send an access token that Claude Tag gets with a Google Cloud service-account key. A field left out is unchanged.

    - `type: "gcp_service_account_key"`

    - `key: optional string`

      The JSON key file of a Google Cloud service account. Required when the update changes another field of `auth` or lets the credential match requests that it did not match before. Never returned.

    - `scope: optional string`

      One or more OAuth scopes, separated by spaces.

    - `subject: optional string or null`

      The email address of the Google Workspace user to act as. Null acts as the service account.

  - `BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate object`

    Send an access token that Claude Tag gets with a signed JWT (RFC 7523). A field left out is unchanged.

    - `type: "oauth2_jwt_bearer"`

    - `audience: optional string`

      The JWT's `aud` claim.

    - `issuer: optional string`

      The JWT's `iss` claim.

    - `jwt_lifetime_seconds: optional number or null`

      How many seconds each JWT is valid, 1 to 3,600. Null resets it to 300.

      format: int32

    - `private_key: optional string`

      An unencrypted RSA private key in PEM format. Required when the update changes another field of `auth` or lets the credential match requests that it did not match before. A new key sent alone keeps the current `token_endpoint`, so check that URL first. Never returned.

    - `scope: optional string or null`

      The JWT's `scope` claim. Null sends none.

    - `subject: optional string or null`

      The JWT's `sub` claim. Null sends none.

    - `token_endpoint: optional string`

      The HTTPS URL that exchanges the JWT for an access token.

- `display_name: optional string`

  A single-line name, up to 255 characters.

- `path_prefixes: optional array of string or null`

  The starts of the paths to send the credential to, as the whole list. Up to 8 entries of up to 128 bytes, each starting with `/`. Null or an empty list allows every path.

## Returns

- `BetaClaudeTagBundleCredential object`

  A secret a Bundle holds for an outside service. Claude Tag adds it to the requests that a session sends to that service, and does not give it to the session.

  - `type: "bundle_credential"`

  - `id: string`

    The credential's identifier. Starts with `apc_`.

  - `allowed_hosts: array of string`

    The hosts the credential is sent to. An entry is a hostname, or `*.` followed by a domain, which covers the hosts under that domain and not the domain itself. Never empty.

  - `auth: BetaClaudeTagBundleCredentialAuth`

    How the credential authenticates.

    - `BetaClaudeTagBundleCredentialBearerAuth object`

      The credential sends fixed headers.

      - `type: "bearer"`

      - `headers: array of BetaClaudeTagBundleCredentialHeader`

        The headers it sends. Their values are never returned.

        - `name: string`

          The header's name.

    - `BetaClaudeTagBundleCredentialBasicAuth object`

      The credential sends a username and password by HTTP Basic authentication. Neither is returned.

      - `type: "basic"`

    - `BetaClaudeTagBundleCredentialAnthropicOIDCAuth object`

      A credential of the type `anthropic_oidc`, which is managed in claude.ai.

      - `type: "anthropic_oidc"`

    - `BetaClaudeTagBundleCredentialAWSSigV4Auth object`

      A credential of the type `aws_sigv4`, which is managed in claude.ai.

      - `type: "aws_sigv4"`

    - `BetaClaudeTagBundleCredentialBodyParamAuth object`

      A credential of the type `body_param`, which is managed in claude.ai.

      - `type: "body_param"`

    - `BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuth object`

      An access token that Claude Tag gets with a Google Cloud service-account key.

      - `type: "gcp_service_account_key"`

      - `scope: string`

        The scope of its access tokens.

      - `subject: string or null`

        The email address of the Google Workspace user it acts as. Null when it acts as the service account.

    - `BetaClaudeTagBundleCredentialMCPOAuthAuth object`

      A credential of the type `mcp_oauth`, which is managed in claude.ai.

      - `type: "mcp_oauth"`

    - `BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth object`

      A credential of the type `oauth2_authorization_code`, which is managed in claude.ai.

      - `type: "oauth2_authorization_code"`

    - `BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth object`

      A credential of the type `oauth2_client_credentials`, which is managed in claude.ai.

      - `type: "oauth2_client_credentials"`

    - `BetaClaudeTagBundleCredentialOAuth2JWTBearerAuth object`

      An access token that Claude Tag gets with a signed JWT (RFC 7523).

      - `type: "oauth2_jwt_bearer"`

      - `audience: string`

        The JWT's `aud` claim.

      - `issuer: string`

        The JWT's `iss` claim.

      - `jwt_lifetime_seconds: number`

        How many seconds each JWT is valid.

        format: int32

      - `scope: string or null`

        The JWT's `scope` claim. Null when it has none.

      - `subject: string or null`

        The JWT's `sub` claim. Null when it has none.

      - `token_endpoint: string`

        The URL that exchanges the JWT for an access token.

    - `BetaClaudeTagBundleCredentialGCPIAPAuth object`

      A credential of the type `gcp_iap`, which is managed in claude.ai.

      - `type: "gcp_iap"`

  - `bundle_id: string`

    The Bundle's identifier. Starts with `capp_`.

  - `created_at: string`

    Time the credential was created.

    format: date-time

  - `display_name: string`

    The credential's name. Always set.

  - `last_used_at: string or null`

    Time the credential was last sent. Null when it never was. It can trail the last use.

    format: date-time

  - `path_prefixes: array of string or null`

    The starts of the paths the credential is sent to. Empty when every path is allowed. Null when `read_only` is true.

  - `read_only: boolean`

    True when this API cannot update or delete the credential. A person changes it in claude.ai.

  - `updated_at: string`

    Time of the last change to the credential.

    format: date-time

## Errors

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

- `credential_auth_required` (HTTP status 400)

  The update lets the credential match a request that it did not match before, or changes a setting in `auth`, and leaves the secret out.

- `credential_host_not_allowed` (HTTP status 400)

  The request includes a host that no credential may reach.

- `credential_host_restricted` (HTTP status 400)

  The organization has a network rule that blocks requests to a host in the request or requires approval for them.

- `credential_limit_exceeded` (HTTP status 400)

  The Bundle holds as many credentials as it can. Only a create returns this.

- `credential_read_only` (HTTP status 400)

  The credential is read-only: it is changed in claude.ai.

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

- `credential_already_exists` (HTTP status 409)

  Another credential of the Bundle has the same `allowed_hosts` and `path_prefixes`.

- `credential_host_in_use` (HTTP status 409)

  `allowed_hosts` covers a host that a read-only credential of the Bundle also covers.

- `slack_channel_set_up_settings_conflict` (HTTP status 409)

  The request set the channel up, and something else then changed the channel or removed it. Nothing of `settings` was stored.

## Example

```bash
curl https://api.anthropic.com/v1/organizations/claude_tag/bundles/$BUNDLE_ID/credentials/$CREDENTIAL_ID \
    -H 'Content-Type: application/json' \
    -H 'anthropic-version: 2026-10-21' \
    -H 'anthropic-beta: experimental-claude-tag-2026-10-21' \
    -H "Authorization: Bearer $ANTHROPIC_API_KEY" \
    -d '{
          "display_name": "Internal billing API"
        }'
```

### Response (200)

```json
{
  "id": "apc_01SvpyRQK3nN6eH9uhRA7n1q",
  "allowed_hosts": [
    "api.example.com"
  ],
  "auth": {
    "headers": [
      {
        "name": "Authorization"
      }
    ],
    "type": "bearer"
  },
  "bundle_id": "capp_011CZkZjLP1cWxj5EtMmdgbq",
  "created_at": "2026-12-09T18:00:00Z",
  "display_name": "Internal billing API",
  "last_used_at": null,
  "path_prefixes": [
    "/api/v1/"
  ],
  "read_only": false,
  "type": "bundle_credential",
  "updated_at": "2026-12-09T18:00:00Z"
}
```
