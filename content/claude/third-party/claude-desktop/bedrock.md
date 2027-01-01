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

# Deploy Claude Desktop on 3P with Amazon Bedrock

> Set up AWS, choose an authentication path for your organization, and configure Claude Desktop on 3P to use Claude models on Amazon Bedrock

This page is for IT administrators who deploy Claude Desktop on 3P with Amazon Bedrock. If you only need the list of configuration keys, skip to [Configuration keys](#configuration-keys).

## Choose an authentication approach

Amazon Bedrock supports several ways to authenticate, and the right one depends on whether your end users already work with AWS and whether you need per-user identity in CloudTrail.

| Scenario | Use | Per-device prerequisite | Per-user CloudTrail identity | Notes |
| - | - | - | - | - |
| Proof of concept, single team | [Bearer token](#bearer-token) (`inferenceBedrockBearerToken`) | None | No (shared key) | A long-lived secret distributed in the managed profile. Simplest to start; not recommended for broad rollout. |
| Broad rollout to users without AWS tooling | [In-app AWS sign-in](#in-app-aws-sign-in) (`inferenceBedrockSso*`) | None | Yes | Users sign in through IAM Identity Center inside the app. No AWS CLI required. |
| Developers who already use the AWS CLI | [Named profile](#named-profile) (`inferenceBedrockProfile`) | AWS CLI v2 and a pushed `~/.aws/config` | Yes | IT can distribute the AWS config file directly; the app runs `aws sso login` for the user when the session expires. |
| You run an authenticating proxy in front of Amazon Bedrock | [Identity provider sign-in](#sign-in-with-your-identity-provider) (`inferenceIdpOidc`) | None | At your proxy | Users sign in with your identity provider; the proxy calls Amazon Bedrock with its own AWS credentials. |
| You already operate an LLM gateway (Anthropic Messages API) | [Gateway provider](https://claude.com/docs/third-party/claude-desktop/gateway.md) instead of Amazon Bedrock | None | At your gateway | The gateway holds the AWS credentials; the app authenticates only to the gateway. |

Where a long-lived key in the managed profile isn't acceptable, you can also set [`inferenceCredentialHelper`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencecredentialhelper) to an executable that prints an Amazon Bedrock bearer token to stdout at runtime.

When more than one credential is configured, the app uses the first one present in this order: identity provider sign-in, in-app AWS sign-in, named profile, credential helper, bearer token. To remove ambiguity, set `inferenceCredentialKind` explicitly (see the [Configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencecredentialkind)).

## Set up AWS

Perform these steps once, whichever authentication approach you chose. You need an AWS role that can use Amazon Bedrock, can manage IAM Identity Center, and has the AWS Marketplace permissions listed in [AWS's model access documentation](https://docs.aws.amazon.com/bedrock/latest/userguide/model-access.html#model-access-permissions).

**1. Enable Claude models in Amazon Bedrock**

Use [AWS's list of models by region](https://docs.aws.amazon.com/bedrock/latest/userguide/models-region-compatibility.html#model-regions-anthropic) to confirm that AWS offers the Claude models you intend to deploy in the region you plan to set as [`inferenceBedrockRegion`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencebedrockregion). Then enable those models in the AWS account that hosts Amazon Bedrock:

* **Commercial AWS account**: in the [Amazon Bedrock console](https://console.aws.amazon.com/bedrock/) for that region, go to the **Model catalog**, select a Claude model, and submit the use case details if AWS asks for them. Then send one request to each model, for example from the console's playground. With that first request, you accept the model's end user license agreement, and AWS enables the model for everyone in the account. Your users don't need the AWS Marketplace permissions.
* **AWS GovCloud (US) account**: enable the models in the linked commercial AWS account first, then in the GovCloud account, as described in [Access Amazon Bedrock foundation models in AWS GovCloud (US)](https://docs.aws.amazon.com/bedrock/latest/userguide/model-access.html#model-access-govcloud) in the AWS documentation.

**2. Create an IAM Identity Center permission set**

Skip this step if you chose the bearer-token or identity provider sign-in approach. The named-profile and in-app AWS sign-in approaches both use IAM Identity Center to issue per-user AWS credentials.

In the [IAM Identity Center console](https://console.aws.amazon.com/singlesignon/), create a permission set with an inline policy that allows Amazon Bedrock inference. The minimal policy is:

```json theme={null}
{
  "Version": "2012-10-17",
  "Statement": [{
    "Effect": "Allow",
    "Action": [
      "bedrock:InvokeModel",
      "bedrock:InvokeModelWithResponseStream"
    ],
    "Resource": "*"
  }]
}
```

Set the permission set's **Session duration** to between 8 and 12 hours. This value sets how long each set of temporary AWS credentials lasts before the app requests a new set from IAM Identity Center. It does not control how often users sign in. Sign-in frequency follows the access portal session duration, described under [What users experience](#what-users-experience).

**3. Federate Identity Center to your IdP (optional)**

If your organization uses Microsoft Entra ID, Okta, or another SAML identity provider, you can configure it as the identity source for IAM Identity Center so users sign in with their existing corporate credentials. The per-device steps on this page are unchanged. See [Connect to an external identity provider](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-identity-source-idp.html) in the AWS documentation.

**4. Assign users to the permission set**

In IAM Identity Center, assign the permission set to the AWS account that hosts Amazon Bedrock, and add the users or groups who should have access.

**5. Record the values you need for device configuration**

From the IAM Identity Center **Settings** page, note:

* **AWS access portal URL**: of the form `https://d-xxxxxxxxxx.awsapps.com/start` (or your custom subdomain)
* **Identity Center region**: the region where Identity Center is enabled, which may differ from your Amazon Bedrock region
* **AWS account ID**: the 12-digit ID of the AWS account that you assigned the permission set to
* **Permission set name**: the name you gave the permission set above

## Prepare devices

### Bearer token

No per-device preparation is required. In the [Amazon Bedrock console](https://console.aws.amazon.com/bedrock/home#/api-keys), generate an API key. The key's underlying IAM principal must be allowed the `bedrock:CallWithBearerToken` action; without it, requests return an authorization error even though the key was created. You will place the key in the managed configuration; see [Configure the app](#configure-the-app).

### In-app AWS sign-in

No per-device preparation is required. The sign-in experience uses **your organization's AWS IAM Identity Center instance**; the app registers an OIDC client dynamically with your Identity Center at runtime, so you do not create or distribute a client ID. Distribute the four `inferenceBedrockSso*` keys in the managed configuration (see [Configure the app](#configure-the-app)).

For token storage and the limits of this approach, see [How in-app AWS sign-in works](#how-in-app-aws-sign-in-works).

#### Allow network egress

The sign-in flow and token refresh reach the IAM Identity Center endpoints for the region you set as `inferenceBedrockSsoRegion`:

* `oidc.<sso-region>.amazonaws.com`
* `portal.sso.<sso-region>.amazonaws.com`

These hosts are included automatically in the **Egress** section of the in-app configuration window when the SSO keys are set, so if you built your firewall allowlist from that output, no additional changes are needed. The browser step also reaches your AWS access portal (`*.awsapps.com`) and, if federated, your external identity provider.

### Named profile

To use a named profile:

1. Install AWS CLI v2 on each device.
2. Define the named profile in each device's AWS config file, `~/.aws/config` (macOS and Linux) or `%USERPROFILE%\.aws\config` (Windows). You can distribute that file through your device-management tooling, so that users don't need to run `aws configure sso`.
3. Set `inferenceBedrockProfile` to the profile's name in the [managed configuration](#configure-the-app).

A profile that uses IAM Identity Center looks like:

```ini theme={null}
[profile claude-desktop]
sso_session = corp
sso_account_id = 123456789012
sso_role_name = ClaudeDesktopAccess
region = us-west-2

[sso-session corp]
sso_start_url = https://d-xxxxxxxxxx.awsapps.com/start
sso_region = us-east-1
sso_registration_scopes = sso:account:access
```

When the cached IAM Identity Center token is missing or expired, the app prompts the user to sign in and runs `aws sso login --profile claude-desktop` itself, which opens the browser for IAM Identity Center sign-in and caches a token under `~/.aws/sso/cache/`. Users can also run the command in a terminal; the app and the CLI share the same token cache. When the token can be refreshed silently, the app does so without prompting.

In [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-bedrock.md#amazon-bedrock-with-a-named-profile), Claude Code signs in on the host, not on the device. Each host needs a profile of the same name. If that profile needs a sign-in, users sign in to the profile on the host.

#### Locations of the AWS CLI and its configuration files

To run `aws sso login`, the app locates the AWS CLI by searching the launch environment's `PATH`, the user's login-shell `PATH`, and standard install locations such as `/usr/local/bin` and `/opt/homebrew/bin` on macOS. If your fleet installs the AWS CLI somewhere else, or you want every device to use one specific binary, set `inferenceBedrockAwsCliPath` to the absolute path of the executable.

If your AWS configuration files are not at the default location, set `inferenceBedrockAwsDir` to the directory that contains them.

### Sign in with your identity provider

Use this approach when a proxy in front of Amazon Bedrock validates tokens from your OpenID Connect identity provider, such as Microsoft Entra ID or Okta. Each user signs in with the identity provider, and Claude Desktop sends the user's token as `Authorization: Bearer` on every inference request to the proxy at `inferenceBedrockBaseUrl`. The proxy calls Amazon Bedrock with its own AWS credentials. Claude Code sessions started from the app use the same token (`AWS_BEARER_TOKEN_BEDROCK`) and proxy URL. Requires Claude Desktop 2.7032.0 or later.

Set `inferenceCredentialKind` to `external-idp` (in the in-app configuration window, set **Credential kind** to **Identity provider sign-in (OIDC)**). Example `.mobileconfig` payload (Okta):

```xml theme={null}
<key>inferenceProvider</key>
<string>bedrock</string>
<key>inferenceBedrockRegion</key>
<string>us-west-2</string>
<key>inferenceBedrockBaseUrl</key>
<string>https://bedrock-proxy.example.corp</string>
<key>inferenceCredentialKind</key>
<string>external-idp</string>
<key>inferenceIdpOidc</key>
<string>{"issuer":"https://YOUR_ORG.okta.com","clientId":"YOUR_CLIENT_ID","redirectPort":53180}</string>
<key>inferenceModels</key>
<string>["us.anthropic.claude-sonnet-5"]</string>
```

[`inferenceIdpOidc`](https://claude.com/docs/third-party/claude-desktop/configuration#inferenceidpoidc) takes the same fields as the gateway provider's [`inferenceGatewayOidc`](https://claude.com/docs/third-party/claude-desktop/gateway#inferencegatewayoidc), and you register the identity-provider application the same way; see [Set up single sign-on](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#set-up-single-sign-on). To sign in through the [OS identity broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md) instead of the browser (Microsoft Entra ID only), set `inferenceIdpAuthFlow` to `broker`.

If you manage this configuration from the Enterprise Admin Console, developers sign in to your organization from Claude Code in the terminal, and the sign-in flow isn't `broker`, add a second redirect URI before they use Claude Code 2.1.336 or later. See [Register the redirect URI for the terminal](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#register-the-redirect-uri-for-the-terminal). If the sign-in flow is `broker`, Claude Code in the terminal can't use the proxy until you [allow browser sign-in](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#allow-browser-sign-in-where-your-gateway-uses-the-entra-broker). The steps to allow browser sign-in include how to add the redirect URI.

Notes:

* `inferenceBedrockBaseUrl` (your proxy) is required: Amazon Bedrock endpoints, including VPC endpoints, reject identity-provider tokens. Without a proxy, use [in-app AWS sign-in](#in-app-aws-sign-in).
* The app doesn't discover models with this approach, so list the model IDs in `inferenceModels`.
* The proxy receives the OIDC ID token by default and must check that its `aud` is your `clientId`; for a proxy that validates OAuth access tokens, set `bearerTokenType` and `scopes` in [`inferenceIdpOidc`](https://claude.com/docs/third-party/claude-desktop/configuration#inferenceidpoidc).

## Configure the app

1. On an evaluation device, open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**).

2. In the **Connection** section, set **Inference provider** to **Bedrock**.

3. In the **Bedrock credentials** card, fill in the [connection fields](#connection-fields).

4. Under **Models**, add a **Model list** entry using the Amazon Bedrock inference-profile ID, for example `us.anthropic.claude-sonnet-5`. With a bearer token or credential helper, [the list is optional](#list-your-amazon-bedrock-models).

   In an AWS GovCloud (US) region (`us-gov-*`), use inference-profile IDs that start with `us-gov.` in place of `us.`. To allow the app through your firewall in these regions, see the FIPS endpoints on the **Amazon Bedrock** tab under [Inference provider hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#inference-provider-hosts).

5. Click **Export** to produce a `.mobileconfig` (macOS) or `.reg` (Windows) file, and [deploy the file with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md).

### Connection fields

Enter the values for the authentication approach that you chose:

| Field | Bearer token | In-app AWS sign-in | Named profile |
| - | - | - | - |
| Credential kind | **Static API key** | **Interactive sign-in** | **Cloud vendor profile** |
| AWS region | for example, `us-west-2` | for example, `us-west-2` | for example, `us-west-2` |
| AWS bearer token | your Amazon Bedrock API key | *field hidden* | *field hidden* |
| Bedrock base URL | *optional* | *optional* | *optional* |
| AWS profile name | *field hidden* | *field hidden* | `claude-desktop` |
| AWS config directory | *field hidden* | *field hidden* | *only if not `~/.aws`* |
| AWS CLI path | *field hidden* | *field hidden* | *optional* |
| AWS SSO start URL | *field hidden* | `https://d-xxxxxxxxxx.awsapps.com/start` | *field hidden* |
| AWS SSO region | *field hidden* | for example, `us-east-1` | *field hidden* |
| AWS SSO account ID | *field hidden* | `123456789012` | *field hidden* |
| AWS SSO role name | *field hidden* | `BedrockInference` | *field hidden* |
| Bedrock service tier | *optional* | *optional* | *optional* |

For the other authentication approaches, select a different **Credential kind**:

* **[Identity provider sign-in](#sign-in-with-your-identity-provider)**: select **Identity provider sign-in (OIDC)**
* **[Credential helper](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencecredentialhelper)**: select **Helper script**

### Configuration keys

Set `inferenceProvider` to `bedrock`, supply a region, and provide exactly one credential source.

[Entry labels](https://claude.com/docs/third-party/claude-desktop/configuration.md#entry-labels) says what each label means.

#### `inferenceBedrockRegion`

stringSince 1.2581.0

**AWS region.** AWS region for the Bedrock runtime endpoint.

***

#### `inferenceBedrockBaseUrl`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Origin-pinned (A URL that a bootstrap server delivers must share the origin of bootstrapUrl, or Claude Desktop drops it. The limit is lifted when bootstrapOidc is set, and it does not apply to a value set in an MDM profile, the local configuration file or the Enterprise Admin Console.)

Since 1.2581.0

**Bedrock base URL.** For VPC endpoints or gateway proxies. Enter https\:// and the host, plus any path it needs. Amazon’s Bedrock Mantle hosts need /anthropic.

***

#### `inferenceBedrockServiceTier`

enumSince 1.5186.0

**Bedrock service tier.** Sent as the X-Amzn-Bedrock-Service-Tier header. Leave unset for on-demand.

One of: `flex`, `priority`

***

#### `inferenceBedrockBearerToken`

stringSince 1.2581.0

**AWS bearer token.** Static bearer token for inference. For providers that support profile or helper-script credentials, prefer those.

***

#### `inferenceBedrockSsoStartUrl`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.6259.0

**AWS SSO start URL.** Enables in-app AWS sign-in (no AWS CLI needed). Set with the three SSO fields below.

***

#### `inferenceBedrockSsoRegion`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.6259.0

**AWS SSO region.** IAM Identity Center home region.

***

#### `inferenceBedrockSsoAccountId`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.6259.0

**AWS SSO account ID.** 12-digit AWS account ID assigned to users in IAM Identity Center.

***

#### `inferenceBedrockSsoRoleName`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.6259.0

**AWS SSO role name.** IAM Identity Center permission set that lets users run Claude in the account above.

> [accordion] More detail
>
> The permission set needs:
>
> * **Bedrock:** `bedrock:InvokeModel*`
> * **Claude Platform on AWS:** `aws-external-anthropic:CreateInference`, `sts:GetWebIdentityToken` and `sts:TagGetWebIdentityToken`
>
> Code sessions over SSH to a Linux or macOS host sign in with an AWS profile of the host's that uses this account and role. Each user sets one up there with `aws configure sso --use-device-code`, which needs no browser on the host.

***

#### `inferenceBedrockProfile`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**AWS profile name.** AWS named profile to use for inference credentials.

> [accordion] More detail
>
> Code sessions over SSH to a Linux or macOS host sign in with that host's profile of this name.
>
> * **Set up:** each user needs the profile on each host.
> * **Permissions:** give it inference access only. Claude's `aws` commands there use it too.
> * **Launcher:** with `claudeCodeProcessWrapperEnabled` on, a host's launcher leads.
> * **Unset, or files outside the home:** see `inferenceBedrockAwsDir`.

***

#### `inferenceBedrockAwsDir`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.2581.0

**AWS config directory.** Folder with AWS config/credentials. Defaults to \~/.aws when no bearer token is set.

> [accordion] More detail
>
> Code sessions over SSH read the AWS files from the same folder under the user's home folder on the host. If it is not inside the home folder on this computer, they need a launcher. With `inferenceBedrockProfile` unset, the `default` profile is used, but never from `~/.aws`: there a launcher is needed too. Use regular files, not links, in a folder of their own. Keep a `credential_process` program where the user cannot write.

***

#### `inferenceBedrockAwsCliPath`

string

Consent required (A value that a bootstrap server delivers applies only after the user approves it, unless machine-scoped device management set that server's address. The trustBootstrapDelivery key overrides that default. A value set in an MDM profile, the local configuration file or the Enterprise Admin Console needs no approval.)

Since 1.13576.0

**AWS CLI path.** Absolute path to the aws executable. Leave unset to find it on PATH.

***

#### List your Amazon Bedrock models

Set `inferenceModels` to a list of Amazon Bedrock inference-profile IDs, for example `us.anthropic.claude-sonnet-5`. With a bearer token or credential helper, Claude Desktop auto-discovers available Claude models from your account if `inferenceModels` is unset. With the other credential types, the list is required.

Application-inference-profile ARNs and provisioned-throughput ARNs are also accepted; pair them with a [`labelOverride`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencemodels) so the picker shows a readable name instead of the raw ARN. Also set [`behavesAs`](https://claude.com/docs/third-party/claude-desktop/models#map-an-unrecognized-model-id-to-a-claude-model) to the Claude model behind the ARN, so that `maxEffort` and `defaultModelEffort` apply to the model. Sessions on the ARN then also assume that model's context window. See the [Configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemodels).

Without a list, the model picker can offer every Claude inference profile that your account lists, including `global.` profiles, and a new session can start on a `global.` profile. AWS can process a request to a `global.` profile in [any commercial AWS Region](https://docs.aws.amazon.com/bedrock/latest/userguide/inference-profiles-support.html). A sub-agent that asks for a model by a tier alias, such as `opus`, can also change prefix: when your account lists no profile with the session's prefix for that model, the sub-agent uses another profile for the model.

To limit the models that sessions and sub-agents run on to one prefix, such as `eu.`, set `inferenceModels` to IDs with that prefix only. A sub-agent then uses a listed ID or the session's own model.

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

On an earlier model, Claude's main conversation doesn't ask for the review and sends no session details for it, so your `builtinToolPolicy` decides on every command. The earlier models are the Claude 3 models (including 3.5 and 3.7), Claude Opus 4 and 4.1, and Claude Sonnet 4 and 4.5.

## What users experience

| Approach | First launch | Re-authentication |
| - | - | - |
| Bearer token | The app shows a welcome screen, and the user clicks its button to continue. | Never, until you rotate the key in the managed profile. |
| In-app AWS sign-in | The app shows a **Sign in with AWS** page; the user approves in the browser, and the app closes the sign-in page. | When the IAM Identity Center access portal session expires (defaults to 8 hours; configurable up to 90 days). The app prompts in-app; no terminal needed. |
| Named profile | The same welcome screen if the AWS SSO cache is fresh; otherwise the app prompts in-app and runs `aws sso login` for the user, which opens the browser. | When the IAM Identity Center session expires, the app prompts in-app and re-runs `aws sso login`. |
| Identity provider sign-in | The app shows a sign-in page; the user signs in at your identity provider. | When the token expires, the app renews it silently; it prompts again if the renewal fails. See [Refresh tokens and session lifetime](https://claude.com/docs/third-party/claude-desktop/gateway-sso.md#refresh-tokens-and-session-lifetime). |

For in-app AWS sign-in, the browser flow runs on the host (outside the sandbox), so it uses the user's existing identity-provider session and any security keys or passkeys configured on the device. The **AWS access portal session duration** setting (IAM Identity Center → **Settings** → **Authentication**) controls how long users stay signed in across app restarts. To force a user to sign in again sooner, delete their active session from the IAM Identity Center console.

With a named profile and `inferenceBedrockAwsCliPath` unset, if the app can't find the AWS CLI, it can't run `aws sso login` for the user. It tells the user to install the AWS CLI and sign in again.

## How in-app AWS sign-in works

When all four `inferenceBedrockSso*` keys are set, the app shows a **Sign in with AWS** page at first launch. Clicking the button starts an OAuth device-authorization flow with your IAM Identity Center's OIDC endpoint and opens the AWS access portal in the system browser. The app displays a short verification code so the user can confirm that the browser prompt matches the app that requested it. Identity Center redirects the user to whichever identity provider you have configured (Entra ID, Okta, Google Workspace, or the Identity Center built-in directory).

* **After sign-in**: the app stores the IAM Identity Center access token and refresh token encrypted with the operating system's secure storage (Keychain on macOS, DPAPI on Windows) and dismisses the sign-in page.
* **At the start of each task or Code session**: the app exchanges the stored token with IAM Identity Center for short-lived AWS credentials scoped to the configured account and permission set, and writes them to the session's AWS credentials files, described under [Transient credential files](https://claude.com/docs/third-party/claude-desktop/data-storage.md#transient-credential-files). The session reads them through `AWS_SHARED_CREDENTIALS_FILE` and `AWS_PROFILE`, so the secret values are never passed as environment variables.
* **If the stored token expires or is revoked**: the app shows a **Sign in again** prompt; clicking it reopens the AWS access portal in the browser. If you deploy a different `inferenceBedrockSsoStartUrl`, the app finds no stored token for the new URL and shows the sign-in page on next launch.

### Notes and limitations

* **All four keys required.** A partial set does not enable in-app sign-in. If `inferenceCredentialKind` is set to `interactive`, the app treats the configuration as invalid, logs an error that names the missing keys, and does not connect until they are supplied. If `inferenceCredentialKind` is not set, the app uses whichever other credential the configuration provides, or reports that no credential is configured.
* **One account and role per deployment.** Every user in a given managed configuration signs in to the same AWS account and assumes the same permission set. To give different groups different Amazon Bedrock permissions, deploy distinct configuration profiles with different `inferenceBedrockSsoRoleName` values.
* **Mid-session credential refresh.** The app checks the AWS credentials' expiry before each turn. When the credentials are close to expiring, the app silently exchanges the stored IAM Identity Center token for new AWS credentials.
* **Code sessions in WSL.** In Claude Desktop 20.10192.0 or later, in-app AWS sign-in also works in Code sessions in Windows Subsystem for Linux (WSL). Claude Code in the WSL distribution reads the credentials file from the Windows drive, so the distribution must mount that drive, as it does by default. An earlier version can refuse to start these sessions.
* **Connection probe.** The in-app **Test connection** button completes the AWS sign-in if needed, then sends a short test request to a model from your **Models** list through the app's Claude Code runtime. Add at least one model first, because this credential type cannot discover models automatically. If the app has not yet finished downloading its Claude Code runtime, the test reports that it cannot run; wait a moment and try again. Named-profile mode behaves the same way.

## Troubleshoot

To check each key's value and whether the provider settings are valid, see [Verifying the deployment](https://claude.com/docs/third-party/claude-desktop/installation.md#verifying-the-deployment). To find out why the app doesn't enter 3P mode, see [Troubleshoot installation and setup](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#the-app-shows-the-claude-ai-sign-in-screen). Application log locations are listed in [User identity and local data](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives).
