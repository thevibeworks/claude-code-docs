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

# Deploy with a bootstrap server

> Host an HTTPS endpoint that returns each user's configuration, for organizations without MDM or with role-based configuration too complex for per-group profiles

A **bootstrap server** is an HTTPS endpoint you host that authenticates each user against your identity provider and returns that user's configuration as JSON. Use it when your organization doesn't have MDM, or when configuration varies too widely for per-group profiles: per-user gateway credentials, per-team model allowlists, or per-user OpenTelemetry attribution. When one configuration or a few group-scoped profiles cover your fleet, [deploying with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md) is simpler; most MDMs support role-based distribution.

> [!WARNING]
>
> Your bootstrap server is fully trusted. Its response can set inference credentials, the egress allowlist, MCP servers, and every other key in the [published schema](#response-schema). Treat compromise of this endpoint as credential compromise: restrict who can deploy it, log every response, and harden it as you would any secrets-issuing service.

## Set up a bootstrap server

1. Choose how the app [authenticates to your server](#authentication), and follow the steps for that mode.
2. Host an HTTPS endpoint that [authenticates and authorizes each caller](#server-responsibilities). You can start from the [reference Node.js handler](#mapping-groups-to-profiles).
3. Return the caller's configuration as a [JSON response](#response). Include every key that you want applied, because a key that your server can set isn't inherited from MDM.
4. Put the [bootstrap keys](#mdm-configuration-keys), which point at your server, on each device in one of these ways:
   * **With MDM:** deploy a profile that sets `bootstrapUrl` (and `bootstrapOidc` if you use a separate identity provider).
   * **Without MDM:** give each user a small JSON file containing those keys, which they load from **Developer → Configure Third-Party Inference… → Import configuration**. A user can change or remove imported keys, so this path alone doesn't keep a device on your server's configuration.
5. Open Claude Desktop on a test device, and sign in if the app asks you to. If your settings don't apply, see [Troubleshooting](#troubleshooting).

On a device whose MDM profile carries the bootstrap keys, a user who signs in to any organization that uses the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) can move the device to that organization's configuration. The app then stops contacting your server. To prevent that, restrict the device to Claude Desktop on 3P in the profile itself, as described under [Restrict a device to one deployment mode](https://claude.com/docs/third-party/claude-desktop/mdm.md#restrict-a-device-to-one-deployment-mode).

## How it works

When a bootstrap response is available, it **is** the effective configuration. The MDM profile supplies the trust anchor (`bootstrapUrl`, optional `bootstrapOidc` or `bootstrapHeaders`/`bootstrapHeadersHelper`, and the `bootstrapEnabled` opt-out), and Claude Desktop does not consult MDM for any key the bootstrap server is permitted to set. A bootstrap-settable key that your response **omits** is treated as unset, not inherited from MDM.

The app gets its configuration in this order:

1. Your managed configuration (MDM or imported) sets `bootstrapUrl` (and `bootstrapOidc` if you use a separate identity provider).
2. At launch, the app authenticates via one of the [modes below](#authentication) and sends `GET <bootstrapUrl>` with the resulting `Authorization: Bearer <token>` or the request headers you configured.
3. Your server validates the token, **authorizes** the caller against your directory or entitlement source, and returns a JSON object whose keys are the same managed-configuration key names documented in the [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md).
4. The app validates each key against the [response schema](#response-schema), drops anything it doesn't recognize, and applies the result as the effective configuration.
5. The response is cached in memory (until your `expiresAt`, or 1 hour by default). The app also re-checks in the background every [`configRecheckIntervalMinutes`](https://claude.com/docs/third-party/claude-desktop/configuration#configrecheckintervalminutes) (10 minutes by default, 2 to 30 allowed) with a conditional request, so an unchanged configuration costs your server a `304` (see [Caching and `expiresAt`](#caching-and-expiresat)).

If the user has not yet signed in, or the fetch fails with no cached response from this session, the app starts in a degraded state with no inference provider configured and prompts the user to sign in. To plan for outages, see [Availability](#availability).

## Server responsibilities

The response can carry inference credentials, so an unauthenticated or under-authorized endpoint leaks those credentials to anyone who can reach the URL. Host the endpoint on your private network (VPC, corporate intranet, or behind your zero-trust access proxy) rather than the public internet; reachability from managed devices is sufficient.

**Authenticate.** Verify the bearer token's signature against your identity provider's JWKS, and check `iss`, `aud`, and `exp`. Reject anything else with `401`.

**Authorize.** Verifying the token proves *who* the caller is, not that they're entitled to a configuration. Check the caller's identity claim against your directory before returning a response:

| Identity provider | Stable per-user claim | Group/role claim |
| - | - | - |
| Microsoft Entra ID | `oid` (directory object ID) | `roles` (app roles) or `groups` |
| Okta | `uid` or `sub` | `groups` (via a custom claim rule) |
| Generic OIDC | `sub` | provider-specific |

Return `403` when the token is valid but the caller is not entitled. Do not authorize on `email` or `preferred_username` alone; those claims are mutable and may be absent for guest or external-identity users.

**Key the response on the caller** when configuration needs to differ. A single default profile returned to every entitled user is valid; vary by user or group only where you need per-user credentials, model allowlists, or telemetry attribution.

### Mapping groups to profiles

The common pattern is one profile per directory group or app role. For Entra, define an app role on the registration (for example `cowork-power-user`), assign it to a group via **Enterprise applications → Users and groups**, and select the profile from the token's `roles` claim. For Okta, the equivalent is a `groups` claim on your custom authorization server; match on `payload.groups`. Moving a user between groups in your directory is picked up at the next refetch with no profile re-push to devices; the new configuration takes effect when the user's app next launches.

The following reference Node.js handler shows token validation, role-based authorization, and profile selection:

```js theme={null}
import { createRemoteJWKSet, jwtVerify } from "jose";

const TENANT = process.env.ENTRA_TENANT;
const CLIENT_ID = process.env.CLIENT_ID;
const JWKS = createRemoteJWKSet(
  new URL(`https://login.microsoftonline.com/${TENANT}/discovery/v2.0/keys`),
);

const BASE = {
  inferenceProvider: "gateway",
  inferenceGatewayBaseUrl: "https://YOUR_GATEWAY_HOST",
  inferenceGatewayAuthScheme: "bearer",
};
const PROFILES = {
  default: { ...BASE, inferenceModels: ["claude-sonnet-5"] },
  power: {
    ...BASE,
    inferenceModels: ["claude-opus-5", "claude-sonnet-5"],
    allowedEgressHosts: ["pypi.org", "registry.npmjs.org"],
  },
};
const ENTITLED_ROLES = new Set(["cowork-user", "cowork-power-user"]);

export async function handleBootstrap(req, res) {
  res.set("Cache-Control", "no-store");
  const token = (req.headers.authorization ?? "").replace(/^Bearer /, "");
  let payload;
  try {
    ({ payload } = await jwtVerify(token, JWKS, {
      issuer: `https://login.microsoftonline.com/${TENANT}/v2.0`,
      audience: CLIENT_ID,
      algorithms: ["RS256"],
    }));
  } catch {
    return res.status(401).json({ error: "invalid_token" });
  }
  const roles = payload.roles ?? [];
  if (!roles.some((r) => ENTITLED_ROLES.has(r))) {
    return res.status(403).json({ error: "not_entitled" });
  }
  const profile = roles.includes("cowork-power-user")
    ? PROFILES.power
    : PROFILES.default;
  return res
    .status(200)
    .json({ ...profile, expiresAt: Date.now() + 3600_000 });
}
```

Set `Cache-Control: no-store` on the response. Without it, a reverse proxy or CDN between the app and your endpoint may cache one user's credentials and serve them to the next user.

## Authentication

To get its configuration, the app sends either the signed-in user's bearer token or request headers that you configure. If you configure no headers and the user needs to sign in, the app first sends a request with no bearer token. Answer that request with `401`.

Choose a mode by setting its keys alongside `bootstrapUrl`:

| Mode | When to use it | MDM keys |
| - | - | - |
| **Separate identity provider (PKCE)** | Users sign in through your existing OIDC provider (Microsoft Entra ID, Okta, Ping, or another provider that doesn't require a client secret). The app runs an OAuth authorization-code grant with PKCE in the system browser. | `bootstrapUrl` and `bootstrapOidc` |
| **Bootstrap server as authorization server (device code)** | Your bootstrap server (or the gateway it fronts) implements RFC 8414 discovery and the RFC 8628 device-code grant. One sign-in covers both the configuration fetch and inference when they share an origin. | `bootstrapUrl` only |
| **Request headers (no per-user sign-in)** | The endpoint authenticates the device or a service account rather than the user: a static `Authorization: Basic …` or API-key header, or a short-lived token a script on the device fetches from your secrets manager. No browser step; the response cannot vary by signed-in user unless your headers identify one. | `bootstrapUrl` and `bootstrapHeaders` and/or `bootstrapHeadersHelper` |

### Separate identity provider (PKCE)

**1. Register a public client in your identity provider**

Register a native or public application with a loopback redirect URI and no client secret. The registration is identical to the one used for [gateway single sign-on](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#set-up-single-sign-on); if you already have that, reuse it. See the [provider notes](#provider-notes) below for redirect-URI specifics.

For Microsoft Entra ID, also set an **Application ID URI** on the registration (App registration → **Expose an API** → **Set**; accept the default `api://CLIENT_ID`). The `CLIENT_ID/.default` scope in the next step does not resolve without it.

**2. Choose the scope your server will validate**

The app sends the OAuth **access token** as the bearer. Your server validates that token's `aud`, so the scope you request must produce a token whose audience your server accepts. This is provider-specific:

| Provider | Scope to request | Resulting `aud` |
| - | - | - |
| Microsoft Entra ID | `openid offline_access CLIENT_ID/.default` | your client ID |
| Okta (custom authorization server) | `openid offline_access YOUR_API_SCOPE` | your authorization server's audience |
| Generic OIDC | `openid offline_access` plus your API's resource scope | provider-specific |

Include `offline_access` so the app receives a refresh token and can renew silently between launches.

> [!WARNING]
>
> For Entra, use the bare-GUID form `CLIENT_ID/.default`, **not** `api://CLIENT_ID/.default`. The `api://` form works on the initial authorize but fails on the refresh grant with `AADSTS90009` when the client and resource are the same application.

**3. Validate the token in your server**

See [Server responsibilities](#server-responsibilities). What the token's `iss` and `aud` look like depends on your provider:

| Provider | `iss` to expect | `aud` to expect | JWKS URL |
| - | - | - | - |
| Microsoft Entra ID (token version `2`) | `https://login.microsoftonline.com/TENANT/v2.0` | your client ID | `https://login.microsoftonline.com/TENANT/discovery/v2.0/keys` |
| Okta (custom authorization server) | `https://YOUR_DOMAIN.okta.com/oauth2/AUTH_SERVER_ID` | the audience configured on that authorization server | `<issuer>/v1/keys` |

**Entra token version.** A new Entra app registration emits v1-format access tokens by default, with `iss` = `https://sts.windows.net/TENANT/` and `aud` = `api://CLIENT_ID`. Set the accepted-token-version field in the registration's **Manifest** to `2` so tokens match the table above. The portal shows this field as either `accessTokenAcceptedVersion` or `api.requestedAccessTokenVersion` depending on the manifest view; set whichever you see. If you cannot change it, your server must accept both the v1 and v2 forms.

**Group and role claims.** Entra does not emit `groups` or `roles` in access tokens by default. Enable the groups claim under App registration → **Token configuration**, or define **App roles** and assign users via **Enterprise applications**. The `oid` claim is always present. For Okta, create a custom authorization server with an audience that your bootstrap server validates, and add a `groups` claim with a group filter to that authorization server.

**4. Configure and export from Claude Desktop**

Install Claude Desktop on an admin workstation (see [Installation](https://claude.com/docs/third-party/claude-desktop/installation.md)). [Open the configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window). In the **Source** section, fill in the **Bootstrap config URL** card:

| Field | Value |
| - | - |
| Bootstrap config URL | `https://YOUR_BOOTSTRAP_HOST/user/bootstrap` |
| Bootstrap OIDC parameters → Client ID | `YOUR_CLIENT_ID` |
| Bootstrap OIDC parameters → Issuer URL | `https://login.microsoftonline.com/YOUR_TENANT_ID/v2.0` |
| Bootstrap OIDC parameters → Scopes | `openid offline_access YOUR_CLIENT_ID/.default` |
| Bootstrap OIDC parameters → Redirect port | leave empty for Entra; set for Okta |

Click **Sign in** to test against your typed values. Once authenticated, the card shows the keys your server supplied. Click **Export** and choose the format your MDM expects, such as `.mobileconfig` or `.reg`. An ADMX template holds no values, so with ADMX you enter them in your management console. See [Deploy the configuration](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration) for per-platform instructions.

#### Provider notes

| Provider | Redirect URI to register | Redirect port field |
| - | - | - |
| Microsoft Entra ID | `http://127.0.0.1/callback` under **Mobile and desktop applications** | Leave empty (any local port allowed) |
| Okta | `http://127.0.0.1:53180/callback` (any fixed port) on a **Native** application | Set to the registered port |
| Other OIDC | `http://127.0.0.1/callback` | Set only if exact-port match is enforced |

Register the redirect URI with `127.0.0.1` rather than `localhost`, because the app sends `http://127.0.0.1:<port>/callback` by default. If your identity provider accepts only `localhost` in a registered redirect URI, set the `redirectHost` field of [`bootstrapOidc`](https://claude.com/docs/third-party/claude-desktop/configuration#bootstrapoidc) to `localhost` and register `http://localhost/callback` instead, or `http://localhost:<port>/callback` when you set a redirect port.

Authentication for inference is independent of bootstrap and depends on what your response provisions; see the relevant provider page ([gateway SSO](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md), [Google Cloud's Agent Platform](https://claude.com/docs/third-party/claude-desktop/vertex.md), [Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/bedrock.md), [Microsoft Foundry](https://claude.com/docs/third-party/claude-desktop/foundry.md), [Claude Platform on AWS](https://claude.com/docs/third-party/claude-desktop/claude-platform-on-aws.md), [Claude Models on Google Cloud (Anthropic managed)](https://claude.com/docs/third-party/claude-desktop/google-cloud-anthropic-managed.md)).

### Bootstrap server as authorization server (device code)

Set only `bootstrapUrl` in MDM. The app discovers your authorization endpoints via RFC 8414 and runs an RFC 8628 device-code grant. The bearer is reused for inference when `inferenceGatewayBaseUrl` shares the `bootstrapUrl` origin and `inferenceCredentialKind` is `interactive`, so the user signs in once for the configuration fetch and for inference.

**1. Publish RFC 8414 discovery metadata**

Serve a metadata document under the `bootstrapUrl` path. If `bootstrapUrl` ends in `/bootstrap` or `/user/bootstrap`, that suffix is stripped to form the issuer base.

```text theme={null}
GET https://YOUR_BOOTSTRAP_HOST/.well-known/oauth-authorization-server
```

```json theme={null}
{
  "issuer": "https://YOUR_BOOTSTRAP_HOST",
  "token_endpoint": "https://YOUR_BOOTSTRAP_HOST/oauth/token",
  "device_authorization_endpoint": "https://YOUR_BOOTSTRAP_HOST/oauth/device"
}
```

Every endpoint URL must share the `bootstrapUrl` origin. Metadata that points off-origin is rejected.

**2. Implement the device-code grant**

`POST` to `device_authorization_endpoint` returns:

```json theme={null}
{
  "device_code": "EXAMPLE-DEVICE-CODE-OPAQUE-TO-CLIENT",
  "user_code": "ABCD-EFGH",
  "verification_uri": "https://YOUR_BOOTSTRAP_HOST/activate",
  "verification_uri_complete": "https://YOUR_BOOTSTRAP_HOST/activate?user_code=ABCD-EFGH",
  "interval": 5,
  "expires_in": 600
}
```

`verification_uri` and `verification_uri_complete` must share the `bootstrapUrl` origin; federate behind your own pages rather than returning an upstream provider's URL directly. The app opens the verification URL in the user's browser and shows the user code.

The app polls `token_endpoint` with `grant_type=urn:ietf:params:oauth:grant-type:device_code` and the `device_code`. Return `{"error":"authorization_pending"}` until the user approves, then:

```json theme={null}
{ "access_token": "eyJhbGciOiJSUzI1NiIs...", "expires_in": 3600 }
```

The app limits the polling interval to between 1 and 30 seconds, and the grant times out after 5 minutes. The app limits the token lifetime you return to between 5 minutes and 30 days.

When `inferenceGatewayBaseUrl` shares the `bootstrapUrl` origin, so the same sign-in also serves inference, you may also return a `refresh_token` (optionally with `refresh_token_expires_in` in seconds). As the access token nears expiry during use, Claude Desktop then renews it with an RFC 6749 `grant_type=refresh_token` POST to your `token_endpoint` rather than interrupting the user. The configuration fetch at launch still asks the user to sign in if the access token itself has already expired. Answer `400` with `{"error":"invalid_grant"}` to revoke the refresh token and require a fresh sign-in.

**3. Serve the configuration endpoint**

On `GET <bootstrapUrl>` with a valid bearer, look up the user from the token claims and return their configuration (see [the HTTP contract](#the-http-contract)).

### Request headers (no per-user sign-in)

Use this mode instead of embedding `user:password@` in `bootstrapUrl`, which the app refuses.

Set one or both of these keys, described under [MDM configuration keys](#mdm-configuration-keys):

* `bootstrapHeaders`: a JSON object of headers to send on every bootstrap fetch
* `bootstrapHeadersHelper`: the absolute path of an executable that prints such an object on stdout

When either key is set and `bootstrapOidc` is not, the app treats the headers as sufficient authentication and fetches the configuration without prompting the user to sign in.

If your server answers `401` or `403`, the app discards the cached helper output so the next fetch (the next background check, or a relaunch) re-runs the helper.

* **`401` or `403` at launch**: the app also shows a sign-in prompt. That sign-in succeeds only if your server implements the [device-code grant](#bootstrap-server-as-authorization-server-device-code), so a headers-only server should return `401`/`403` only for a genuinely unusable credential.
* **`401` or `403` on a background check**: the app keeps the running configuration and retries at the next check without prompting.

A signed-in user's bearer token replaces any `Authorization` header you configured. The app reads `bootstrapHeaders` and `bootstrapHeadersHelper` from device management or the local configuration file only, never from the bootstrap response, and header values are masked in the diagnostic report. [Origin pinning](#origin-pinning) applies in this mode exactly as in device-code mode.

## The HTTP contract

### Request

```http theme={null}
GET /user/bootstrap HTTP/1.1
Host: YOUR_BOOTSTRAP_HOST
Authorization: Bearer eyJhbGciOiJSUzI1NiIs...
If-None-Match: "abc123"
```

In request-headers mode the `Authorization` line is whatever your configured headers supply.

The path is whatever you set in `bootstrapUrl`; there is no required path. Redirects are **not** followed: a `3xx` is treated as an error so a same-origin open redirect cannot exfiltrate the bearer. The request times out after 30 seconds.

### Response

Return `200 OK` with `Content-Type: application/json` and a JSON object whose keys are a subset of the [published response schema](#response-schema). Keys use the exact managed-configuration key names. For a device before Claude Desktop 19.28495.0, return the [earlier name](https://claude.com/docs/third-party/claude-desktop/configuration.md#earlier-names-of-six-keys) of a key that has one. The app ignores keys that it doesn't recognize. An [invalid value](#invalid-values-in-a-response) can turn a restriction on.

```json theme={null}
{
  "inferenceProvider": "gateway",
  "inferenceGatewayBaseUrl": "https://llm-gateway.example.corp",
  "inferenceCredentialKind": "interactive",
  "inferenceModels": ["claude-opus-5", "claude-sonnet-5"],
  "managedMcpServers": [{ "name": "internal-tools", "url": "https://mcp.example.corp/sse", "transport": "sse" }],
  "allowedEgressHosts": ["*.example.corp", "pypi.org"],
  "otlpResourceAttributes": { "user.email": "alice@example.corp", "team": "trading" },
  "expiresAt": 1778700000
}
```

| Status | App behavior |
| - | - |
| `200` | Parse and apply. |
| `304` | Re-serve the cached response (the app sends `If-None-Match` when it has one). |
| `401`, `403` | Discard the cached token and prompt the user to sign in again. A `401` on a background refresh keeps the running configuration. When the same sign-in also serves inference, the app treats that `401` as an ended session and asks the user to sign in again; otherwise it retries at the next check without prompting. |
| Other non-2xx, or `3xx` | Fetch error. Falls back to the last good response from this session if one exists; otherwise the app stays in the degraded sign-in state. |

> [!WARNING]
>
> A `200` that is not a JSON object (an empty body, an HTML page from a captive portal or load balancer, or a JSON array) is a parse error. Make sure intermediate proxies do not rewrite the response.

### Response schema

The full set of bootstrap-settable keys is published as a machine-readable JSON Schema, generated from the same source as the [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md) and updated with each release:

* [`/third-party/claude-desktop/schemas/bootstrap-config-v2.schema.json`](https://claude.com/docs/third-party/claude-desktop/schemas/bootstrap-config-v2.schema.json) (recommended): nested response format with a discriminated `inference` object.
* [`/third-party/claude-desktop/schemas/bootstrap-config-v1.schema.json`](https://claude.com/docs/third-party/claude-desktop/schemas/bootstrap-config-v1.schema.json): flat format, with the managed-configuration key names at the top level as in the example above and in the [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md). The app accepts either format. This schema lists `coworkEgressAllowedHosts`, `coworkSessionRetentionDays`, `coworkVmDiskSizeGB`, and `coworkVmIpv6Enabled`, which are [earlier names](https://claude.com/docs/third-party/claude-desktop/configuration.md#earlier-names-of-six-keys). Claude Desktop 19.28495.0 or later accepts the newer names of these four keys too. The other two renamed keys, for endpoint detection and response (EDR), aren't in the bootstrap schemas.

Reference the schema with `"$schema"` in your response template, or with `# yaml-language-server: $schema=…` in YAML, for autocomplete and validation.

Each configuration key in both schemas carries an `x-availableInVersion` annotation naming the first Claude Desktop release that reads it. The app sends its version as `Claude/<version>` in the `User-Agent` header of the bootstrap request, so a server can vary its response by client version if it needs to.

> [!NOTE]
>
> Organization plugins and skills can be delivered over the network by returning `allowedPluginMarketplaces` in the bootstrap response (see [Plugin marketplaces](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md)), or through the filesystem `org-plugins/` directory described in [Deploy plugins from a directory](https://claude.com/docs/third-party/claude-desktop/organization-plugins.md).

A small set of keys, labeled **MDM only** in the [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md), are read from the device only. The app ignores them in your server's response. They include these keys:

* `bootstrapUrl`, `bootstrapOidc`, `bootstrapHeaders`, `bootstrapHeadersHelper`, `bootstrapEnabled`, and `trustBootstrapDelivery`: these keys tell the app which bootstrap server to use, how to sign in to it, and whether to trust it, so the server can't change them.
* `egressProxyUrl` and `egressProxyPacUrl`: the app may need the [network proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#pin-a-proxy-from-managed-configuration) to reach your endpoint in the first place, so these keys are read from device management or the local configuration file only.
* [`deploymentMode`](https://claude.com/docs/third-party/claude-desktop/mdm#restrict-a-device-to-one-deployment-mode): the app reads it from the device only.
* [`disableWslSessions`](https://claude.com/docs/third-party/claude-desktop/configuration#disablewslsessions): the app reads it from an MDM profile only.

The app also ignores loopback hosts (`127.0.0.1`, `localhost`, `[::1]`) in any URL-valued key of a response, regardless of scheme.

`managedMcpServers` entries are not restricted by transport: remote (`http`/`sse`) servers, local `stdio` commands, and the built-in `microsoft365` and `websearch` connectors can all be delivered in the bootstrap response. Because a `stdio` entry names a command that runs on the device, a bootstrap response can start local processes. Entries whose server URL or OAuth authorization-server URL is loopback or non-HTTPS are still dropped, and the desktop log (see [Troubleshooting](#troubleshooting)) records which keys were dropped and why.

### Invalid values in a response

When a key's value is invalid, such as a value of the wrong type, the app can apply a restrictive value in its place. For example, an invalid `isLocalDevMcpEnabled` counts as `false`. A `null` or an empty string counts as unset, not as invalid. To see what the app does with a key's invalid value, find the key's `x-whenUnreadable` annotation in the [response schema](#response-schema):

* **`{"applies": <value>}`**: the app applies that value
* **`{"unusable": true}`**: the app treats the key as set but unusable. For example, an invalid `managedMcpServers` list keeps the tools of plugins' servers blocked.
* **No annotation**: the app treats the key as unset

### Keys that require user consent

Some bootstrap-deliverable values point at local commands and credential files, change where a user signs in, or change where requests are sent. Examples are `inferenceCredentialHelper` and its related keys, `inferenceVertexCredentialsFile`, the AWS profile keys, the inference base URL keys, and connector or marketplace entries that name a local command or helper. The app applies these values only after the user approves them.

When a response delivers such a value for the first time, the app applies none of that response until the user approves it. The app opens an **Apply settings from your organization?** dialog that lists each pending value, and nothing in that response takes effect while the dialog waits. Clicking **Allow** records the approval and applies the whole response. Clicking **Quit**, pressing Esc, or closing the dialog quits the app, and it asks again the next time it opens.

Approval is per delivered value. If the server later changes an approved value, the dialog appears again. For a `managedMcpServers` or `allowedPluginMarketplaces` entry, one approval covers the entry's executable-related fields as a unit.

The desktop log (see [Troubleshooting](#troubleshooting)) names the keys awaiting consent and records the user's decision.

Whether the dialog appears depends on how `bootstrapUrl` reached the device:

* Deployed through machine-scoped device management (`HKLM` policy on Windows, a configuration profile on macOS, `/etc/claude-desktop` on Linux): delivered values are trusted without prompting, because the admin already made a device-level decision.
* Read from a local configuration file, or from user-scope registry policy: the dialog is shown by default.

The [`trustBootstrapDelivery`](https://claude.com/docs/third-party/claude-desktop/configuration#trustbootstrapdelivery) key overrides the default in either direction. The key is accepted from device management or the local configuration file only, never from the bootstrap response itself. When the rest of your configuration is a local file, set the key in that same file next to `bootstrapUrl`. Delivering only this key through device management makes the whole installation managed, and the app then ignores the local file entirely, including its `bootstrapUrl`.

In Claude Desktop 20.10192.0 or later, the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) shows the key as a **Trust bootstrap-delivered settings** menu with **Not set**, **Trust**, and **Ask each user**. Before Claude Desktop 20.10192.0, a profile that you export from the window leaves the key out when you turn the setting off. If you want the app to ask each user on devices where device management sets `bootstrapUrl`, select **Ask each user** and export the profile again.

The app asks for consent only for values that a bootstrap response delivers. The same keys delivered through device management apply without prompting. Versions that predate a key's availability ignore that key in a bootstrap response (the [configuration changelog](https://claude.com/docs/third-party/claude-desktop/configuration-changelog.md) records when each key became available), so a response can safely carry keys ahead of a fleet upgrade.

### Caching and `expiresAt`

| Field | Type | Description |
| - | - | - |
| `$schemaVersion` | `integer` | Wire-format marker: `2` for the nested format (bootstrap-config-v2, what the app's own JSON export writes), `1` for the flat format (bootstrap-config-v1). Optional: the client infers the format from the document shape; set it to state the format explicitly. |
| `expiresAt` | `number` | Unix epoch (seconds or milliseconds) after which the client should re-fetch this document. Optional; when absent the client uses its default refresh interval. |

> [accordion] \$schemaVersion details
>
> If you leave it out, the client infers the version from the document shape: 2 if any cluster key is present, otherwise 1.

> [accordion] expiresAt details
>
> If you leave it out, the app caches the response for 1 hour. A number ≥ 10¹² is read as Unix epoch **milliseconds**, and a smaller number as **seconds**.
>
> A failed re-fetch keeps the last good response from the current session and retries. The app only enters the degraded state when there has never been a usable response this session.

### Origin pinning

When no `bootstrapOidc` is set (device-code or request-headers mode), `inferenceGatewayBaseUrl`, `inferenceVertexBaseUrl`, `inferenceBedrockBaseUrl`, and `inferenceFoundryBaseUrl` must share the `bootstrapUrl` origin, or the app ignores the key. Origin pinning covers only these keys. A response can still choose the inference provider, the account that receives requests, and MCP servers on other hosts, so [protect your bootstrap server](#server-responsibilities) in every mode.

When you supply `bootstrapOidc`, your bootstrap server and gateway are independent hosts you control, so origin pinning is disabled and the response can name any HTTPS host. In this mode the bootstrap server's integrity is the only control on where inference traffic is sent.

## Availability

Run the endpoint across multiple replicas or regions behind a load balancer. Do not rely on response caching for availability, because responses are per-user and carry credentials. If your configuration data lives in a database, a read replica of that store improves availability without caching responses.

The app holds the full response **in memory** and doesn't save it for the next launch, but [files that the app writes for crash reporting](https://claude.com/docs/third-party/claude-desktop/data-storage.md#crash-files) can hold values from the response. If your bootstrap server is unreachable, users see the following:

* **When Claude Desktop launches**: the user stays in the degraded sign-in state until the server recovers. On Claude Desktop 3.6556.1 or later, the tasks, Code sessions, projects, and scheduled tasks already on the device stay listed during that time. On those versions, what scheduled tasks do depends on the device's own configuration:
  * **It sets no complete connection to your inference provider**: the tasks don't run until the app gets its configuration from your server, and then each task that missed a run runs once
  * **It sets a complete connection**: due tasks run with that connection, without the connectors, restrictions, and other settings that only your server sends. To keep a restriction on these runs, set it in the device's configuration too. Claude Desktop 20.12914.0 or later first waits for three failed tries to reach your server, about two minutes. Earlier versions don't wait
* **While Claude Desktop is running**: the app keeps the in-memory response and retries, so the outage doesn't disrupt active users until they relaunch.

### Settings that a device keeps between launches

Each device keeps a small record from the last response it applied, and applies the settings in that record at the next launch until the app applies a new response. Signing out of Claude Desktop deletes the record. It holds only these values, when the response sets them:

* `deploymentOrganizationUuid` and `deploymentDisplayName`
* `disableEssentialTelemetry`, `disableNonessentialTelemetry`, `disableDeploymentModeChooser`, `microsoftAuthBroker`, `modelCatalogUrl`, and `quickEntryDefaultShortcut`
* Some restrictions that the response turns on, such as `isLocalDevMcpEnabled` set to `false`
* On Claude Desktop 7.37095.0 or later, [`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) set to `true`. Updates then stay blocked at each launch, with no time limit, until the app gets a usable response from your server at a launch, and that response leaves out the key or sets the key to `false`. The block ends at that launch or at the next launch. A `401`, a `5xx`, or a response to a request with nobody signed in doesn't end it, but signing out does.
* In Claude Desktop 19.28495.1 or later, a mark that the response leaves Claude's virtual machine unused, as `desktopHome` set to `off` does. At the next launch, the app then neither downloads nor starts the virtual machine until it applies a response from your server.

The record holds no credentials, inference provider settings, MCP servers, or other lists, such as the folders the app may use. It also doesn't hold whether the Claude and Code tabs are available.

### App updates before the first response

On macOS and Windows, where machine-wide device management sets `bootstrapUrl` to a server of your own, Claude Desktop checks for updates only after the app has applied a response from that server in that OS user account. Signing out doesn't stop the checks.

At the first launch in each OS user account, and after you point `bootstrapUrl` at another host, the app gets no update until it applies a response, which takes a sign-in where your server asks for one. Until then, **Check for Updates…** shows a message that begins "Your organization’s settings haven’t loaded yet". If users can't sign in with the version that they have, distribute a newer version through your MDM.

### When configuration changes take effect

When a background re-check returns changed values and a second check about 30 seconds later returns the same values, the change takes effect in one of these ways:

* **Without a restart**: a few settings, such as the banner, the display name, the token limit, `relaunchEnforcementHours`, and `configRecheckIntervalMinutes`. In Claude Desktop 20.3155.0 or later, the [egress allowlist](https://claude.com/docs/third-party/claude-desktop/web-tools.md#changes-to-the-egress-allowlist) is one of them. In Claude Desktop 20.10192.0 or later, a change to [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) also needs no restart, and neither does turning on `artifactsEnabled`, `artifactsDesignEnabled`, or `artifactsSlidesEnabled`. In Claude Desktop 20.12914.0 or later, these changes also need no restart: a change to `inferenceModels`, setting `artifactsDesignEnabled` or `artifactsSlidesEnabled` to `false`, and adding a folder to `allowedWorkspaceFolders` without `isDefaultSelected` and without the `mode` `ro`. Making a folder writable, or removing `allowedWorkspaceFolders`, needs no restart either. If the response also changes a setting that needs a restart, a feature that you turn on, a changed model list, and changes to the folders wait for that restart.
* **At once, and with a restart**: in Claude Desktop 20.12914.0 or later, removing a folder from `allowedWorkspaceFolders`, making a folder read-only, or setting the key for the first time starts to apply before the restart, and can interrupt running sessions. The app still asks for the restart, because running work can keep its access until then
* **After a restart**: every other setting, including inference credentials, MCP servers, and, before Claude Desktop 20.12914.0, the model list. The app prompts the user to restart. In Claude Desktop 1.40609.0 and later, the user can keep working for [`relaunchEnforcementHours`](https://claude.com/docs/third-party/claude-desktop/configuration#relaunchenforcementhours), 24 hours by default. After that window the app blocks further use until it restarts, and it relaunches on its own after two minutes with no keyboard or pointer input and no Claude task running. In Claude Desktop 20.12914.0 or later, this relaunch also waits, for up to six hours, for a command that runs in the foreground of a Terminal tab, an upload, unsaved work in an artifact, and an import or export. On a Mac, it can wait up to six more hours for a locked keychain. Time in which the device sleeps doesn't count. The changed settings wait as long. To have the app wait for none of these, set `relaunchEnforcementHours` to `0`, which leaves users no time to finish.

Return `relaunchEnforcementHours` in the bootstrap response to change the window, and `configRecheckIntervalMinutes` to change how often running apps check for a new response. If a device's profile sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence), the app can take these keys from the profile alone and ignore the response's values.

In the nested response format ([`bootstrap-config-v2`](#response-schema)) the two timing keys are under `lifecycle`, as `lifecycle.relaunchEnforcementHours` and `lifecycle.configRecheckIntervalMinutes`. Releases before 1.46388.1 read the window from `bootstrap.relaunchEnforcementHours` and do not read the `lifecycle` path, so move the value when your fleet updates (the flat-format key name is unchanged).

### Rotate an inference credential

When rotating an inference credential, keep the previous credential valid until your fleet has relaunched.

* **Devices that are running**: allow at least one re-check interval plus the relaunch window. With the defaults, that is `configRecheckIntervalMinutes` (10 minutes) plus `relaunchEnforcementHours` (24 hours), so about a day. In Claude Desktop 20.12914.0 or later, the relaunch can also wait for [unfinished work or a locked keychain](#when-configuration-changes-take-effect), so keep the previous credential valid for about three days.
* **Devices that are off**: keep the previous credential valid until their next launch.

## MDM configuration keys

[Entry labels](https://claude.com/docs/third-party/claude-desktop/configuration.md#entry-labels) says what each label means.

### `bootstrapEnabled`

booleanDefault: true

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.10628.0

**Use bootstrap config.** Fetch and apply settings from the bootstrap config URL at launch. Turn off to keep the URL saved but skip the fetch.

***

### `bootstrapUrl`

string

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.10628.0

**Bootstrap config URL.** HTTPS endpoint that returns a per-user JSON config overlay. Values from the response override local settings and become read-only.

***

### `bootstrapOidc`

object

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.10628.0

**Bootstrap OIDC parameters.** Your organization’s OpenID Connect identity provider. The user’s token from a browser sign-in is sent as Bearer to the bootstrap server.

> [accordion] More detail
>
> When unset, the bootstrap sign-in uses a device code on the bootstrap server's own origin.
>
> In an MDM profile, write this key as one JSON string. Separate values such as `bootstrapOidc.clientId` do not work: the app silently uses the device-code sign-in instead.

> [accordion] Child attributes (8)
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
> **scopes** `string`
>
> Space-separated; the token’s audience must match what your bootstrap server validates.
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

***

### `bootstrapHeaders`

object: name → value

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.32885.1

**Bootstrap request headers.** HTTP headers sent on every bootstrap config fetch. Use this instead of embedding user:pass@ in the URL.

> [accordion] More detail
>
> If `bootstrapOidc` is unset, the app treats these headers as sufficient authentication and requires no per-user sign-in for the bootstrap fetch.
>
> These headers, and those of `bootstrapHeadersHelper`, also go to a plugin marketplace on this server's own origin, if its `allowedPluginMarketplaces` entry sets `credentialKind: "inferenceCredential"`.
>
> Header values are masked in diagnostics and telemetry.

***

### `bootstrapHeadersHelper`

string

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.32885.1

**Bootstrap headers helper script.** Absolute path to an executable that prints a JSON object of bootstrap request headers. Merged over the static headers; the helper wins.

> [accordion] More detail
>
> Example output: `{"Authorization": "Bearer …"}`. The app runs the helper script with no arguments and reuses its output for a few minutes.
>
> If `bootstrapOidc` is unset, the app treats these headers as sufficient authentication and requires no per-user sign-in for the bootstrap fetch. If a per-user sign-in also runs, its token takes priority for the `Authorization` header.

***

### `trustBootstrapDelivery`

boolean

MDM only (You can set the key only in an MDM profile or the local configuration file. Claude Desktop ignores it in a bootstrap server's response. Where a key's description says MDM profile only, you cannot set the key in the local configuration file either.)

Since 1.26832.0

**Trust bootstrap-delivered settings.** Skip the consent prompt for what the bootstrap server delivers. Unset: skipped only if machine-wide device management set its URL.

> [accordion] More detail
>
> The prompt covers settings such as sign-in addresses, inference endpoints, helper scripts, and connectors.
>
> If a machine-wide device management profile sets `bootstrapUrl`, users are asked only if this key is `false`.

***

No `inferenceProvider` is needed in the MDM profile when using bootstrap; the response supplies it.

## Troubleshooting

| Symptom | Likely cause |
| - | - |
| Identity provider shows `AADSTS900144` (Entra) or `invalid_request: scope` | `bootstrapOidc.scopes` is empty. It is required. |
| Server logs `unexpected "iss"` or `unexpected "aud"` for a valid Entra token | The app registration's accepted-token-version is at its default. Set it to `2` in the Manifest, or accept both v1 (`sts.windows.net` / `api://CLIENT_ID`) and v2 forms in your server. |
| Sign-in succeeds in the browser but the app immediately re-prompts | Your server returned `401` or `403`. For `401`, check the `aud` match: the requested scope must produce a token whose audience your server validates. For `403`, the user authenticated but is not in the entitled group or role. |
| Entra returns `AADSTS500011` ("resource principal not found") | The app registration has no Application ID URI. Set one under **Expose an API**. |
| Silent refresh fails after \~1 hour with `AADSTS90009` | `scopes` uses the `api://CLIENT_ID/.default` form. Use the bare-GUID `CLIENT_ID/.default` form. |
| Some keys you returned are not applied | They failed schema validation, are structurally excluded, or were dropped by origin pinning. If the app instead shows an **Apply settings from your organization?** dialog, the whole response is waiting for [user consent](#keys-that-require-user-consent) and none of it has been applied yet. The desktop log (`~/Library/Logs/Claude-3p/main.log` on macOS, `%LOCALAPPDATA%\Claude-3p\logs\main.log` on Windows, `~/.config/Claude-3p/logs/main.log` on Linux) records which keys were dropped and why. |
| Browser opens to your identity provider's device page instead of yours | In device-code mode, `verification_uri` must share the `bootstrapUrl` origin. Federate behind your own page. |
| Changes on your server don't reach running apps, which show no restart prompt | A running app acts on a changed response once two [background re-checks](#how-it-works) in a row return the same values. A response that differs only in `expiresAt` counts as unchanged. If your server returns a different response to every request, for example a new credential each time, a running app applies none of the changes until it relaunches, and `main.log` records `served configuration changed again before it was confirmed`. |
