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

# Deploy Claude Desktop on 3P with an LLM gateway

> Configure Claude Desktop on 3P to use Claude models on a self-hosted gateway that implements the Anthropic Messages API

Claude Desktop on third-party (3P) can use an LLM gateway that you host, such as LiteLLM, Portkey, or an in-house proxy, as its inference provider. Sessions in the Claude and Code tabs send their model requests to your gateway, which forwards them to the provider that serves the Claude models. With [single sign-on](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md), users sign in at your identity provider, and you configure your gateway to check the signature, audience, and issuer of the token that the app sends.

![Diagram of the request path through an LLM gateway. Claude Desktop sends model requests with a credential to the gateway that you host. The gateway forwards the requests to the model provider, and the responses come back through the gateway. With single sign-on only, the user signs in at your identity provider, which issues the token that the app sends, and the gateway checks the token's signature, audience, and issuer.](https://mintcdn.com/claude-ai/Qee3oBM33zKlZUxY/images/third-party/diagrams/gateway-request-path.svg?fit=max\&auto=format\&n=Qee3oBM33zKlZUxY\&q=85\&s=f457dc89fce5b0d46e7804bd94031574)

## Connect Claude Desktop to your gateway

Build and test the configuration on one device, then export it for your fleet.

**1. Prepare your gateway**

The gateway must implement the Anthropic [Messages API](https://docs.claude.com/en/api/messages):

* **`POST /v1/messages`** is required, with [streaming](https://docs.claude.com/en/api/streaming) and [tool use](https://docs.claude.com/en/docs/tool-use)
* **`GET /v1/models`** is optional. If the gateway implements it, Claude Desktop discovers the available models. If not, [list the models yourself](#models).
* **`GET /api/oauth/usage`** is optional. If the gateway implements it, users [see their own limits](https://claude.com/docs/third-party/claude-desktop/gateway-spend-limits.md#show-users-their-limits), and a notice when they're near one. It isn't used with a static API key.

Then check your gateway against the [gateway requirements](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md).

**2. Choose how users authenticate**

Pick the credential that the app sends to your gateway:

* **Static API key**: for a proof of concept, or where your gateway already issues per-team keys. Generate the key in your gateway. Devices need no preparation. The key is a long-lived secret that you distribute in the managed profile, as `inferenceGatewayApiKey`.
* **Single sign-on**: for per-user attribution and your identity provider's enforcement, such as MFA and conditional access. Each user signs in with their own work account. Follow [Set up single sign-on for an LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md) in place of the **Configure the app** step.
* **Credential helper**: where you already have tooling that obtains a gateway credential. The [helper](https://claude.com/docs/third-party/claude-desktop/credential-helper.md) (`inferenceCredentialHelper`) is an executable that prints the credential to stdout at runtime.

If your gateway requires mutual TLS, also [set up a client certificate](#set-up-a-client-certificate) before you test the connection.

**3. Configure the app**

Open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**). In the **Connection** section, set **Inference provider** to **Gateway**, then fill in the **Gateway credentials** card:

* **Credential kind**: select **Static API key**, or **Helper script** for a [credential helper](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencecredentialhelper)
* **Gateway base URL**: enter your gateway's address, such as `https://llm-gateway.example.corp`. Leave out `/v1` at the end, because the app adds `/v1/messages`.
* **Gateway API key**: with **Static API key**, enter your gateway key, or a placeholder if your gateway has none
* **Helper script**: with that credential kind, enter the absolute path to your helper
* **Gateway auth scheme**: select **Bearer** (default) or **x-api-key**

**4. Test the connection**

Click **Test connection** to send a test request to your gateway. To try real sessions on this device, click **Apply Changes** and **Save & Restart**, then send a message in the Claude tab and in the Code tab. If either fails, see [Troubleshoot an LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway-troubleshooting.md).

Also [test Auto mode checks](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#test-auto-mode-checks-on-one-device).

**5. Export and deploy the configuration**

[Open the configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) again, and click **Export** to produce a `.mobileconfig` (macOS) or `.reg` (Windows) file for your MDM. See [Deploy with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md).

## Set up a client certificate

If your gateway requires a TLS client certificate (mutual TLS, or mTLS), each device needs a certificate in two places. The app uses the operating system's certificate store for its own requests, such as **Test connection**. Sessions run on Claude Code, which reads the certificate and its private key from files.

For Code sessions over SSH or in Windows Subsystem for Linux (WSL), also [give Claude Code a certificate](https://code.claude.com/docs/en/network-config#mtls-authentication) on the SSH host or in the WSL distribution. Before you create Claude Code managed settings on either one, see how to [keep Claude Desktop's restrictions with `parentSettingsBehavior`](https://claude.com/docs/third-party/claude-desktop/code#merge-the-two-policies).

On each device:

1. Install the certificate and its private key in the operating system's certificate store, such as the keychain on macOS.

2. Save the certificate and its private key as PEM files, and limit read access to the users who run Claude Desktop on the device. If you can't export the key from the store, issue a separate certificate as files. Commands in a Code session may be able to read the files, so give each device its own certificate.

3. Add the absolute paths of both files to `env` in [Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings). The paths apply to every user of the device. For example, on macOS:

   ```json /Library/Application Support/ClaudeCode/managed-settings.json theme={null}
   {
     "env": {
       "CLAUDE_CODE_CLIENT_CERT": "/path/to/client-cert.pem",
       "CLAUDE_CODE_CLIENT_KEY": "/path/to/client-key.pem"
     },
     "parentSettingsBehavior": "merge"
   }
   ```

   * **The device has no Claude Code managed settings yet**: include `parentSettingsBehavior`, or Claude Code ignores the sandbox and the other [managed policy](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy) values that Claude Desktop supplies. On Windows, a new file also [blocks WSL sessions until you allow them](https://claude.com/docs/third-party/claude-desktop/ssh-access.md#add-a-key-to-claude-code-managed-settings).
   * **The device already has Claude Code managed settings**: add the two variables to those settings, and leave `parentSettingsBehavior` as it is.
   * **Developers sign in to the Enterprise Admin Console from Claude Code**: also [name your organization in the managed settings](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-managed-settings-beside-the-console), or Claude Code in the terminal and in VS Code ignores your console settings.
   * **The private key is encrypted**: also set `CLAUDE_CODE_CLIENT_KEY_PASSPHRASE`. The settings hold the passphrase in plain text that the device's users can read.

4. Configure the app for [an API key or a helper](#configure-the-app) or for [single sign-on](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#set-up-single-sign-on), then click **Apply Changes** and **Save & Restart**. The app presents the certificate only after you apply the gateway's address. If the app is already configured, quit and reopen it.

5. To check the certificate in the store, click **Test connection** in the [configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window). To check the files, send a message in the Claude tab and in the Code tab, and confirm that Claude replies.

## Models

The model picker gets its models in one of these ways:

* **Discovered from your gateway**: when `inferenceModels` is unset, the app fills the picker from your gateway's `GET /v1/models` response. It shows only models whose IDs are recognizably Claude.
* **Listed by you**: set [`inferenceModels`](https://claude.com/docs/third-party/claude-desktop/configuration#models) to replace discovery with an explicit list. Use the model IDs that your gateway expects, for example `bedrock/us.anthropic.claude-opus-5` for a LiteLLM-style routing prefix.

### Gateways without a model list

If your gateway doesn't implement `GET /v1/models`, give every `inferenceModels` entry the full model ID your gateway accepts. The app then skips the `/v1/models` call.

A bare tier alias such as `sonnet` can't be resolved without discovery, so a list that contains one keeps discovery on. If discovery stays on and your gateway answers the call with an error, the app falls back to the `inferenceModels` list immediately. A gateway that accepts the call and hangs delays the model list at launch by up to 30 seconds in Claude Desktop 19.56994.0 or later, and by up to 10 seconds in earlier versions.

### Routing aliases

If your gateway serves Claude models under routing aliases, list each alias in `inferenceModels` and set `behavesAs` on its entry to the ID of the Claude model it routes to, such as `claude-sonnet-5`. Requires Claude Desktop 4.29.0 or later.

* **An alias without a model version**: users get that model's **Effort** control, and sessions assume that model's [context window](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md)
* **An alias that contains a model version**: see [Map an unrecognized model ID to a Claude model](https://claude.com/docs/third-party/claude-desktop/models.md#map-an-unrecognized-model-id-to-a-claude-model)

### Optional fields in the model list

The app reads these optional fields on each model object in your gateway's `/v1/models` response:

* **`anthropic_family_tier`**: marks the Claude tier that the model serves, such as `sonnet` or `opus`. The app and its sessions use the marked model when they need that tier, such as for a sub-agent that asks for `sonnet`, even if the user picked another model.
* **`is_family_default: true`**: marks the model to use when several models map to the same tier
* **`display_name`**: sets the picker label when the app can't derive one from the model ID
* **`description`**: adds a one-line description beneath the label
* **`supports_1m: true`, or a `max_input_tokens` value of 1,000,000 or more**: marks a discovered model as supporting the 1M-token context window, as `supports1m` does on an `inferenceModels` entry

## Auto mode checks

In [**Auto mode**](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled), a safety check reviews Claude's actions and blocks the ones it judges risky.

If you manage the gateway, follow the steps in [Keep Auto mode working after the built-in safety check ends](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#keep-auto-mode-working-after-the-built-in-safety-check-ends).

> [!NOTE]
>
> If one of these messages in Claude Desktop sent you here:
>
> * **Auto mode switched to its built-in safety check for this session**: you can keep working. Where Code shows these words on a card, the turn waits until you select **Continue**.
> * A message that gives an end date for Auto mode's built-in safety check: you can keep working. Your administrator needs to [prepare your organization's gateway and devices](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#keep-auto-mode-working-after-the-built-in-safety-check-ends) before the check ends.
> * **Auto mode can't check actions in this session**: Claude Code's built-in safety check [has ended](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#what-users-see-after-the-built-in-safety-check-ends), so Code asks you to approve the actions that the check used to review. No safety check has reviewed these actions, so read each one before you select **Allow once**. **Deny** ends the turn. In a task, in a scheduled task, and where Auto mode block rules are set, Claude Desktop refuses these actions instead of asking.
>
> Share this section with whoever manages Claude Desktop or the gateway for you.

By default, sessions ask the model provider behind your gateway for the review. Each request that asks for the review describes the session to your gateway and your provider, with [details such as folder paths and a user name](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#gateway-requirements-for-auto-mode-checks). For which sessions ask and how to stop the requests, see [Turn off server-side Auto mode checks](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#turn-off-server-side-auto-mode-checks) and [Review of shell commands in Manual mode](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#review-of-shell-commands-in-manual-mode).

For more, see [Auto mode checks on an LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md):

* [Gateway requirements for Auto mode checks](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#gateway-requirements-for-auto-mode-checks)
* [Test Auto mode checks on one device](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#test-auto-mode-checks-on-one-device), and [read the results](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#auto-mode-check-results-in-the-diagnostic-report)
* What users see [when no verdict arrives](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#what-users-see-when-no-auto-mode-verdict-arrives) and [after the built-in safety check ends](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#what-users-see-after-the-built-in-safety-check-ends)

## Related gateway tasks

Follow the guide for your task:

* Set up single sign-on [with Okta](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#use-okta-as-the-identity-provider), or [map users at the gateway](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#map-users-at-the-gateway)
* Control [refresh tokens and session lifetime](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#refresh-tokens-and-session-lifetime), or write the [single sign-on configuration keys](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#single-sign-on-configuration-keys) yourself, including the **Identity provider sign-in (OIDC)** credential kind
* Let sessions use the [full context window](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md), including [Code sessions on 1M models](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md#compaction-in-code-sessions-on-1m-models) and [model IDs that sessions don't recognize](https://claude.com/docs/third-party/claude-desktop/gateway-context-window.md#context-window-for-unrecognized-model-ids)
* Meet the requirements for [preserved thinking](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md#gateway-requirements-for-preserved-thinking)
* Turn [MCP tool search](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md#mcp-tool-search) on or off
* [Block requests at a spend limit](https://claude.com/docs/third-party/claude-desktop/gateway-spend-limits.md) with your own message, or [warn users first](https://claude.com/docs/third-party/claude-desktop/gateway-spend-limits.md#warn-users-before-the-spend-limit)
* [Troubleshoot](https://claude.com/docs/third-party/claude-desktop/gateway-troubleshooting.md) gateway errors

## Configuration keys

To write the configuration yourself, set `inferenceProvider` to `gateway`, and supply the base URL and credentials with these keys.

To send additional HTTP headers on every inference request (tenant routing, org IDs, and similar), set [`inferenceCustomHeaders`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencecustomheaders), which applies to all providers. To send a value that differs by chat, task, or Code session, such as a client's code, give a tag a [`header`](https://claude.com/docs/third-party/claude-desktop/usage-tags#see-cost-by-tag-at-your-gateway-or-provider).

[Entry labels](https://claude.com/docs/third-party/claude-desktop/configuration.md#entry-labels) says what each label means.

#### `inferenceGatewayBaseUrl`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Origin-pinned (A URL that a bootstrap server delivers must share the origin of bootstrapUrl, or Claude Desktop drops it. The limit is lifted when bootstrapOidc is set, and it does not apply to a value set in an MDM profile, the local configuration file or the Enterprise Admin Console.)

Since 1.2581.0

**Gateway base URL.** Full URL of the inference gateway endpoint.

***

#### `inferenceGatewayApiKey`

stringSince 1.2581.0

**Gateway API key.** API key for the configured inference gateway.

***

#### `inferenceGatewayAuthScheme`

enumDefault: bearerSince 1.3036.0

**Gateway auth scheme.** How the gateway credential is sent on the wire (Authorization: Bearer vs x-api-key header).

One of: `bearer` (default), `x-api-key`

> [!WARNING]
>
> **Deprecated**
>
> * `inferenceGatewayAuthScheme: "sso"`; use inferenceCredentialKind: "interactive". The original value will keep working, and no end date has been set.

***

#### `inferenceGatewayOidcAuthFlow`

enumSince 1.25927.0

**Gateway sign-in flow.** How the IdP sign-in runs: system browser (default) or the OS Microsoft Entra broker.

One of: `browser`, `broker`

> [!WARNING]
>
> **Deprecated**
>
> * Use inferenceIdpAuthFlow together with inferenceIdpOidc once every desktop in the fleet is on a release that reads them. The original key will keep working, and no end date has been set.

> [accordion] More detail
>
> * **`browser`:** register the redirect URI `http://127.0.0.1:<port>/callback` with your identity provider (for Entra, `http://127.0.0.1/callback`).
> * **`broker`:** uses Web Account Manager on Windows or Company Portal on macOS, and does not work on Linux. It can satisfy Conditional Access device and token-protection policies.
>
> `broker` needs Microsoft Entra ID, with the `issuer` in `inferenceGatewayOidc` set to `https://login.microsoftonline.com/{tenant-id}/v2.0`. Add the redirect URIs from [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application).

***

#### `inferenceGatewayOidc`

object

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.6889.0

**Gateway SSO IdP (OIDC).** External IdP for gateway sign-in. The user’s token from this issuer is sent to the gateway as the Bearer credential.

> [!WARNING]
>
> **Deprecated**
>
> * Use inferenceIdpOidc with inferenceCredentialKind: "external-idp" once every desktop in the fleet is on a release that reads them. The original key will keep working, and no end date has been set.

> [accordion] More detail
>
> Used with `inferenceCredentialKind` set to `interactive`. Leave it unset for a gateway that runs its own sign-in and serves `<baseUrl>/.well-known/oauth-authorization-server`.
>
> Your gateway must check the token's audience (`aud`). Otherwise it accepts any token from your tenant.
>
> Register the redirect URI given under `inferenceGatewayOidcAuthFlow`.

> [accordion] Child attributes (12)
>
> **clientId** `string` *required*
>
> OAuth client ID of the desktop app registration at your identity provider (public client, PKCE).
>
> **issuer** `string`
>
> HTTPS issuer with OIDC discovery. Set this, or set the authorization and token URLs instead.
>
> > [accordion] More detail
> >
> > Enter your identity provider's discovery URL without `/.well-known/openid-configuration`. End it with a slash if the `issuer` value in the discovery document ends with a slash.
>
> **authorizationUrl** `string`
>
> HTTPS authorization endpoint. Used with the token URL when no issuer is set.
>
> **tokenUrl** `string`
>
> HTTPS token endpoint. Used with the authorization URL when no issuer is set.
>
> **bearerTokenType** `enum` (default: id\_token)
>
> Which token to send as the bearer. Use access token for a gateway, proxy, or server that validates as an OAuth resource server.
>
> One of: `id_token` (default), `access_token`
>
> > [accordion] More detail
> >
> > An ID token's audience (`aud`) is `clientId`. An access token's audience must be your gateway, proxy, or server.
> >
> > With Entra ID the scopes decide the audience, so add its API scope to `scopes`, such as `api://<server-app-id>/.default`.
>
> **scopes** `string`
>
> Space-separated. Access-token mode: add your gateway, proxy, or server’s API scope, and the app adds offline\_access unless turned off below.
>
> > [accordion] More detail
> >
> > When unset, the browser sign-in requests `openid profile email offline_access`.
> >
> > In ID-token mode, `offline_access` is not added to scopes that you set. Include it yourself, or users sign in again each time the token expires.
>
> **appendOfflineAccess** `boolean` (default: true)
>
> In access-token mode, add offline\_access to scopes so the identity provider returns a refresh token for silent refresh.
>
> > [accordion] More detail
> >
> > Turn off only if your authorization server rejects `offline_access` as an unknown scope. Then add the server’s own refresh-token scope to `scopes`.
>
> **resource** `string`
>
> Access-token audience of the gateway or proxy: an https URL or an AD FS relying-party identifier. Leave unset for Entra ID.
>
> > [accordion] More detail
> >
> > Use it only with `bearerTokenType` set to `access_token`, and only if your identity provider supports RFC 8707. After you change it, users must sign in again.
> >
> > For AD FS, enter one of the relying-party trust's identifiers. A value with no scheme is sent as `https://<value>`, so a plain name or GUID does not match. Add an `https://…` or `urn:…` identifier to the trust and enter that.
>
> **redirectPort** `integer`
>
> Fixed loopback port for the sign-in redirect. Leave unset to use a free port each time.
>
> > [accordion] More detail
> >
> > Leave unset for Entra ID, which accepts any loopback port. Set it for an identity provider that requires an exact port match, such as Okta. Register `http://127.0.0.1:<port>/callback` there, or `http://localhost:<port>/callback` if `redirectHost` is `localhost`.
>
> **redirectHost** `enum`
>
> Use localhost only if your IdP’s registered redirect URI specifies it.
>
> One of: `127.0.0.1`, `localhost`
>
> **additionalRedirectReferrerHosts** `string`
>
> Space-separated hostnames also accepted as the referrer of the sign-in callback, besides the authorization URL’s host.
>
> > [accordion] More detail
> >
> > If the app rejects the sign-in callback because of its referrer, the app log names the rejected host. Add that hostname here.
>
> **browserFallback** `boolean`
>
> With the broker sign-in flow, continue in the system browser if the OS broker is missing or reports a fault.
>
> > [accordion] More detail
> >
> > Register the redirect URIs of both flows, and leave `resource` unset. After a fallback, the app stores any refresh token that the identity provider returns. A Conditional Access policy that checks the device can refuse the browser sign-in.

***

#### `inferenceIdpAuthFlow`

enumSince 2.7032.0

**Identity provider sign-in flow.** How the identity-provider sign-in runs: system browser (default) or the OS Microsoft Entra broker.

One of: `browser`, `broker`

> [accordion] More detail
>
> * **`browser`:** register the redirect URI `http://127.0.0.1:<port>/callback` with your identity provider (for Entra, `http://127.0.0.1/callback`).
> * **`broker`:** uses Web Account Manager on Windows or Company Portal on macOS, and does not work on Linux. It can satisfy Conditional Access device and token-protection policies.
>
> `broker` needs Microsoft Entra ID, with the `issuer` in `inferenceIdpOidc` set to `https://login.microsoftonline.com/{tenant-id}/v2.0`. Add the redirect URIs from [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application).

***

#### `inferenceIdpOidc`

object

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 2.7032.0

**Identity provider (OIDC).** Your organization’s OpenID Connect identity provider. The user’s token is sent as the Bearer credential to your gateway, proxy, or server.

> [accordion] More detail
>
> Used when `inferenceCredentialKind` is `external-idp`. Register the redirect URI given under `inferenceIdpAuthFlow` with your identity provider.
>
> Your gateway, proxy, or server must check the token's audience (`aud`). Otherwise it accepts any token from your tenant.
>
> On Bedrock, set `inferenceBedrockBaseUrl` to a proxy that checks the token, because Amazon Bedrock itself does not accept it. Also list your models in `inferenceModels`.

> [accordion] Child attributes (12)
>
> **clientId** `string` *required*
>
> OAuth client ID of the desktop app registration at your identity provider (public client, PKCE).
>
> **issuer** `string`
>
> HTTPS issuer with OIDC discovery. Set this, or set the authorization and token URLs instead.
>
> > [accordion] More detail
> >
> > Enter your identity provider's discovery URL without `/.well-known/openid-configuration`. End it with a slash if the `issuer` value in the discovery document ends with a slash.
>
> **authorizationUrl** `string`
>
> HTTPS authorization endpoint. Used with the token URL when no issuer is set.
>
> **tokenUrl** `string`
>
> HTTPS token endpoint. Used with the authorization URL when no issuer is set.
>
> **bearerTokenType** `enum` (default: id\_token)
>
> Which token to send as the bearer. Use access token for a gateway, proxy, or server that validates as an OAuth resource server.
>
> One of: `id_token` (default), `access_token`
>
> > [accordion] More detail
> >
> > An ID token's audience (`aud`) is `clientId`. An access token's audience must be your gateway, proxy, or server.
> >
> > With Entra ID the scopes decide the audience, so add its API scope to `scopes`, such as `api://<server-app-id>/.default`.
>
> **scopes** `string`
>
> Space-separated. Access-token mode: add your gateway, proxy, or server’s API scope, and the app adds offline\_access unless turned off below.
>
> > [accordion] More detail
> >
> > When unset, the browser sign-in requests `openid profile email offline_access`.
> >
> > In ID-token mode, `offline_access` is not added to scopes that you set. Include it yourself, or users sign in again each time the token expires.
>
> **appendOfflineAccess** `boolean` (default: true)
>
> In access-token mode, add offline\_access to scopes so the identity provider returns a refresh token for silent refresh.
>
> > [accordion] More detail
> >
> > Turn off only if your authorization server rejects `offline_access` as an unknown scope. Then add the server’s own refresh-token scope to `scopes`.
>
> **resource** `string`
>
> Access-token audience of the gateway or proxy: an https URL or an AD FS relying-party identifier. Leave unset for Entra ID.
>
> > [accordion] More detail
> >
> > Use it only with `bearerTokenType` set to `access_token`, and only if your identity provider supports RFC 8707. After you change it, users must sign in again.
> >
> > For AD FS, enter one of the relying-party trust's identifiers. A value with no scheme is sent as `https://<value>`, so a plain name or GUID does not match. Add an `https://…` or `urn:…` identifier to the trust and enter that.
>
> **redirectPort** `integer`
>
> Fixed loopback port for the sign-in redirect. Leave unset to use a free port each time.
>
> > [accordion] More detail
> >
> > Leave unset for Entra ID, which accepts any loopback port. Set it for an identity provider that requires an exact port match, such as Okta. Register `http://127.0.0.1:<port>/callback` there, or `http://localhost:<port>/callback` if `redirectHost` is `localhost`.
>
> **redirectHost** `enum`
>
> Use localhost only if your IdP’s registered redirect URI specifies it.
>
> One of: `127.0.0.1`, `localhost`
>
> **additionalRedirectReferrerHosts** `string`
>
> Space-separated hostnames also accepted as the referrer of the sign-in callback, besides the authorization URL’s host.
>
> > [accordion] More detail
> >
> > If the app rejects the sign-in callback because of its referrer, the app log names the rejected host. Add that hostname here.
>
> **browserFallback** `boolean`
>
> With the broker sign-in flow, continue in the system browser if the OS broker is missing or reports a fault.
>
> > [accordion] More detail
> >
> > Register the redirect URIs of both flows, and leave `resource` unset. After a fallback, the app stores any refresh token that the identity provider returns. A Conditional Access policy that checks the device can refuse the browser sign-in.

***

#### `inferenceStreamIdleTimeoutSec`

integerRange: 300–1,800Since 1.44121.1

**Stream idle timeout.** Extra seconds to wait for model output on a streaming response that is sending only keep-alive pings. Gateway provider only. Default 300.

> [accordion] More detail
>
> While pings arrive (SSE `ping` events or `:` comment lines), sessions wait at least about five minutes, then this many seconds more. With no pings, each attempt fails a minute or so after this many seconds of silence. An attempt with no response headers fails after 15 minutes at most. On the Code tab, 16 minutes of silence ends the session, so a value above 900 has no further effect on that tab.
>
> While this key is set, it takes priority over `CLAUDE_STREAM_IDLE_TIMEOUT_MS` in Claude Code's managed settings for sessions the app starts.

***

#### `inferenceGatewayAutoModeServerChecks`

booleanSince 4.16336.0

**Server-side Auto mode checks.** Sends session details so your provider checks risky actions. Deprecated for Auto mode: off will cover only shell commands outside it.

> [accordion] More detail
>
> While off, Manual shell commands in the Claude tab get no check. A built-in check reviews other risky actions until Anthropic ends it. Apps then ignore off for those. This setting is deprecated in favor of **Allow Auto mode**: turn that off to keep session details from your provider in Code.
>
> While on, Auto and Claude tab Manual requests carry an `anthropic-beta` value and `safeguards`, session details such as rules, folder paths and a user name. Once that check ends, wherever Auto mode is allowed, other modes can send them too, for browser actions.
>
> Your gateway must forward both, and return `safeguard_results` and tool-use IDs, unchanged. Without the built-in check, a dropped result can block safe actions. If messages fail, turn both settings off and have users restart.

***
