---
title: Verify ID token signatures
url: https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-id-token-signatures
description: Check that an ID token came from Anthropic, and fix algorithm errors.
---

<Warning>
  Signing in with Claude is a Beta Service: prerelease software provided under your agreement with Anthropic, such as the [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms), and the [Service Specific Terms](https://www.anthropic.com/legal/service-specific-terms). Endpoints, parameters, and behavior can change during the beta. It might not be suitable for production use.
</Warning>

Anthropic signs each ID token from a [sign-in with Claude](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude) so that your app can check that the token is real. The signature uses one of two algorithms, ES256 or RS256. Anthropic uses ES256 for your app until you switch the app to RS256 in the Claude Console.

If your library or service rejects the ID token, compare the `alg` value in the token’s header with the algorithm that it expects. If the two differ, or if you have no library, use the first approach that fits:

* **[Set your library or service to ES256](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-id-token-signatures#signing-algorithm):** Use this if your library or service expects RS256 but can verify ES256.
* **[Switch your app to RS256](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-id-token-signatures#switch-to-rs256):** Use this if your library or service can’t verify ES256.
* **[Verify the signature yourself](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-id-token-signatures#verify-the-signature):** Use this if no library selects the key for you.

After the signature passes, [check the ID token’s claims](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-flow#validate-the-id-token).

## Set your library or service to ES256

Find the algorithm setting in this table or in the docs for your library or service:

| Library or service | Setting |
| ----- | ----- |
| `openid-client` v5 | Set `id_token_signed_response_alg` to `ES256` in the client’s metadata. |
| NextAuth.js v4 | Set `id_token_signed_response_alg` to `ES256` in the provider’s `client` option. |
| Spring Security | Configure a resolver that returns ES256 as the expected algorithm. See [Advanced Configuration](https://docs.spring.io/spring-security/reference/servlet/oauth2/login/advanced.html) for OAuth 2.0 login. |
| WorkOS | In the OIDC connection’s **Advanced settings**, set the WorkOS **ID token signing algorithm** to ES256. See [ID token signing algorithm](https://workos.com/docs/integrations/oidc) in the WorkOS docs. |

## Switch your app to RS256

The switch takes effect within 2 minutes. Until then, an ID token might use either algorithm, so accept both if you can. A library that accepts only one might reject a sign-in in that time.

You need the Admin role in your Claude Console organization. Open your app from the [OAuth apps](https://platform.claude.com/customers/oauth-apps) page. On the **Settings** tab, set **ID token signing algorithm** to **RS256** and click **Save changes**.

Only this switch changes how Anthropic signs your ID tokens. A setting in your library or service changes only what it accepts.

The switch applies to sign-ins and refreshes. It doesn’t change `sub` or revoke refresh tokens. To switch back, set **ID token signing algorithm** to **ES256**.

## Verify the signature yourself

The ID token’s header names the algorithm (`alg`) and the key (`kid`) that signed it. For the key types, see [Signing algorithm and keys](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#signing-algorithm-and-keys). To verify the signature, follow these steps:

1. Fetch the keys from the `jwks_uri` in the [discovery document](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-scopes-tokens-and-claims#discovery-document-values).
2. Check that `alg` is the **ID token signing algorithm** on your app’s **Settings** tab in the Claude Console. Reject any other. During an [algorithm switch](https://platform.claude.com/docs/en/manage-claude/oauth-apps/sign-in-with-claude-id-token-signatures#switch-to-rs256), accept ES256 and RS256.
3. Select the key whose `kid` and `alg` match the header.
4. If no key matches, fetch the keys again because they rotate.
5. If there’s still no match, reject the ID token.
6. Verify the signature with the key, using a cryptography library for your language.
