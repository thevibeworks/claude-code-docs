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

# Deploy Claude Desktop on 3P with Microsoft Foundry

> Set up Microsoft Foundry, choose an authentication path for your organization, and configure Claude Desktop on 3P to use Claude models on Microsoft Foundry

This page is for IT administrators who deploy Claude Desktop on 3P with Microsoft Foundry. If you only need the list of configuration keys, skip to [Configuration keys](#configuration-keys).

> [!NOTE]
>
> Microsoft Foundry offers Claude models in two hosting options, Hosted on Azure and Hosted on Anthropic, and you choose one when you configure the model deployment in Microsoft Foundry. Under both options, Anthropic operates the Claude models and handles conversation data as an independent processor for Microsoft. Your use of Claude through Microsoft Foundry is subject to Anthropic's data use terms.
>
> * Deployments hosted on Azure run inference in an Anthropic-operated service on Azure infrastructure, not in your Azure tenant. For deployments hosted on Azure, Anthropic processes prompts and completions on Azure infrastructure and stores retained content there. Retained content includes content flagged by Anthropic's safety systems for Anthropic to review. Operational data that contains no prompts or completions is stored on Anthropic's systems outside Azure. Examples include safety classifier scores, identifiers, and usage and billing data.
> * Deployments hosted on Anthropic send prompts and completions to Anthropic's own infrastructure for inference.
>
> See [hosting options for Claude in Microsoft Foundry](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options) for details.

## Choose an authentication approach

| Scenario | Use | Per-user identity | Notes |
| - | - | - | - |
| Proof of concept, single team | [API key](#api-key) (`inferenceFoundryApiKey`) | No (shared key) | A long-lived secret distributed in the managed profile. Simplest to start. |
| Broad rollout with per-user identity | [In-app Entra ID sign-in](#in-app-entra-id-sign-in) (`inferenceFoundryTenantId`, `inferenceFoundryClientId`, `inferenceFoundryAuthFlow`) | Yes | Users sign in with their Entra ID account inside the app, through a device code, the system browser, or the OS identity broker. |
| Your organization already has tooling that obtains a Microsoft Foundry credential | [Credential helper](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencecredentialhelper) (`inferenceCredentialHelper`) | Depends on what the helper obtains | An executable that prints the credential to stdout at runtime. |

## Set up Azure

Complete these steps once per Azure subscription. You need permission to create resources and, for in-app sign-in, to register an application in Microsoft Entra ID.

**1. Create a Microsoft Foundry resource**

In the Azure portal, create a Microsoft Foundry resource in your subscription. Record the **resource name**; the app constructs the endpoint as `<resource-name>.services.ai.azure.com`. If the app should reach Microsoft Foundry through a gateway or proxy you operate instead, see [Route requests through a gateway](#route-requests-through-a-gateway). The resource name is still required in that case.

**2. Deploy the Claude models**

In the Microsoft Foundry portal for your resource, deploy the Claude models you intend to serve. Record each **deployment name**; you will list these in `inferenceModels`.

**3. Obtain an API key (API-key approach only)**

If you chose the API-key approach, go to **Build > Models** in the Microsoft Foundry portal, with the **New Foundry** toggle on. Open your Claude deployment, and copy the **Key** from the **Details** tab. You will place the key in the managed configuration in [Configure the app](#configure-the-app).

**4. Register an Entra ID application (in-app sign-in only)**

If you chose in-app Entra ID sign-in, register an application in the [Microsoft Entra admin center](https://entra.microsoft.com) under **Identity → Applications → App registrations → New registration**. On the registration:

* Under **API permissions**, select **Add a permission**, find **Azure Cognitive Services** in the API picker, and add the **Delegated** permission **user\_impersonation** so the issued token is accepted by your Microsoft Foundry resource. (The app requests this permission as the scope `https://cognitiveservices.azure.com/.default`.) All three sign-in flows need it. After adding the permission, select **Grant admin consent**; in tenants that disable user consent, sign-in fails with error code `AADSTS65001` until consent is granted.
* Under **Authentication**, complete the setup for the sign-in flow you plan to use (see [In-app Entra ID sign-in](#in-app-entra-id-sign-in) for how the flows differ):
  * For the device-code flow (the default), enable **Allow public client flows**. Entra ID rejects device-code sign-in without it.
  * For the browser flow (`inferenceFoundryAuthFlow` set to `browser`), select **Add a platform → Mobile and desktop applications** and add the redirect URI `http://127.0.0.1/callback`. Use the literal address `127.0.0.1`, not `localhost`: Entra ID matches the scheme, host, and path exactly and ignores only the port. The browser flow completes sign-in without **Allow public client flows**. Conditional Access policies that block the device-code authentication flow do not apply to the browser flow.
  * For the broker flow (`inferenceFoundryAuthFlow` set to `broker`), enable **Allow public client flows** and add the platform's broker redirect URI under **Mobile and desktop applications**. See [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application) on the OS identity broker page for the redirect URI values and why the public-client setting is required.

Record the **Directory (tenant) ID** and **Application (client) ID**.

Grant the users or groups who will sign in a role on the Microsoft Foundry resource that permits inference (for example, **Cognitive Services User**).

## Prepare devices

### API key

No per-device preparation is required. Place the resource's API key in the managed configuration as `inferenceFoundryApiKey`.

### In-app Entra ID sign-in

Distribute `inferenceFoundryTenantId` and `inferenceFoundryClientId` in the managed configuration. To use the browser or broker flow instead of the default device-code flow, also set `inferenceFoundryAuthFlow` to `browser` or `broker`.

The device-code and browser flows need no per-device preparation. The broker flow signs in through the operating system's native Microsoft identity broker, so each device must meet the platform requirements on the [OS identity broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#prepare-devices) page.

When the tenant and client IDs are set and `inferenceCredentialKind` is `interactive`, the app shows a **Sign in with Microsoft** page at first launch. Clicking the button starts a sign-in against `login.microsoftonline.com`; what the user sees depends on `inferenceFoundryAuthFlow`:

* **Device code** (the key is unset or `device-code`): the app displays a short verification code and opens the Microsoft sign-in page in the default browser, where the user enters the code and approves access.
* **Browser** (the key is `browser`): the app opens the Microsoft sign-in page in the default browser, where the user signs in and approves access. The browser shows a confirmation page and the user switches back to the app; there is no code to enter.
* **Broker** (the key is `broker`): the app opens the operating system's native Microsoft account picker, where the user selects or signs in to a work account. The dialog closes and the app closes the sign-in page; nothing opens in the browser. Because the broker issues the token, sign-in satisfies Conditional Access policies that require a compliant or managed device or token protection, which the other two flows cannot satisfy on their own. See [Sign in through the OS identity broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md) for what the broker is and when to choose it.

For where the app stores the credential, see [Entra ID token storage and renewal](#entra-id-token-storage-and-renewal).

> [!NOTE]
>
> If you manage this configuration from the Enterprise Admin Console, and developers sign in to your organization from Claude Code in the terminal, Claude Code 2.1.345 and later also signs developers in with Entra ID, unless `inferenceFoundryAuthFlow` is `broker` and you haven't [allowed browser sign-in](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#allow-browser-sign-in-where-your-gateway-uses-the-entra-broker). Where Claude Code signs developers in, their own Azure credentials and Microsoft Foundry keys don't sign model requests. See [Prepare in-app sign-in to your cloud provider](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#prepare-in-app-sign-in-to-your-cloud-provider) before developers update.

`inferenceFoundryTenantId`, `inferenceFoundryClientId`, and `inferenceFoundryAuthFlow` can be set through the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#choose-how-users-authenticate-to-your-provider), an MDM profile, or a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md). When a bootstrap server delivers `inferenceFoundryResource`, `inferenceFoundryTenantId`, or `inferenceFoundryClientId`, these keys are among the [keys that require user consent](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#keys-that-require-user-consent), so users may see a one-time approval dialog depending on how `bootstrapUrl` reached the device.

#### Allow network egress

The sign-in flow reaches `login.microsoftonline.com` in addition to your Microsoft Foundry endpoint. Both hosts are included automatically in the **Egress** section of the in-app configuration window when `inferenceFoundryResource` and `inferenceFoundryTenantId` are set. When you [route requests through a gateway](#route-requests-through-a-gateway), the gateway's host replaces the resource host in the **Egress** section.

## Configure the app

1. On an evaluation device, open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**).
2. In the **Connection** section, set **Inference provider** to **Foundry**.
3. In the **Foundry credentials** card, fill in the [connection fields](#connection-fields).
4. Under **Models**, add at least one **Model list** entry using the Microsoft Foundry deployment name.
5. Click **Export** to produce a `.mobileconfig` (macOS) or `.reg` (Windows) file, and [deploy the file with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md).

### Connection fields

Enter the values for the authentication approach that you chose:

| Field | API key | In-app Entra ID sign-in |
| - | - | - |
| Credential kind | **Static API key** | **Interactive sign-in** |
| Azure AI Foundry resource name | `your-foundry-resource` | `your-foundry-resource` |
| Azure AI Foundry API key | your resource key | *field hidden* |
| Entra ID tenant ID | *field hidden* | `00000000-0000-0000-0000-000000000000` |
| Entra ID client ID | *field hidden* | `11111111-1111-1111-1111-111111111111` |
| Entra ID sign-in flow | *field hidden* | `browser` or `broker`, or leave empty for the default device-code flow |
| Azure AI Foundry base URL | *optional*, see [Route requests through a gateway](#route-requests-through-a-gateway) | *optional* |

For a [credential helper](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencecredentialhelper), set **Credential kind** to **Helper script**.

### Configuration keys

Set `inferenceProvider` to `foundry`, supply the resource name, and provide exactly one credential source.

[Entry labels](https://claude.com/docs/third-party/claude-desktop/configuration.md#entry-labels) says what each label means.

#### `inferenceFoundryResource`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**Azure AI Foundry resource name.** Azure AI Foundry resource name used to construct the endpoint URL.

***

#### `inferenceFoundryBaseUrl`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Origin-pinned (A URL that a bootstrap server delivers must share the origin of bootstrapUrl, or Claude Desktop drops it. The limit is lifted when bootstrapOidc is set, and it does not apply to a value set in an MDM profile, the local configuration file or the Enterprise Admin Console.)

Since 2.110.0

**Azure AI Foundry base URL.** Full base URL for a gateway or proxy in front of Foundry, path included (replaces [https://RESOURCE.services.ai.azure.com/anthropic](https://RESOURCE.services.ai.azure.com/anthropic)).

> [accordion] More detail
>
> Point it only at a gateway or proxy that you run. Requests carry the credential that the app would send to Foundry: the user's Entra ID token, the API key or the helper script's output.
>
> Use the value that you would give Claude Code as `ANTHROPIC_FOUNDRY_BASE_URL`. `inferenceFoundryResource` is still required and should name the resource behind the gateway.

***

#### `inferenceFoundryApiKey`

stringSince 1.2581.0

**Azure AI Foundry API key.** API key for Azure AI Foundry inference.

***

#### `inferenceFoundryTenantId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.9255.0

**Entra ID tenant ID.** Directory (tenant) ID of the Entra ID app registration that has the Cognitive Services scope.

***

#### `inferenceFoundryClientId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.9255.0

**Entra ID client ID.** Application (client) ID of the Entra ID app registration. Device-code sign-in requires the app to allow public client flows.

***

#### `inferenceFoundryAuthFlow`

enumSince 1.19367.0

**Entra ID sign-in flow.** How Entra sign-in runs: device code (default), system browser, or the OS identity broker.

One of: `device-code`, `browser`, `broker`

> [accordion] More detail
>
> * **`device-code`:** shows a code to enter at microsoft.com/devicelogin. The app registration must have **Allow public client flows** enabled.
> * **`browser`:** register `http://127.0.0.1/callback` under **Mobile and desktop applications**. It works with **Allow public client flows** disabled. Conditional Access policies that block device-code sign-in do not affect it.
> * **`broker`:** uses Web Account Manager on Windows or Company Portal on macOS, and does not work on Linux. It can satisfy Conditional Access device and token-protection policies. Add the redirect URIs from [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application).

***

You must also set `inferenceModels` to a list of Microsoft Foundry deployment names. See the [Configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemodels).

### Keep Auto mode working after the built-in safety check ends

In [**Auto mode**](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled), a safety check reviews Claude's actions and blocks the ones it judges risky. Sessions ask your model provider for the review. Each request that asks for the review describes the session to the provider, with details such as folder paths and a user name.

Claude Code, which runs Claude Desktop's sessions, has a built-in safety check that reviews actions when your provider doesn't. The built-in safety check ends on February 16, 2027, at 10 AM Pacific Time (18:00 UTC), for all organizations. In announcements about this change, "client-side checks" means the built-in safety check, and "server-side checks" means the provider's review.

After the built-in safety check ends, sessions that get the provider's review work as before. An action that needs a review and doesn't get one [waits for a user's approval or doesn't run](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#what-users-see-after-the-built-in-safety-check-ends). To keep Auto mode working, do the following before the check ends:

1. **Confirm that your provider reviews actions.** For each model that your users can select, follow [Test Auto mode checks on one device](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#test-auto-mode-checks-on-one-device), starting at the step **Start a Code session in Auto mode**. Skip any instruction about the **Server-side Auto mode checks** setting, which has no effect with this provider. The test passes when the diagnostic report shows a `verdict` line and doesn't show a `no_verdict` line.

   Where the [results table](https://claude.com/docs/third-party/claude-desktop/gateway-auto-mode.md#auto-mode-check-results-in-the-diagnostic-report) tells you to check a gateway, check the proxy that you set with a base URL key, if you use one.

2. **Update Claude Desktop to 19.9903.1 or later on every device.** After the check ends, turns in Auto mode can fail on earlier versions. If you install Claude Code on SSH hosts yourself, [update those hosts first](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#install-new-versions-before-devices-update).

If, by the time the built-in safety check ends, your provider doesn't review actions for a model that your users need, turn off **Allow Auto mode** ([`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled)). This removes Auto mode from the Claude tab and the Code tab once each user [quits and reopens Claude Desktop](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#when-a-configuration-change-on-a-device-takes-effect).

After the built-in safety check ends, sessions ask your provider for the review even if the `CLAUDE_CODE_AUTO_MODE_SERVER` variable is `0`. If you rely on that variable to stop Code sessions from sending session details to your provider, turn off **Allow Auto mode** before the check ends.

The end of the check also [lets browser actions in bypass permissions mode run without a review](https://claude.com/docs/third-party/claude-desktop/browser.md#site-approvals-and-protections-in-the-built-in-browser).

### Review of shell commands in Manual mode

In Claude Desktop 19.39161.1 or later, a session in the Claude tab in **Manual** mode asks your inference provider to review Claude's shell commands and the sub-agents that Claude starts, even where [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) is `false`. That includes a scheduled task's runs, and a chat where [advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis) is on. No Claude Desktop setting turns this review off.

* **What the provider receives**: each request of such a session describes the session, with details such as folder paths and a user name.
* **If the review flags a command**: the command doesn't run, and Claude doesn't ask the user.
* **If a command gets no verdict**: your [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy) decides. By default, the command runs, but Claude can refuse it if the request's content prevented the review, for example because the request was too long. With `Bash` set to `"ask"`, Claude asks the user first.
* **If you send requests through your own proxy**: have the proxy pass each request through unchanged. If the proxy refuses requests that ask for the review, turns in the Claude tab can fail.

## Route requests through a gateway

To send Microsoft Foundry traffic through a gateway or proxy you operate, such as Azure API Management in front of the resource, set `inferenceFoundryBaseUrl` (**Azure AI Foundry base URL**) to the gateway's base URL including any path, for example `https://llm-gateway.example.com/foundry`. `inferenceFoundryResource` is still required.

* **Effect**: the gateway's base URL replaces the default `https://<resource-name>.services.ai.azure.com/anthropic` endpoint in the Claude and Code tabs.
* **Value**: `inferenceFoundryBaseUrl` takes the same value as Claude Code's `ANTHROPIC_FOUNDRY_BASE_URL`, so you can use one value for both settings. The value must use `https`, except that a value from an MDM profile or the local configuration file may use `http` for a proxy that listens on the device's own loopback address. A bootstrap server response cannot deliver a loopback value.
* **Delivery**: you can set `inferenceFoundryBaseUrl` in an MDM profile, in the local configuration file, or from a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md). From a bootstrap server, `inferenceFoundryBaseUrl` is one of the [keys that require user consent](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#keys-that-require-user-consent).

The app sends the gateway the same credential it would send Microsoft Foundry: the API key, the credential helper's output, or, with in-app sign-in, each user's Entra ID token issued for the Azure Cognitive Services audience. A gateway that validates tokens must therefore accept that audience. If you want users to sign in against your own API's app registration instead, for example to map app roles to gateway policy, use the [gateway provider](https://claude.com/docs/third-party/claude-desktop/gateway.md) with its [Entra ID sign-in](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md) rather than the Microsoft Foundry provider.

The Claude add-in for Microsoft 365 does not apply `inferenceFoundryBaseUrl` yet and keeps calling the resource endpoint directly. If the add-in must also go through your gateway, see [Route Foundry direct through your own gateway](https://claude.com/docs/office-agents/third-party-platforms.md#route-foundry-direct-through-your-own-gateway) in the add-in's setup guide.

## Entra ID token storage and renewal

After a user completes [in-app Entra ID sign-in](#in-app-entra-id-sign-in), the app closes the sign-in page and keeps the user signed in:

* **Device-code and browser flows**: the app stores the refresh token encrypted with the operating system's secure storage (Keychain on macOS, DPAPI on Windows). Both flows store the same token against the same app registration, so switching between them later does not itself prompt users to sign in again.
* **Broker flow**: the operating system's broker holds the credential, and the app stores only a reference to the signed-in account.

If the app can no longer renew the credential silently, it shows a **Sign in again** prompt; clicking it reopens the configured sign-in flow. For the device-code and browser flows this happens when the stored refresh token expires or is revoked. For the broker flow it happens when the broker can no longer renew the token silently.

## Troubleshoot

To check each key's value and whether the provider settings are valid, see [Verifying the deployment](https://claude.com/docs/third-party/claude-desktop/installation.md#verifying-the-deployment). To find out why the app doesn't enter 3P mode, see [Troubleshoot installation and setup](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#the-app-shows-the-claude-ai-sign-in-screen). Application log locations are listed in [User identity and local data](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives).

### Entra ID sign-in fails

Find the error in this list. To change the app registration, open it under **App registrations** in the [Microsoft Entra admin center](https://entra.microsoft.com).

* **A failure at the token step**: confirm the **Azure Cognitive Services** permission is granted and consented on the app registration. For the device-code flow, also confirm **Allow public client flows** is enabled.
* **`AADSTS650057`**: the **user\_impersonation** permission is missing from the app registration. Add it under **API permissions**.
* **`AADSTS65001`**: neither an administrator nor the user has consented to the **user\_impersonation** permission. Select **Grant admin consent** on the **API permissions** page, or have the user accept the consent prompt if your tenant allows user consent.
* **`AADSTS50011` in the browser, with the browser flow**: the redirect URI is missing from the app registration or does not match. Add `http://127.0.0.1/callback` under **Authentication > Mobile and desktop applications**, using the literal address `127.0.0.1`, not `localhost`.
* **`AADSTS7000218` in the application logs, after the browser shows the confirmation page**: the redirect URI is registered under the **Web** platform. Move it under **Mobile and desktop applications**.
* **A failure with the broker flow**: for `AADSTS50011`, `AADSTS900971`, `AADSTS7000218`, or a message that the OS identity broker is unavailable, see [Troubleshoot](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#troubleshoot) on the OS identity broker page. To unblock a device that cannot meet the broker requirements, set `inferenceFoundryAuthFlow` to `browser` for that device instead.

Each sign-in attempt has a time limit: five minutes for the device-code and broker flows and ten minutes for the browser flow. If the user does not finish within the limit, the attempt fails and the user can click **Sign in with Microsoft** to start again.
