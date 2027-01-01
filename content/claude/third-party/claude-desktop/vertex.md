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

# Deploy Claude Desktop on 3P with Google Cloud's Agent Platform

> Set up Google Cloud, choose an authentication path for your organization, and configure Claude Desktop on 3P to use Claude models on Google Cloud's Agent Platform

This page is for IT administrators who deploy Claude Desktop on 3P with Google Cloud's Agent Platform (formerly Vertex AI). If you only need the list of configuration keys, skip to [Configuration keys](#configuration-keys).

> [!NOTE]
>
> If your organization uses the Google Cloud offering that Anthropic operates, see [Deploy with Claude Models on Google Cloud (Anthropic managed)](https://claude.com/docs/third-party/claude-desktop/google-cloud-anthropic-managed.md).

## Choose an authentication approach

Claude Desktop can authenticate to Google Cloud's Agent Platform in several ways. The right way depends on whether your users have Google identities and whether you need per-user attribution in Cloud Audit Logs.

| Scenario | Use | Per-device prerequisite | Per-user Cloud Audit Logs identity | Notes |
| - | - | - | - | - |
| Proof of concept, single team | [Service-account key](#credentials-file) (`inferenceVertexCredentialsFile`) | The key file on each device | No (shared service account) | A long-lived secret distributed to every device. Simplest to start; not recommended for broad rollout. |
| Users have Google Workspace or Cloud Identity accounts | [In-app Google sign-in](#in-app-google-sign-in) (`inferenceVertexOAuth*`) | None | Yes | Users sign in with their Google account inside the app. |
| Users authenticate with a third-party IdP (Entra ID, Okta, Ping, …) and you don't want to provision Google identities | [In-app Workforce Identity sign-in](#in-app-workforce-identity-sign-in) (`inferenceVertexWorkforce*`) | None | Yes (workforce-pool principal) | Users sign in with their corporate identity inside the app. The app runs PKCE against your IdP and exchanges the ID token at Google STS. |
| Your organization already has tooling that obtains a bearer token accepted by Google Cloud's Agent Platform | [Credential helper](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencecredentialhelper) (`inferenceCredentialHelper`) | The helper executable on each device | Depends on what the helper obtains | The helper prints a token, and the app sends that token as the bearer token on each inference request. |
| You already operate an LLM proxy | [Gateway provider](https://claude.com/docs/third-party/claude-desktop/gateway.md) instead of Google Cloud's Agent Platform | None | At your gateway | The proxy holds the Google Cloud credentials; the app authenticates only to the proxy. |

> [!WARNING]
>
> If your Google Workspace or Cloud Identity organization enforces a **Google Cloud session length** of a few hours or less (in the Google Admin console, under **Security > Google Cloud session control**), the in-app Google sign-in stores a refresh token that is subject to that policy, and users will be prompted to sign in again each time the refresh token expires. For short session policies, either mark your OAuth client as a [trusted app exempt from reauthentication](https://support.google.com/a/answer/9368756), or use a service-account key, Workforce Identity sign-in, or the gateway provider instead.

## Set up Google Cloud

Complete these steps once per Google Cloud project, regardless of which authentication approach you chose. You need a project with Owner or Editor access.

**1. Enable the Vertex AI API**

In the [Google Cloud console](https://console.cloud.google.com/apis/library/aiplatform.googleapis.com), enable the **Vertex AI API** for your project.

**2. Enable Claude models in Model Garden**

In the [Model Garden](https://console.cloud.google.com/vertex-ai/model-garden), locate the Claude models you intend to deploy and click **Enable** on each. Model availability varies by region; enable them in the region you will set as `inferenceVertexRegion`.

**3. Grant users access to Google Cloud's Agent Platform**

Each authenticated principal needs permission to call the model. On the project's **IAM** page, grant the **Vertex AI User** role (`roles/aiplatform.user`) to:

* the service account, if using a service-account key file
* the Google group containing your users, if using in-app Google sign-in

If your organization uses a narrower custom role, it must include at minimum `aiplatform.endpoints.predict`.

**4. Federate to your IdP (optional)**

If your users sign in with Microsoft Entra ID, Okta, or another identity provider and don't have Google accounts, use [in-app Workforce Identity sign-in](#in-app-workforce-identity-sign-in) (recommended). Or give them Google identities that your identity provider backs, as [Federate to a third-party identity provider](#federate-to-a-third-party-identity-provider) describes, and use in-app Google sign-in.

## Prepare devices

### Credentials file

Create a service account in your project, grant it the **Vertex AI User** role, and download its JSON key. Distribute the key file to a fixed path on each device through your device-management tooling and set `inferenceVertexCredentialsFile` to that path.

`inferenceVertexCredentialsFile` accepts any Application Default Credentials JSON format, so if your environment already produces an `authorized_user` file (from `gcloud auth application-default login`) or an `external_account` Workforce Identity Federation configuration, you can set the key to that file's path instead. For `external_account` files, the `credential_source` must be of type `file` or `url` (`executable` sources are not supported), and separate tooling on the device must obtain the IdP token and write it to the configured location; Claude Desktop does not perform that step.

If your file's `token_url` or `service_account_impersonation_url` is outside Google's own services, or its `universe_domain` isn't `googleapis.com`, see [Credentials files that Claude refuses](#credentials-files-that-claude-refuses).

### In-app Google sign-in

No per-device preparation is required. The sign-in experience uses a Google OAuth client that **you create in your own Google Cloud project**; Anthropic does not provide or operate an OAuth client for this flow. Distribute the OAuth client ID and secret in the managed configuration (see [Configure the app](#configure-the-app)).

For token storage and the limits of this approach, see [How in-app Google sign-in works](#how-in-app-google-sign-in-works).

#### Create the OAuth client

**1. Configure the OAuth consent screen**

In the Google Cloud Console, in the project where you enabled Claude models, open **APIs & Services → OAuth consent screen**.

If your project belongs to a Google Workspace organization, select the **Internal** user type. Internal apps are limited to users in your Workspace and do not require Google verification, regardless of which scopes they request.

If the project is not in a Workspace organization, you must use the **External** user type. Because this flow requests the `https://www.googleapis.com/auth/cloud-platform` scope, Google classifies the app as using a sensitive scope, and publishing it beyond test users requires Google's OAuth verification process. For that reason, Internal is strongly recommended for enterprise deployments.

**2. Create a Desktop OAuth client**

In **APIs & Services → Credentials**, choose **Create credentials → OAuth client ID**, and select **Desktop app** as the application type.

Record the generated **Client ID** (ending in `.apps.googleusercontent.com`) and **Client secret**. For installed applications, Google does not treat the client secret as confidential; the flow is protected by PKCE and by the loopback redirect, so it is safe to distribute the secret in a managed configuration profile.

You do not need to add redirect URIs. Desktop-app clients permit loopback (`http://127.0.0.1:<port>`) redirects automatically.

#### Federate to a third-party identity provider

The in-app sign-in always opens Google's authorization endpoint, because Google Cloud's Agent Platform only accepts Google-issued access tokens. To have users authenticate with your organization's own identity provider (Microsoft Entra ID, Okta, Ping, or an in-house SAML IdP) instead of a Google password, configure Cloud Identity as a broker:

1. In the Google Admin console, set up [SSO with a third-party IdP](https://support.google.com/cloudidentity/answer/12032922) and assign the SSO profile to your Claude Desktop users' organizational unit.
2. Provision those users into Cloud Identity (via SCIM from your IdP, or Google Cloud Directory Sync) so IAM grants resolve.
3. Optionally set `inferenceVertexOAuthLoginHint` so Google skips its own account chooser and routes straight to your IdP with the user's identity pre-filled.

### In-app Workforce Identity sign-in

No per-device preparation is required, and users need no `gcloud` CLI, helper script, or Google identity.

**1. Create a workforce pool**

In Google Cloud, create a [workforce pool](https://cloud.google.com/iam/docs/workforce-identity-federation) with an OIDC provider pointing at your organization's IdP, and grant the pool's principals the **Vertex AI User** role on the project.

**2. Register an OAuth client in your IdP**

In your IdP, register a native OAuth client for the app. The app does not send a client secret in this flow, so the client must be public (no client authentication) with PKCE required. The sign-in redirect lands on `http://127.0.0.1:<port>/callback`, where the operating system chooses `<port>` on each sign-in:

* If your IdP permits loopback redirect URIs on any port (the [RFC 8252](https://datatracker.ietf.org/doc/html/rfc8252#section-7.3) native-app pattern, supported by Microsoft Entra ID under the **Mobile and desktop applications** platform), register `http://127.0.0.1/callback` and leave `redirectPort` unset.
* If your IdP requires an exact registered redirect URI (such as Okta or PingFederate), set the `redirectPort` field of `inferenceVertexWorkforceOidc` to a fixed port and register the resulting URI exactly, for example `http://127.0.0.1:53180/callback`.

Register the redirect URI with `127.0.0.1` rather than `localhost`, because the app uses `127.0.0.1` by default and most IdPs do not treat the two as interchangeable. If your IdP accepts only `localhost` in a registered redirect URI, set the `redirectHost` field of [`inferenceVertexWorkforceOidc`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencevertexworkforceoidc) to `localhost` and register `http://localhost/callback` instead, or `http://localhost:<port>/callback` when you set `redirectPort`.

> [!NOTE]
>
> If you manage this configuration from the Enterprise Admin Console, and developers sign in to your organization from Claude Code in the terminal, add a second redirect URI before they use Claude Code 2.1.345 or later. See [Register the redirect URI for the terminal](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#register-the-redirect-uri-for-the-terminal). If `inferenceVertexWorkforceAuthFlow` is `broker`, developers keep using their own Google Cloud credentials in the terminal, and you need the second URI only if you [allow browser sign-in](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#allow-browser-sign-in-where-your-gateway-uses-the-entra-broker).

**3. Distribute the configuration**

Set these keys in the [managed configuration](#configure-the-app):

* **`inferenceVertexWorkforceAudience`**: the audience of the workforce pool's provider, in the form `//iam.googleapis.com/locations/global/workforcePools/POOL/providers/PROVIDER`
* **`inferenceVertexWorkforceOidc`**: the OIDC client that you registered in your IdP

The app then shows a **Sign in with Google Cloud** page on first launch.

#### Workforce Identity tokens and renewal

For the sign-in, the app runs an authorization-code-with-PKCE flow against your IdP in the system browser, exchanges the returned ID token for a Google Cloud access token at `sts.googleapis.com`, and stores the IdP refresh token encrypted with the operating system's secure storage.

The app always requests the `offline_access` scope so that the IdP returns a refresh token for silent renewal. If your IdP rejects `offline_access` on this client (for example, a PingFederate public client without the Refresh Token grant type enabled), set the `omitOfflineAccess` field of `inferenceVertexWorkforceOidc` to `true`. Without a refresh token the app cannot refresh silently, so users will be prompted to sign in again each time the IdP's ID token expires, typically about once an hour.

#### Workforce Identity sign-in through the OS identity broker

When your IdP is Microsoft Entra ID, you can run Workforce Identity sign-in through the [OS identity broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md) on Windows and macOS instead of the system browser by setting `inferenceVertexWorkforceAuthFlow` to `broker`. The `issuer` in `inferenceVertexWorkforceOidc` must then be `https://login.microsoftonline.com/TENANT_ID/v2.0`, and no loopback redirect URI is needed. The token exchange at `sts.googleapis.com` is unchanged.

## Configure the app

1. On an evaluation device, open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**).
2. In the **Connection** section, set **Inference provider** to **Vertex AI**.
3. In the **Vertex AI credentials** card, fill in the [connection fields](#connection-fields).
4. Under **Models**, add at least one **Model list** entry using the publisher model ID, for example `claude-sonnet-5`.
5. Click **Export** to produce a `.mobileconfig` (macOS) or `.reg` (Windows) file, and [deploy the file with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md).

### Connection fields

Enter the values for the authentication approach that you chose:

| Field | Service-account key | In-app Google sign-in |
| - | - | - |
| Credential kind | **Cloud vendor profile** | **Interactive sign-in** |
| GCP project ID | `your-gcp-project` | `your-gcp-project` |
| GCP region | for example, `us-east5` | for example, `us-east5` |
| GCP credentials file path | `/path/to/sa-key.json` | *field hidden* |
| Google OAuth client ID | *field hidden* | `1234567890-abc123.apps.googleusercontent.com` |
| Google OAuth client secret | *field hidden* | `GOCSPX-xxxxxxxxxxxxxxxxxxxx` |
| Google OAuth scopes | *field hidden* | *leave empty for the default* |
| Vertex AI base URL | *optional* | *optional* |

Before Claude Desktop 19.28495.1, the names of the **Google OAuth** fields start with **Vertex OAuth**.

For the other authentication approaches, select a different **Credential kind**:

* **[In-app Workforce Identity sign-in](#in-app-workforce-identity-sign-in)**: select **Workforce Identity**
* **[Credential helper](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencecredentialhelper)**: select **Helper script**

### Check the connection to Google Cloud

With the **Vertex AI** provider selected in the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window), what the **Test connection** button does depends on **Credential kind**:

* **Cloud vendor profile**: the button sends a short test request to a model from your **Model list** through the app's Claude Code runtime.
* **Any other credential kind**: the button doesn't send a test request to Google Cloud. If your credential helper fails, the result names the error. Otherwise, the result says that the app doesn't test this credential kind.

In earlier releases, the button sends no test request with any credential kind, and the result reads `Vertex auth cannot be probed from the main process.`

To check the connection with any credential kind, send a message through it:

1. In the in-app configuration window, click **Apply Changes**.
2. Click **Save & Restart**. If your changes are already saved, click **Relaunch now** instead.
3. If **Credential kind** is **Interactive sign-in** or **Workforce Identity**, click **Sign in with Google Cloud** after the app relaunches, and complete the sign-in.
4. Send a message. A reply from Claude confirms the connection.

### Configuration keys

Set `inferenceProvider` to `vertex`, supply a project and region, and provide exactly one credential source.

The region can be a single region such as `us-east5`, the `eu` or `us` multi-region, or `global`. The app routes inference to a different endpoint host for multi-regions and `global`; if you allowlist egress by hostname, see the [inference provider egress hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#inference-provider-hosts).

[Entry labels](https://claude.com/docs/third-party/claude-desktop/configuration.md#entry-labels) says what each label means.

#### `inferenceVertexProjectId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**GCP project ID.** Google Cloud project ID for Vertex AI inference.

***

#### `inferenceVertexRegion`

stringSince 1.2581.0

**GCP region.** GCP region where your Vertex AI Claude models are deployed.

***

#### `inferenceVertexBaseUrl`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Origin-pinned (A URL that a bootstrap server delivers must share the origin of bootstrapUrl, or Claude Desktop drops it. The limit is lifted when bootstrapOidc is set, and it does not apply to a value set in an MDM profile, the local configuration file or the Enterprise Admin Console.)

Since 1.2581.0

**Vertex AI base URL.** Private Service Connect endpoint, if you use one.

***

#### `inferenceVertexOAuthClientId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**Google OAuth client ID.** Desktop-app OAuth client ID. Enables Sign in with Google instead of a credentials file.

> [accordion] More detail
>
> With Claude Models on Google Cloud and its default scopes, Code sessions over SSH use this sign-in. On Vertex AI, or with wider scopes, its token stays on this computer. Each user then runs `gcloud auth application-default login --no-launch-browser` on each Linux or macOS host.

***

#### `inferenceVertexOAuthClientSecret`

stringSince 1.2581.0

**Google OAuth client secret.** Secret for the Desktop-app OAuth client above. Google does not treat such secrets as confidential, so the Admin Console can set it.

***

#### `inferenceVertexOAuthScopes`

stringSince 1.2581.0

**Google OAuth scopes.** Override the Google OAuth scopes (space-separated). The default uses claude.api, or cloud-platform on Vertex AI.

***

#### `inferenceVertexOAuthLoginHint`

stringSince 1.12603.0

**Google OAuth login hint.** Pre-fill Google's account chooser and forward to your federated IdP. \{username} expands to the OS login name.

***

#### `inferenceVertexWorkforceAudience`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.10628.0

**Workforce Identity audience.** Workforce-pool provider audience. When set, sign-in uses your own IdP plus a GCP STS exchange instead of a Google identity.

***

#### `inferenceVertexWorkforceUserProject`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.10628.0

**Workforce Identity billing project.** GCP project for STS billing and quota. Defaults to the Vertex project ID above.

***

#### `inferenceVertexWorkforceAuthFlow`

enumSince 1.25927.0

**Workforce Identity sign-in flow.** How the IdP sign-in runs: system browser (default) or the OS Microsoft Entra broker.

One of: `browser`, `broker`

> [accordion] More detail
>
> * **`browser`:** register the redirect URI `http://127.0.0.1:<port>/callback` with your identity provider (for Entra, `http://127.0.0.1/callback`).
> * **`broker`:** uses Web Account Manager on Windows or Company Portal on macOS, and does not work on Linux. It can satisfy Conditional Access device and token-protection policies.
>
> `broker` needs Microsoft Entra ID, with the `issuer` in `inferenceVertexWorkforceOidc` set to `https://login.microsoftonline.com/{tenant-id}/v2.0`. Add the redirect URIs from [Register the Entra ID application](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#register-the-entra-id-application).

***

#### `inferenceVertexWorkforceOidc`

object

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.10628.0

**Workforce Identity IdP (OIDC).** Your organization’s OpenID Connect identity provider. Users sign in there, and the app exchanges their ID token at GCP STS.

> [accordion] Child attributes (9)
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
> Space-separated scopes. Defaults to openid profile email offline\_access.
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
> **omitOfflineAccess** `boolean`
>
> Turn on only if your identity provider rejects offline\_access on this client. Users then sign in again each time the token expires.
>
> **additionalRedirectReferrerHosts** `string`
>
> Space-separated hostnames also accepted as the referrer of the sign-in callback, besides the authorization URL’s host.
>
> > [accordion] More detail
> >
> > If the app rejects the sign-in callback because of its referrer, the app log names the rejected host. Add that hostname here.

***

#### `inferenceVertexCredentialsFile`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**GCP credentials file path.** Full path to a service-account JSON file. Unset: Application Default Credentials.

> [accordion] More detail
>
> Code sessions over SSH to a Linux or macOS host use the file at the same place under the user's home folder there. If it is not inside the home folder on this computer, they need a launcher. Unset, they use the file that `gcloud auth application-default login` leaves there.

***

If none of `inferenceVertexCredentialsFile`, the OAuth client keys, the Workforce Identity keys, or `inferenceCredentialHelper` is set, the Google client library falls back to the standard Application Default Credentials search path on the device (`~/.config/gcloud/application_default_credentials.json`, then the environment's metadata server).

You must also set `inferenceModels` to a list of publisher model IDs, for example `claude-sonnet-5`. See the [Configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemodels).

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

## What users experience

With in-app Google sign-in, users can sign out by revoking the app from their Google Account's [third-party connections page](https://myaccount.google.com/connections); the app detects the revoked token and shows a **Sign in again** prompt.

## How in-app Google sign-in works

When `inferenceVertexOAuthClientId` and `inferenceVertexOAuthClientSecret` are both set, the app shows a **Sign in with Google Cloud** page at first launch. Clicking the button opens the system browser for a standard Google consent flow, and the app listens on a loopback address for the redirect. By default, the app requests the `openid`, `email`, `profile`, and `https://www.googleapis.com/auth/cloud-platform` scopes. On success, the app stores the user's Google refresh token encrypted with the operating system's secure storage (Keychain on macOS, DPAPI on Windows) and closes the sign-in page.

The refresh token stays in the app. For each session, the app exchanges it at Google for a short-lived access token, gives the session that token, and renews it in the background. The app writes no credentials file and doesn't set `GOOGLE_APPLICATION_CREDENTIALS`. Hooks and MCP servers that run on the device, and commands in Code sessions, use the user's own `gcloud` credentials, if there are any, and not this sign-in. Before Claude Desktop 5.1231.0, the app wrote the refresh token to a `.gcp-credentials.json` file in each session's folder, and from that version on it deletes those files at launch.

If the stored refresh token is revoked or expires, the app shows a **Sign in again** prompt; clicking it reopens the Google consent flow in the browser. If you deploy a new OAuth client ID, the app clears the stored token and shows the sign-in page on next launch.

### Notes and limitations

* **Precedence.** When both `inferenceVertexOAuthClientId` and `inferenceVertexCredentialsFile` are set and `inferenceCredentialKind` is not, Google sign-in takes precedence and the credentials file is ignored (the app logs a multi-credential warning). To force the credentials file, set `inferenceCredentialKind` to `vendor-profile` or remove the OAuth client keys.
* **Both keys required.** Set `inferenceVertexOAuthClientId` and `inferenceVertexOAuthClientSecret` together. With only one of them set, the app shows no **Sign in with Google Cloud** page.

## Troubleshoot

To check each key's value and whether the provider settings are valid, see [Verifying the deployment](https://claude.com/docs/third-party/claude-desktop/installation.md#verifying-the-deployment). To find out why the app doesn't enter 3P mode, see [Troubleshoot installation and setup](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#the-app-shows-the-claude-ai-sign-in-screen). Application log locations are listed in [User identity and local data](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives).

### Credentials files that Claude refuses

Claude Desktop 18.57950.2 and later check a credentials file before using it. Claude refuses a file whose `token_url` or `service_account_impersonation_url` is outside Google's own services, or whose `universe_domain` isn't `googleapis.com`. Requests then fail, and the error's details include `This Google credential was refused`.

Claude accepts the files that Google's own tools write, and the address in `credential_source.url` can be your identity provider's. On macOS and Linux, Claude doesn't check a file that only root can change, in folders that only root can write.

If your file's `token_url` or `service_account_impersonation_url` names your organization's own host, do one of the following:

* **List the host**: add the host to `CLAUDE_CODE_GOOGLE_CREDENTIAL_HOSTS`, in the `env` of the [Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) on the device. Separate several hosts with commas, and write a port other than 443 as `host:port`. For another `universe_domain`, add `sts.` followed by the domain. New managed settings can replace Claude Desktop's policy, including the sandbox, so follow [Add a key to Claude Code managed settings](https://claude.com/docs/third-party/claude-desktop/code-managed-settings.md).
* **Use a credential helper**: set [`inferenceCredentialHelper`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencecredentialhelper) in place of the file. Where [`inferenceCredentialKind`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencecredentialkind) is set, change it to `helper-script`.
