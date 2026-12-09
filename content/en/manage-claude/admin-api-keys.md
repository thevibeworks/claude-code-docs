---
title: Admin API keys and tokens
url: https://platform.claude.com/docs/en/manage-claude/admin-api-keys
description: "Get the credential a program uses to manage your Claude Console or Claude Enterprise organization: an Admin API key or a token with the org:admin scope."
---

**Is this the key you need?** Admin API keys and tokens manage an organization. To call Claude instead, for example to send a message, see [Authentication](https://platform.claude.com/docs/en/manage-claude/authentication).

A program that holds an Admin API key or token can manage your organization. Depending on the credential, it can manage members, invites, and workspaces through the [Admin API](https://platform.claude.com/docs/en/manage-claude/admin-api), read activity records through the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api), or report usage and cost through the [Usage and Cost Analytics API](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api). This page helps you choose the credential and get it.

Which credential you use depends on where you manage your organization: in the Claude Console (`platform.claude.com`) or in Claude Enterprise (`claude.ai`).

| Organization | Use | What it reaches |
| ----- | ----- | ----- |
| A Claude Console organization | A Console Admin API key or a token with the `org:admin` scope | The whole organization |
| A Claude Enterprise organization | An Enterprise Admin API key | What its scopes allow |

On Claude Models on Google Cloud (Anthropic managed) or Claude Platform on AWS, use that platform’s credentials instead of an Admin API key. For the Admin API endpoints you can call on those platforms, see [Cloud platforms](https://platform.claude.com/docs/en/manage-claude/admin-api#cloud-platforms) on the Admin API page. For the Activity Feed on those platforms, see [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api).

There are two kinds of API key, each named for its main job:

| Key | What it works with |
| ----- | ----- |
| **Developer API key** | The APIs that call Claude, such as Messages, Files, and Managed Agents |
| **Admin API key** | The APIs that manage and report on an organization, such as the [Admin API](https://platform.claude.com/docs/en/manage-claude/admin-api) and the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) |

An Admin API key can’t call Claude. The Claude Console calls a Developer API key an “API key” and lists these keys on its **API keys** page.

## Claude Console organizations

An individual Console account can’t create an Admin API key. To use the Admin API, set up an organization, as the Admin API page’s [Availability](https://platform.claude.com/docs/en/manage-claude/admin-api#availability) section describes. In an organization, use one of two credentials to manage the whole organization:

* **A Console Admin API key** fits either an automated job with no [identity provider](https://platform.claude.com/docs/en/manage-claude/authentication#workload-identity-federation) or a tool that takes only a key. The key is a stored secret that belongs to the organization, not to a person. See [Create a key for a Claude Console organization](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#create-a-key-for-a-claude-console-organization).
* **A token with the `org:admin` scope** fits either a person at a terminal or an automated job whose platform has an identity provider. The token is short-lived and acts as a person or a service account. With only this scope, it can’t call Claude. See [Get an access token with the `org:admin` scope](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#get-a-token-with-the-org-admin-scope).

The two differ in a few places:

* Only a Console Admin API key, not a token, reads the Compliance API’s Activity Feed. See [Query the Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed).
* Only a token with the `org:admin` scope manages service accounts and federation.

## Create a key for a Claude Console organization

Before you start:

* You need the admin role in a Claude Console organization. See the Admin API page’s [Organization roles and permissions](https://platform.claude.com/docs/en/manage-claude/admin-api#organization-roles-and-permissions) section.
* If the key needs to read the Activity Feed, enable the Compliance API before you create the key, as [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api) describes. A key created before then can’t read the feed, so replace it with a new one.

<Steps>
  <Step title="Open Admin keys settings">
    Sign in to the Claude Console and go to the [Admin keys](https://platform.claude.com/keys/admin-keys) page (`platform.claude.com/keys/admin-keys`).
  </Step>

  <Step title="Create the key">
    <Warning>
      A key that you create while the [Safety Cases API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#get-access) is available to your organization can also read that organization’s flagged messages and respond to its Safety Cases. You can’t leave this access out, so limit who can create and hold a key.
    </Warning>

    Click **Create admin key**, name the key, select a [key expiration](https://platform.claude.com/docs/en/manage-claude/api-keys#key-expiration), and click **Add**.
  </Step>

  <Step title="Copy and store the secret">
    Copy the displayed secret, which starts with `sk-ant-admin01-`, and store it in your secrets manager. The full secret is shown only once.
  </Step>
</Steps>

### What a Console Admin API key works with

A Console Admin API key manages the Claude Console organization it was created in. The key has no scopes to choose, so a program that holds it can call these APIs:

| API | Use it to |
| ----- | ----- |
| [Admin API](https://platform.claude.com/docs/en/manage-claude/admin-api) | Manage members, invites, workspaces, and [Developer API keys](https://platform.claude.com/docs/en/manage-claude/api-keys) |
| [Usage and Cost Analytics API](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api) | Report token usage and cost |
| [Usage and Cost API](https://platform.claude.com/docs/en/manage-claude/usage-cost-api) (legacy) | Report usage and cost |
| [Rate Limits API](https://platform.claude.com/docs/en/manage-claude/rate-limits-api) | Read your organization’s rate limits and set workspace limits |
| [Claude Code Analytics API](https://platform.claude.com/docs/en/manage-claude/claude-code-analytics-api) | Report on Claude Code productivity |
| [Compliance API Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) | Read organization-wide activity events |

A Console Admin API key can also read and replace the IP allowlist through endpoints that are in beta. See [Manage the IP allowlist with the Admin API](https://platform.claude.com/docs/en/manage-claude/ip-allowlist-api).

A key that you create while the [Safety Cases API](https://platform.claude.com/docs/en/manage-claude/enterprise-frontier-safeguards/safety-cases-api#get-access) is available to your organization also reaches that API.

## Get an access token with the `org:admin` scope

How you get the token depends on who makes the calls:

* **A person at a terminal:** Sign in with the `ant` CLI and the `org:admin` scope, as the following commands show.
* **An automated job whose platform has an identity provider:** Use [Workload Identity Federation](https://platform.claude.com/docs/en/manage-claude/workload-identity-federation). An admin creates a federation rule that grants the `org:admin` scope. See the Manage WIF with the Admin API page’s [Bootstrap a workload to manage WIF](https://platform.claude.com/docs/en/manage-claude/wif-admin-api#bootstrap-a-workload-to-manage-wif) section.

A person needs the admin role to sign in with the `org:admin` scope. For the role a service account needs, see [Permission boundaries](https://platform.claude.com/docs/en/manage-claude/wif-reference#permission-boundaries) on the WIF reference page.

You need the latest version of the `ant` CLI. To check yours, compare the output of `ant --version` with the newest release on the CLI’s [GitHub releases page](https://github.com/anthropics/anthropic-cli/releases). To install the latest version, use one of these methods:

<Tabs noDeepLinks>
  <Tab title="Homebrew (macOS)">
    ```bash
    brew install anthropics/tap/ant
    ```
  </Tab>

  <Tab title="curl (Linux/WSL)">
    For Linux environments, download the release binary directly.

    ```bash
    VERSION=2.18.0
    OS=$(uname -s | tr '[:upper:]' '[:lower:]')
    case $(uname -m) in
      x86_64) ARCH=amd64 ;;
      aarch64) ARCH=arm64 ;;
    esac
    curl -fsSL "https://github.com/anthropics/anthropic-cli/releases/download/v${VERSION}/ant_${VERSION}_${OS}_${ARCH}.tar.gz" \
      | sudo tar -xz -C /usr/local/bin ant
    ```

    You can find all releases on the [GitHub releases page](https://github.com/anthropics/anthropic-cli/releases).
  </Tab>

  <Tab title="go install">
    You can also install the CLI from source with `go install`, which requires Go 1.26.10 or later.

    ```bash
    go install github.com/anthropics/anthropic-cli/v2/cmd/ant@latest
    ```

    `go install` places the binary in `$(go env GOPATH)/bin`. Add that directory to your `PATH` if it isn’t already there:

    ```bash
    export PATH="$PATH:$(go env GOPATH)/bin"
    ```
  </Tab>
</Tabs>

On Windows, you can install the CLI inside [Windows Subsystem for Linux (WSL)](https://learn.microsoft.com/windows/wsl/install) with the Linux steps. If you sign in with the CLI inside WSL, also run your code there so that it finds your sign-in.

Unlike a usual sign-in, which works in one workspace, an admin sign-in can make changes across your organization.

The following commands change environment variables, so run them in a shell that you keep for administration. They list your profiles, unset `ANTHROPIC_API_KEY`, sign in under a separate profile with the `org:admin` scope, and export the token. The `--admin` flag in the `ant auth login` command adds the `org:admin` scope to the scopes that a sign-in already requests.

The sign-in also makes the `admin` profile the CLI’s active profile. Your other shells use it too. Until you switch back, clients in those shells that use the active profile, such as the `ant` CLI, can run as an admin.

```bash CLI
# List your profiles. An asterisk marks the active one.
# Note it, so that you can switch back later:
ant profile list

# Unset the API key variable.
# While that variable is set, the SDK and the CLI use the key and not the token:
unset ANTHROPIC_API_KEY

ant auth login --profile admin --admin
export ANTHROPIC_AUTH_TOKEN=$(ant auth print-credentials \
  --profile admin --access-token)
```

In this shell, the SDK and the `ant` CLI send the exported token on every call, whichever profile is active.

For organization webhooks, sign in another way, as the [Sign in for organization webhooks](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#sign-in-for-organization-webhooks) section describes.

### Renew the access token and clean up

The token in `ANTHROPIC_AUTH_TOKEN` is short-lived, and nothing renews it there. When requests start to return 401, follow these steps:

1. Rerun the `export` command, which gets a new token if the old one has expired.
2. If requests still return 401, sign in again with the same `ant auth login` command that you used, and rerun the `export` command.

When you finish your admin work, undo what the sign-in commands changed. What to run for the active profile depends on whether you have a profile other than the one you signed in under:

* **You have another profile:** Switch back to the profile that was active before you signed in. If it was `default`, run `ant profile activate default`.
* **You have no other profile:** `ant auth logout --all` revokes the tokens on the server and removes every profile and credential. Run it so that the profile you signed in under doesn’t stay the active one.

If you switched back, the profile you signed in under keeps its credential on disk. If you won’t need that credential for your next admin session, run `ant auth logout --profile` with the profile’s name, such as `admin`. That revokes its tokens on the server and deletes the credential.

The `unset` and `export` commands changed environment variables only in the shell where you ran them. To undo them, do one of these:

* Close that shell.
* To keep using the shell, unset `ANTHROPIC_AUTH_TOKEN`, and set `ANTHROPIC_API_KEY` again if you use it.

### Sign in for organization webhooks

The [organization webhooks](https://platform.claude.com/docs/en/manage-claude/organization-webhooks) endpoints accept an `org:admin` token. The token must be scoped to the default workspace or to no workspace. See that page’s [Before you start](https://platform.claude.com/docs/en/manage-claude/organization-webhooks#before-you-begin) section. To get a token that isn’t scoped to a workspace, run the sign-in commands earlier on this page with two changes:

* In the `ant auth login` command, pass `--scope "org:admin"` in place of `--admin`.
* Use another profile name, such as `webhooks`, in both the `ant auth login` and `ant auth print-credentials` commands.

With only the `org:admin` scope, that profile can’t call Claude or run your usual commands.

## Claude Enterprise organizations

In a Claude Enterprise organization, the Admin API and the Compliance API take an Enterprise Admin API key. So does every other API listed on the [Enterprise Admin API key scopes](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes) page.

## Create a key for a Claude Enterprise organization

A key that holds only Compliance API scopes is also called a Compliance Access Key. A key that holds only `read:analytics` is also called an Analytics API key.

Before you start:

* You need the primary owner or organization owner role in a Claude Enterprise organization. See the User management page’s [Organization roles](https://platform.claude.com/docs/en/manage-claude/user-management#organization-roles) section.
* A primary owner can select any scope. An organization owner can select only Compliance API scopes and only on a key for their own organization. See [Who can select which scopes](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes#who-can-select-which-scopes) on the Enterprise Admin API key scopes page.
* If the key needs Compliance API scopes, first enable the Compliance API, as [Set up the Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api-access#set-up-the-compliance-api) describes.
* If the key needs `read:analytics`, first get access to the Claude Enterprise Analytics API. See [Get access to the Claude Enterprise Analytics API](https://platform.claude.com/docs/en/manage-claude/analytics-api#get-access-to-the-claude-enterprise-analytics-api).

### Key access

A key that you create in claude.ai is for your organization only. For a key that works across all organizations under your parent organization, see [Keys under Centralized Management](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#keys-under-centralized-management).

### Create the key in claude.ai

<Steps>
  <Step title="Choose the scopes">
    List every scope your program needs. For what a scope allows, see [Enterprise Admin API key scopes](https://platform.claude.com/docs/en/manage-claude/enterprise-admin-api-key-scopes). You can’t add a scope to the key later.
  </Step>

  <Step title="Open API settings">
    Sign in to claude.ai and open your organization’s [API settings](https://claude.ai/admin-settings/api-access), at **Organization settings** > **API**. Find the **Keys** section.
  </Step>

  <Step title="Name the key and select its scopes">
    Click **Create key**, name the key, and select its scopes.
  </Step>

  <Step title="Create the key">
    Click **Create**. If the key has the `delete:compliance_user_data` scope, also click **Confirm and create key**.
  </Step>

  <Step title="Copy and store the secret">
    Copy the displayed secret, which starts with `sk-ant-api01-`, and store it in your secrets manager. The full secret is shown only once.
  </Step>
</Steps>

## Keys under Centralized Management

To create a key that works across all organizations under your parent organization, your parent organization must be enrolled in [Centralized Management](https://support.claude.com/en/articles/18232924-get-started-with-centralized-management) and include a Claude Enterprise organization. Otherwise, create a key in each organization. Existing keys from claude.ai or the Claude Console that work across all organizations keep that access.

Create and delete these keys on the [API keys page of admin.claude.com](https://admin.claude.com/api-keys), under **Identity and access**. The role you need depends on the key’s scopes:

* **Compliance API scopes:** parent organization owner
* **Group scopes only:** parent organization owner or admin

If the key replaces one with the `read:org_audit` scope, select `read:compliance_activities`, `read:compliance_user_data`, `read:compliance_org_data`, and `read:rbac_groups` instead. To read members, invites, or custom roles, also create a `read:members` key in each organization.

## Create a key for a parent organization

A `read:analytics` key at the parent organization level is only available with Centralized Management. The parent organization also needs at least one organization on the Claude Enterprise plan.

A parent organization owner or admin creates the key under **Identity and access** on the [API keys](https://admin.claude.com/api-keys) page of admin.claude.com. Click **Create key**, name the key, and select the `read:analytics` scope to [report usage and cost across the parent organization](https://platform.claude.com/docs/en/manage-claude/usage-cost-analytics-api#report-across-a-parent-organization).

## Use the key or access token

Send a key or a token in the `Authorization` header as `Bearer <credential>`. A key also works in the `x-api-key` header. Each API’s page has complete request examples.

If a key lacks a scope that an endpoint needs, the call fails with `403 Forbidden`. The error message names the scopes the endpoint accepts.

## Replace an Admin API key

An Enterprise Admin API key doesn’t expire. To replace a key of either kind, follow these steps:

1. **Create a new key.** Follow this page’s steps for your kind of organization. To replace a key that reads other organizations too, see [Keys under Centralized Management](https://platform.claude.com/docs/en/manage-claude/admin-api-keys#keys-under-centralized-management).

2. **Switch your program to the new key.** Check that its calls succeed.

3. **Delete the old key.** Where you delete it depends on its kind:

   * **Console Admin API key:** Delete it on the [Admin keys](https://platform.claude.com/keys/admin-keys) page in the Claude Console.
   * **Enterprise Admin API key:** Delete it in your organization’s [API settings](https://claude.ai/admin-settings/api-access) in claude.ai, at **Organization settings** > **API**.
