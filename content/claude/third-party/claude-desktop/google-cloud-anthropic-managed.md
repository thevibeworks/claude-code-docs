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

# Deploy Claude Desktop on 3P with Claude Models on Google Cloud (Anthropic managed)

> Connect Claude Desktop on 3P to Claude Models on Google Cloud (Anthropic managed) with in-app Google sign-in, gcloud, a credentials file, or a helper script

Claude Models on Google Cloud (Anthropic managed) is the Claude API, operated by Anthropic and billed through Google Cloud. If your organization subscribes to the service, you can connect Claude Desktop on 3P to one of your Claude workspaces.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **You use Google Cloud's Agent Platform (formerly Vertex AI), which Google manages**: see [Deploy with Google Cloud's Agent Platform](https://claude.com/docs/third-party/claude-desktop/vertex.md)
> * **You buy the Claude API from Anthropic directly**: see [Deploy with the Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md)

## Conversation data handling

Your users' conversations are sent to Anthropic and governed by Anthropic's [Commercial Terms of Service](https://www.anthropic.com/legal/commercial-terms).

Anthropic's [BAA](https://claude.com/docs/third-party/claude-desktop/overview.md#hipaa) doesn't cover Claude Desktop on Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed), even with HIPAA readiness enabled. Keep PHI out of sessions that use these providers.

Every workspace uses `global` as its [default inference geography](https://platform.claude.com/docs/en/manage-claude/data-residency#workspace-level-restrictions), and the setting is read-only. To select a region for inference, use [Google Cloud's Agent Platform](https://claude.com/docs/third-party/claude-desktop/vertex.md).

## Before you begin

You need:

* **Claude Desktop 19.9903.0 or later** on each device. For [in-app Google sign-in](#set-up-in-app-google-sign-in), each device needs 19.28495.1 or later.&#x20;
* **A Google Cloud project that's set up for the service.** See [Set up your account](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#set-up-your-account).
* **Your Claude workspace ID.** [Open the Claude Console from Google Cloud](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#using-the-claude-console) and go to **Settings > Workspaces**. Opening the Claude Console takes a role such as `roles/claude.admin`, so ask someone with that role for the ID if you need to.
* **The `roles/claude.user` role** on the project, for each person or service account that connects. The role applies to every workspace in the project. See [IAM roles](https://platform.claude.com/docs/en/build-with-claude/claude-models-on-google-cloud/anthropic-managed#iam-roles).

Configure this provider in the app, with MDM, with a bootstrap server, or in the [Enterprise Admin Console](#configure-the-provider-in-the-enterprise-admin-console).

## Choose how Claude Desktop authenticates

Claude Desktop gets Google credentials through one of these methods:

| Method | When to use it | Models |
| - | - | - |
| [In-app Google sign-in](#set-up-in-app-google-sign-in) | Your users have their own Google accounts, and you don't want to install tools or distribute a credentials file | You list them |
| [gcloud sign-in](#sign-in-with-the-gcloud-cli) | Your users have the gcloud CLI and their own Google accounts | You list them |
| [Credentials file](#distribute-a-credentials-file) | You distribute a Google credentials file to devices | You list them |
| [Helper script](#install-a-helper-script) | Your own tooling gets Google access tokens | Claude Desktop finds them |

### Set up in-app Google sign-in

With in-app Google sign-in, users click **Sign in with Google Cloud** in Claude Desktop and sign in through their browser. The sign-in uses an OAuth client that you create in your Google Cloud project. Claude Desktop [stores each user's Google token on their device](https://claude.com/docs/third-party/claude-desktop/data-storage.md#credentials).

1. Update every device to Claude Desktop 19.28495.1 or later before you deploy this method.&#x20;
2. In the Google Cloud project that's set up for the service, [configure the OAuth consent screen](https://developers.google.com/workspace/guides/configure-oauth-consent). Under **Audience**, select a user type:
   * **Internal**: select this type if the project belongs to the same Google organization as your users
   * **External**: select this type otherwise, and add each user under **Test users**. A test user's sign-in expires after seven days. For the other limits, and for publishing the app, see Google's [Manage App Audience](https://support.google.com/cloud/answer/15549945).
3. In the Google Cloud console, go to **APIs & Services > Credentials**, click **Create credentials > OAuth client ID**, and select **Desktop app** as the application type. Create a new client even if you have one for Google Cloud's Agent Platform, so that Claude Desktop doesn't reuse an earlier sign-in that has broader access.
4. Copy the client ID and the client secret. You enter both when you [configure the app](#configure-the-app).
5. Tell your users that Google can show a checkbox labeled **See, create, edit, and delete your Anthropic-managed Claude Platform resources**. Users must select that checkbox to finish signing in.

If your organization restricts which apps can access Google data, ask your Google administrator to allow the OAuth client under **Security > Access and data control > API controls** in the Google Admin console. Have the administrator choose **Specific Google data** with the scopes that Claude Desktop requests by default: `openid`, `email`, `profile`, and `https://www.googleapis.com/auth/claude.api`.

### Sign in with the gcloud CLI

Install the [gcloud CLI](https://cloud.google.com/sdk/docs/install) on each device. Have each user run this command in their terminal and sign in when the browser opens:

```bash theme={null}
gcloud auth application-default login
```

The command saves the user's Application Default Credentials on the device. Claude Desktop uses those credentials when you [configure the app](#configure-the-app) with no credentials file path. When the sign-in expires, the user runs the command again.

### Distribute a credentials file

Put a Google credentials JSON file, such as a service account key, at the same absolute path on each device. You enter that path when you [configure the app](#configure-the-app). For the accepted file formats, see [Credentials file](https://claude.com/docs/third-party/claude-desktop/vertex.md#credentials-file) on the Agent Platform page.

> [!WARNING]
>
> A service account key is a long-lived secret. Anyone who can read the file can act as that service account.

### Install a helper script

Install an executable on each device that prints a Google access token. For example, on macOS or Linux, this script prints a token for a user who has [signed in with the gcloud CLI](#sign-in-with-the-gcloud-cli). That token carries all of the user's Google Cloud permissions, so don't use this script if your users run [Code sessions over SSH](#code-sessions-over-ssh).

```bash theme={null}
#!/bin/bash
exec gcloud auth application-default print-access-token
```

For the output format, caching, and Windows paths, see [Write a credential helper](https://claude.com/docs/third-party/claude-desktop/credential-helper.md).

## Configure the app

First, [set up your authentication method](#choose-how-claude-desktop-authenticates) for the device that you're configuring.

**1. Enter the connection**

Open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) (**Developer > Configure Third-Party Inference…**). In the **Connection** section, set **Inference provider** to **Claude Models on Google Cloud (Anthropic managed)**. Fill in the **Google Cloud project ID** and **Claude workspace ID** fields.

**2. Select the credential**

Set **Credential kind** for your method:

* **In-app Google sign-in**: select **Interactive sign-in**, fill in **Google OAuth client ID** and **Google OAuth client secret**, and leave **Google OAuth scopes** empty
* **gcloud sign-in**: select **Cloud vendor profile** and leave **GCP credentials file path** empty
* **Credentials file**: select **Cloud vendor profile** and enter the file's absolute path in **GCP credentials file path**
* **Helper script**: select **Helper script** and enter the script's absolute path

With **Interactive sign-in** or **Cloud vendor profile**, also add at least one full model ID under **Models**. Model IDs are the same as on the Claude API, such as `claude-sonnet-5-5`.

**3. Test and apply**

Check the connection for your method:

* **In-app Google sign-in**: click **Apply Changes** and **Save & Restart**. After the app restarts, click **Sign in with Google Cloud**, complete the sign-in, and send a message. A reply from Claude confirms the connection. The **Test connection** button can't check this method.
* **Other methods**: click **Test connection**. When the test passes, click **Apply Changes** and **Save & Restart**.

If you get an error, see [Troubleshoot a failed connection](#troubleshoot-a-failed-connection).

To set up other devices, [open the configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window) again, click **Export**, and deploy the file as described in [Deploy with MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md).

### Configuration keys

If you write the configuration yourself instead of exporting it from the app, set these keys:

| Configuration key | Needed for | Value |
| - | - | - |
| `inferenceProvider` | All methods | `anthropicGoogleCloud` |
| `inferenceAnthropicGoogleCloudProjectId` | All methods | The project's ID or number. If the ID contains a colon, use the number. |
| `inferenceAnthropicGoogleCloudWorkspaceId` | All methods | The ID that starts with `wrkspc_` |
| `inferenceCredentialKind` | All methods | `interactive` for in-app Google sign-in, `vendor-profile` for gcloud sign-in or a credentials file, or `helper-script` |
| `inferenceModels` | In-app Google sign-in, gcloud sign-in, credentials file | A [model list](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemodels) with at least one full model ID |
| `inferenceVertexOAuthClientId` | In-app Google sign-in | Your OAuth client's ID |
| `inferenceVertexOAuthClientSecret` | In-app Google sign-in | Your OAuth client's secret |
| `inferenceVertexCredentialsFile` | Credentials file | The file's absolute path |
| `inferenceCredentialHelper` | Helper script | The script's absolute path |

Google Cloud's Agent Platform shares the key names in this table that start with `inferenceVertex`. If you move from Agent Platform, write a new configuration that uses Claude API model IDs. Claude Desktop sends this provider's requests to the `global` location at `claude.googleapis.com`, even if `inferenceVertexRegion` or `inferenceVertexBaseUrl` is set.

If you use a bootstrap server, the project ID, the workspace ID, the OAuth client ID, and both paths are [keys that require user consent](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#keys-that-require-user-consent).

## Configure the provider in the Enterprise Admin Console

If you use the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), enter the connection in the console instead of exporting a file from the app.

> [!WARNING]
>
> Before you save Claude Models on Google Cloud (Anthropic managed) as the provider, check whether your organization manages these products from the console:
>
> * **Claude Code outside Claude Desktop**: Claude Code doesn't use this connection. It uses the provider and credentials that the computer sets, and doesn't start if the computer sets no provider.
> * **Claude for Microsoft 365**: the add-in can't connect through this connection.

1. Update every device to Claude Desktop 19.9903.0 or later. For in-app Google sign-in, update every device to 19.28495.1 or later.&#x20;
2. [Allow network access](#allow-network-access-to-google-cloud) from your devices.
3. [Set up your authentication method](#choose-how-claude-desktop-authenticates), and [test the connection in the app](#configure-the-app) on a device that the console doesn't manage.
4. On claude.ai, switch to your deployment's organization. Go to **Organization settings > Desktop 3P > Connection** and set **Inference provider** to **Claude Models on Google Cloud (Anthropic managed)**.
5. Fill in **Google Cloud project ID** and **Claude workspace ID**.
6. Set **Credential kind** and its fields as you did in your test. For gcloud sign-in, make sure that **GCP credentials file path** is empty. For a credentials file, the path must exist on every device. For a helper script on both macOS and Windows devices, put the Windows path in **Helper script (Windows)**.
7. Unless you use a helper script, add at least one full model ID under **Models**, such as `claude-sonnet-5-5`. Changing the provider clears the **Models** settings, so with any method, enter the settings that you still want and update any permission policy that selects models.
8. Click **Save changes**, then [onboard your users](https://claude.com/docs/third-party/claude-desktop/admin-console.md#set-up-the-admin-console).

## Allow network access to Google Cloud

In your firewall, allow the hosts on the **Google Cloud (Anthropic managed)** tab under [Inference provider hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md#inference-provider-hosts).

## Review of shell commands in Manual mode

In Claude Desktop 19.39161.1 or later, a session in the Claude tab in **Manual** mode asks your inference provider to review Claude's shell commands and the sub-agents that Claude starts, even where [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) is `false`. That includes a scheduled task's runs, and a chat where [advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis) is on. No Claude Desktop setting turns this review off.

* **What the provider receives**: each request of such a session describes the session, with details such as folder paths and a user name.
* **If the review flags a command**: the command doesn't run, and Claude doesn't ask the user.
* **If a command gets no verdict**: your [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy) decides. By default, the command runs, but Claude can refuse it if the request's content prevented the review, for example because the request was too long. With `Bash` set to `"ask"`, Claude asks the user first.
* **If you send requests through your own proxy**: have the proxy pass each request through unchanged. If the proxy refuses requests that ask for the review, turns in the Claude tab can fail.

Your inference provider is Claude Models on Google Cloud (Anthropic managed), which Anthropic operates. Your users' conversations are [sent to Anthropic](#conversation-data-handling).

## Code sessions in WSL

In Claude Desktop 20.10192.0 or later, Code sessions in Windows Subsystem for Linux (WSL) work with in-app Google sign-in, if you leave **Google OAuth scopes** empty. Claude Code in the WSL distribution then gets the user's short-lived access token. An earlier version can refuse to start these sessions. With gcloud sign-in or a credentials file, Claude Desktop refuses them, so use a helper script instead.

## Code sessions over SSH

In Claude Desktop 20.12914.0 or later, [SSH remote sessions](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md) work as follows:

* **In-app Google sign-in, with Google OAuth scopes left empty or no wider than the default**: Claude Desktop passes the user's access token to the host and renews it. The token lasts an hour and gives access only to Claude on Google Cloud and to the user's name and email address.
* **gcloud sign-in, a credentials file, or in-app Google sign-in with wider scopes**: on a macOS or Linux host, users [sign in to Google on the host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#sign-in-on-the-host-with-aws-or-google). A credentials file must be below the user's home directory, at the same place on the device and on the host. For a Windows host, use a helper script on the user's device.
* **With [a launcher](https://claude.com/docs/third-party/claude-desktop/code-launcher.md) on the host**: Claude Desktop passes no credential. Put a credentials file on the host and have the launcher set `GOOGLE_APPLICATION_CREDENTIALS` to that file's path.

In an earlier version, SSH sessions work only with a launcher on the host or with a helper script on the user's device.

For a credentials file on the host and for the helper script's token, use an identity whose only role is `roles/claude.user`, such as a dedicated service account. Claude Desktop uses the helper script's identity for sessions on the device too.

> [!WARNING]
>
> Unless a launcher starts the session, Claude Desktop passes the helper script's token, or the token of in-app Google sign-in with the default scopes, to the SSH host. The SSH user or a root user can get that token, and can read a credentials file or gcloud sign-in on the host. Commands, hooks, and local MCP servers on the host may be able to use the file too. A service account key is a long-lived secret, so put the file only on hosts that you trust, readable only by the SSH user.
>
> A file or token from a user's gcloud sign-in carries that user's other Google Cloud permissions too. An identity with only `roles/claude.user` can still read and change resources in every workspace in the project. List only hosts that you trust in `sshHostAllowlist`, as described under [Inference credentials on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#inference-credentials-on-the-remote-host).

## Troubleshoot a failed connection

If a message fails, click **View details** on the error to see Google's response. In the first column, find that response, or the error from **Test connection** or from signing in:

| What you see | What to check |
| - | - |
| An "Access blocked" page from Google | The OAuth client ID is right, the client's user type includes this user, and your Google administrator has [allowed the OAuth client](#set-up-in-app-google-sign-in) |
| `Token exchange failed` | The OAuth client secret belongs to the OAuth client ID |
| `Claude didn’t get the access it needs` | The user selected the checkbox on Google's permission page |
| HTTP 400, such as `Invalid workspace ID` | The workspace ID matches the one in the Claude Console, and the project ID and model ID are right |
| HTTP 401 or an expired session, with in-app Google sign-in | The user has signed in again. If the error continues, ask your Google administrator whether a Context-Aware Access rule blocks the OAuth client. |
| HTTP 401 or missing or expired credentials, with another method | The user has a current [gcloud sign-in](#sign-in-with-the-gcloud-cli), the helper script prints a current token, or the credential that the credentials file holds or points to is still valid |
| HTTP 403 | The project ID is right, `claude.googleapis.com` is enabled on the project, and the account has `roles/claude.user` there |
| HTTP 404 | The project ID, workspace ID, and model ID are right, and your organization has access to the model |
| An error that names the credentials file | The file exists at that path on the device |
| `invalid_client` | With in-app Google sign-in, the OAuth client ID is right. With a credentials file, the file holds valid Google credentials. |
