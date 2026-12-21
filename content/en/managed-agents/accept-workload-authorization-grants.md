---
title: Accept workload authorization grants
url: https://platform.claude.com/docs/en/managed-agents/accept-workload-authorization-grants
description: Set up an OAuth authorization server and an MCP server to give Claude Managed Agents access through workload authorization grants.
featureMetadata:
  status: beta
  betaHeader: managed-agents-2026-04-01
  zdr:
    eligibility: not-eligible
    note: Not eligible for ZDR, except for self-hosted Managed Agents under Legacy ZDR. Sessions are stateful resources; transcripts persist until you delete them.
  supportedModels:
    - claude-fable-5-2
    - claude-mythos-5-2
    - claude-fable-5-1
    - claude-mythos-5-1
    - claude-fable-5
    - claude-mythos-5
    - claude-mythos-preview
    - claude-opus-5-6
    - claude-opus-5-5
    - claude-opus-5
    - claude-sonnet-5-6
    - claude-sonnet-5-5
    - claude-sonnet-5
    - claude-haiku-5-5
    - claude-haiku-4-5-20251001
    - claude-opus-4-8
    - claude-opus-4-7
    - claude-opus-4-6
    - claude-sonnet-4-6
    - claude-opus-4-5-20251101
  supportedPlatforms:
    Claude API: beta
---

