---
title: Sign-in scopes, tokens, and claims
url: https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims
description: Look up the scopes, tokens, claims, and errors for signing in with Claude.
---

<Warning>
  Signing in with Claude is a Beta Service: prerelease software provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms). Endpoints, parameters, and behavior can change during the beta. It might not be suitable for production use.
</Warning>

This page lists the values and rules that are specific to [signing in with Claude](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude).

[OAuth endpoints and parameters](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters) has what sign-in shares with [Linked billing](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing): endpoints, client authentication, token requests, lifetimes, redirect URI rules, and [definitions of terms](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#terms). Where the two pages differ, follow this page for sign-in requests.

## Discovery document

The discovery document is at `https://identity.anthropic.com/users/.well-known/openid-configuration`. Fetch the signing keys from its `jwks_uri` rather than hardcoding them. If the document doesn’t list an endpoint that you need, use the [endpoint URLs](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#endpoints) in OAuth endpoints and parameters.

The document includes these values:

| Field | Value |
| ----- | ----- |
| `issuer` | `https://identity.anthropic.com/users` |
| `authorization_endpoint` | `https://auth.claude.com/oauth/authorize` |
| `pushed_authorization_request_endpoint` | `https://auth.claude.com/v1/oauth/par` |
| `token_endpoint` | `https://auth.claude.com/v1/oauth/token` |
| `jwks_uri` | `https://identity.anthropic.com/users/jwks.json` |
| `response_types_supported` | `code` |
| `response_modes_supported` | `query` |
| `grant_types_supported` | `authorization_code`, `refresh_token` |
| `code_challenge_methods_supported` | `S256` |
| `token_endpoint_auth_methods_supported` | `private_key_jwt`, `client_secret_post`, `none` |
| `id_token_signing_alg_values_supported` | `ES256`, `RS256`. Your app uses one: see [Signing algorithm and keys](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#signing-algorithm-and-keys). |
| `token_endpoint_auth_signing_alg_values_supported` | `ES256`, `ES384`, `ES512`, `ML-DSA-44`, `ML-DSA-65`, `ML-DSA-87`, `PS256`, `PS384`, `PS512`, `RS256`, `RS384`, `RS512` |
| `scopes_supported` | `openid`, `email`, `profile`, `offline_access` |
| `claims_supported` | The claims in [ID token claims](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#id-token-claims) |
| `subject_types_supported` | `public`, `pairwise`. Your app always receives a [pairwise `sub`](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#id-token-claims). |
| `authorization_response_iss_parameter_supported` | `true` |
| `request_uri_parameter_supported` | `false` |

`request_uri_parameter_supported` is `false` because `auth.claude.com` doesn’t fetch an authorization request from a URL that you host. A [pushed authorization request](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#pushed-authorization-request) still works: put the `request_uri` that it returns in the authorization URL.

## Public clients

A [public client](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-setup#choose-a-client-type) sends no client assertion. Of the [client authentication](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#client-authentication) parameters, it sends only `client_id`. It can use a standard or a pushed authorization request.

## Local redirect URIs

A desktop or CLI app of either client type can receive the callback on `localhost`, `127.0.0.1`, or `[::1]`. To accept any port, register an asterisk as the port, such as `http://localhost:*/callback`. Then, send the real port in `redirect_uri`. See [Redirect URI rules](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#redirect-uri-rules).

## Authorization request parameters

Send the [authorization request parameters](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#authorization-request-parameters) either in the query string of a standard authorization request or in the body of a pushed authorization request. These parameters differ for sign-in:

| Parameter | Required | Description |
| ----- | ----- | ----- |
| `scope` | Required | One or more [sign-in scopes](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#scopes), for example, `openid email`. Include `openid` to get an ID token. |
| `nonce` | Recommended | A random value, up to 512 characters, that `auth.claude.com` returns in the ID token. If you send one, check it. |
| `request_uri` | Only after a pushed authorization request | The value that the pushed authorization request (PAR) endpoint returned |

Leave out `connection_type`, `connection_auth_target`, and `user_profile_id`: sign-in doesn’t use them.

The `prompt=login` and `max_age` parameters don’t make the person sign in to Claude again. To learn when they last signed in, read the `auth_time` claim.

## Scopes

Both client types can request these scopes. An app that you create for sign-in starts with `openid`, `email`, and `profile` turned on. For Linked billing, see the [billing scopes](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#scopes) in OAuth endpoints and parameters.

| Scope | Description |
| ----- | ----- |
| `openid` | An ID token identifying the person who signed in |
| `email` | The person’s email address in the ID token. Needs `openid`. |
| `profile` | The person’s name in the ID token. Needs `openid`. |
| `offline_access` | Gives the app a refresh token representing the other requested scopes. Turn on **Offline access** on the app’s **Permissions** tab first. |

A request that has only these scopes and no `connection_type` doesn’t need an organization, so the approval page doesn’t ask the person to select one. All other requests, such as those for Linked billing, need one of the person’s Claude organizations. The app’s **Who can link** setting can still limit sign-in to members of your organization.

## Token response

The response to a [token request](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#token-request-and-response) contains these fields:

| Response field | Value |
| ----- | ----- |
| `access_token` | An access token that expires after 1 hour. Sign-in doesn’t use it: the ID token carries the person’s details. |
| `token_type` | `Bearer` |
| `expires_in` | `3600` |
| `scope` | The granted scopes |
| `id_token` | The only field that identifies the person. Returned only when `scope` includes `openid`. See [ID token claims](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#id-token-claims). |
| `refresh_token` | Returned only when the sign-in included `offline_access` |
| `refresh_token_expires_in` | Seconds until `refresh_token` expires. Absent when there is no `refresh_token`. See the [token lifetimes](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#lifetimes). |

## Signing algorithm and keys

Your app’s ID tokens use ES256 unless you [switch your app to RS256](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-id-token-signatures#switch-to-rs256) in the Claude Console. The discovery document lists both algorithms. Accept only the one that your app is set to, except during a switch.

A refresh follows the same setting. After a switch takes effect, a refresh returns an ID token with the new algorithm, even for people who signed in earlier.

The key set at `jwks_uri` holds P-256 elliptic curve keys for ES256 and RSA keys for RS256. Each key has a `kid` and an `alg`. The ID token’s header has the `kid` and `alg` of the key that signed it. Use them to [select the key](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-id-token-signatures#verify-the-signature).

## Refresh rules

Refresh when your app needs a current ID token, for example, to check that the person’s access hasn’t ended. Send the refresh as a [token request](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#token-request-and-response) with `grant_type` set to `refresh_token` and your `refresh_token`.

These rules replace the refresh rules in OAuth endpoints and parameters and in [Refresh the OAuth tokens](https://platform.claude.com/docs/en/manage-claude/oauth-apps/linked-billing/credential-for-each-customer#refresh-the-tokens), which cover billing connections only.

* **Each refresh replaces the token.** The `refresh_token` in the response replaces the old one, which stops working with no grace period.
* **Send one refresh at a time.** Once a response has replaced a `refresh_token`, don’t send the old one again: that might also end your newest tokens.
* **If you receive no response, a 429, or a 5xx, retry with the same `refresh_token`.** Wait at least as long as any `retry-after` header says. If the earlier request completed, you get `invalid_grant`: sign the person in again.
* **A new sign-in can end the earlier tokens.** This applies if both sign-ins have `offline_access` and only [sign-in scopes](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#scopes). The person’s earlier refresh token stops working at the code exchange, and their earlier access token within a few minutes. That includes tokens on another device.
* **A refresh can send a narrower `scope`.** Send only scopes that the person approved. To get every approved scope that’s still on for your app, leave out `scope`. That works after a narrower refresh too.

## ID token claims

The ID token is a signed JWT. Before you use its claims, [validate the ID token](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#validate-the-id-token). An [ID token from a refresh](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#id-tokens-from-a-refresh) has fewer claims than this table lists.

| Claim | Value |
| ----- | ----- |
| `iss` | `https://identity.anthropic.com/users` |
| `sub` | A stable identifier for the person’s Claude account within your OAuth app. It is pairwise: every app, including your own other apps, receives a different `sub` for the same account. |
| `aud` | Your client ID |
| `iat`, `exp` | The issue and expiry times. The ID token expires 10 minutes after issue. |
| `nbf` | The time before which the ID token isn’t valid |
| `jti` | A unique ID for the ID token |
| `auth_time` | The time the person last authenticated to Claude |
| `nonce` | The `nonce` you sent in the authorization request. Absent if you sent none. |
| `email` | The email address on the person’s Claude account. Present only when your authorization request includes the `email` scope. |
| `email_verified` | Either `true` or absent, never `false`. At sign-in, treat an absent claim as unverified. Needs the `email` scope. See [`email_verified` claim](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#email-verified). |
| `name` | The full name on the person’s Claude account. Present only when your authorization request includes the `profile` scope and the account has a name. |
| `amr` | How the person signed in to Claude, as an array with one value. `otp` means an emailed sign-in link, sign-in code, or organization invite link. `fed` means Google, Apple, Microsoft, or single sign-on. Absent otherwise. |

Treat `sub` as an opaque, case-sensitive string of up to 255 ASCII characters, and don’t parse it.

The `email` claim can be an Apple relay address on `privaterelay.appleid.com` or `private.icloud.com`. Messages that you send might not reach it, so ask the person for a contact address.

### `email_verified` claim

With the `email` scope, a sign-in’s ID token has `email_verified` set to `true` when the person signed in to Claude with one of these:

* **Google:** Google reports the address as verified.
* **Their organization’s single sign-on (SSO):** The address is on one of the organization’s verified domains.
* **An emailed sign-in link or code:** Anthropic sent it to the address, and the person used it to sign in.

### ID tokens from a refresh

A refresh returns an ID token when its scopes include `openid`. That token has the same `sub` but no `nonce`, `auth_time`, `email_verified`, or `amr`. Don’t check `nonce` on it.

If the refresh’s scopes include `email`, the ID token has the account’s current address. The missing `email_verified` doesn’t show whether that address is verified. At each sign-in to your app, store the address and whether the ID token includes `email_verified`. After a refresh, compare the two addresses:

* **Same address:** Treat it as you did at sign-in.
* **Different address:** Treat the new address as unverified.

## Revocation

In a [revocation request](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#revocation), send `token`: a sign-in has no user profile, and its token response has no `connection_id`. A public client sends only `client_id` and `token`.

A sign-in that includes `offline_access` makes a [sign-in connection](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-connections) between the person and your app. To end that connection and all of its access and refresh tokens, send its newest refresh token or the access token that came with it. A token from before the person’s latest sign-in with `offline_access` doesn’t end the connection. For what happens next, see [Handle an ended sign-in connection](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-connections#handle-an-ended-connection).

A sign-in without `offline_access` makes no connection. Sending its access token ends only that token, and `revoked_connection_ids` in the response is empty.

## Errors

The [protocol errors](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#errors) in OAuth endpoints and parameters apply to sign-in too, except those about billing. These cases differ:

| Error | When | What to do |
| ----- | ----- | ----- |
| `access_denied` on the redirect | The person declined or can’t approve this request. | Explain that the sign-in didn’t complete, and don’t assume that the person declined. Offer another way to log in. |
| An error page with no redirect | A standard authorization request has a missing or invalid parameter. | Fix the request in your code. |
| An error page with no redirect | A standard authorization request asks for a scope that isn’t allowed for your app. | Turn the scope on from the app’s **Permissions** tab, or don’t request it. |
| `invalid_scope` from the PAR or token endpoint | The requested scope isn’t allowed for your app. | Turn the scope on from the app’s **Permissions** tab, or don’t request it. |
| `invalid_scope` on a refresh | The refresh asked for a scope that the person didn’t approve. | Leave out `scope` or send only approved scopes. |
| `invalid_grant` on a refresh | The refresh token has expired or is no longer valid. | Sign the person in again. |
| `invalid_client` on a refresh | Besides a failed client assertion, **Offline access** might be off on the app’s **Permissions** tab. | If it’s off, turn **Offline access** back on. Refresh tokens that were still valid work again. |
| `unauthorized_client` on a code exchange | **Offline access** was turned off after the person approved a request with `offline_access`. | Turn **Offline access** back on. This refusal doesn’t use up the code, so send it again before it expires. |
| `unauthorized_client` on a code exchange | Any other cause. | Contact your Anthropic account team. |
| `unauthorized_client` from the revocation endpoint | A public client sent `connection_id` or `user_profile_id`. | Send `token`. |

Some people can’t approve any sign-in request. For example, a person can’t approve if they belong only to Claude Enterprise organizations and one of those organizations has verified their email domain.

## Standards

The sign-in flow and the ID token follow [OpenID Connect Core 1.0](https://openid.net/specs/openid-connect-core-1_0.html), and the discovery document follows [OpenID Connect Discovery 1.0](https://openid.net/specs/openid-connect-discovery-1_0.html). These are the known exceptions:

* ID tokens [default to ES256](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#signing-algorithm-and-keys), but OpenID Connect’s default is RS256. See [Verify ID token signatures](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-id-token-signatures).
* Your app [can’t require a new sign-in](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#authorization-request-parameters).

[Pushed authorization requests (RFC 9126)](https://www.rfc-editor.org/rfc/rfc9126) are optional. For the other standards, see the [list of standards](https://platform.claude.com/docs/en/manage-claude/oauth-apps/endpoints-and-parameters#standards) in OAuth endpoints and parameters.
