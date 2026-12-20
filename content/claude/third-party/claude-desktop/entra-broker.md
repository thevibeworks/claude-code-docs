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

# Sign in through the OS identity broker

> Use the operating system's native Microsoft Entra sign-in broker so Claude Desktop on 3P satisfies device-based Conditional Access policies

Claude Desktop on 3P can run a Microsoft Entra ID sign-in through the operating system's native identity broker instead of a browser or device code. For the features that can use the broker and how to turn it on for each, see [Where the broker is used](#where-the-broker-is-used).

## What the broker is

The OS identity broker is the operating system's built-in Microsoft sign-in component. On Windows it is Web Account Manager (WAM), which ships with Windows 10 and later. On macOS it is provided by the Intune Company Portal app together with the Microsoft Enterprise SSO plug-in. When Claude Desktop signs in through the broker, the operating system shows its own account picker, the user selects or signs in to a work account, and the broker issues the token. Nothing opens in a web browser, and the app never handles the user's password.

## Where the broker is used

| Feature | How to enable it | Page |
| - | - | - |
| Microsoft Foundry inference provider | Set `inferenceFoundryAuthFlow` to `broker` | [Microsoft Foundry](https://claude.com/docs/third-party/claude-desktop/foundry.md#in-app-entra-id-sign-in) |
| LLM gateway single sign-on | Set `inferenceGatewayOidcAuthFlow` to `broker` | [LLM gateway single sign-on](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#single-sign-on-configuration-keys) |
| Workforce Identity sign-in for Google Cloud's Agent Platform | Set `inferenceVertexWorkforceAuthFlow` to `broker` | [Google Cloud's Agent Platform](https://claude.com/docs/third-party/claude-desktop/vertex.md#in-app-workforce-identity-sign-in) |
| Amazon Bedrock identity provider sign-in (through a proxy) | Set `inferenceIdpAuthFlow` to `broker` | [Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/bedrock.md#sign-in-with-your-identity-provider) |
| Managed MCP server | Set `authFlow` to `broker` in the entry's `oauth` object | [OAuth sign-in](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md#oauth-sign-in) |

For the gateway, Amazon Bedrock, and Workforce Identity flows, the broker is available only when your identity provider is Microsoft Entra ID: the `issuer` in `inferenceGatewayOidc`, `inferenceIdpOidc`, or `inferenceVertexWorkforceOidc` must have the form `https://login.microsoftonline.com/TENANT_ID/v2.0`. For a managed MCP server, the `oauth` object must also set `tenantId`, `clientId`, and `scope`. For a GCC High or DoD tenant, see [GCC High and DoD tenants](#gcc-high-and-dod-tenants).

The local [Microsoft 365 connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#how-users-sign-in) also uses the OS broker for its own Entra sign-in.

## Register the Entra ID application

Make these changes in the Entra ID app registration that the feature signs in against, in addition to any API permissions that the feature needs.

**1. Allow public client flows**

Under **Authentication**, set **Allow public client flows** to **Yes**. The control is on the **Settings** tab under **Web and SPA settings** (on older versions of the portal, under **Advanced settings**). Brokered token requests carry no client secret, so Entra ID needs this setting.

**2. Add the redirect URIs**

Under **Authentication**, add the broker redirect URI for each platform you deploy to under the **Mobile and desktop applications** platform:

* **Windows**: `ms-appx-web://Microsoft.AAD.BrokerPlugin/APPLICATION_CLIENT_ID`. Replace `APPLICATION_CLIENT_ID` with the registration's own Application (client) ID.
* **macOS**: the fixed string `msauth.com.anthropic.claudefordesktop://auth`

## Prepare devices

On Windows, WAM is built into the operating system. The device must be Entra joined, Entra hybrid joined, or Entra registered so the broker has a work account to present. For Conditional Access policies that require a compliant device, the device must also be marked compliant in Intune (or hybrid joined) as your policy requires.

On macOS, the broker is provided by Intune Company Portal. Each device needs:

* Intune Company Portal installed.
* An Extensible SSO configuration profile of type Redirect, pointed at the Microsoft Enterprise SSO plug-in, deployed through your MDM. The broker is unavailable without it.
* Enrollment in an MDM and registration in Entra ID. For Conditional Access policies that require a compliant device, the device must also be marked compliant in Intune as your policy requires. For MDMs other than Intune, use the partner device-compliance integration that reports compliance to Intune and Entra.

## Platform support

Brokered sign-in is available on Windows and macOS. Linux has no OS identity broker.

What happens on Linux, or on a Windows or macOS device where the broker is unavailable, depends on the feature. For the inference sign-in flows (Foundry, gateway, Amazon Bedrock, and Workforce Identity), the app by default shows an error that names the browser flow as the alternative rather than falling back to a browser or device-code flow. Managed MCP servers and the local [Microsoft 365 connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#how-users-sign-in) fall back to the system browser instead. To make the local Microsoft 365 connector's sign-in fail rather than fall back, set [`microsoftAuthBroker`](https://claude.com/docs/third-party/claude-desktop/configuration#microsoftauthbroker) to `required` (Claude Desktop 1.49585.0 or later).

### Turn on the browser fallback

If your sign-in uses `inferenceGatewayOidc` or `inferenceIdpOidc`, you can let the app fall back to the browser when the broker is missing, reports a fault, or can't use your `issuer`. Add `"browserFallback": true`, unquoted, to that key's JSON object, and keep the sign-in flow set to `broker`.

The browser doesn't open if the user cancels the brokered sign-in, lets it time out, or is offline. Foundry and Workforce Identity sign-in have no fallback.

Check the following before you turn on the fallback:

* **Broker test**: test brokered sign-in with the fallback off first, because a sign-in that falls back hides a broker fault.
* **App version**: the fallback requires Claude Desktop 19.28495.1 or later. An earlier version ignores `browserFallback` and uses only the broker.
* **Redirect URIs**: under **Mobile and desktop applications**, register the [broker's redirect URIs](#register-the-entra-id-application) and `http://127.0.0.1/callback`. With `http://127.0.0.1/callback` registered, Entra ID accepts a browser sign-in for that registration on any device, so leave the fallback off if you rely on brokered sign-in alone.
* **Conditional Access**: your policies also apply in the browser. If a policy requires a compliant or managed device, the default browser must be [integrated with device identity](#why-use-the-broker). If a policy requires token protection, leave the fallback off.
* **Refresh token**: the browser sign-in can ask for `offline_access`, which the broker never does, so grant consent for that scope if your tenant requires it. After a fallback, the app stores any refresh token that Entra ID returns. If your organization allows only the broker to hold refresh tokens, leave the fallback off.

## GCC High and DoD tenants

Brokered sign-in for Microsoft Foundry, gateway, Amazon Bedrock, Workforce Identity, and managed MCP servers works with commercial and Microsoft 365 GCC tenants only. For these features, Claude Desktop asks the broker to sign in at `login.microsoftonline.com`. GCC High and DoD tenants sign in at `login.microsoftonline.us`. This limit doesn't apply to the local [Microsoft 365 connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md#set-up-the-local-connector), which signs in at the host that its `azureCloud` setting selects.

For a GCC High or DoD tenant, set up the following features to sign in through the system browser:

* **Managed MCP server**: in the entry's [`oauth` object](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in#oauth-fields), set `authorizationServer` to `["https://login.microsoftonline.us/TENANT_ID/v2.0"]` alongside `clientId` and `scope`. Leave `tenantId` and `authFlow` unset. Register the [loopback redirect URI](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md#oauth-sign-in). If sign-in fails with Microsoft Entra error `AADSTS9010010`, see [Omit the resource parameter](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md#omit-the-resource-parameter).
* **Gateway, Amazon Bedrock, and Workforce Identity**: set the `issuer` in `inferenceGatewayOidc`, `inferenceIdpOidc`, or `inferenceVertexWorkforceOidc` to `https://login.microsoftonline.us/TENANT_ID/v2.0`. Set `inferenceGatewayOidcAuthFlow`, `inferenceIdpAuthFlow`, or `inferenceVertexWorkforceAuthFlow` to `browser`, or leave the key unset. Register the redirect URI `http://127.0.0.1/callback`.

If your Conditional Access policy requires a compliant or managed device, browser sign-in satisfies it only when the browser is [integrated with device identity](#why-use-the-broker).

For Microsoft Foundry, the device-code and browser flows also sign in at `login.microsoftonline.com`, so a different sign-in flow doesn't change the host.

## Why use the broker

The broker is the most reliable sign-in flow for Microsoft Entra Conditional Access policies that require a compliant or managed device, or that require token protection, because it always carries the device identity claim those policies evaluate.

* **Device-code sign-in**: never carries that claim
* **Browser sign-in**: carries it only when the browser itself is integrated with device identity (for example, Microsoft Edge signed in with the work account on an Entra-joined Windows device, or a macOS browser with Microsoft's Enterprise SSO integration deployed)
* **The broker**: satisfies these policies on any supported device without relying on browser configuration

The broker also removes the need for a `localhost` or `127.0.0.1` loopback redirect on the device, which some network policies block, and it is not affected by Conditional Access policies that block the device-code authentication flow.

## Token storage

The operating system's broker holds the credential and renews it silently from the device's primary refresh token. The app stores only a reference to the signed-in account, not a refresh token, unless the sign-in [falls back to the browser](#turn-on-the-browser-fallback). When the broker can no longer renew silently (for example, the device falls out of compliance or the user's sessions are revoked in Entra), the app prompts the user to sign in again.

Claude Code in the terminal doesn't use the broker. If you [allow it to sign in with the browser instead](#allow-browser-sign-in-where-your-gateway-uses-the-entra-broker), Claude Code can store a refresh token on the computer.

## Allow browser sign-in where your gateway uses the Entra broker

Claude Code in the terminal can't use the OS identity broker. If you [manage Claude Code in the terminal from the Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md) and your connection's sign-in flow is `broker`, you can turn on a switch so that Claude Code signs in with the browser instead, while Claude Desktop still uses the broker. What the switch changes depends on the sign-in:

| Sign-in | While the switch is off | After you turn on the switch |
| :- | :- | :- |
| A gateway or an [Amazon Bedrock proxy](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#prepare-your-gateway) | Claude Code can't use the gateway or proxy. After a developer signs in to your organization, Claude Code doesn't start unless the developer's computer sets a provider itself | The next time a signed-in developer starts Claude Code, your gateway or proxy replaces their own provider settings and `apiKeyHelper`. Claude Code refuses each prompt until the developer approves the gateway's address and signs in with `/login` |
| [In-app Workforce Identity](https://claude.com/docs/third-party/claude-desktop/vertex.md#in-app-workforce-identity-sign-in) or [in-app Entra ID](https://claude.com/docs/third-party/claude-desktop/foundry.md#in-app-entra-id-sign-in) sign-in | Claude Code uses your connection, and the developer's own Google Cloud or Azure credentials sign model requests | In Claude Code 2.1.345 or later, Claude Code refuses each prompt until the developer signs in with `/login`, and the developer's own credentials don't sign model requests. A computer whose managed settings set a cloud credential [keeps that credential](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#managed-settings-that-conflict-with-the-console). See [Prepare in-app sign-in to your cloud provider](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#prepare-in-app-sign-in-to-your-cloud-provider) for what else changes |

With a gateway or an Amazon Bedrock proxy, the browser sign-in stays on the developer's computer, with a refresh token if Entra returns one. On Linux and Windows, the sign-in is in the unencrypted file `.credentials.json`. Some Windows computers use Windows Credential Manager instead. For how Claude Code stores an in-app sign-in, see [Where data goes](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#where-data-goes).

**1. Add the redirect URI**

In the Entra app registration whose client ID is on your **Connection** page, add `http://127.0.0.1/gateway-sign-in/callback` under **Mobile and desktop applications**. If your **Redirect host** is `localhost`, add the `localhost` form. If the portal refuses the address, add it in the app manifest as a redirect URI for a public client (mobile and desktop).

**2. Check consent and Conditional Access**

If your tenant requires it, grant consent for `offline_access`. If your Conditional Access policies check the device, set up developers' browsers to identify the device, as described in [Why use the broker](#why-use-the-broker). A browser can't meet a policy that requires token protection.

**3. Turn on both switches**

Go to **Organization settings > Products > Claude Code**, and turn on the **Allow sign-in from Claude Code in terminals and IDEs** switch. Then turn on the **Allow Claude Code to sign in with the browser instead of the Entra broker** switch, which appears when the first switch is on, and click **Save changes**. To test with one group first, if your organization has a parent organization, turn on both switches in the **Claude Code** section of that group's policy instead.

To store no refresh token, change these fields on the **Connection** page. Developers then sign in again each time the token expires.

* **A gateway or an Amazon Bedrock proxy**: fill in **Scopes** without `offline_access`. If **Bearer token** is **Access token**, also turn off **Append offline\_access**. **Scopes** also applies to Claude Desktop.
* **In-app Workforce Identity sign-in**: turn on **Omit offline\_access**. If you filled in **Scopes**, leave out `offline_access`. **Scopes** also applies to Claude Desktop. While the sign-in flow is `broker`, **Omit offline\_access** doesn't change Claude Desktop's sign-in.
* **In-app Entra ID sign-in**: no field changes this. The scopes are fixed and include `offline_access`, so Claude Code stores the refresh token that Entra returns.

If you turn the browser sign-in switch off, the table's **While the switch is off** column applies again the next time each developer starts Claude Code. Turning the switch off revokes nothing, and the stored sign-in stays on the computer. To delete the stored sign-in, the developer runs `claude auth logout` in their terminal. To stop the stored refresh tokens from working, revoke the developers' sessions in Entra. Revoking the sessions also ends the developers' other Microsoft sign-ins, and Claude Desktop asks the developers to sign in again.

## Troubleshoot

Find the error that the sign-in shows.

### `AADSTS7000218`

**Allow public client flows** is set to No on the app registration. Set it to **Yes** under **Authentication**.

### `AADSTS50011` or `AADSTS900971`

The platform's broker redirect URI is missing from the app registration or does not exactly match the value under [Register the Entra ID application](#register-the-entra-id-application). Add or correct it under **Authentication → Mobile and desktop applications**.

### The OS identity broker is unavailable

The device does not meet the requirements under [Prepare devices](#prepare-devices). On macOS, confirm Company Portal is installed and the Enterprise SSO configuration profile is deployed. On Windows, confirm the device is Entra joined or registered.

### Find the broker logs

The broker writes its own diagnostic log outside the app:

* **Windows**: WAM events appear in Event Viewer under **Applications and Services Logs → Microsoft → Windows → AAD → Operational**
* **macOS**: Company Portal writes to the unified log. View it with `log show --predicate 'subsystem == "com.microsoft.CompanyPortalMac"' --last 1h` in Terminal.

The app's own log records when a brokered sign-in was attempted and the error it returned; see [User identity and local data](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) for the log location.
