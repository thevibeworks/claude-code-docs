---
title: Accept workload authorization grants
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants
description: Set up an OAuth authorization server and an MCP server for the grants that a self-hosted Claude Managed Agents deployment signs.
---

Set up your authorization server and MCP server for the [workload authorization grants](https://platform.claude.com/docs/en/managed-agents/self-hosted/workload-authorization-grants) that a [self-hosted Claude Managed Agents](https://platform.claude.com/docs/en/managed-agents/self-hosted) deployment trades for access tokens.

## Check that your authorization server fits

The grant is a JSON Web Token (JWT), sent under the JWT bearer grant type ([RFC 7523](https://www.rfc-editor.org/rfc/rfc7523)) with the `resource` and `scope` parameters. Its `typ` follows the [Workload Authorization Grant](https://datatracker.ietf.org/doc/draft-carleton-workload-authz-grant/) draft specification.

The deployment’s users create agents and choose the MCP server, scope, and tenant (`aud_tenant`), so make every check on each request:

* The signature is `RS256`, `ES256`, `ES384`, or `ES512` under the key set that you trust for `iss`.
* The grant’s `typ` header is `oauth-wag+jwt`, `aud` holds your issuer URL, `exp` hasn’t passed, and `jti` is new.
* The `iss` and `agent_id` claims together name an agent that the deployment’s operator listed for you. Don’t go by `sub`, which can change, or by a claim that agents share.
* The agent can use the MCP server in `resource`.
* The agent can have what the `scope` parameter requests, or your default if it’s absent.

If you can’t make a check, or you or the MCP server serves several tenants, don’t accept grants. For those cases, first have the operator ask their Anthropic account team.

The one exception is Keycloak, an open-source authorization server that lacks the `typ`, `agent_id`, and `resource` checks. [Set up Keycloak for workload authorization grants](https://platform.claude.com/docs/en/managed-agents/self-hosted/accept-workload-authorization-grants-keycloak) makes up for them and replaces steps 1 to 6 of the next section.

## Trust the deployment

As the authorization server’s administrator, follow these steps:

1. From the operator, get the deployment’s issuer URL and the key set at its `jwks_uri`.
2. Trust both for grants. Keep a fetched key set for 5 minutes at most. Replace a pasted one at once with each whole new set, in any registered client too.
3. Issue short-lived bearer tokens and no refresh tokens. Give each an audience that only the MCP server in `resource` accepts.
4. If you also issue the deployment’s single sign-on tokens, get the `audiences` of its `auth.issuers` entry, and keep them out of agents’ tokens. An MCP server could otherwise call the deployment’s API.
5. Serve [RFC 8414](https://www.rfc-editor.org/rfc/rfc8414) or OpenID Connect metadata with no redirect. It needs the exact `issuer`, the grant type in `grant_types_supported`, and an `https` `token_endpoint` with no query. A token endpoint on a private address must share your issuer URL’s host.
6. If you require a client, register one with `private_key_jwt` under the key set and an ID other than the deployment’s issuer URL. Its assertion’s `aud` is your issuer URL, and its `exp` is 150 seconds after its `iat`. Allow only this grant type, and accept each `jti` once.
7. Give the operator your exact issuer URL, token endpoint, scope names, and any client ID. Say whether a service on those ports or the MCP server’s, such as an admin API, trusts the deployment’s network.

## Set up the MCP server

As the MCP server’s owner, follow these steps:

1. Serve [RFC 9728](https://www.rfc-editor.org/rfc/rfc9728) metadata at the well-known address, and at any `resource_metadata` address in your `401`, with no redirect. Set `resource` to the URL that agents call, and add the authorization server’s exact issuer URL to `authorization_servers`.
2. Before you act on a request, verify or introspect its token. Check the issuer, expiry, scope, and audience.
3. Answer `401` to a missing or invalid token, and `403` to a missing scope. After a tool has started, report any failure as a tool error instead. Otherwise, the deployment can send the request again, and the tool runs twice.
4. Keep tokens out of tool results and descriptions.

## Check the result

The [operator’s tests](https://platform.claude.com/docs/en/managed-agents/self-hosted/workload-authorization-grants#check-the-result) try only your `agent_id` and `scope` checks, and expect `invalid_grant` and `invalid_scope`. Confirm the untested checks in your configuration. A self-signed grant or client assertion must fail on its signature. Send the MCP server a working token with two letters near its end swapped, then a valid token for another audience. Each must get `401`.
