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

# Deploy Claude Desktop on 3P with Claude Platform on AWS

> Connect Claude Desktop on 3P to Claude Platform on AWS with AWS sign-in, an AWS profile, an API key, or a helper script

Claude Platform on AWS is the Claude API, operated by Anthropic and billed through your AWS account. If your organization has a Claude Platform on AWS workspace, you can connect Claude Desktop on 3P to that workspace.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **You need AWS to be the sole data processor**: see [Deploy with Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/bedrock.md)
> * **You buy the Claude API from Anthropic directly**: see [Deploy with the Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md)

## Data handling on Claude Platform on AWS

Your users' conversations are sent to Anthropic and governed by Anthropic's [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms).

Anthropic's [BAA](https://claude.com/docs/third-party/claude-desktop/overview.md#hipaa) doesn't cover Claude Desktop on Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed), even with HIPAA readiness enabled. Keep PHI out of sessions that use these providers.

Your workspace's AWS region sets the address that Claude Desktop calls, not where inference runs. To keep inference in the United States on Claude 4.6 and later models, set the workspace's [default inference geography](https://platform.claude.com/docs/en/manage-claude/data-residency#workspace-level-restrictions) to `us` and allow only `us`. If you need AWS to be the sole data processor, use [Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/bedrock.md).

## Before you begin

You need:

* **Claude Desktop 19.9903.0 or later** on each device.&#x20;
* **A Claude Platform on AWS workspace.** Note the workspace's ID and region, which are in the AWS Console under **Claude Platform on AWS > Workspaces**.
* **Outbound web identity federation**, turned on once for your AWS account. See [Enable outbound web identity federation](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#enable-outbound-web-identity-federation).

Configure this provider in the app, with MDM, with a bootstrap server, or in the [Enterprise Admin Console](#configure-the-provider-in-the-enterprise-admin-console).

## Choose how Claude Desktop authenticates

| Method | When to use it | What you provide |
| - | - | - |
| [AWS sign-in](#set-up-aws-sign-in) | Each person signs in as themselves, with no AWS tools on their device | Your IAM Identity Center details |
| [AWS profile](#use-an-aws-profile) | Your developers already use the AWS CLI | A named profile on each device |
| [API key](#use-an-api-key-or-a-helper-script) | You're trying the connection. Everyone shares one long-lived key, so requests aren't tied to individual people. | A key in the configuration |
| [Helper script](#use-an-api-key-or-a-helper-script) | A key can't be stored in the configuration | A script on each device that prints the key |

With an API key or a helper script, Claude Desktop finds the models that your workspace offers. With AWS sign-in or an AWS profile, you list the models yourself. Model IDs are the same as on the Claude API, such as `claude-sonnet-5-5`.

## Use an API key or a helper script

**1. Get a key**

In the AWS Console, go to **Claude Platform on AWS > API keys** and generate a key. Keys from the Claude Console don't work with this provider. The key's IAM principal needs `aws-external-anthropic:CallWithBearerToken` and the permissions under [IAM policies](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#iam-policies).

To supply the key from a script instead, see [Write a credential helper](https://claude.com/docs/third-party/claude-desktop/credential-helper.md).

**2. Enter the connection**

Open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**). In the **Connection** section, set **Inference provider** to **Claude Platform on AWS**, set **Credential kind** to **Static API key** or **Helper script**, and fill in the [connection fields](#connection-fields-and-configuration-keys).

**3. Test and apply**

Click **Test connection**. When the test passes, the app shows how many models it found. Then click **Apply Changes** and **Save & Restart**.

> [!WARNING]
>
> With **Static API key**, an exported configuration file holds the key in plain text, and deploying the file puts the key on every device. To deploy to many devices, use [AWS sign-in](#set-up-aws-sign-in) or a helper script that prints a [short-term key](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#short-term-api-keys).

To set up other devices, [open the configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) again, click **Export**, and deploy the file as described in [Deploy with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md).

## Set up AWS sign-in

With AWS sign-in, people sign in through your organization's IAM Identity Center. Their own AWS credentials sign each request, so you don't share a key.

**1. Create a permission set**

In the [IAM Identity Center console](https://console.aws.amazon.com/singlesignon/), create a permission set with this inline policy. Replace the workspace ARN with your own:

```json theme={null}
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "aws-external-anthropic:CreateInference",
        "aws-external-anthropic:CountTokens"
      ],
      "Resource": "arn:aws:aws-external-anthropic:us-west-2:123456789012:workspace/wrkspc_01AbCdEf23GhIj"
    },
    {
      "Effect": "Allow",
      "Action": "sts:TagGetWebIdentityToken",
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action": "sts:GetWebIdentityToken",
      "Resource": "*",
      "Condition": {
        "ForAnyValue:StringEquals": {
          "sts:IdentityTokenAudience": [
            "https://api.anthropic.com",
            "https://platform.claude.com"
          ]
        },
        "StringEquals": {
          "aws:CalledViaLast": "aws-external-anthropic.amazonaws.com"
        }
      }
    }
  ]
}
```

Assign the permission set, and the people who need access, to the AWS account that has your workspace.

**2. Enter the connection**

Open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**). In the **Connection** section, set **Inference provider** to **Claude Platform on AWS** and **Credential kind** to **Interactive sign-in**. Fill in the [connection fields](#connection-fields-and-configuration-keys), then add at least one model under **Models**.

**3. Test and apply**

Click **Test connection**, and sign in when the browser opens. Then click **Apply Changes** and **Save & Restart**. If the app asks you to sign in again, click **Sign in with AWS**.

To set up other devices, [open the configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) again, click **Export**, and deploy the file as described in [Deploy with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md). People on those devices click **Sign in with AWS** when they first open the app. The **AWS access portal session duration** setting in IAM Identity Center controls how long they stay signed in.

## Use an AWS profile

1. Prepare the profile on each device, as described under [Named profile](https://claude.com/docs/third-party/claude-desktop/bedrock.md#named-profile) on the Amazon Bedrock page. For SSH sessions, see [Code sessions over SSH](#code-sessions-over-ssh).
2. Give the profile's role the permissions in [the policy for AWS sign-in](#set-up-aws-sign-in).
3. Open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**). In the **Connection** section, set **Inference provider** to **Claude Platform on AWS** and **Credential kind** to **Cloud vendor profile**.
4. Fill in the [connection fields](#connection-fields-and-configuration-keys), and add at least one model under **Models**.
5. Click **Test connection**. When the test passes, click **Apply Changes** and **Save & Restart**.

To set up other devices, [open the configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) again, click **Export**, and deploy the file as described in [Deploy with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md).

## Configure the provider in the Enterprise Admin Console

If you use the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), enter the connection in the console instead of exporting a file from the app.

> [!WARNING]
>
> Before you save Claude Platform on AWS as the provider, check whether your organization manages these products from the console:
>
> * **Claude Code outside Claude Desktop**: Claude Code doesn't use this connection. It uses the provider and credentials that the computer sets, and doesn't start if the computer sets no provider.
> * **Claude for Microsoft 365**: the add-in can't connect through this connection.

1. Update every device to Claude Desktop 19.9903.0 or later.&#x20;
2. [Allow network access](#allow-network-access-to-claude-platform-on-aws) from your devices.
3. Prepare [AWS sign-in](#set-up-aws-sign-in), [an AWS profile](#use-an-aws-profile), or [a helper script](#use-an-api-key-or-a-helper-script), and test the connection in the app on a device that the console doesn't manage. The console doesn't store API keys.
4. On claude.ai, switch to your deployment's organization. Go to **Organization settings > Desktop 3P > Connection** and set **Inference provider** to **Claude Platform on AWS**.
5. Fill in **Workspace region** and **Workspace ID**.
6. Set **Credential kind** to **Interactive sign-in** for AWS sign-in, **Cloud vendor profile** for an AWS profile, or **Helper script**. Fill in the [connection fields](#connection-fields-and-configuration-keys) for that method. For a helper script on both macOS and Windows devices, put the Windows path in **Helper script (Windows)**.
7. Unless you use a helper script, add at least one full model ID under **Models**, such as `claude-sonnet-5-5`. Changing the provider clears the **Models** settings, so with any method, enter the settings that you still want and update any permission policy that selects models.
8. Click **Save changes**, then [onboard your users](https://claude.com/docs/third-party/claude-desktop/admin-console.md#set-up-the-admin-console).

## Connection fields and configuration keys

These are the main connection fields and the keys that they set. For other optional fields, see the [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md).

| Field | Needed for | Value | Configuration key |
| - | - | - | - |
| **Workspace region** | All methods | The workspace's AWS region, such as `us-west-2` | `inferenceAnthropicAwsRegion` |
| **Workspace ID** | All methods | The ID that starts with `wrkspc_` | `inferenceAnthropicAwsWorkspaceId` |
| **AWS API key** | API key | The key from the AWS Console | `inferenceAnthropicAwsApiKey` |
| **Helper script** | Helper script | The script's absolute path | `inferenceCredentialHelper` |
| **Helper script (Windows)** | Helper script (optional) | The script's absolute path on Windows devices | `inferenceCredentialHelperWindows` |
| **AWS SSO start URL** | AWS sign-in | Your AWS access portal's address, such as `https://d-xxxxxxxxxx.awsapps.com/start` | `inferenceBedrockSsoStartUrl` |
| **AWS SSO region** | AWS sign-in | The region where IAM Identity Center is turned on, which can differ from **Workspace region** | `inferenceBedrockSsoRegion` |
| **AWS SSO account ID** | AWS sign-in | The 12-digit ID of the AWS account | `inferenceBedrockSsoAccountId` |
| **AWS SSO role name** | AWS sign-in | The permission set's name, such as `ClaudeInference` | `inferenceBedrockSsoRoleName` |
| **AWS profile name** | AWS profile | The profile's name | `inferenceBedrockProfile` |
| **AWS config directory** | AWS profile (optional) | The folder with the AWS config and credentials files, if it isn't `~/.aws` | `inferenceBedrockAwsDir` |
| **AWS CLI path** | AWS profile (optional) | The absolute path of the `aws` executable | `inferenceBedrockAwsCliPath` |

Some key names contain `Bedrock` because the Amazon Bedrock provider uses the same keys. If you move from Amazon Bedrock, replace each Bedrock model ID in your configuration with a Claude API model ID, such as `claude-sonnet-5-5`. Also give the role that you reuse [this provider's policy](#set-up-aws-sign-in).

If you write the configuration yourself instead of exporting it from the app, also set `inferenceProvider` to `anthropicAws`. Set `inferenceCredentialKind` to `interactive` for AWS sign-in, `vendor-profile` for an AWS profile, `static` for an API key, or `helper-script` for a helper script. AWS sign-in and AWS profiles also need `inferenceModels`.

If you use a bootstrap server, the [keys that require user consent](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#keys-that-require-user-consent) include those for **Workspace ID**, the **AWS SSO** fields, **AWS profile name**, **AWS config directory**, **AWS CLI path**, and both **Helper script** paths.

## Allow network access to Claude Platform on AWS

Your firewall needs to allow the hosts on the **Claude Platform on AWS** tab under [Inference provider hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#inference-provider-hosts).

If you use AWS PrivateLink, turn on private DNS for the endpoint. Claude Desktop then reaches the endpoint at the same address.

## Review of shell commands in Manual mode

In Claude Desktop 19.39161.1 or later, a session in the Claude tab in **Manual** mode asks your inference provider to review Claude's shell commands and the sub-agents that Claude starts, even where [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) is `false`. That includes a scheduled task's runs, and a chat where [advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis) is on. No Claude Desktop setting turns this review off.

* **What the provider receives**: each request of such a session describes the session, with details such as folder paths and a user name.
* **If the review flags a command**: the command doesn't run, and Claude doesn't ask the user.
* **If a command gets no verdict**: your [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy) decides. By default, the command runs, but Claude can refuse it if the request's content prevented the review, for example because the request was too long. With `Bash` set to `"ask"`, Claude asks the user first.
* **If you send requests through your own proxy**: have the proxy pass each request through unchanged. If the proxy refuses requests that ask for the review, turns in the Claude tab can fail.

Your inference provider is Claude Platform on AWS, which Anthropic operates. Your users' conversations are [sent to Anthropic](#data-handling-on-claude-platform-on-aws).

## Code sessions in WSL

In Claude Desktop 20.10192.0 or later, Code sessions in Windows Subsystem for Linux (WSL) work with AWS sign-in. The WSL distribution must mount the Windows drive, as it does by default. An earlier version can refuse to start these sessions. With an AWS profile, Claude Desktop refuses them, so use an API key or a helper script instead.

## Code sessions over SSH

In Claude Desktop 20.12914.0 or later, with AWS sign-in or an AWS profile, users [sign in to AWS on each macOS or Linux host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#sign-in-on-the-host-with-aws-or-google). In an earlier version, these hosts need [a launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) that supplies the credential. For Code sessions on a Windows host, use an API key or a helper script.

> [!WARNING]
>
> Without a launcher, Claude Desktop passes the API key, or the key that the helper script prints, to the SSH host. The same user account on the host, or a root user, can get that key, so prefer a helper script that prints a [short-term key](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#short-term-api-keys). List only hosts that you trust in `sshHostAllowlist`, as described under [Inference credentials on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host).

## Troubleshoot a failed connection test

| What you see | What to check |
| - | - |
| HTTP 400 | The workspace ID is complete |
| HTTP 401 | The key is current, and the region is the workspace's own region |
| HTTP 404 that names the model | The model ID is a Claude API model ID, not an Amazon Bedrock ID |
| The host isn't found | The region is spelled correctly |
| HTTP 403, or a message that outbound web identity federation is disabled | [Federation is turned on](#before-you-begin) for your AWS account, and the IAM principal has the permissions under [IAM policies](https://platform.claude.com/docs/en/build-with-claude/claude-platform-on-aws#iam-policies) |
