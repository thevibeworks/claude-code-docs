---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Set up single sign-on for an LLM gateway

> Have each Claude Desktop user sign in to your LLM gateway with their work account through Microsoft Entra ID, Okta, or another OIDC provider

With single sign-on, each user signs in with their own work account, and you distribute no shared API key for your [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md). After the user signs in through their browser, the app sends a per-user token to your gateway on every request. Your gateway checks that token to confirm who the user is.

## Prerequisites for single sign-on

You need the following:

* An LLM gateway that can validate JSON Web Tokens (LiteLLM, Kong, Envoy, and Azure API Management all support this), and that meets the [gateway requirements](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md)
* Admin access to your identity provider to register a new application. The provider can be Microsoft Entra ID, Okta, or another OpenID Connect provider that doesn't require a client secret.
* A way to push managed configuration to user devices (your existing MDM)

> [!NOTE]
>
> Don't use Google Workspace as the identity provider. Google's token endpoint requires a client secret even for a client of the **Desktop app** type, and Claude Desktop doesn't send a client secret in this sign-in. To sign users in with Google, use a gateway that runs its own sign-in, such as a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway-deploy#identity-provider-setup).

## Set up single sign-on

These steps use Microsoft Entra ID and sign users in through their browser.

* **For Okta**: take the values from [Use Okta as the identity provider](#use-okta-as-the-identity-provider)
* **For the OS identity broker in place of the browser**: read [the broker guide](https://claude.com/docs/third-party/claude-desktop/entra-broker.md) before you register the application

> [!NOTE]
>
> For a Microsoft Entra tenant in GCC High or DoD, register the application at `https://entra.microsoft.us`, and use `login.microsoftonline.us` wherever these steps show `login.microsoftonline.com`. These tenants sign in through the system browser, not the [OS identity broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#gcc-high-and-dod-tenants).

**1. Register an application in Entra ID**

In the [Microsoft Entra admin center](https://entra.microsoft.com), go to **Identity > Applications > App registrations** and select **New registration**. Give it a name such as `Claude Desktop gateway`, choose **Accounts in this organizational directory only**, and select **Register**.

On the overview page, copy the **Application (client) ID** and **Directory (tenant) ID**.

Open the **Authentication** blade, select **Add a platform**, and choose **Mobile and desktop applications**. Under **Custom redirect URIs**, add exactly:

```text theme={null}
http://127.0.0.1/callback
```

Check these details:

* Use `127.0.0.1` (not `localhost`), and include the `/callback` path
* Add the URI under the **Mobile and desktop applications** platform. Entra allows any local port only on that platform, and the app picks a free port at sign-in.
* You don't need a client secret or any additional API permissions

If you manage this configuration from the Enterprise Admin Console, and developers also sign in to the gateway from Claude Code in the terminal, add a second redirect URI. See [Prepare your gateway](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#prepare-your-gateway).

By default, anyone in your tenant can sign in to the application. To choose who can sign in, see Microsoft's guide to [restricting an app to a set of users](https://learn.microsoft.com/entra/identity-platform/howto-restrict-your-app-to-a-set-of-users).

**2. Configure your gateway to validate the token**

Tell your gateway to accept the bearer token only if it was issued by your tenant for this application.

In LiteLLM, this setup requires a LiteLLM Enterprise license, a database, and a master key. For the full configuration, see LiteLLM's [JWT-based Auth](https://docs.litellm.ai/docs/proxy/token_auth) guide. Merge these settings into your LiteLLM `config.yaml`:

```yaml theme={null}
environment_variables:
  JWT_PUBLIC_KEY_URL: https://login.microsoftonline.com/YOUR_TENANT_ID/discovery/v2.0/keys
  JWT_AUDIENCE: YOUR_CLIENT_ID
  JWT_ISSUER: https://login.microsoftonline.com/YOUR_TENANT_ID/v2.0

general_settings:
  enable_jwt_auth: true
  litellm_jwtauth:
    user_id_jwt_field: oid
    enforce_rbac: true
```

Replace `YOUR_TENANT_ID` and `YOUR_CLIENT_ID` with the values that you copied from Entra ID. `JWT_ISSUER` must match the `iss` claim of the token your gateway receives. By default the app sends an ID token, and its `iss` is the **Issuer URL** that you enter in the app.

> [!WARNING]
>
> The `JWT_AUDIENCE` line is required. Without it, your gateway accepts tokens issued to any application in your tenant, not just this one.

For Kong, Envoy, or Azure API Management, configure the equivalent JWT validation policy with the same JWKS URL, audience, and issuer.

**3. Create user records in LiteLLM**

Skip this step for other gateways. With `enforce_rbac` set to `true`, LiteLLM refuses a token that doesn't identify a user. LiteLLM also rejects a user who has no LiteLLM user record, so do one of these:

* Create each record with the user's `oid` value (`sub` for Okta) as its user ID
* [Create user records at first sign-in](#create-user-records-at-first-sign-in)

**4. Configure the app**

Open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**). In the **Connection** section, set **Inference provider** to **Gateway** and **Credential kind** to **Interactive sign-in**. Then fill in these fields:

* **Gateway base URL**: enter your gateway's address, such as `https://llm-gateway.example.corp`. Leave out `/v1` at the end, because the app adds `/v1/messages`.
* **Gateway SSO IdP (OIDC)**:
  * **Client ID**: `YOUR_CLIENT_ID`
  * **Issuer URL**: `https://login.microsoftonline.com/YOUR_TENANT_ID/v2.0`
  * **Scopes**: leave empty for the default
  * **Redirect port**: leave empty

**5. Test and deploy the configuration**

Continue from **Test the connection** in [Connect Claude Desktop to your gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md#connect-claude-desktop-to-your-gateway). When you click **Test connection**, the app can open your browser for the sign-in.

**6. Check the sign-in on a device**

When a user next opens Claude Desktop, they see a **Sign in with your organization** button. The button opens your Entra sign-in page in their browser. If the sign-in fails, see [Sign-in errors](https://claude.com/docs/third-party/claude-desktop/gateway-troubleshooting.md#sign-in-errors).

The app keeps users signed in and refreshes the token in the background. If the session is revoked or expires under your tenant's policy, the app shows a **Sign in again** prompt, which reopens the sign-in page in the browser.

## Use Okta as the identity provider

Follow [Set up single sign-on](#set-up-single-sign-on) with these changes.

**1. Register an application in Okta**

In the Okta Admin Console, create a **Native** application with the **Authorization Code** and **Refresh Token** grant types. Okta requires the redirect URI to match exactly, including the port, so pick a fixed port (for example `53180`) and register `http://127.0.0.1:53180/callback`.

The [second redirect URI for Claude Code in the terminal](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#register-the-redirect-uri-for-the-terminal) uses the same port.

**2. Configure your gateway to validate the token**

In your gateway's JWT validation, set the JWKS URL to `https://YOUR_ORG.okta.com/oauth2/v1/keys`, or for a custom authorization server, to the `jwks_uri` value from its metadata document. Set the audience to the Okta client ID and the issuer to your **Issuer URL**. In LiteLLM, also set `user_id_jwt_field` to `sub`:

```yaml theme={null}
environment_variables:
  JWT_PUBLIC_KEY_URL: https://YOUR_ORG.okta.com/oauth2/v1/keys
  JWT_AUDIENCE: YOUR_CLIENT_ID
  JWT_ISSUER: https://YOUR_ORG.okta.com

general_settings:
  enable_jwt_auth: true
  litellm_jwtauth:
    user_id_jwt_field: sub
    enforce_rbac: true
```

**3. Configure the app**

In **Gateway SSO IdP (OIDC)**, enter the Okta client ID, set **Issuer URL** to `https://YOUR_ORG.okta.com`, and set **Redirect port** to the port that you registered.

> [!NOTE]
>
> Use the issuer value, not the **Metadata URI** (ending in `/.well-known/openid-configuration`). If you are unsure, open the metadata URI in a browser and copy the `"issuer"` field from the JSON response. For a custom Okta authorization server the issuer is `https://YOUR_ORG.okta.com/oauth2/AUTH_SERVER_ID`.

## Map users at the gateway

Claude Desktop forwards the identity provider's token to your gateway verbatim. Claude Desktop doesn't add, remove, or rewrite any claims.

With the default scopes (`openid profile email offline_access`), the ID token your gateway receives contains the standard OIDC `sub`, `email`, and `name` claims, plus whatever your provider includes for the `profile` scope. To confirm exactly what is present, base64-decode the middle segment of the `Authorization: Bearer` value your gateway receives.

Key the gateway's user record on the provider's immutable user ID rather than email, so the record survives email or name changes:

* **Entra ID**: `oid`
* **Okta and most other OIDC providers**: `sub`

### Create user records at first sign-in

If your gateway has no existing user records to preserve, you can have it create them at first sign-in. For LiteLLM, add `user_id_upsert: true` under `litellm_jwtauth`, and keep the rest of the settings that validate the token.

### Send more claims to the gateway

If you need additional claims (for example, a `groups` claim for team-level budgets), add them on your identity provider's authorization server. To request a non-default scope, set `scopes` in [`inferenceGatewayOidc`](https://claude.com/docs/third-party/claude-desktop/gateway#inferencegatewayoidc).

## Refresh tokens and session lifetime

Silent token refresh requires the `offline_access` scope on the authorization request. Check how you set `scopes` and `bearerTokenType`:

* **`scopes` left unset**: the default (`openid profile email offline_access`) includes the scope.
* **`bearerTokenType: "access_token"`**: Claude Desktop automatically appends `offline_access` to whatever `scopes` value you supply, unless `appendOfflineAccess` is set to `false`.
* **`bearerTokenType: "id_token"` (the default) with `scopes` set explicitly**: Claude Desktop doesn't add `offline_access` for you. Include it in your `scopes` value if you want silent refresh. Without it, users are prompted to sign in again each time the ID token expires (commonly about one hour).

Keep the automatic append for Entra ID, Okta, and Auth0. If your authorization server rejects `offline_access` with an `invalid_scope` error, set `appendOfflineAccess` to `false` and include your provider's own refresh-token scope in `scopes`.

### Limit how long a sign-in stays valid

To limit how long a sign-in stays valid, set a limit at your identity provider that applies to refresh tokens and counts from when the user signs in. To show users a re-authenticate banner before they reach that limit, set [`inferenceSessionLifetimeSec`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencesessionlifetimesec) to the same length of time, in seconds. Claude Desktop uses this key only to time the banner and doesn't sign users out when the key's time runs out.

## Single sign-on configuration keys

To turn on single sign-on, set `inferenceCredentialKind` to `interactive` and also supply `inferenceGatewayOidc`. `interactive` alone (without `inferenceGatewayOidc`) selects a different mode where the gateway itself acts as the authorization server.

> [!WARNING]
>
> `inferenceGatewayOidc` is one MDM key whose value is a JSON string, not separate keys like `inferenceGatewayOidc.clientId`. See [how object-typed keys are encoded](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types). The in-app **Export** produces the correct format automatically.

In a macOS `.mobileconfig` payload, the keys for Okta look like this:

```xml theme={null}
<key>inferenceCredentialKind</key>
<string>interactive</string>
<key>inferenceGatewayOidc</key>
<string>{"issuer":"https://YOUR_ORG.okta.com","clientId":"YOUR_CLIENT_ID","redirectPort":53180}</string>
```

For every field, see [`inferenceGatewayOidc`](https://claude.com/docs/third-party/claude-desktop/gateway#inferencegatewayoidc). [`inferenceGatewayOidcAuthFlow`](https://claude.com/docs/third-party/claude-desktop/gateway#inferencegatewayoidcauthflow) can run the sign-in through the [OS identity broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md).

You can also come across these values:

* **`external-idp`**: you can write the equivalent `inferenceCredentialKind: "external-idp"`, the **Identity provider sign-in (OIDC)** credential kind, with [`inferenceIdpOidc`](https://claude.com/docs/third-party/claude-desktop/configuration#inferenceidpoidc) and `inferenceIdpAuthFlow`. [Amazon Bedrock identity provider sign-in](https://claude.com/docs/third-party/claude-desktop/bedrock.md#sign-in-with-your-identity-provider) uses the same keys. `interactive` with `inferenceGatewayOidc` keeps working, so keep that form until every device runs Claude Desktop 2.7032.0 or later.
* **`sso`**: `inferenceGatewayAuthScheme: "sso"` is deprecated, so set `inferenceCredentialKind: "interactive"` instead. The [configuration changelog](https://claude.com/docs/third-party/claude-desktop/configuration-changelog.md#v2-26454-0) says which app versions read the deprecated value.
