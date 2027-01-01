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

# Deploy Claude Desktop on 3P with Amazon Bedrock Mantle

> Configure Claude Desktop on 3P to use Claude models through Amazon Bedrock Mantle's Anthropic-native API surface

Amazon Bedrock Mantle is Amazon Bedrock's Anthropic-native API surface. Unlike the standard [Amazon Bedrock provider](https://claude.com/docs/third-party/claude-desktop/bedrock.md), Mantle speaks the Anthropic Messages API directly and authenticates with a bearer token rather than the AWS SigV4 credential chain, so no AWS CLI, named profile, or IAM Identity Center setup is needed on the device.

## Choose an authentication approach

Mantle supports a bearer token only. There is no in-app AWS sign-in or named-profile support for this provider; if you need per-user IAM Identity Center authentication, use the standard [Amazon Bedrock provider](https://claude.com/docs/third-party/claude-desktop/bedrock.md) instead.

| Scenario | Use | Notes |
| - | - | - |
| Any Mantle deployment | [Bearer token](#bearer-token) (`inferenceBedrockBearerToken`) | A long-lived token distributed in the managed profile. |
| Token must not be stored statically | [Credential helper](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencecredentialhelper) (`inferenceCredentialHelper`) | An executable that prints the bearer token to stdout at runtime. |

## Set up AWS

1. Enable Claude models in your AWS account, as the first step of [Set up AWS](https://claude.com/docs/third-party/claude-desktop/bedrock.md#set-up-aws) on the Amazon Bedrock page describes. Skip the IAM Identity Center steps on that page.
2. In the Amazon Bedrock console for that account, go to [**API keys**](https://console.aws.amazon.com/bedrock/home#/api-keys) and generate a key. This Amazon Bedrock API key is your Mantle bearer token. To choose between a long-term and a short-term key, see [API keys](https://docs.aws.amazon.com/bedrock/latest/userguide/api-keys.html) in the AWS documentation.

## Prepare devices

### Bearer token

No per-device preparation is required. Place the Mantle bearer token in the managed configuration as `inferenceBedrockBearerToken`.

The app reaches `bedrock-mantle.<region>.api.aws` (or the host in `inferenceBedrockBaseUrl` if you set one). This host is included automatically in the **Egress** section of the in-app configuration window. The `.api.aws` zone has no FIPS endpoint variant.

## Configure the app

1. On an evaluation device, open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**).
2. In the **Connection** section, set **Inference provider** to **Bedrock Mantle**.
3. In the credentials card, fill in the [connection fields](#connection-fields).
4. Under **Models**, add at least one **Model list** entry. Mantle has no model-list endpoint, so model discovery is not available and `inferenceModels` is required.
5. Click **Export** to produce a `.mobileconfig` (macOS) or `.reg` (Windows) file, and [deploy the file with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md).

### Connection fields

Enter the values for the authentication approach that you chose:

| Field | Value |
| - | - |
| Credential kind | **Static API key**, or **Helper script** for a [credential helper](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencecredentialhelper) |
| AWS region | for example, `us-east-1` |
| AWS bearer token | when **Credential kind** is **Static API key**, enter your Mantle bearer token |
| Bedrock base URL | *optional* |

If you set **Bedrock base URL**, provide the full SDK base URL including the `/anthropic` path (for example `https://bedrock-mantle.us-east-1.api.aws/anthropic`); it replaces the default `bedrock-mantle.<region>.api.aws/anthropic` endpoint.

### Configuration keys

Mantle reuses the `inferenceBedrock*` key names. Only `inferenceBedrockRegion`, `inferenceBedrockBearerToken`, and `inferenceBedrockBaseUrl` apply; the other keys below (`inferenceBedrockProfile`, `inferenceBedrockSso*`, `inferenceBedrockAwsDir`, `inferenceBedrockAwsCliPath`, `inferenceBedrockServiceTier`) are ignored for this provider.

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

As with the standard Amazon Bedrock provider, server-side Web Search is not supported.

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

On first launch, the app shows a welcome screen, and the user clicks its button to continue. Users are never prompted to sign in; re-authentication happens only when you rotate the bearer token in the managed profile.

## Troubleshoot

To check each key's value and whether the provider settings are valid, see [Verifying the deployment](https://claude.com/docs/third-party/claude-desktop/installation.md#verifying-the-deployment). To find out why the app doesn't enter 3P mode, see [Troubleshoot installation and setup](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#the-app-shows-the-claude-ai-sign-in-screen). Application log locations are listed in [User identity and local data](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives).
