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

# Deploy with Enterprise Admin Console

> Manage your organization's Claude Desktop 3P configuration centrally with the Enterprise Admin Console, hosted by Anthropic

> [!NOTE]
>
> To use the Enterprise Admin Console, contact your Anthropic representative to have an organization provisioned.

With the Enterprise Admin Console, Anthropic hosts your organization's [Claude Desktop 3P](https://claude.com/docs/third-party/claude-desktop/overview.md) configuration, and your administrators manage it centrally instead of pushing files to each device. You sign in to the console in a browser and choose your inference provider, the app's settings, and which groups of users get which settings, rather than authoring an [MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md) profile or running a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md). Your users sign in to Claude Desktop with their work account, through your single sign-on if you connect it. The app then downloads the settings that apply to them and sends every model request to your provider.

Prompts, responses, and files go to your inference provider, as they do with MDM or a bootstrap server. Anthropic holds your user list and the settings you save. If you turn on usage analytics, Anthropic also holds token and session counts from your users' apps. Anthropic never holds provider credentials such as API keys or your users' tokens. For more of what Anthropic stores, see [Where your data goes](#where-your-data-goes).

## How it works

Anthropic creates a Claude Enterprise organization for your deployment and invites a Primary Owner. Your administrators sign in to that organization at [claude.ai](https://claude.ai) and manage users, groups, single sign-on, and the Claude Desktop configuration under **Organization settings**. Users are provisioned a Claude account only to sign in and receive their settings.

The console works with Claude Desktop on macOS, Windows, and Linux, where the app is in [beta](https://code.claude.com/docs/en/desktop-linux).

## Where your data goes

These are the main kinds of data in an Enterprise Admin Console deployment, and whether Anthropic stores each one.

| Data | Does Anthropic store it? |
| - | - |
| Prompts, model responses, and tool inputs and outputs | **Depends on the provider.** They go to your inference provider, and tool calls go to the connectors you configure. If you configure the [remote Microsoft 365 connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365.md#remote-connector), which Anthropic hosts, the connector's tool inputs and outputs pass through Anthropic's infrastructure. For Microsoft Foundry, Anthropic operates the Claude models and handles conversation data as an independent processor for Microsoft. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider) for each provider's data path. |
| Conversation history, projects, memory, and uploaded files | **No.** They stay on the device. To take them to another device, see [Move a user to a new device](https://claude.com/docs/third-party/claude-desktop/data-storage.md#move-a-user-to-a-new-device). |
| Credentials for your inference provider and MCP servers, such as API keys, bearer tokens, and secrets | **No**, except the client secret of a Google Desktop-app OAuth client, which Google doesn't treat as confidential. You can enter one for [Google sign-in to your provider](#choose-how-users-authenticate-to-your-provider) or for a [managed MCP server that signs in with Google](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md#where-the-client-secret-goes). Keep every other credential on users' devices. The console refuses to save a credential that it recognizes. |
| API keys for your Claude organization, which you create under [**Organization settings > API**](https://claude.ai/admin-settings/api-access) | **Yes**, as a hash, not the key itself. Anthropic also stores each key's name and scopes, a hint made of the key's first and last few characters, and who created, disabled, or deleted the key and when. |
| Plugin and skill content | **No.** It stays in your own repositories or on devices. The console stores marketplace locations and installation settings, not content. |
| OpenTelemetry export, if you configure a collector | **No.** It goes to your collector only. |
| User accounts (name and work email), group membership, and administrator roles | **Yes.** Anthropic also stores each request to join your organization and each invitation, including the invited person's email address and role. |
| Sign-in records: browser sessions, sign-in attempts, and the tokens that Anthropic issues to users' apps at sign-in | **Yes.** Anthropic stores a hash of each session's secret and of each token, not the value itself. A record can include details such as the person's email address, IP address, user agent, location down to the city, sign-in method, and the time. |
| **Organization settings** other than the Claude Desktop configuration | **Yes.** Anthropic stores settings such as your organization's name and logo, allowed email domains, how people can join, your IP allowlist, session length, your help contact's name and email address, and single sign-on and SCIM connections. |
| The configuration your administrators save, organization-wide and per group | **Yes.** Anthropic delivers it to users' apps. It contains no credentials other than a Google Desktop-app OAuth client secret, if you enter one. |
| Your Claude organization's audit logs: events such as Claude sign-ins and sign-outs, invitations, role changes, and group changes | **Yes**, whether or not the [**Compliance API**](#audit-administrator-changes) switch is on. An event can include details such as the names and email addresses of the people involved, and the IP address, device ID, and user agent of the person who acted. To export the logs, see [Export audit logs](#export-audit-logs). |
| The Compliance API's Activity Feed: events such as Claude sign-ins, role changes, and saves of the Claude Desktop configuration and permission policies | **Yes**, for events that happen while the [**Compliance API**](#audit-administrator-changes) switch is on. Turning the switch off doesn't delete events that Anthropic has already recorded. An event can include details such as the email addresses of the people involved, and the IP address and user agent of the person who acted. |
| Essential telemetry (crash and error reports) and non-essential telemetry (product analytics) from Claude Desktop | **Yes**, unless you turn them off on the **Telemetry & updates** page. Neither contains prompt or response content. [Telemetry and egress](https://claude.com/docs/third-party/claude-desktop/telemetry.md) describes what each category contains. |
| Service logs for the console, Claude sign-in, and the requests that users' apps send to Anthropic | **Yes.** A log entry can include details such as organization and account IDs, IP address, user agent, the time, and the API route called and its result. Anthropic also keeps analytics of the console and Claude sign-in, such as pages that a person views and actions that they take. The telemetry switches on the **Telemetry & updates** page don't affect these logs or analytics. |
| Usage analytics: session, token, and estimated-cost counts per user, conversation, and model | **Yes**, if you turn on the **Report desktop usage to this organization** switch on the **Telemetry & updates** page. The switch is off by default. Users' apps report new counts only while the switch is on, and turning the switch off doesn't delete counts that Anthropic has already received. If an administrator [deletes the stored counts](#usage-analytics), Anthropic keeps a record of the request. The counts contain no prompt, response, or file content. [Usage analytics](#usage-analytics) lists exactly what each report contains. |
| Settings downloads by Claude Code outside Claude Desktop: the user's Claude account ID, the time, and the Claude Code version | **Yes**, while the **Report desktop usage to this organization** switch is on, for users whom you [allow to sign in from Claude Code](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#turn-on-sign-in-from-claude-code). The sign-in and the switch are off by default. Anthropic keeps each record for 365 days. [Claude Code settings downloads](#claude-code-settings-downloads) lists what each record contains and how to delete the records. |
| Logs of [site safety check](https://claude.com/docs/third-party/claude-desktop/browser.md#site-safety-check) requests from Claude in Chrome and the built-in browser | **Yes.** The logs contain the user's account ID, IP address, the timestamp of the request, and the user's OS/Chrome version. When a checked site is on Anthropic's site safety list, Anthropic also keeps a separate record that includes the site's host name, with no account ID, organization ID, or IP address. |
| Messages that your administrators or users send to Anthropic support from claude.ai | **Yes.** Anthropic and its support vendor store each conversation. A conversation can include the sender's name, email address, account ID, and role, and details of your organization such as its name and plan. |
| Details that Anthropic's support vendor receives whether or not anyone contacts support | **Yes.** Anthropic sends the vendor a record with details such as your organization's ID, name, plan, creation time, and a count of members and pending invitations. Anthropic sends the record when your organization is created and again at some later events, such as when a person accepts an invitation. When a person opens the user menu on claude.ai, the page loads the vendor's chat script. Through the script, the vendor receives details such as the person's name, email address, account ID, and role, and the organizations that the person belongs to. |

The app contacts `api.anthropic.com` at every launch to check the user's sign-in and download the configuration. While the app runs, it contacts `api.anthropic.com` again every 10 minutes by default to check for configuration changes.

The app contacts `claude.ai` when the user signs in. The `claude.ai` sign-in and approval pages load their scripts from `assets-proxy.anthropic.com` and run a browser check from `hcaptcha.com` and `*.hcaptcha.com`. If the two `hcaptcha.com` hosts are blocked, signing in can fail with a message that the browser couldn't be verified, whichever sign-in method your organization uses. Cloudflare can check the browser before a `claude.ai` page loads, and the check loads from `challenges.cloudflare.com`.

In addition to the hosts listed on [Telemetry and egress](https://claude.com/docs/third-party/claude-desktop/telemetry.md), devices need to reach `api.anthropic.com`, `claude.ai`, `assets-proxy.anthropic.com`, `hcaptcha.com`, `*.hcaptcha.com`, and `challenges.cloudflare.com`. If you use single sign-on, devices also need to reach `api.workos.com` and `sso.claude.com`. While usage analytics is on, the app also sends its token and session counts to `api.anthropic.com` every few minutes during use and when it quits, so usage analytics needs no additional firewall entry.

## Get set up

Contact your Anthropic representative to have an organization provisioned for your deployment. The Primary Owner receives an email invitation, signs in at [claude.ai](https://claude.ai), and finds an empty organization to configure.

If your company already has a Claude organization that has verified your email domain, usually a Claude Enterprise organization, name that organization's Primary Owner as the Primary Owner of the new one too. The new organization then appears as an additional organization alongside your existing one and uses the existing organization's single sign-on connection, SCIM directory, and verified domains. Your existing organization is not changed. If no existing organization has verified the email domain of the person you name, the new organization starts with its own sign-in settings.

You can ask for more than one organization, for example a test organization alongside your production one. To share single sign-on and verified domains across them, [verify the Primary Owner's email domain](https://support.claude.com/en/articles/13132885-set-up-single-sign-on-sso) in the first organization before you ask for the next, and name the same Primary Owner. Organizations with separate sign-in settings can't verify the same domain.

## Connect your identity provider

Set up single sign-on before inviting users, as described in [Set up single sign-on](https://support.claude.com/en/articles/13132885-set-up-single-sign-on-sso). Users then sign in to Claude Desktop through your identity provider, and you can provision them with SCIM. Single sign-on is recommended rather than required. Without it, invited users sign in with their work email address through the standard Claude sign-in, such as a sign-in link emailed to them.

A new organization starts set to **Invite only**, so only people you invite can join. For a pilot, keep that setting and invite the people you want. For a wider rollout, let people join automatically the first time they sign in through your identity provider (just-in-time provisioning), or sync them from your identity provider's directory with SCIM, as described in [Set up JIT or SCIM provisioning](https://support.claude.com/en/articles/13133195-set-up-jit-or-scim-provisioning).

When the new organization shares your existing organization's single sign-on connection, as described under [Get set up](#get-set-up), you still choose, separately for each organization, how people join it and which groups from your identity provider it uses. Groups synced from your identity provider through SCIM appear among the organization's groups and can have their own settings, as described under [Per-group permission policies](#per-group-permission-policies).

The Claude sign-in is separate from the sign-in to your inference provider or gateway, and the app never sends Claude account credentials or tokens to your provider. Users sign in to Claude to receive their settings. They then authenticate to your provider the same way they do with MDM or bootstrap delivery.

## Configure Claude Desktop

Sign in at [claude.ai](https://claude.ai), switch to the organization, and open **Organization settings**. The **Desktop 3P** section in the left navigation has one page per settings area, listed under [What you can configure](#what-you-can-configure). Each field sets one of the documented [configuration keys](https://claude.com/docs/third-party/claude-desktop/configuration.md), and the console checks values as you type and again when you click **Save changes**.

> [!NOTE]
>
> Save the **Connection** page, where you choose your inference provider, before the other pages. The console doesn't accept **Save changes** on any other page until a connection is saved. A user who signs in to Claude Desktop and clicks **Restart** before a connection is saved stays in standard Claude Desktop instead of switching to your configuration. After you save the connection, ask those users to quit and reopen Claude Desktop, then restart when prompted.

### Start from an existing configuration file

If you already deploy Claude Desktop with an MDM profile, a bootstrap server, or a configuration built in the app, upload that configuration instead of entering each setting again. On the **Connection** page, click **Import configuration…**, then choose the file or paste its text. The console reads JSON, `.reg` files, `.mobileconfig` profiles, and XML `.plist` files. Get the file from the place where your configuration is today:

* **Configuration built in Claude Desktop**: on the workstation where you built it, go to **Developer → Configure Third-Party Inference… → Export → JSON config**
* **Organization-managed device**: on a device where an MDM profile or registry policy sets the Claude Desktop configuration, open the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window), then go to **Export → JSON config (redacted)**. This option requires Claude Desktop 4.23118.0 or later. If you don't see it, follow the **Windows registry policy**, **macOS profile**, or **Linux device** item instead. The file masks the values of API key, token, and header settings. Before you upload or share the file, check its URLs, arguments, and text fields for other secrets.
* **Windows registry policy**: choose the `.reg` file that you deploy. If you set the policy with Group Policy or Intune, use a device that has the policy. Open Command Prompt in a folder that doesn't sync to a cloud drive, then run this command:

  ```bat Command Prompt theme={null}
  reg export HKLM\SOFTWARE\Policies\Claude claude-policy.reg /y
  ```

  The command writes `claude-policy.reg` to that folder. Choose that file. If the command doesn't write a file, or the console doesn't read any settings from the file, replace `HKLM` with `HKCU` in the command to read user policy. `claude-policy.reg` holds every value in plain text, including any credential that the policy sets, so delete it after the upload.
* **macOS profile**: choose the `.mobileconfig` profile or XML `.plist` file that your MDM deploys. If the profile is signed or the `.plist` file is in binary format, the console shows the command that converts it.
* **Bootstrap server**: use the JSON that your server returns
* **Linux device**: use the `/etc/claude-desktop/managed-settings.json` file
* **Another source**: write the JSON yourself. Put the keys at the top level, with names exactly as in the [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md).

The console fills in the matching settings and lists anything in the file that it can't store, such as credentials, bootstrap keys, and values that are set automatically from your organization, like the display name. It then shows every change against the saved configuration, and replaces the configuration when you click **Replace configuration**. If the connection in the file can't be stored, for example because it relies on an API key or token in the file, the console keeps your saved connection instead.

If the configuration was built in Claude Desktop, check the **Automatically import earlier third-party sessions** switch on the **Capabilities** page after the upload. A configuration built there can mark this switch as off even if nobody turned it off, and the console keeps the value from the file.

To move the devices and users of an existing fleet to this configuration, see [Migrate an existing fleet to the admin console](#migrate-an-existing-fleet-to-the-admin-console).

### What you can configure

From the console you can set the same [configuration keys](https://claude.com/docs/third-party/claude-desktop/configuration.md) that MDM and bootstrap delivery support, apart from the items listed under [Limitations](#limitations). The **Desktop 3P** section of the left navigation has these pages:

| Page | What you configure there |
| - | - |
| **Connection** | The inference provider ([gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md), [Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/bedrock.md), [Bedrock Mantle](https://claude.com/docs/third-party/claude-desktop/mantle.md), [Google Cloud's Agent Platform](https://claude.com/docs/third-party/claude-desktop/vertex.md), or [Microsoft Foundry](https://claude.com/docs/third-party/claude-desktop/foundry.md)), its endpoint, region, or project, how users authenticate to it, custom request headers, and, under **Models**, the model list, default model, model discovery, and cost-estimate rates. **Desktop sign-in** on this page holds the **Require this organization in Claude Desktop** switch described under [Users in more than one Claude organization](#users-in-more-than-one-claude-organization). |
| **Capabilities** | Whether [Unified Claude](#unified-claude-in-the-admin-console) and Code are available, the folders and network hosts the app may use, permission modes and built-in tool policy, the [built-in browser](https://claude.com/docs/third-party/claude-desktop/browser.md#manage-the-built-in-browser-from-the-enterprise-admin-console) and its site permissions, whether users may add their own skills and plugins, [skill scanning](https://claude.com/docs/third-party/claude-desktop/extensions.md#skill-scanning), [Design and Slides](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md), organization instructions, and [**Claude.ai data import**](https://claude.com/docs/third-party/claude-desktop/import.md) |
| **Connectors** | Managed MCP servers, including the [built-in connectors](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md), whether users may add their own MCP servers, and desktop extension policy |
| **Telemetry & updates** | Which telemetry categories go to Anthropic, whether users' apps report [usage analytics](#usage-analytics) to your organization, OpenTelemetry export to your collector, update policy, the [configuration relaunch window](#configuration-updates), the configuration re-check interval, and [how much of the configuration devices keep on disk](#configuration-kept-on-devices). **Compliance** on this page holds the [**Export audit logs**](#export-audit-logs) row. |
| **Limits** | A per-user token limit and its window, and [automatic deletion of idle sessions](https://claude.com/docs/third-party/claude-desktop/data-storage.md#automatic-deletion-of-idle-sessions) |
| **Appearance** | Banner text and colors, end-user attribution, and whether the app shows feature announcements and configuration deprecation warnings |
| **Plugins** | The [plugin marketplaces](#plugin-marketplaces) that users' apps fetch, and how each one installs |

The console refuses API keys, tokens, and secrets anywhere in the configuration, including in request headers and MCP server settings. The one exception is the client secret of a Google Desktop-app OAuth client, for [Google sign-in to your inference provider](#choose-how-users-authenticate-to-your-provider) or a [managed MCP server that signs in with Google](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md#where-the-client-secret-goes), which Google doesn't treat as confidential. Users authenticate to your provider on the device, as described under [Choose how users authenticate to your provider](#choose-how-users-authenticate-to-your-provider).

A setting takes effect only on Claude Desktop releases that support it, so a device on an earlier release gets a new restriction only after it updates. The [configuration changelog](https://claude.com/docs/third-party/claude-desktop/configuration-changelog.md) lists the release that added each key.

Most of these settings can also differ per group of users, on the **Permission policies** page under **People**, as described under [Per-group permission policies](#per-group-permission-policies).

Claude Code in the terminal follows some of these settings after a developer signs in from their terminal, as described in [Manage Claude Code in the terminal from the Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md). Claude for Microsoft 365 uses some of these settings after a user signs in to your organization from the Office add-in, as described in [Manage Claude for Microsoft 365 from the Enterprise Admin Console](https://claude.com/docs/office-agents/admin-console.md).

### Choose how users authenticate to your provider

> [!TIP]
>
> Choose an interactive sign-in wherever your provider offers one. It is the recommended credential kind for a deployment managed from the console. Users sign in inside the app with their own accounts, and there is no shared credential to distribute to devices or rotate.

The console never holds a provider credential. The **Credential kind** field on the **Connection** page tells Claude Desktop how each user's device obtains one. It offers the kinds your provider supports:

* **Interactive sign-in**: in the app
* **Identity provider sign-in (OIDC)**: for example, for [Amazon Bedrock behind an authenticating proxy](https://claude.com/docs/third-party/claude-desktop/bedrock.md#sign-in-with-your-identity-provider)
* **Workforce Identity**: Google Cloud's Agent Platform only
* **Cloud vendor profile**: an AWS profile or Google Cloud credentials file already on the device
* **Helper script**: a [credential helper](https://claude.com/docs/third-party/claude-desktop/credential-helper.md) on the device

Static API keys and bearer tokens aren't offered, because the console refuses to store them. The same **Connection** settings go to every user, so a credential kind that depends on something present on each device works only if your device management puts it there.

| Provider | Recommended credential kind | Credential fields on the **Connection** page | What users do at first launch |
| - | - | - | - |
| [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md#single-sign-on-with-your-identity-provider) | **Interactive sign-in** with your identity provider | **Gateway SSO IdP (OIDC)** with your identity provider's issuer URL and the client ID of the application you registered for Claude Desktop | The app shows a **Sign in with your organization** button that opens your identity provider's sign-in page in the browser. After sign-in, the app sends that user's token to your gateway on every request, and your gateway validates it. |
| [Amazon Bedrock](https://claude.com/docs/third-party/claude-desktop/bedrock.md#in-app-aws-sign-in) | **Interactive sign-in** through IAM Identity Center | **AWS SSO start URL**, **AWS SSO region**, **AWS SSO account ID**, and **AWS SSO role name** | The app shows a **Sign in with AWS** page and the user approves in the browser. No AWS CLI is needed. |
| [Google Cloud's Agent Platform](https://claude.com/docs/third-party/claude-desktop/vertex.md#in-app-google-sign-in), users with Google accounts | **Interactive sign-in** with Google | **Vertex OAuth client ID** and **Vertex OAuth client secret** from a Desktop-app OAuth client in your own Google Cloud project. Google doesn't treat a Desktop-app client secret as confidential, so the console accepts it. | The app shows a **Sign in with Google Cloud** page and the user approves Google's consent screen in the browser |
| [Google Cloud's Agent Platform](https://claude.com/docs/third-party/claude-desktop/vertex.md#in-app-workforce-identity-sign-in), users who sign in with another identity provider | **Workforce Identity** | **Workforce Identity audience** and **Workforce Identity IdP (OIDC)** with your identity provider's issuer URL and client ID | The app shows a **Sign in with Google Cloud** page and the user signs in to your identity provider in the browser. No Google identity is needed. |
| [Microsoft Foundry](https://claude.com/docs/third-party/claude-desktop/foundry.md#in-app-entra-id-sign-in) | **Interactive sign-in** with Microsoft Entra ID | **Entra ID tenant ID** and **Entra ID client ID**, and optionally **Entra ID sign-in flow** | The app shows a **Sign in with Microsoft** page and the user signs in with a device code, in the browser, or through the operating system's account picker |
| [Bedrock Mantle](https://claude.com/docs/third-party/claude-desktop/mantle.md) | **Helper script**, because Mantle has no interactive sign-in | **Helper script** with the absolute path of a script that prints the bearer token | The app shows no sign-in page and runs the script whenever it needs a token |

Tokens from these sign-ins are stored only on the user's device. The linked provider pages cover setup at the provider, network egress, and session lifetime for each option.

Some gateways [act as the authorization server](https://claude.com/docs/third-party/claude-desktop/gateway.md#single-sign-on-configuration-keys) and run their own sign-in, as a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) does. For such a gateway, choose **Interactive sign-in** on the **Connection** page and leave the **Gateway SSO IdP (OIDC)** field empty. Claude Desktop then signs users in through the gateway.

#### When a helper script is the right choice

Choose **Helper script** for Bedrock Mantle, or when the credential for your gateway or provider can only come from tooling that runs on the device, such as an internal secret broker. The console stores the script's path, not the script. Install the script at that absolute path on every device through your software distribution, in a location that users can't modify, for example `/usr/local/bin/corp-cred-helper` on a macOS fleet or `C:\Program Files\Corp\cred-helper.cmd` on a Windows fleet. For a fleet of macOS and Windows devices, put the Windows path in **Helper script (Windows)**. Windows devices run that script in place of the one in **Helper script**. Claude Desktop runs the script under the user's operating-system account, so anything that differs per user, such as reading that user's home folder or keychain, belongs inside the script.

#### Managed MCP servers that need authentication

A managed MCP server that supports OAuth needs nothing on the device. Set **OAuth** on the server's entry on the **Connectors** page to **Auto-register (dynamic client registration)** or **Bring your own client**, and Claude Desktop signs each user in through the browser, as described under [OAuth sign-in](https://claude.com/docs/third-party/claude-desktop/extensions.md#oauth-sign-in).

For a server that needs a secret, enter the absolute path of an on-device helper script that prints the secret, in the field for that kind of secret:

* **A confidential OAuth client secret**: the **Client secret helper script** field
* **A request header that carries a token**: the **Headers helper script** field
* **Environment variables for a local server**: the **Environment helper script** field

The [`managedMcpServers` schema](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) describes each script's output format. Install each script at the same absolute path on every device, as with the script in **Helper script** on the **Connection** page. [Set up sign-in for managed MCP servers](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md) explains how to tell whether a server needs a client ID or also a client secret.

### Localhost base URLs

The **Gateway base URL**, **Bedrock base URL**, and **Vertex AI base URL** fields on the **Connection** page take an `https://` URL. They also accept an address on the device itself (`localhost`, `127.0.0.1`, or `[::1]`) over `https://` or `http://`, for example `http://localhost:4000`. Use a localhost address only when your organization runs a proxy or tunnel to your provider on every device in the deployment, because Claude Desktop sends model requests to whatever program answers at that address on each device.

A localhost address in these fields requires Claude Desktop 1.52386.0 or later on every device, so update your devices before you save a localhost address.

### Per-group permission policies

The **Permission policies** page, under **People** in the left navigation, applies different settings to users in specific groups. You can add policies after you save the organization-wide settings on the **Connection** page, and each group can have one policy. Click **Add permission policy**, pick a group, and set only the settings that should differ. Every other setting comes from the organization-wide settings.

A policy can, for example, turn Code on or off, narrow the model list and the managed MCP servers to a subset by name, and change built-in tool settings, network allowlists, telemetry, token limits, the banner, and **Claude.ai data import**. The inference connection (the provider, its endpoint, and how users authenticate to it) is organization-wide, and a policy can't add models or managed MCP servers that the organization-wide settings don't define. A policy's list of plugin marketplaces replaces the organization-wide list, so add to the policy each marketplace that the group needs.

Policies are ranked in the order shown on the page, and you drag them to change the ranking. When a user belongs to several listed groups, each kind of setting follows its own rule:

* **Most settings, including the model list**: each setting comes from the highest-ranked of the user's policies that sets it, and lower-ranked policies fill in only what the higher ones leave unset.
* **Managed MCP servers**: these combine, so the user keeps every server that any of their policies selects.
* **OpenTelemetry settings, token limit, banner, Auto mode rules, and Claude.ai data import settings**: for each of these, only the highest-ranked policy that sets any part of it applies. That policy supplies the parts it sets. Every other part keeps the organization-wide value, even when a lower-ranked policy sets that part.

For example, if the Traders policy (ranked first) turns Code off and selects the wiki server, and the Analysts policy (ranked second) sets a token limit and selects the tickets server, a user in both groups has Code off, the Analysts token limit, and both servers. Everything these policies leave unset comes from the organization-wide settings, and a user in no listed group gets the organization-wide settings unchanged. Groups are managed on the **Groups** page under **People**, including groups synced from your identity provider.

### Unified Claude in the admin console

[Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) combines Chat and Cowork into one experience. It is [on by default](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#enabling-unified-claude) in current versions of Claude Desktop.

To turn it on or off for your organization, open **Organization settings**, go to the **Capabilities** page under **Desktop 3P**, and use the **Unified Claude** switch under **Allowed surfaces**. Then click **Save changes**. Turning the switch off turns off Chat and Cowork. Code is not affected.

A group's policy has its own **Unified Claude** switch in its **Capabilities** section.

> [!WARNING]
>
> The **Unified Claude** switch replaces the **Chat**, [**Advanced file analysis**](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis), and **Cowork** switches, which the console no longer shows. If you haven't saved the **Unified Claude** switch, your earlier settings decide what members get in current versions of Claude Desktop:
>
> * **Chat or Cowork was on**: members get Unified Claude, with Cowork, even if you turned Cowork off.
> * **Only Code was on, with Cowork and Chat turned off**: members keep only Code. The console keeps Unified Claude off for them, with no end date. You don't need to do anything.

Turning the switch on saves [`desktopHome`](https://claude.com/docs/third-party/claude-desktop/configuration#desktophome) as `standard`. Turning it off saves it as `off`. Users' apps pick up the change as described under [Configuration updates](#configuration-updates).

### Plugin marketplaces

On the **Plugins** page under Desktop 3P, list the [plugin marketplaces](https://claude.com/docs/third-party/claude-desktop/extensions.md#plugin-marketplaces-admin) that users' apps should fetch. The marketplaces you add are git repositories, or a `marketplace.json` file and plugin archives on an HTTPS origin you control. The **Add** menu also offers Anthropic's public plugin marketplaces under **Curated by Anthropic**, and Salesforce's under **From partners**, which [Connect to Salesforce](https://claude.com/docs/third-party/claude-desktop/connectors-salesforce.md) walks through. The app does not add these marketplaces on its own in third-party mode.

### Telemetry defaults

The telemetry categories, keys, and egress hosts on [Telemetry and egress](https://claude.com/docs/third-party/claude-desktop/telemetry.md) apply unchanged. Essential and non-essential telemetry are on until you turn them off on the **Telemetry & updates** page. The **Keep only your organization ID and restrictions on disk** switch on the same page also stops crash reports, as described under [Configuration kept on devices](#configuration-kept-on-devices). The app attributes crash reports and product analytics to your organization automatically, and also attributes product analytics to the signed-in user's Claude account. An OpenTelemetry collector that you configure on the same page must use an `https://` endpoint.

### Configuration kept on devices

From Claude Desktop 2.7032.0, each device keeps a copy of part of the last configuration it downloaded from the admin console, and applies it at the next launch, before the app has downloaded the current configuration. The copy holds your organization's ID and name, the **Block essential telemetry** and **Block nonessential telemetry** switches, the **Microsoft 365 native sign-in broker** and **Default Quick Entry shortcut** settings, and some restrictions, such as **Block nonessential services** turned on or **Allow local MCP servers** turned off. From Claude Desktop 7.37095.0, those restrictions include **Block auto-updates** turned on. The copy doesn't hold lists, such as the folders and network hosts the app may use, or whether Chat, Cowork, and Code are available. Signing out of Claude Desktop deletes the copy.

To keep less on devices, open **Organization settings**, go to the **Telemetry & updates** page under **Desktop 3P**, and turn on the **Keep only your organization ID and restrictions on disk** switch. The copy then holds only your organization ID and restrictions. Releases before 2.7032.0 keep the whole configuration except secrets, and ignore the switch.

When you turn on the switch, a running app trims its copy at its next configuration check (every 10 minutes by default), without a relaunch. An app that isn't running trims its copy at the next launch that downloads the configuration. Turning on the switch has two effects for users:

* From the first launch after a device trims its copy, the app sends no crash reports to Anthropic, even while the **Block essential telemetry** switch is off. Error stack traces and performance timings still leave the device while the **Block essential telemetry** switch is off. An app that is already running keeps sending crash reports until it relaunches. For support, you then collect logs from affected devices yourself, as described under [Essential telemetry](https://claude.com/docs/third-party/claude-desktop/telemetry.md#essential-telemetry).
* The sign-in screen can't show your organization's name until the app has downloaded the configuration.

### Usage analytics

Usage analytics lets your administrators see how much each user uses Chat, Cowork, and Code in Claude Desktop. Usage analytics is off by default. A member with the Owner or Primary Owner role can turn it on: open **Organization settings**, go to the **Telemetry & updates** page under **Desktop 3P**, and turn on the **Report desktop usage to this organization** switch. If your organization is HIPAA-ready or has customer-managed encryption keys, the switch is off and you can't change it.

While the switch is on, each user's app counts its Chat, Cowork, and Code activity. The app sends the counts to Anthropic every few minutes during use and when it quits. A running app starts or stops reporting at its next configuration check (every 10 minutes by default), without a relaunch. Anthropic stores the counts for your organization and ties each report to the user's Claude account.

The counts appear on the **Desktop usage** page. To open the page, click **Analytics** in the user menu on claude.ai, or **Desktop usage** under **Desktop 3P** in **Organization settings**. The page includes the following:

* Sessions and tokens for Chat, Cowork, and Code (the page labels Code **Claude Code**). Token totals leave out cached tokens, which your provider also bills. The counts are approximate. For example, an app that stops unexpectedly can lose its last few minutes of counts.
* A daily chart. Days and months on the page are in UTC, except the times of Claude Code settings downloads, which are in your browser's time zone.
* A chart of tokens by model.
* A **Team** table with one row for each member who reported usage that month or whose Claude Code [downloaded your settings](#claude-code-settings-downloads) that month. The row shows the member's name and email from your member list, their sessions, their tokens, their last active day, and the version and time of their last Claude Code settings download that month.

Click a member's row in the **Team** table to show only that member's sessions and tokens. When the month's reports include cost estimates, switch the control at the top of the page from **Tokens** to **Cost** to show estimated cost in US dollars instead of tokens. In the **Cost** view, the **Team** table shows each member's estimated cost. While a single member is selected, the page doesn't show estimated cost or the chart of tokens by model.

To download a CSV file, click the **Export** button above the **Team** table. The file has one row for each member who matches the table's search, including the member's input, output, cache read, and cache write tokens and, when the month has estimates, their estimated cost.

Members with the Primary Owner, Owner, or Admin role can open the **Desktop usage** page. Members whose role from the **Admin roles** page includes the **Analytics** permission can also open the page.

Each report contains only the following:

| Data | Example |
| - | - |
| A session count: one for each Chat, Cowork, or Code conversation | `1` |
| Token counts for each conversation and model: input, output, cache read, and cache write | `1300` input tokens |
| An estimated cost in US dollars for each conversation and model. The app calculates the estimate on the device, at Anthropic list prices or at the rates you set under **Models** on the **Connection** page, and labels which it used (`list` or `managed`). A model ID that the app can't match to a Claude model (such as a gateway alias) has no estimate unless you [set a rate](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemodelpricing) for that exact ID | `0.0133`, `list` |
| The tab the activity happened in | `cowork` |
| The model identifier, exactly as your provider or configuration identifies the model. For Amazon Bedrock, the identifier can be an inference profile ARN, which includes your AWS region and account ID. Claude Desktop 1.52386.0 and later mask the account ID before sending. For Google Cloud, the identifier can be a resource path that includes your project ID | `claude-sonnet-5` |
| The date and time of the counted activity | `2026-08-27T21:00:01Z` |
| A random identifier for the conversation | `local_c34fa9b2-…` |
| A random identifier for the app installation. Crash reports and product analytics carry the same identifier | `49819623-…` |
| The app version, the operating system type and version, the processor architecture, and a fixed product label | `1.49585.0`, `darwin`, `24.6.0`, `arm64`, `claude-desktop` |

The reports never contain prompts, responses, file names or contents, tool names, tool inputs or outputs, folder or project names, connector names, or host names.

When you turn off the **Report desktop usage to this organization** switch on the **Telemetry & updates** page under **Desktop 3P** in **Organization settings**, users' apps stop reporting at their next configuration check and discard any counts they haven't sent. Turning the switch off doesn't delete counts that Anthropic has already received. While the switch is off, the **Desktop usage** page shows a notice instead of the counts. If you remove a user from the organization, your totals still include the user's counts, shown without a name or email.

To delete the counts that Anthropic has stored, open **Organization settings**, go to the **Telemetry & updates** page under **Desktop 3P**, and click the **Delete** button next to **Stored usage data**. Anthropic keeps a record of the request, with your organization's ID, the administrator's account ID, and the time.

#### Claude Code settings downloads

Usage analytics also shows, for each member, whether Claude Code outside Claude Desktop has downloaded your organization's settings. Claude Code in a terminal, an IDE, or a script downloads your settings at sign-in, at each start, and every hour while a session is open. While the **Report desktop usage to this organization** switch is on, Anthropic records these downloads for members whom you [allow to sign in from Claude Code](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#turn-on-sign-in-from-claude-code).

* **What each record contains**: the member's Claude account ID, your organization's ID and inference provider, the time, the Claude Code version, and fixed labels such as the product name and the plan type. A record doesn't identify the computer.
* **Where the records appear**: members who can open the **Desktop usage** page see the records in the **Claude Code in terminals and IDEs** column of the **Team** table and in the table's CSV file. The session and token counts on the **Desktop usage** page don't include Claude Code outside Claude Desktop.
* **The count on the Claude Code page**: the **Claude Code** page under **Products** in **Organization settings** shows how many members have downloaded your settings since the last saved change to your configuration, including a change to any group's policy
* **What a download shows**: only that Claude Code received your settings, not that the settings apply on the member's computer or that a hook ran. To check your settings and hooks, see [Check that your settings apply](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#check-that-your-settings-apply).
* **How long Anthropic keeps a record**: 365 days
* **How to stop and delete the records**: to stop new records, turn off the **Report desktop usage to this organization** switch on the **Telemetry & updates** page under **Desktop 3P** in **Organization settings**. Turning off the switch doesn't delete stored records. To delete them, click **Delete** next to **Stored usage data** on the same page, and then click **Delete usage data**. The deletion also removes your organization's stored usage counts.

### Audit administrator changes

The Compliance API's [Activity Feed](https://platform.claude.com/docs/en/manage-claude/compliance-activity-feed) keeps an audit record of activity such as Claude sign-ins, a member's role change, and saves of the Claude Desktop configuration and permission policies. The **Compliance API** switch starts Compliance API recording in every organization under the same parent organization, so first check [what it captures](https://platform.claude.com/docs/en/manage-claude/compliance-faq#data-coverage-and-retention) in your other organizations.

As the Primary Owner, switch to your deployment's organization, go to [**Organization settings > API**](https://claude.ai/admin-settings/api-access), and turn on the **Compliance API** switch. [Create a key](https://platform.claude.com/docs/en/manage-claude/compliance-api-access) with the `read:compliance_activities` scope.

#### Export audit logs

A member with the Owner or Primary Owner role can export your organization's audit logs as a zipped CSV file of events, such as invitations, role changes, and group changes. You don't need to turn on the [**Compliance API**](#audit-administrator-changes) switch or create an API key.

> [!NOTE]
>
> The file leaves out some administrator changes, such as new API keys and saves of the Claude Desktop configuration and permission policies. The [Activity Feed](#audit-administrator-changes) records these changes, starting when the Primary Owner turns on the **Compliance API** switch.

Open **Organization settings**, go to the **Telemetry & updates** page under **Desktop 3P**, and click the **Export logs** button under **Compliance**. Choose dates within the past 180 days, then click **Export**. You receive an email with a download link that expires after 24 hours.

## Onboard users

Before the first user signs in, confirm the following:

* You hold the Owner or Primary Owner role in the new organization
* You have saved a configuration that includes the inference provider, as described under [Configure Claude Desktop](#configure-claude-desktop)
* Single sign-on is connected, if you use it, and the users you want on this deployment are invited or provisioned, as described under [Connect your identity provider](#connect-your-identity-provider)
* Devices run the latest Claude Desktop release, installed as described in [Installation and setup](https://claude.com/docs/third-party/claude-desktop/installation.md)
* Devices carry no MDM-delivered Claude Desktop configuration other than the [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence) and [`forceLoginOrgUUID`](#keep-a-device-on-its-managed-profile). For a device that keeps a managed profile or registry policy with any other key, see [Devices with a managed profile](#devices-with-a-managed-profile).
* Devices can reach `api.anthropic.com` at every launch and while the app runs, and `claude.ai`, `assets-proxy.anthropic.com`, `hcaptcha.com`, `*.hcaptcha.com`, and `challenges.cloudflare.com` when users sign in, in addition to the hosts on [Telemetry and egress](https://claude.com/docs/third-party/claude-desktop/telemetry.md). If you use single sign-on, devices can also reach `api.workos.com` and `sso.claude.com`.
* You have added the device, network, and provider controls that you want, as described under [Limit Claude Desktop to your organization](#limit-claude-desktop-to-your-organization)

A device picks up the configuration from the admin console the first time the user signs in to Claude in the app. Walk through it on a test device first.

**1. Sign in to Claude**

Open Claude Desktop and sign in on the standard sign-in screen with your work email address, through your organization's single sign-on if you use it.

**2. Restart when prompted**

The app shows a dialog titled with your organization's name that reads "Your organization's Claude settings have changed. Restart to apply them." You can't dismiss the dialog. Click **Restart**, and the app relaunches in third-party mode with your configuration. An account that also belongs to an organization that doesn't use the admin console sees a **Switch and restart** prompt instead, as described under [Users in more than one Claude organization](#users-in-more-than-one-claude-organization).

**3. Sign in to the inference provider**

If your connection uses an interactive sign-in, sign in to your inference provider or gateway next, as with MDM or bootstrap delivery.

**4. Check the result**

The account menu at the bottom of the sidebar shows your organization's name and a **Setup** item marked **Managed by your organization**, and **Settings → Privacy** names your inference provider. On a device whose managed profile sets any key other than [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence), the account menu shows your organization's name without the **Setup** item.

If something looks wrong, **Help → Troubleshooting → Generate Diagnostic Report** produces a report that shows where the app read its configuration from. You can share it with your Anthropic representative.

Give each user their own computer login. Claude Desktop keeps conversation history for each computer login and organization, not for each Claude account, and **Log out** doesn't delete it. Members of your organization who share a computer login see each other's conversations. If people must share a login, ask each person to choose **Log out** from the account menu when they finish, so that the next person signs in with their own Claude account.

### Limit Claude Desktop to your organization

The admin console alone doesn't keep a device on your organization's settings. The console delivers your settings to members who sign in to Claude Desktop. The app applies the settings on the device and stores the sign-in in the user's own [application data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives). A user can stop using your settings, for example by signing out, deleting the app data, or setting up their own inference provider in the app.

These controls still apply when a user stops using your settings:

* **Device management**: deploy `forceLoginOrgUUID` with your Claude organization's ID in a machine-level managed profile, as described under [Keep a device on its managed profile](#keep-a-device-on-its-managed-profile). The app then ignores an inference provider that a user sets up in the app and limits standard Claude Desktop sign-in to your organization. You continue to manage settings in the console.
* **Network**: at your firewall or secure web gateway, block inference endpoints other than your provider's. The app needs `api.anthropic.com` and `claude.ai`, so limit those hosts to your Claude organizations, including your admin console organization, with [tenant restrictions](https://support.claude.com/en/articles/13198485-enforce-network-level-access-control-with-tenant-restrictions).
* **Inference provider**: in your provider's access policies, set who can send model requests to your provider, whichever app or configuration the requests come from.

### Users in more than one Claude organization

A user's Claude account can belong to your deployment's organization and to other Claude organizations, and the user can move between them in Claude Desktop. If a user also belongs to an organization that doesn't use the admin console, the app opens in that organization when they sign in. The app asks whether to switch to your organization, with **Switch and restart** and **Not now** buttons. A user who chooses **Not now** or presses Esc isn't asked again on that device and can switch later by choosing your organization from the account menu. Switching from that organization to your organization doesn't ask the user to sign in to Claude again.

Users who move between organizations see the following:

* **Restart**: each move into or out of your organization restarts the app, because third-party mode runs as a separate app configuration.
* **Leaving your organization**: the user chooses **Log out** and signs in to Claude again after the restart. They can instead pick another organization from the account menu, which also restarts the app and asks them to sign in to Claude. If that organization also uses the admin console, the app restarts again after the sign-in and opens it.
* **Provider sign-in**: if users [sign in to your inference provider](#choose-how-users-authenticate-to-your-provider) in the app, choosing **Log out** or another organization ends that sign-in. They sign in to the provider again each time they return to your organization, even if both organizations use the same provider. Quitting and reopening the app doesn't end the sign-in by itself.

To remove **Not now**, turn on **Require this organization in Claude Desktop** under **Desktop sign-in** on the **Connection** page. The prompt then appears the next time Claude Desktop starts or the user signs in, and the user can't dismiss it. While they are in your organization, the account menu lists another of their organizations only if that organization has the same setting on. Browsers are not affected.

On a device whose managed profile sets an inference provider or bootstrap keys, no prompt appears while the app is open on the profile's configuration. If the profile is complete, the **Require this organization in Claude Desktop** switch doesn't remove the profile from the **Which organization do you want to work in?** question, as described under [Devices with a managed profile](#devices-with-a-managed-profile).

> [!NOTE]
>
> Another Claude Enterprise organization can [block other accounts in Claude Desktop](#block-other-accounts-in-claude-desktop), even if it doesn't use the admin console. If it has the block on and your organization doesn't, a user who uses Claude Desktop signed in to that organization can't then switch to your organization on the same computer login. The block applies from the app's next start at the latest. Devices already on your configuration stay on it until their user signs out or switches away.
>
> To keep your organization available, ask that organization's administrators to add your organization's ID to their **Allowed organizations** list. Copy the ID from **Value** under **Desktop sign-in** on the **Connection** page. If that organization doesn't use the admin console, the list is under **Security** in **Organization settings > Organization and access**.

### Block other accounts in Claude Desktop

> [!NOTE]
>
> Under **Desktop sign-in** on the **Connection** page, the admin console shows the **Block other accounts after a member signs in** switch and the **Allowed organizations** row only if your organization has ever turned on the switch or already has a saved list. If the console doesn't show the switch, use device management (`forceLoginOrgUUID`) or tenant restrictions, as described under [Limit Claude Desktop to your organization](#limit-claude-desktop-to-your-organization).

The **Block other accounts after a member signs in** switch keeps personal accounts and other organizations' accounts out of Claude Desktop without device management. After a user uses Claude Desktop signed in to your organization, the app blocks other accounts for that computer login from its next start. The block also applies on personal devices. A blocked person can only log out, as described under [What people see when other accounts are blocked](#what-people-see-when-other-accounts-are-blocked).

> [!WARNING]
>
> The person at the device can [remove the block](#unblock-other-accounts-in-claude-desktop), so the switch doesn't enforce sign-in. To enforce sign-in to your organization, deploy [`forceLoginOrgUUID`](#keep-a-device-on-its-managed-profile) through device management. On a device that has the key, the key's value applies instead of the switch and the **Allowed organizations** list. On a device whose managed profile [restricts the deployment mode](https://claude.com/docs/third-party/claude-desktop/mdm.md#restrict-a-device-to-one-deployment-mode), the switch and the list don't apply, so set `forceLoginOrgUUID` in that profile.

Check what the block covers:

* **Accounts that stay allowed**: accounts in your organization and in the organizations on your **Allowed organizations** list. An account in your organization can also be in another organization that has this switch on. Where that account uses Claude Desktop, the other organization and the organizations on the other organization's list stay allowed too.
* **In-app inference providers**: from standard Claude Desktop or your configuration, people can't switch to an inference provider [set up in the app](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) or to the [Claude API account sign-in](https://claude.com/docs/third-party/claude-desktop/claude-api.md#which-devices-offer-the-claude-api-account-sign-in). Your members can't switch either. An app that already uses either one continues to use it. Configurations from a [managed profile](#devices-with-a-managed-profile) or a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) stay available. Before Claude Desktop 4.23118.0, this limit doesn't apply.
* **Outside the block**: sign-ins outside Claude Desktop, such as claude.ai in a browser and the mobile apps, and other computer logins on the same device. For device, network, and provider controls, see [Limit Claude Desktop to your organization](#limit-claude-desktop-to-your-organization).

#### What people see when other accounts are blocked

With the [block](#block-other-accounts-in-claude-desktop) on, people can see these messages in standard Claude Desktop, where users sign in to claude.ai:

* **"This account is not approved by your enterprise admin"**: the account isn't in an allowed organization. The person can only log out.
* **"Restricted by your admin"**: an organization that isn't allowed is unavailable in the menus that list organizations. Its tooltip starts with these words.
* **"Couldn't switch to the required organization"**: the person's account was signed in to an organization that isn't allowed, and the app couldn't move it to an allowed organization that the account belongs to. The app tries again on its own. While the app tries, the page reads "Waiting to switch to the required organization". The person can also quit Claude Desktop and open it again, or log out and sign in again.
* **"Organization not allowed on this computer"**: a Code session or a Cowork task tried to start in an organization that isn't allowed. On Claude Desktop 4.23118.0 and later versions before 6.6395.0, the app shows the general sign-in message "Couldn't verify your sign-in".

While Claude Desktop runs on your configuration, people don't see these messages. Instead, the account menu leaves out their other organizations that aren't allowed. With your block on, the menu lists an allowed organization only if that organization has the [**Require this organization in Claude Desktop**](#users-in-more-than-one-claude-organization) switch on in its admin console.

To allow an organization, click **Edit list** in the **Allowed organizations** row under **Desktop sign-in** on the **Connection** page. Add the organization's ID on its own line, below your own organization's ID. Then click **Save**. Devices get the new list as described under [When devices get a change to the block](#when-devices-get-a-change-to-the-block).

If the **Block other accounts after a member signs in** switch is off, save the list before you turn on that switch. Otherwise, a device can block the organizations on the list until it [gets the list](#when-devices-get-a-change-to-the-block).

#### Unblock other accounts in Claude Desktop

Remove the [block](#block-other-accounts-in-claude-desktop) from every device or from one:

* **Every device**: turn off the **Block other accounts after a member signs in** switch under **Desktop sign-in** on the **Connection** page of the admin console. Remove users from your organization only after their devices [get the change](#when-devices-get-a-change-to-the-block). A removed user's device can't get it.
* **One device**: ask the person at the device to sign out of your organization, quit Claude Desktop, and delete the `saved-org-lock.json` file from the [application data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives). The block returns if a user signs in to your organization there while the switch is on.

The block also ends by itself at the first app start about 30 days after a user last used Claude Desktop on the device while signed in to your organization.

#### When devices get a change to the block

A device gets a change to the **Block other accounts after a member signs in** switch or to the **Allowed organizations** list when a user next uses Claude Desktop there while signed in to your organization. When the change allows more accounts, the app applies it without a restart. Before Claude Desktop 6.28899.2, standard Claude Desktop applies the change at its next start, and a user might need to quit and open it twice.

To get the change to a device sooner:

* **A user is signed in to your organization there**: ask the user to quit Claude Desktop and open it again. Closing its window isn't enough.
* **A blocked account is signed in there**: the device doesn't get the change. Ask the person to log out and sign in to your organization. If the person has no account in your organization, follow the **One device** steps under [Unblock other accounts in Claude Desktop](#unblock-other-accounts-in-claude-desktop).

### Configuration updates

A running app checks for a changed configuration about every 10 minutes, and after the device wakes. Some settings, such as the token limit and the banner, apply to the running app without a relaunch. For any other change, a card in the sidebar counts down to a required restart, and the user has 24 hours to relaunch. When the window ends, the app requires a restart and restarts itself after 2 minutes of inactivity.

To change the window, set **Configuration relaunch window** on the **Telemetry & updates** page. The window can be 0 to 336 hours, and 0 requires the restart as soon as the app sees the change.

An app that isn't running picks up the change at its next launch. Connection and credential settings never change in a running session.

If a change to a setting affects where users' apps connect or sign in, or what can run on their devices (including when permission policies are added, removed, or reordered), Owners receive an email alert with the identity of the administrator who made the change.

### When the Claude sign-in expires

About once a month, a user's sign-in to Claude on a device expires.

* **App not running**: the app asks the user to sign in again at its next launch.
* **App running**: the app keeps its current settings, and conversations continue. Until the user signs in again, the app doesn't download [configuration changes](#configuration-updates) or report [usage analytics](#usage-analytics). From Claude Desktop 2.42304.0, the app shows a banner with a **Sign in again** button. The banner's title is **Your sign-in has expired** or **Your session has expired**, depending on the release. The banner appears in places such as the home screen and Code. Before Claude Desktop 2.42304.0, the app shows no message, and the user quits and reopens the app to sign in again.

## Migrate an existing fleet to the admin console

If your fleet gets its Claude Desktop configuration from [MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md), a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), or the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), you can move it to the admin console and keep your inference provider, unless that provider is the [Claude API](#limitations). Users' earlier work [stays on each device](#where-your-data-goes). The app copies that work on the same device so it appears under your organization. Try these steps on a test device first.

**1. Import your configuration**

Upload your current configuration, as described under [Start from an existing configuration file](#start-from-an-existing-configuration-file). Put settings that differ between groups of users in [per-group permission policies](#per-group-permission-policies).

**2. Finish the configuration before users sign in**

Set every setting you rely on in the console, because the console's configuration replaces the profile's configuration. Add your [plugin marketplaces](#plugin-marketplaces) on the **Plugins** page. To migrate users' work, check that the **Automatically import earlier third-party sessions** switch under **Claude.ai data import** on the **Capabilities** page is on (the default). To skip the migration, turn it off. Devices that already migrated keep their items.

If users have designs or slide decks, also turn on [Design and Slides](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#turn-on-design-and-slides). Only [Claude Desktop 7.37095.0 or later](#what-is-migrated) migrates designs and decks. Users see them only where Design and Slides is turned on.

With a bootstrap server, each telemetry category is off unless the server's response sets its key, [`disableEssentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disableessentialtelemetry) or [`disableNonessentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialtelemetry), to `false`. With the console, both categories are on. To keep them off, turn on the **Block essential telemetry** and **Block nonessential telemetry** switches on the **Telemetry & updates** page before users sign in.

> [!WARNING]
>
> The app migrates users' work once on each device, the next time it starts after the user signs in to your organization. The app skips uploaded plugins, saved skills, or scheduled tasks if the console has turned off the feature that they belong to. The app also skips optional plugins that your organization doesn't offer yet. Changing those settings later doesn't migrate the skipped items.
>
> A migrated task that was turned on and [arrives on **Auto**](#what-is-not-migrated) starts in that mode at its next scheduled time, and the user isn't asked first. To prevent this, turn off **Allow Auto mode** ([`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled)) on the **Capabilities** page, and in any [permission policy](#per-group-permission-policies) that turns it on, before users sign in. This turns Auto mode off for every session and task.
>
> If a device already migrated into another admin console organization, such as a test organization, it doesn't migrate into your organization. To let its user bring earlier sessions over with the [import wizard](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-import-wizard), turn on the **Enable import** switch under **Claude.ai data import** on the **Capabilities** page.

**3. Update Claude Desktop**

Update devices to Claude Desktop 5.11492.0 or later before users sign in. Earlier releases migrate fewer items, and a later update brings back few or none of them. See [Devices that migrated on an earlier release](#devices-that-migrated-on-an-earlier-release).

**4. Remove the managed profile**

Remove the Claude Desktop configuration profile or registry policy, including one that carries only bootstrap keys. Delete the keys (in the Windows registry, the values) and don't leave them empty. For example, if the only thing left is an empty `bootstrapUrl`, the app treats the profile as invalid, ignores the admin console, and opens standard Claude Desktop. On Windows, check both `HKLM\SOFTWARE\Policies\Claude` and `HKCU\SOFTWARE\Policies\Claude`.

You can keep a profile that sets only the [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence) and [`forceLoginOrgUUID`](#keep-a-device-on-its-managed-profile).

* **Devices that need a network proxy**: keep the [network proxy keys](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#pin-a-proxy-from-managed-configuration), which the console can't set. A profile with only these keys also makes the device ignore the console's [`relaunchEnforcementHours`](https://claude.com/docs/third-party/claude-desktop/configuration#relaunchenforcementhours), as listed under [Update keys and managed precedence](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence), so the device uses the default of 24 hours. To use another value, set `relaunchEnforcementHours` in the profile. Also set `configRecheckIntervalMinutes` there, because `relaunchEnforcementHours` in the profile makes the device ignore the console's value for `configRecheckIntervalMinutes`. To keep both keys in the console instead, add [`forceLoginOrgUUID`](#keep-a-device-on-its-managed-profile) to the profile, which also limits sign-in on the device to your organization.
* **Devices that keep a profile with any other key**: see [Devices with a managed profile](#devices-with-a-managed-profile)
* **Devices configured in the app**: the user signs out and chooses the Anthropic sign-in option, as described under [Single-machine setup](https://claude.com/docs/third-party/claude-desktop/installation.md#single-machine-setup)

**5. Have users sign in**

Have users sign in to Claude with their work email address and restart the app when asked, as described under [Onboard users](#onboard-users).

### What is migrated

Claude Desktop 5.11492.0 or later migrates these items in the background. [Earlier releases migrate less](#devices-that-migrated-on-an-earlier-release). The originals stay in place, so migrated sessions use disk space a second time.

* Chat, Cowork, and Code sessions, in their custom groups in the sidebar. Cowork sessions keep their connected folders. Cowork and Chat sessions keep their attached files, apart from those under [What is not migrated](#what-is-not-migrated).
* Cowork projects, with their descriptions, folders, and sidebar pins
* Live artifacts (interactive pages), with their earlier versions
* With Claude Desktop 7.37095.0 or later, [designs and slide decks](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md). A device that migrated on an earlier release gets the designs and decks the first time Claude Desktop 7.37095.0 or later starts on the device, if the **Automatically import earlier third-party sessions** switch is still on. Until then, the designs and decks stay on the device but aren't listed.
* Memory, unless the user paused it
* Users' global instructions and **Instructions for Claude**, unless they already set them in your organization
* Scheduled tasks from Cowork and Code, except one-time tasks whose time has passed. Each task stays on or off as it was. Its **History** lists its earlier runs, which also arrive as ordinary sessions.
* Plugins that users uploaded, unless [`userPluginUploadsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginuploadsenabled) is `false`
* Skills that users saved, unless [`skillCreationEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skillcreationenabled) is `false`
* Optional organization plugins that users turned on, if you offer them from your plugins directory or from a marketplace that your inference gateway serves
* Optional organization plugins that users turned on from other marketplaces, such as a git repository, if you offer the marketplace from the same repository or URL as your earlier configuration. Devices that migrated under an earlier release get these plugins the first time they start 2.42304.0 or later, if the **Automatically import earlier third-party sessions** switch is still on.
* Sessions that users imported from a [Claude Desktop export](https://claude.com/docs/third-party/claude-desktop/import.md#move-your-data-to-another-device) or a folder, and the projects and scheduled tasks of an export that they imported with **Import as my own**

[Automatic import of earlier third-party sessions](https://claude.com/docs/third-party/claude-desktop/import.md#automatic-import-of-earlier-third-party-sessions) describes the migration for users, including how to remove migrated sessions and projects.

### What is not migrated

With Claude Desktop 5.11492.0 or later, users set up these items again. [Earlier releases leave out more](#devices-that-migrated-on-an-earlier-release):

* **Project links**: add them again on each [project's page](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-page-of-a-project)
* **Design systems that users added on the computer**: [add them again](https://claude.com/docs/third-party/claude-desktop/design-and-slides.md#add-a-design-system-on-one-computer)
* **Project folders in Chat**: Claude can't read a migrated project's folder in Chat until the user [adds the folder to the project again](https://claude.com/docs/third-party/claude-desktop/import.md#make-an-imported-project-folder-readable-in-chat)
* **Model of scheduled tasks, and the permission mode of some**: each task arrives with **Default model**. A task that ran on **Auto** or in bypass permissions mode arrives on **Auto** if its tab offers that mode when the device migrates. Cowork offers it only if [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) is `true`. Code offers it unless `autoModeEnabled` is `false` or a managed Claude Code setting turns Auto mode off. Any other task arrives without its permission mode. Until the user sets the mode again, a run that needs an approval waits for them.
* **Sidebar pins of sessions and scheduled tasks**: pin them again
* **Optional organization plugins that the migration skipped**: install them again from the marketplace's section of the **Plugins** page in Claude Desktop
* **Plugins from marketplaces the user added**: add the marketplace and install the plugins again
* **One-time scheduled tasks that the migration skipped**: create them again
* **App preferences**: set the model, per-tool permissions, and notifications again
* **Files attached to Code sessions, and other attached files that the migration left out**: attach them again. In Cowork and Chat sessions, these include configuration files such as `CLAUDE.md`, `.mcp.json`, and `.env`, and files that a nearly full disk had no room for.
* **"Always allow" choices in Cowork sessions and scheduled tasks**: approve again when a session or task asks
* **Connector sign-ins**: click **Connect** again on any connector that asks. If your users sign in with your identity provider (OIDC), every connector they had signed in to asks again. For a server that accepts a token in a request header, you can set a [**Headers helper script**](#managed-mcp-servers-that-need-authentication) instead, which needs no sign-in.

To let users import their claude.ai conversations, and any local sessions that the migration left out, with the [import wizard](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-import-wizard), turn on the **Enable import** switch (off by default) under **Claude.ai data import** on the **Capabilities** page.

### Devices that migrated on an earlier release

A device that migrated on a release before Claude Desktop 5.11492.0 brought over less than [What is migrated](#what-is-migrated) lists. Send its user to [If the automatic copy ran on an earlier version](https://claude.com/docs/third-party/claude-desktop/import.md#if-the-automatic-copy-ran-on-an-earlier-version), which lists the items to check and set up again. Leave the **Automatically import earlier third-party sessions** switch on, because an update can bring some of the missing items only while it's on.

Releases before 5.1231.0 migrate nothing for a user who had projects, scheduled tasks, or instructions but no sessions. The first time a device that migrated before 5.1231.0 starts 5.1231.0 or later, it gets that user's work, if the **Automatically import earlier third-party sessions** switch is still on. Projects and scheduled tasks that the user made again in your organization appear twice. A migrated task that was turned on runs as well as the task that the user made again, and the migrated task can arrive on [**Auto**](#what-is-not-migrated) unless [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) is `false` when the device updates.

## Devices with a managed profile

A managed profile is a macOS configuration profile, a Windows registry policy, or the Linux `/etc/claude-desktop/managed-settings.json` file, from [MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md) or [bootstrap](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) delivery. A device whose profile sets any key other than [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence) uses the profile's configuration until its user moves the device to the admin console's configuration. Where you can, remove every such key other than `forceLoginOrgUUID` before users sign in, as described under [Migrate an existing fleet to the admin console](#migrate-an-existing-fleet-to-the-admin-console).

To prevent the move, or to allow it only for your organization, see [Keep a device on its managed profile](#keep-a-device-on-its-managed-profile). Before Claude Desktop 2.37337.0, the device uses the profile and ignores the admin console.

To move a device to the admin console's configuration:

1. If the profile sets an inference provider or bootstrap keys and the app is open on the profile's configuration, choose **Log out** from the account menu.
2. If the profile sets an inference provider or bootstrap keys, choose **Or sign in with Claude.ai** on the sign-in screen. If the screen doesn't offer it, one of these settings hides it: [`deploymentMode`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentmode) set to `3p` in the profile, or [`disableDeploymentModeChooser`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeploymentmodechooser) set to `true` in the profile or in your bootstrap server's response. Remove the setting.
3. Sign in to your organization.
4. If the app asks **Which organization do you want to work in?**, choose your organization. Otherwise, restart the app when it asks, as described under [Onboard users](#onboard-users).

The app asks that question only if the profile is complete. It offers the profile and your organization. A profile is complete if it sets a `bootstrapUrl` that [`bootstrapEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#bootstrapenabled) hasn't turned off, or an inference provider with every setting that provider requires.

[**Require this organization in Claude Desktop**](#users-in-more-than-one-claude-organization) doesn't remove the profile from that question. To stop the app from offering the profile, remove the profile from the device. After the removal, a device opens the admin console's configuration if its user moved it there and hasn't signed out or switched away since.

After the move, the device stays on the admin console's configuration at later launches. Deploying the profile again doesn't move it back, except as described under [Remove users or return to MDM](#remove-users-or-return-to-mdm). If the profile sets an inference provider or bootstrap keys, the account menu also lists the profile's configuration. If a device kept its profile during the move, remove the profile's inference provider and bootstrap keys once its user has moved. While they stay, a user who signs out can see [the profile's sign-in screen](#remove-users-or-return-to-mdm) at the next launch.

### Which settings apply on a device with a managed profile

On a device whose profile sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence), the console's settings apply, except for the keys that Claude Desktop takes from the profile alone.

A device can be on the admin console's configuration while its profile sets `forceLoginOrgUUID`, or any other key that isn't an [app-behavior key](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence). On such a device, the app still takes these from the profile:

* The [network proxy keys](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#pin-a-proxy-from-managed-configuration).
* [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) set to `false`, for local (stdio) servers in the console's managed MCP servers only. The app starts such a server only if the profile's own [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) lists a local (stdio) server of the same name, and it uses the profile's command, arguments, and environment. The profile's value doesn't block local MCP servers that users add. To keep blocking them, turn off **Allow local MCP servers** on the console's **Connectors** page.
* [`disableWslSessions`](https://claude.com/docs/third-party/claude-desktop/configuration#disablewslsessions).
* The keys described under [Keep a device on its managed profile](#keep-a-device-on-its-managed-profile).

Other settings come from the console, including the inference provider, restrictions, telemetry, and the update, relaunch window, and re-check keys. The profile's values, and its bootstrap server's, don't apply even where the console leaves a setting unset. Before the app downloads the console's configuration at a launch, it applies [what it kept of the last download](#configuration-kept-on-devices), not the profile's values.

From Claude Desktop 7.37095.0, what the device keeps of the last download includes the console's **Block auto-updates** switch if it was turned on. Updates then stay blocked at each launch until the app, at a launch, downloads a configuration with the switch turned off. The block ends at that launch or at the next one. Signing out also ends it. If the switch was off, nothing from the console blocks updates before the app downloads the configuration.

The app doesn't fall back to the profile's provider or server when it can't reach `api.anthropic.com`. See [Limitations](#limitations).

### Keep a device on its managed profile

On Claude Desktop 2.37337.0 or later, a user who belongs to any organization that uses the admin console can move a device to that organization's configuration by signing in. The organization doesn't have to be yours. To prevent the move, or to allow it only for your organization, set one of these keys in the device's [managed profile](#devices-with-a-managed-profile):

* **Prevent the move:** set `deploymentMode` to `3p` in a profile that says what the app connects to, or to `1p` in a profile that leaves the device on standard Claude Desktop. The app ignores the admin console, and a device that already moved leaves the console's configuration at its next launch. Devices on versions before 4.16336.0 also need `disableDeploymentModeChooser`, as described under [Restrict a device to one deployment mode](https://claude.com/docs/third-party/claude-desktop/mdm.md#restrict-a-device-to-one-deployment-mode).
* **Allow only your organization:** set [`forceLoginOrgUUID`](https://claude.com/docs/cowork/hipaa-setup#what-each-claude-desktop-key-does) to your Claude organization's ID. This ID isn't [`deploymentOrganizationUuid`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentorganizationuuid), which is a UUID you generate. Devices already on your organization's admin console configuration stay on it. The app ignores the admin console configuration of any other organization and limits standard Claude Desktop sign-in on the device to your organization. You can set the key in the same profile as an inference provider. The device runs on that provider unless a user signs in with a claude.ai account.

You can use `forceLoginOrgUUID` to help prevent shadow IT, which here means people using personal Claude accounts or other organizations' accounts in Claude Desktop on work computers. A user who signs in to standard Claude Desktop with an account that isn't in your organization sees a page that reads "This account is not approved by your enterprise admin" and can only log out.

If the profile [selects the Claude API with no static key or credential helper](https://claude.com/docs/third-party/claude-desktop/claude-api.md#choose-an-authentication-approach), users see **Sign in with Claude Console**. `forceLoginOrgUUID` alone doesn't limit that sign-in. If a user selects a Claude Console organization that the key leaves out, Claude Desktop 4.16336.0 or later records a warning in `main.log` and still uses the sign-in.

To have Claude Desktop 5.11492.0 or later refuse that sign-in, set `enforceConsoleSignInOrgList` to `true` in the same managed profile. The app reads the key from that profile alone, not from the admin console or a bootstrap server. A user who selects a Claude Console organization that `forceLoginOrgUUID` leaves out then sees a message that begins "This computer only allows certain Claude Console organizations." Chat, Cowork, and Code sessions also don't start on a saved sign-in from an organization that the key leaves out.

Before you set `enforceConsoleSignInOrgList`, prepare the list, the values, the devices, and the users:

* **List each organization:** add to `forceLoginOrgUUID` the ID of each Claude Console organization that you allow, in a JSON array with your Claude organization's ID. Your Claude organization's ID doesn't cover a Claude Console organization. To find the ID of a Claude Console organization, go to [**Settings > Organization**](https://platform.claude.com/settings/organization) in Claude Console and copy the **Organization ID**. If the value of `forceLoginOrgUUID` is `[]`, or the app can't read that value, the app then allows no Claude Console organization. If `forceLoginOrgUUID` is unset or blank, `enforceConsoleSignInOrgList` limits nothing.
* **Write values that the app reads:** a value of `enforceConsoleSignInOrgList` that the app can't read counts as `true`. On Windows, the app [skips some registry value types](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types-in-a-profile-or-registry-policy). A key written as one of those value types counts as unset, not as `true`, so the app doesn't enforce the list.
* **Use machine policy or a machine profile:** deliver the whole profile, with both keys in it, as machine policy (`HKLM`) on Windows or as a [machine profile](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration) on macOS. On Windows, a user who can write user policy (`HKCU`) can lift a limit that is delivered there.
* **Update each device:** earlier versions ignore `enforceConsoleSignInOrgList`. On Linux, they treat a key that they don't recognize as an error in [`managed-settings.json`](https://claude.com/docs/third-party/claude-desktop/configuration-format#the-linux-configuration-file), so add the key to a device's file after that device updates.
* **Tell users what changes:** a user whose device still uses an API key that a version before 3.1623.0 [created at sign-in](https://claude.com/docs/third-party/claude-desktop/claude-api.md#choose-an-authentication-approach) has to sign in again, whatever IDs `forceLoginOrgUUID` lists. With `enforceConsoleSignInOrgList` set to `true`, the app also renews each saved sign-in with Anthropic at each launch, and no session starts if that renewal fails.

On Claude Desktop 4.23118.0 and later versions before 5.11492.0, a user who selected a Claude Console organization that `forceLoginOrgUUID` leaves out sees a notice that reads "Your Claude Console sign-in will stop working after a future update". An update doesn't stop the sign-in unless `enforceConsoleSignInOrgList` is `true`.

To stop the warning, the notice, or a refusal, add the organization's ID to `forceLoginOrgUUID`, have the user sign in to a listed organization, or lift the limit:

* **Check a device:** search `main.log`, and any numbered copies beside it such as `main1.log`, in the [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) on the user's device for `forceLoginOrgUUID`. If a warning names the ID of a Claude Console organization that you allow, add that ID. For any other warning about Claude Console sign-in, have the user sign out and sign in again with a Claude Console organization that `forceLoginOrgUUID` lists.
* **Lift the limit:** set `enforceConsoleSignInOrgList` to `false` or remove it. For Claude Console sign-in, the app applies a change to either key shortly after its next [configuration re-check](https://claude.com/docs/third-party/claude-desktop/configuration.md#configrecheckintervalminutes), with no update and no restart. A change to `forceLoginOrgUUID` still starts the [`relaunchEnforcementHours`](https://claude.com/docs/third-party/claude-desktop/configuration#relaunchenforcementhours) countdown, and removing the whole profile lifts nothing until the app restarts.
* **Before a user signs in again:** unless [`deploymentOrganizationUuid`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentorganizationuuid) is set, the app stores sessions and other local data under the organization of the sign-in. After a sign-in to another organization, earlier data can stop appearing in the app. Setting that key now has the same effect. Neither deletes the earlier sessions.

To deploy `forceLoginOrgUUID`:

1. Update devices to Claude Desktop 2.37337.0 or later. Earlier versions ignore the admin console when this key is set.
2. In the admin console, copy the **Key** and the **Value** from the **Allow only this organization with device management (MDM)** row, under **Desktop sign-in** on the **Connection** page.
3. Add the key and value to the device's managed profile, in one of the [locations the app reads](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration). Enter a single ID without braces or quotation marks. In the Windows registry, make it a String value (`REG_SZ`) in the same hive as the profile's other keys. The app ignores user policy (`HKCU`) when machine policy (`HKLM`) holds any value. On a Mac that has a machine profile for the app, add the key to that profile. For more than one organization, enter a JSON array of IDs as one string value, such as `["ID-1","ID-2"]`. In an exported [configuration template](https://claude.com/docs/third-party/claude-desktop/mdm.md#export-a-configuration-template), the key is the **Required organization** setting.
4. Restart Claude Desktop after the profile reaches the device.

If the value lists only other IDs, or the app can't read it, the app uses only the profile and the console's settings stop applying. Correct the value and restart Claude Desktop. If the device doesn't return to the console's configuration, its user signs in to your organization again, as described under [Devices with a managed profile](#devices-with-a-managed-profile).

> [!WARNING]
>
> On a device that uses the admin console, adding one of these keys to a profile that sets only [app-behavior keys](https://claude.com/docs/third-party/claude-desktop/mdm.md#update-keys-and-managed-precedence) changes which settings apply. See [Which settings apply on a device with a managed profile](#which-settings-apply-on-a-device-with-a-managed-profile). With `deploymentMode` set to `3p` or `1p`, or `disableDeploymentModeChooser` set to `true`, the profile becomes the device's whole configuration, and the device stops using the admin console. To keep users from dismissing the **Switch and restart** prompt, leave such a profile as it is and turn on [**Require this organization in Claude Desktop**](#users-in-more-than-one-claude-organization).

## Remove users or return to MDM

A user returns a device to standard Claude Desktop by choosing **Log out** from the account menu. The app relaunches signed out. On a device whose managed profile sets an inference provider or bootstrap keys, the sign-in screen also offers **Or sign in with your organization** (or with the provider's name), which restarts the app on the profile's configuration. From Claude Desktop 3.1623.0, if the user quits the app on such a device without signing in again, the next launch shows the profile's sign-in screen. To return to the admin console's configuration, the user chooses **Or sign in with Claude.ai** there.

When you remove a user from the organization, Anthropic revokes their Claude Desktop sign-in to that organization. A running app isn't interrupted. At its next launch the app can no longer download the organization's configuration. It shows either your organization's sign-in screen, where **Return to Claude.ai sign-in** returns the device to standard Claude Desktop, or a **Restart required** prompt whose **Restart** button does the same.

A removed user's device that [blocks other accounts](#block-other-accounts-in-claude-desktop) keeps the block. The block ends about 30 days after the user's last use, or when the person at the device [removes it](#unblock-other-accounts-in-claude-desktop).

> [!NOTE]
>
> Removing a user doesn't end their access to your inference provider. To stop model requests from an app that is still running, also end their access at your provider or identity provider.

To return a whole fleet to [MDM](https://claude.com/docs/third-party/claude-desktop/mdm.md) or [bootstrap](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) delivery, deploy the profile again with [`deploymentMode`](https://claude.com/docs/third-party/claude-desktop/mdm#restrict-a-device-to-one-deployment-mode) set to `3p` and [`disableDeploymentModeChooser`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeploymentmodechooser) set to `true`. The device returns to the profile's configuration at the app's next launch. A running app also notices the profile or policy at its next configuration re-check and asks the user to relaunch. To move a fleet to standard Claude Desktop instead, deploy a profile of standard Claude Desktop keys that sets [`forceLoginOrgUUID`](https://claude.com/docs/cowork/hipaa-setup#what-each-claude-desktop-key-does) to another organization's ID, the one your users move to.

> [!WARNING]
>
> Keep a key that [restricts the deployment mode](https://claude.com/docs/third-party/claude-desktop/mdm.md#restrict-a-device-to-one-deployment-mode) (or, for standard Claude Desktop, `forceLoginOrgUUID`) in the profile. On Claude Desktop 2.37337.0 or later, without the key the device goes back to the admin console's configuration at its next launch, without asking the user. If the user's sign-in to your organization has expired or you removed the user, the app shows your organization's sign-in screen or a **Restart required** prompt instead.
>
> A device that left the admin console's configuration on an earlier release goes back too, so add `disableDeploymentModeChooser` to the profile before devices update. A key that you add later takes effect at the device's next launch.

Conversations created under the admin console's configuration stay on the device but no longer appear in the app's history after the device returns to the profile. Users can bring them into the app's history from **Settings → Import & export** in the app, as described under [Open the import wizard](https://claude.com/docs/third-party/claude-desktop/import.md#open-the-import-wizard), after you set the [`claudeAiImport`](https://claude.com/docs/third-party/claude-desktop/configuration#claudeaiimport) key with `enabled` set to `true` in the profile or policy you deploy.

## Manage the configuration with the Admin API

The configuration that the admin console edits is also available as one JSON document through the Admin API. You can keep it in version control and apply it from a pipeline.

Requests authenticate with an Admin API key that the organization's Primary Owner creates. Sign in at [claude.ai](https://claude.ai), switch to your Claude Desktop deployment's organization, and open **Organization settings → API**. Click **Create key**, name the key, and select the `read:desktop_config` scope to read the configuration and `write:desktop_config` to replace it. Only that organization's **Create key** dialog lists these two scopes. A key that reads and writes needs both scopes. Copy the key when it's shown, because you can't view it again.

Pass the key in the `x-api-key` header. The key determines the organization, so there is no organization ID in the path. The examples read the key from the `ANTHROPIC_ADMIN_KEY` environment variable.

### Read the configuration

```bash theme={null}
curl -sS --fail-with-body https://api.anthropic.com/v1/organizations/desktop_config \
  -H "x-api-key: $ANTHROPIC_ADMIN_KEY" \
  -H "anthropic-version: 2023-06-01" \
  -o desktop-config.json.tmp \
  && mv desktop-config.json.tmp desktop-config.json
```

On an error status, curl exits non-zero before the `mv`, so your saved copy is kept and the error message is in `desktop-config.json.tmp`. `--fail-with-body` needs curl 7.76 or later. With an older curl, use `--fail`, which discards the error message. A read returns `404` until a configuration has been saved, on the **Connection** page of the console or by a first write through this API.

The response has these fields:

| Field | Contents |
| - | - |
| `config` | The organization-wide configuration as nested JSON, in the v2 format described under [Response schema](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#response-schema) for bootstrap servers. Stored header values appear as a placeholder, as described under [Replace the configuration](#replace-the-configuration). |
| `status` | `active` or `disabled`. A `disabled` configuration isn't served to users' apps, as the warning under [Replace the configuration](#replace-the-configuration) describes. |
| `group_settings` | An object whose `entries` list holds the [per-group permission policies](#per-group-permission-policies) in rank order, highest first, each with a `group_id` and its `config`. A `group_id` that matches no group is accepted and applies to nobody until a group with that ID exists. |
| `version` | An integer that increases with every change. |
| `checksum` | A digest of `config` and `group_settings` as returned. It leaves out `status`, so compare `version` to detect changes. |
| `updated_at` | The time of the last change. |

### Replace the configuration

A write replaces the whole document and accepts only `config`, `status`, `group_settings`, and `expected_version`. Send `config`, `status`, and `group_settings` together, even the parts you are not changing. Sending `version`, `checksum`, or `updated_at` returns `400`. The `jq` line below keeps only the accepted fields, sets `expected_version`, and fails if `desktop-config.json` has no `version`.

Set `expected_version` to the `version` you read, or to `0` for a first write when nothing has been saved. The write is then refused with `409` if anyone changed the configuration after you read it. Without `expected_version`, the last writer wins. Sending `update.json` unedited returns `200` without creating a new version.

```bash theme={null}
jq -e 'select(.version != null) | {config, status, group_settings, expected_version: .version}' \
  desktop-config.json > update.json
# Edit update.json, then:
curl -sS --fail-with-body -X POST https://api.anthropic.com/v1/organizations/desktop_config \
  -H "x-api-key: $ANTHROPIC_ADMIN_KEY" \
  -H "anthropic-version: 2023-06-01" \
  -H "content-type: application/json" \
  -d @update.json
```

On an error status, curl prints the error body and exits non-zero (curl 7.76 or later, as under [Read the configuration](#read-the-configuration)). The response to a successful write is the stored document in the same shape as a read.

Header values you save are never returned. In every `headers` or `customHeaders` map, including the request headers for your provider, OpenTelemetry export, and managed MCP servers, each stored value reads as the placeholder `[stored on server - enter a new value to replace]`. Sending the placeholder back keeps the stored value. A write that sends the placeholder is refused with `400` in two cases: nothing is stored under that header name yet (a first write, or a renamed header or server), or the same write changes where those headers are sent, for example with a new `baseUrl`. Send the actual header values in those cases.

A write goes through the same server checks as a save in the admin console, but the console checks more before it saves, for example that the connection to your inference provider is complete. A write can therefore store a connection that users' apps can't use. Put every setting your provider requires in `config`, including [how users authenticate](#choose-how-users-authenticate-to-your-provider), so that users' apps can pick up the change as described under [Configuration updates](#configuration-updates). Owners receive the email alert described there when a write changes where users' apps connect or sign in, what can run on their devices, or the `status`. In place of an administrator, the alert names the key by its ID (`apikey_…`).

> [!WARNING]
>
> Setting `status` to `disabled` stops serving the configuration to users' apps, as if none had been saved. A running app isn't interrupted. At its next launch it shows a **Restart required** prompt whose **Restart** button returns the device to standard Claude Desktop, signed out. New sign-ins also stay in standard Claude Desktop. To serve the configuration again, set `status` back to `active` with another API write, or open **Organization settings**, go to the **Connection** page under **Desktop 3P**, and click **Turn on** in the banner at the top of the page. After that, users who clicked **Restart** sign in again as described under [Onboard users](#onboard-users).

### Admin API errors

| Status | Meaning |
| - | - |
| `400` | The server refused the document. The message names the field and the rule, for example `config.inference.baseUrl: must not embed credentials in the URL`. Nothing is stored. |
| `401` | The key in `x-api-key` is unknown, deleted, disabled, or expired. |
| `403` | The key lacks the scope the request needs, or isn't an organization-level key. For a missing scope, the message lists the scopes the key has and the one required. |
| `404` | The key was created in an organization other than your Claude Desktop deployment's, the `x-api-key` header is missing or its key is malformed, or (on a read) no configuration has been saved yet. |
| `409` | `expected_version` is not the current version. Read the configuration again and reapply your change. |
| `429` | Admin API requests share a per-organization limit of 100 requests per minute, as described under [Rate limits](https://platform.claude.com/docs/en/manage-claude/user-management#rate-limits). Retry after the number of seconds in the `retry-after` header. |

## Limitations

* The [Claude API](https://claude.com/docs/third-party/claude-desktop/claude-api.md) is not available as the inference provider with the admin console.
* If a device can't reach `api.anthropic.com` at launch, the app opens with a **Can’t reach api.anthropic.com** warning and can't connect to your inference provider until it downloads the configuration. It keeps retrying in the background and loads the configuration when a retry succeeds, without a relaunch. Quitting and reopening the app retries immediately. An app that is already running keeps working if the connection to Anthropic drops. When a proxy or web filter answers in place of `api.anthropic.com`, for example with a 403 block page, the warning's title is **Couldn’t load your organization’s configuration**.
* Bootstrap keys and settings that only make sense on the device, such as disabling claude.ai sign-in, are not available in the console.
* The console can't hold [`modelCatalogEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogenabled), [`modelCatalogUrl`](https://claude.com/docs/third-party/claude-desktop/configuration#modelcatalogurl), [`deploymentDisplaySubtitle`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentdisplaysubtitle), or [`deploymentLogo`](https://claude.com/docs/third-party/claude-desktop/configuration#deploymentlogo). An app managed from the console never fetches the model catalog, so it doesn't need the two catalog keys.