<Note>
  Workload authorization grants are in beta and available by request. [Request access](https://claude.com/form/workload-authorization-grants) to test your server.
</Note>

Configure your OAuth authorization server so that agents in [Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/overview) can obtain an access token for your MCP server with their own identity. Anthropic sends your token endpoint a [workload authorization grant](https://platform.claude.com/docs/en/managed-agents/workload-authorization-grants), a short-lived JSON Web Token (JWT) that identifies an agent and its organization. You verify the grant and return an access token.

This page is for teams that run an MCP server and its authorization server. The grant format is based on the [Workload Authorization Grant draft specification](https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/).

This page covers Claude Managed Agents only. Claude Tag’s tokens have a different format and don’t pass the checks on this page. To accept those, see [Connect an authorization server](https://claude.com/docs/claude-tag/admins/federated-access/authorization-server).

This page refers to two issuer URLs. The **customer issuer** is an Anthropic URL that identifies a customer, the organization that runs the agents. **Your server’s issuer** is the URL that identifies your authorization server.

## Before you begin

You need the following:

* **An MCP server:** The server must implement [MCP authorization](https://modelcontextprotocol.io/specification/2025-11-25/basic/authorization), use the streamable HTTP transport, and have a public `https` URL on the default port.
* **An OAuth authorization server:** The server must accept JWT bearer token requests ([RFC 7523](https://www.rfc-editor.org/rfc/rfc7523)) without client authentication and let you inspect the JWT’s header and claims.

## Update your metadata

Anthropic discovers your token endpoint through the metadata that [MCP authorization](https://modelcontextprotocol.io/specification/2025-11-25/basic/authorization) defines. Add the following values to your authorization server metadata:

* **`grant_types_supported`:** Add `urn:ietf:params:oauth:grant-type:jwt-bearer`.
* **`authorization_grant_profiles_supported` (optional):** Add `urn:ietf:params:oauth:grant-profile:wag` to advertise support for workload authorization grants.

If your protected resource metadata lists several authorization servers, Anthropic uses the first one.

## Trust a customer issuer

Complete the following steps once for each customer:

1. Tell the customer which scopes to request. If customers can have several accounts, also give each account an identifier, such as `acme-prod`, to set as `aud_tenant`.
2. Get the issuer URL from the customer through a channel where you can confirm their identity. Check that it starts with `https://identity.anthropic.com/issuers/`.
3. Store the full URL with that customer’s account or accounts.
4. Give the customer a way to decide what their agents are allowed to do. Let them apply one policy to all of their agents or narrow access by workspace or agent ID.

## Verify each grant

Anthropic sends the grant in the `assertion` parameter, without a client ID or secret. The `resource` parameter contains the value from your protected resource metadata, and the `scope` parameter might be absent. The following example includes line breaks for readability:

```http
POST /token HTTP/1.1
Host: auth.example.com
Content-Type: application/x-www-form-urlencoded

grant_type=urn%3Aietf%3Aparams%3Aoauth%3Agrant-type%3Ajwt-bearer
&assertion=eyJhbGciOiJFUzI1NiIs...
&resource=https%3A%2F%2Fmcp.example.com%2Fmcp
&scope=tickets%3Aread
```

Before you issue a token, run all of the following checks on the [grant’s header and claims](https://platform.claude.com/docs/en/managed-agents/accept-workload-authorization-grants#grant-claims):

1. **Issuer:** Check that `iss` exactly matches a customer issuer that you stored. Consider also requiring the `tenant` claim to match that customer. Claude Managed Agents uses a unique issuer URL for each customer, but some other issuers serve many customers and distinguish them by `tenant`.
2. **Signature:** Verify the signature with the [issuer’s key identified by `kid`](https://platform.claude.com/docs/en/managed-agents/accept-workload-authorization-grants#how-to-get-the-signing-keys). The grant’s `alg` must equal that key’s `alg` (currently `ES256`). Never accept `none` or an HMAC algorithm.
3. **Type:** Check that the `typ` header is `oauth-wag+jwt`.
4. **Audience:** Check that `aud` is exactly your server’s issuer, either as a string or as the only item in an array.
5. **Time:** Check that the current time is between `nbf` and `exp`. If your server also checks `iat` (the signing time), allow a few seconds of clock skew.
6. **Resource:** Check that the `resource` parameter identifies an MCP server that this customer is allowed to use.
7. **Your identifier:** If you use `aud_tenant`, reject a grant that doesn’t include it. Check that the account it identifies belongs to the customer that `iss` identifies, and issue the token for that account.
8. **Caller:** Apply the customer’s policy to the agent. If you check only the issuer, every agent in the customer’s organization can get access. You can narrow access by `workspace` or `agent_id`. Identify an agent by the combination of `iss` and `sub`, and don’t use `nickname` for authorization.
9. **Scope:** Check that the caller is allowed the scopes in the `scope` parameter, or your default scope if the parameter is absent.
10. **Replay:** Check that you haven’t already accepted a grant with this `jti`.

## Respond to the token request

If every check passes, return a bearer token with its audience restricted to the `resource` value. Always include `expires_in` so that Anthropic can renew the token before it expires. Don’t issue a refresh token. To renew a token, Anthropic signs a new grant.

```json
{
  "access_token": "eyJhbGciOiJSUzI1NiIs...",
  "token_type": "Bearer",
  "expires_in": 300,
  "scope": "tickets:read"
}
```

If a check fails, return a standard OAuth error such as `invalid_grant` or `invalid_scope`.

At the MCP server, validate the access token as you would any other.

## Technical details and rules

### Grant claims

A grant expires at most 45 seconds after it’s issued. Ignore any claims you don’t recognize. The following example shows a decoded header:

```json
{
  "alg": "ES256",
  "typ": "oauth-wag+jwt",
  "kid": "key-..."
}
```

The following example shows the decoded claims:

```json
{
  "iss": "https://identity.anthropic.com/issuers/iss_abcdefghijklmnopqrstuv",
  "sub": "wimse://identity.anthropic.com/issuers/iss_abcdefghijklmnopqrstuv/agent/agent_011CYm1BLqPXpQRk5khsSXrs",
  "aud": ["https://auth.example.com"],
  "iat": 1796745600,
  "nbf": 1796745585,
  "exp": 1796745645,
  "jti": "K7QZ3M2XVBN4WJ5RT6YHCD2PLE",
  "tenant": "iss_abcdefghijklmnopqrstuv",
  "workspace": "wrkspc_01JwQvzr7rXLA5AGx3HKfFUJ",
  "agent_id": "agent_011CYm1BLqPXpQRk5khsSXrs",
  "nickname": "Ticket triage",
  "platform": "managed_agents",
  "scope": "tickets:read"
}
```

| Claim | Set by | Value |
| ----- | ----- | ----- |
| `iss` | Anthropic | The customer’s issuer URL. The ID at the end is opaque. |
| `sub` | Anthropic | An identifier for the agent, built from `tenant` and `agent_id` |
| `aud` | Your metadata | An array that contains only your server’s issuer URL, exactly as it appears in your metadata |
| `iat`, `nbf`, `exp`, `jti` | Anthropic | Issue time, not-before time, expiry time, and a unique ID |
| `tenant` | Anthropic | The ID at the end of `iss` |
| `workspace` | Anthropic | The ID of the workspace that the session runs in |
| `agent_id` | Anthropic | The ID of the agent that makes the call. For an inline agent or an outcome evaluation, this is the ID of the session’s agent. |
| `platform` | Anthropic | `managed_agents` |
| `nickname` | Customer | The agent’s name, truncated to 64 characters. It might be absent. |
| `scope` | Customer | The scope configured on the customer’s credential, if any |
| `aud_tenant` | Customer | Your identifier for the customer’s account, if the credential includes one |

### How to get the signing keys

Fetch signing keys only after `iss` matches a customer issuer that you stored. Read `/.well-known/openid-configuration` under that URL, check that its `issuer` equals the URL, and fetch the keys at its `jwks_uri`. Anthropic rotates these keys, so refresh the key set regularly and whenever a grant has a `kid` that you don’t recognize.
