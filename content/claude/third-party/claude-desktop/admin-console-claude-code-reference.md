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

# How Claude Code in the terminal applies your console settings

> Look up which Enterprise Admin Console settings Claude Code in the terminal applies, how it uses your connection, and where data goes.

Look up which [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) settings Claude Code applies in the terminal and in VS Code, how it handles credentials and gateways, how to keep managed settings beside the console, where data goes, and what the settings can't prevent.

> [!NOTE]
>
> To set up Claude Code in the terminal, see [Manage Claude Code in the terminal from the Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md).

## Console settings that Claude Code follows

This table shows the fields under **Organization settings > Desktop 3P** that Claude Code follows:

| Page | Field | Effect in the terminal |
| - | - | - |
| **Connection** | **Inference provider**, and the fields for that provider | Sends model requests to that provider or gateway, unless the provider is [Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed)](https://claude.com/docs/third-party/claude-desktop/admin-console.md#limitations) |
| **Connection** | **Model list** | `/model` in Claude Code lists your models. Developers can pick only the models on your list. |
| **Connection** | **Tier alias** and **Max effort**, on an entry in the **Model list** | Uses that model for the tier, as with `--model haiku`. Developers can't raise that model's effort above the level that you set. |
| **Capabilities** | **Disabled built-in tools** | Claude can't use the [tools](https://code.claude.com/docs/en/tools-reference) you list |
| **Capabilities** | **Built-in tool policy** | Asks the developer before a call that matches an `ask` entry, and refuses it where nobody can answer, as in `claude -p`. `allow` entries have no effect. |
| **Capabilities** | **Disable bypass permissions mode** | Refuses bypass permissions mode |
| **Capabilities** | **Allow Auto mode** | When it's off, developers can't use Auto mode |
| **Capabilities** | **Allowed egress hosts** | On macOS, Linux, and WSL2, Bash commands run in the [sandbox](https://code.claude.com/docs/en/sandboxing). They can reach the hosts you list, your OpenTelemetry endpoint, and `api.anthropic.com` unless **Block nonessential telemetry** is on. A developer can exclude a command from the sandbox in their own settings. On native Windows, or where the sandbox can't start, the list doesn't limit Bash commands. A list that has a `*` entry has no effect in the terminal. **Package managers**, **Public web pages (web fetch)**, and other entries that are [objects](https://claude.com/docs/third-party/claude-desktop/web-tools.md#open-public-pages-or-package-sites) have no effect in the terminal either. If the list holds nothing else, it doesn't turn the sandbox on, so Bash commands can reach every host. |
| **Capabilities** | **Block reads outside working directories** | Claude's file tools can't read files outside the session's working directories. Claude Code asks before a Bash command that names such a path. |
| **Capabilities** | **Skip WebFetch domain check** | Skips the [domain safety check](https://code.claude.com/docs/en/data-usage#webfetch-domain-safety-check) |
| **Capabilities** | **Disable bundled skills and workflows** | Turns off the bundled skills and workflows |
| **Connectors** | **Allowed plugin MCP servers** | Connects only to remote MCP servers whose URL matches an entry, apart from built-in servers and the computer's managed servers. Ignores the servers in developers' and projects' settings. |
| **Connectors** | **Blocked plugin MCP servers** | Doesn't connect to remote MCP servers whose URL matches an entry, including ones that developers add themselves |
| **Connectors** | **MCP tool call timeout** | Sets the default time limit for an MCP tool call |
| **Connectors** | **Managed MCP servers** | Not added in the terminal. Each entry's **Tool policy** applies to a plugin's MCP server with the same name or URL. |
| **Connectors** | **Allow local MCP servers** | When it's off, Claude Code doesn't start the local (stdio) MCP servers that developers, projects, and plugins add, including plugins from your **Plugin marketplaces**. In sessions that use the developer's sign-in to your organization, Claude Code also follows the switch in VS Code, in `claude -p` scripts, and in Agent SDK apps. The switch doesn't cover servers that Claude Code reaches at a URL, including a `localhost` address. Requires Claude Code 2.1.335 or later. For exceptions and earlier versions, see [Keep a local MCP server running](#keep-a-local-mcp-server-running). |
| **Plugins** | **Plugin marketplaces** | `/plugin` in Claude Code lists your marketplaces as `offered by your organization`. It skips some, such as ones that need a helper script or that set [a level for each plugin](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md#set-a-level-for-each-plugin). Developers can't use the plugin directory (`/plugin directory`), and plugins installed from it don't load. |
| **Plugins** | **Organization plugin settings** | On a plugin's MCP server with that **Server name**, Claude can't use a tool set to **Blocked**. Claude Code asks before it uses a tool set to **Ask each time**. If **Managed MCP servers** has an entry with the same name, Claude Code uses only that entry's **Tool policy**, even if the entry has none. Set **Blocked** and **Ask each time** there. |
| **Telemetry & updates** | **Block essential telemetry** | Sends no [error reports](https://code.claude.com/docs/en/data-usage#telemetry-services) |
| **Telemetry & updates** | **Block nonessential telemetry** | Turns off automatic updates and `/feedback` |
| **Telemetry & updates** | **OTLP endpoint** and the other OTLP fields | Sends OpenTelemetry data to [your collector](#where-data-goes). **Desktop telemetry export level** has no effect in the terminal. In Claude Code 2.1.339 and later, **Telemetry attribute length limit** sets the [content length limit](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#content-length-limit). This value replaces a limit that the developer or the computer sets. While this field is set, prompts, `tool_parameters`, and tool errors have no length limit, even if the computer sets one. Earlier versions ignore this field. |
| **Appearance** | **End-user attribution** | When it's off, the data sent to your collector leaves out `enduser.id` |

If you block an MCP server that the developer added and that's already running, the server keeps answering in that session. If you turn off **Allow local MCP servers** while a local server from the developer's or the project's settings is running, the server keeps running until the session ends.

### Keep a local MCP server running

To keep a local server running while **Allow local MCP servers** is off, add the server to an `allowedMcpServers` list in the [JSON](#claude-code-settings-as-json) on the **Claude Code** page. Before you edit the JSON, check whether any of these cases applies to you:

* **A list in the computer's managed settings**: the list in your JSON replaces the computer's `allowedMcpServers` list. Copy the computer's entries into your JSON, and don't add a `serverUrl` entry of `*`, which allows every remote server. Write each local server as a `serverCommand` entry. Once the list in your JSON has a `serverCommand` entry, a `serverName` entry doesn't match a local server.
* **Allowed plugin MCP servers**: if you filled in this field on the **Connectors** page, Claude Code ignores the list in your JSON, and the local server doesn't start
* **Mods**: a developer's [mod](https://code.claude.com/docs/en/plugins/mods/overview) can't add tools while your JSON has `allowedMcpServers`
* **A hook's check on tool calls**: a [hook](https://code.claude.com/docs/en/hooks#block-the-action-when-a-hook-fails) can check tool calls through a local MCP server. While that server isn't running, the check doesn't run. If the hook sets `onFailure` to `block`, Claude Code then refuses every call that the hook matches. Otherwise, calls run without a prompt if the permission rules or the permission mode allows them. Interactive terminal sessions [start in Auto mode by default](https://code.claude.com/docs/en/permission-modes#which-mode-a-session-starts-in), unless **Allow Auto mode** is off. To keep the check, add the server's command to the list in your JSON.

Add the server's [exact command and arguments](https://code.claude.com/docs/en/managed-mcp#how-servercommand-entries-match) to the JSON, as in this example:

```json theme={null}
{
  "allowManagedMcpServersOnly": true,
  "allowedMcpServers": [
    { "serverCommand": ["node", "/opt/example/mcp-server.js"] },
    { "serverUrl": "*" }
  ]
}
```

After a developer who has that server starts a new session, the server appears in `/mcp` in Claude Code. Adjust the example for these cases:

* **Remote servers**: the `serverUrl` entry allows every remote server that you haven't blocked. To allow only some remote servers, replace `*` with their URLs, one entry for each. Without the `*` entry, the remote servers that developers, projects, and plugins add connect only if they're on the list.
* **A plugin's server**: write the command with the full path to the [plugin's folder](https://code.claude.com/docs/en/plugins/loading#find-plugins-on-disk), which is in each developer's home folder by default. On macOS and Linux, begin the path with `${HOME}`. On Windows, use forward slashes, and begin the path with `C:/Users/${USERNAME}` if that's the exact name of the home folder. An entry that uses `${CLAUDE_PLUGIN_ROOT}` doesn't match. The path includes the plugin's version, so update the entry when the plugin updates.
* **Versions 2.1.331 to 2.1.334**: Claude Code ignores **Allow local MCP servers**, but it follows your JSON. The example stops the other local servers that developers, projects, and plugins add. To also stop the server on your list, keep only `serverUrl` entries in the list.

If you turn **Allow local MCP servers** back on, your JSON still applies, and local servers that aren't on your list stay stopped.

## Claude Code settings as JSON

The JSON on the **Claude Code** page has the same format as `managed-settings.json`, but Claude Code applies only a fixed list of its settings. For what the JSON can't do, and how to enter it, see [Add Claude Code settings as JSON](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#add-claude-code-settings-as-json).

### Settings that Claude Code applies

This table shows the main settings that Claude Code applies. For what each one does, see the [settings reference](https://code.claude.com/docs/en/settings-reference).

| Settings | Applied when the value is |
| - | - |
| `permissions.deny`, `permissions.ask` | A list of rules |
| `hooks`, `statusLine` | Any value that `managed-settings.json` takes, on a [computer that accepts your organization's commands](#settings-that-run-commands) |
| `permissions.disableBypassPermissionsMode`, `permissions.disableAutoMode` | `"disable"` |
| `permissions.blockReadsOutsideWorkingDirectories` | `true` |
| `deniedModels`, `maxEffortLevel` | A list of models, or an effort level |
| `deniedMcpServers`, `disabledMcpjsonServers`, `allowedMcpServers`, `allowManagedMcpServersOnly` | A list, or `true` for `allowManagedMcpServersOnly`, which applies only with an `allowedMcpServers` list |
| `blockedMarketplaces` | A list of marketplace sources. An entry that gives only a name blocks nothing. |
| `allowManagedHooksOnly`, `disableAllHooks` | `true` |
| Switches such as `disableWorkflows`, `disableBundledSkills`, `disableSkillShellExecution`, and `disableClaudeAiConnectors` | `true` |
| `sandbox.filesystem.denyRead`, `sandbox.filesystem.denyWrite`, `sandbox.network.deniedDomains`, `sandbox.allowUnsandboxedCommands`, `sandbox.autoAllowBashIfSandboxed` | A list, or `false` for the last two |
| Variables in `env` that turn off a feature or telemetry to Anthropic, such as `DISABLE_TELEMETRY` and `CLAUDE_CODE_DISABLE_BACKGROUND_TASKS` | `1` or `true` |
| `CLAUDE_CODE_ENABLE_TELEMETRY` and the `OTEL_LOG_` variables in `env`, which can only turn OpenTelemetry or some of its logging off | `0` or `false` |
| `OTEL_RESOURCE_INCLUDE_HOST` in `env`, which adds [the computer's name](#where-data-goes) to OpenTelemetry data | `1` or `true`, `0` or `false` |
| Timeouts and size limits in `env`, such as `BASH_MAX_TIMEOUT_MS` | A whole number |
| `companyAnnouncements` | A list of text |

Claude Code ignores every setting that isn't on its list, such as `permissions.allow`, `permissions.defaultMode`, `model`, `forceLoginOrgUUID`, `requiredMinimumVersion`, and `cleanupPeriodDays`. It also ignores a switch that loosens a limit, such as `disableWorkflows: false`.

Some settings have conditions:

* **Sandbox settings**: these apply when the sandbox is on. Your JSON can't turn it on, but **Allowed egress hosts**, the computer's managed settings, or a developer's own settings can.
* **OpenTelemetry export**: your JSON can't turn the export on. To turn it on, fill in **OTLP endpoint** on the **Telemetry & updates** page. See [Where data goes](#where-data-goes).
* **`permissions.ask`**: if a developer sets `sandbox.autoAllowBashIfSandboxed` to `true`, a `Bash` rule with no pattern, such as `Bash` or `Bash(*)`, stops asking for sandboxed commands. To keep the rule asking, set that key to `false` in your JSON.
* **A switch or a group with a value that Claude Code can't read**, such as `"disableBypassPermissionsMode": "allow"` in `permissions`: for most of these, Claude Code applies the strictest value. In this example, bypass permissions mode stays blocked for every developer until you correct the value.
* **A deny setting that isn't a list**, such as `"deniedModels": 5`: it denies nothing
* **A setting that a group's policy also sets**: in the JSON, lists such as `permissions.deny` add together, so a policy can't remove an organization-wide deny rule. A single value, or the whole `allowedMcpServers` list, comes from the highest-ranked policy that sets it. For most console fields, the value in a policy replaces the organization-wide value. For **Plugin marketplaces**, a policy can instead [add marketplaces to the organization-wide list](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) for its group.

### Settings that run commands

`hooks` and `statusLine` run commands on the developer's computer. Claude Code applies the two settings as managed settings and doesn't ask the developer first. To enter them, see [Add hooks and a status line as JSON](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-hooks.md#add-hooks-and-a-status-line-as-json).

The two settings require Claude Code 2.1.336 or later. Earlier versions ignore them and still use your connection.

A computer applies the two settings only if it accepts your organization's commands:

* **A computer with no managed settings, or whose managed settings don't name your organization in `forceLoginOrgUUID`**: the computer accepts your organization's commands in a user account if no other organization's commands ran in that account in the last 30 days. `allowedAdminConsoleOrgUUIDs` doesn't change this.
* **A computer whose managed settings name your organization in `forceLoginOrgUUID`**: the computer accepts your organization's commands
* **A computer that doesn't accept your organization's commands**: neither setting applies. `/status` in Claude Code says that Claude Code `runs commands only from the organization whose commands ran here first`. If your JSON sets `hooks`, Claude Code also doesn't use your connection at the next start. In that case, Claude Code doesn't start unless the developer or the computer sets a provider, and its message gives the same cause.

A computer also applies the **Helper script**, **AWS profile name**, **AWS config directory**, **GCP credentials file path**, and **OTLP headers helper script** fields only if it accepts your organization's commands.

If your company moves developers to a new organization, their computers can keep accepting the earlier organization's commands for up to 30 days. To make a computer accept the new organization sooner, do one of these. The change applies the next time Claude Code starts.

* **Name the new organization in `forceLoginOrgUUID`**: add it to the computer's managed settings, as described in [Keep managed settings beside the console](#keep-managed-settings-beside-the-console). On a computer that also runs Claude Desktop on your provider, put `"parentSettingsBehavior": "merge"` next to it.
* **Delete the file `~/.claude/state/hybrid-organization-lock.json`**: delete it in the developer's user account on the computer

For precedence and the limits of the sandbox, see [How hooks and the status line combine with other settings](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-hooks.md#how-hooks-and-the-status-line-combine-with-other-settings).

## Credentials and gateways

While a terminal uses your connection, the developer's own Claude login or API key doesn't go to the gateway. Check these settings before developers sign in:

* **Helper scripts**: Claude Code checks the **Helper script** on your **Connection** page and the **OTLP headers helper script** on your **Telemetry & updates** page before it runs them. To install them, see [Install the helper for Claude Code in the terminal](https://claude.com/docs/third-party/claude-desktop/credential-helper.md#install-the-helper-for-claude-code-in-the-terminal).
* **A gateway or base URL that Claude Code can't use**: Claude Code in the terminal doesn't use your connection if, for example, the **Helper script** is missing from the computer, or the sign-in flow of your gateway or Amazon Bedrock proxy is `broker` and you haven't [allowed browser sign-in](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#allow-browser-sign-in-where-your-gateway-uses-the-entra-broker). `/status` in Claude Code names the setting.
  * The session then uses the provider and the credentials that are set on the computer. These can be the developer's own Claude login or API key, even when `ANTHROPIC_BASE_URL` on the computer is your gateway's address.
  * If nothing on the computer sets a provider, Claude Code doesn't start. In that case, it doesn't send prompts to the Anthropic API with the developer's own login or key.
* **In-app Workforce Identity or Entra ID sign-in with the `broker` flow**: Claude Code in the terminal can't use the OS identity broker. Until you [allow browser sign-in](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#allow-browser-sign-in-where-your-gateway-uses-the-entra-broker), Claude Code uses your connection, and the developer's own Google Cloud or Azure credentials sign model requests. To confirm this case, check the [`/status` rows](#status-rows-for-in-app-sign-in). After you allow browser sign-in, Claude Code 2.1.345 and later signs developers in with the browser, as described in [Prepare in-app sign-in to your cloud provider](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#prepare-in-app-sign-in-to-your-cloud-provider).
* **Gateway-managed Claude Code**: if the console doesn't show this switch, it's off. With an identity provider, the switch changes nothing in a terminal. If the switch is on with **Interactive sign-in** and no identity provider, a provider that the developer or the computer set stays in use until the developer runs `/login` in Claude Code. After that, the session follows the gateway's own settings, and none of your console settings apply. In that setup, on a computer whose `forceLoginOrgUUID` lists your organization, Claude Code doesn't sign in to the gateway. It refuses prompts there unless the developer or the computer set a provider or `ANTHROPIC_BASE_URL`.

## In-app sign-in to your cloud provider

Claude Code can sign developers in with in-app Google, Workforce Identity, or Entra ID sign-in. For the versions and the setup, see [Prepare in-app sign-in to your cloud provider](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#prepare-in-app-sign-in-to-your-cloud-provider).

### What in-app sign-in changes for developers

A developer who is signed in to your organization gets these changes with the first Claude Code version that has your in-app sign-in. If the sign-in flow is `broker`, the developer gets these changes once you allow browser sign-in in place of the broker and the developer has Claude Code 2.1.345 or later. Tell developers before either change. If developers already sign in to your organization, send them steps 1 and 7 of the text in [Send developers the sign-in instructions](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#send-developers-the-sign-in-instructions).

* **Claude Code refuses each prompt until the developer signs in with your in-app sign-in**: the developer runs `/login` in Claude Code. Developers who use VS Code run `claude auth login --organization-gateway` in a terminal instead. See [In-app sign-in messages](#in-app-sign-in-messages).
* **The developer's own cloud credentials don't sign model requests**: for Google Cloud, these are credentials such as a `gcloud` login or a key file. For Microsoft Foundry, these are credentials such as an `az login`, or a Microsoft Foundry key or a service principal in the developer's shell. Earlier Claude Code versions use these credentials to sign model requests.
* **Commands, hooks, and MCP servers don't use the in-app sign-in**: for Google Cloud, they use the developer's own Google Cloud credentials, if there are any
* **The browser sign-in switch**: on Claude Code versions that have your in-app sign-in, the developer's own credentials sign model requests if the sign-in flow is `broker` and the **Allow Claude Code to sign in with the browser instead of the Entra broker** switch is off. While **Credential kind** keeps its value, no other console setting lets those credentials sign model requests.
* **Your OpenTelemetry collector**: with in-app Workforce Identity or Entra ID sign-in, Claude Code 2.1.345 and later changes what it sends to your collector
  * **`enduser.id`**: unless **End-user attribution** is off, `enduser.id` holds the name from the in-app sign-in if its token names the developer, and otherwise the email address of the developer's Claude account. Claude Code sets `enduser.id` when it starts, so after a developer's first `/login`, the name appears from the next start. While developers use their own credentials, `enduser.id` holds the email address of the developer's Claude account. See [The developer's identity](#where-data-goes).
  * **A token, if Collector authentication is Reuse the inference credential**: Claude Code sends the developer's Google Cloud or Azure access token to your collector. While developers use their own credentials, your collector gets no token. See [A token, if you choose to send one](#where-data-goes).
* **A computer that must keep its own credentials, such as a CI runner**: set the credential in managed settings that also name your organization. Without your organization's ID, the computer ignores your console completely. See [Keep managed settings beside the console](#keep-managed-settings-beside-the-console) and [A cloud credential beside an in-app sign-in](#managed-settings-that-conflict-with-the-console).

### In-app sign-in messages

Developers can see these messages with in-app sign-in. For other messages, see [What developers see at sign-in](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#what-developers-see-at-sign-in).

* **`You are not signed in to Google Cloud` or `You are not signed in to Microsoft Foundry`**: the developer signs in a second time, with `/login` in Claude Code. Developers who use VS Code run `claude auth login --organization-gateway` in a terminal instead. Until the developer signs in, Claude Code refuses each prompt with this message, also in `claude -p`. The step is the same if the message begins with one of these:
  * `Your sign-in to Google Cloud has ended`
  * `Your sign-in to Microsoft Foundry has ended`
  * `The request to renew your sign-in to Google Cloud was refused`
  * `The request to renew your sign-in to Microsoft Foundry was refused`
* **`Enter this code on the page`, and then `Continue as` with an account**: if **Entra ID sign-in flow** is `device-code` or empty, Claude Code shows a code, and the developer enters the code on Microsoft's page in the browser. Claude Code then shows the account that signed in and asks the developer to confirm it. If Microsoft's token doesn't name the account, Claude Code asks `Did your browser just confirm that you approved this sign-in?` instead.

  The developer selects **Yes, continue** only if the account is the developer's own, or, where Claude Code shows no account, only if the developer entered the code themselves. Otherwise, the developer selects **No, cancel**. **No, cancel** is preselected, so Enter alone cancels the sign-in. In `claude auth login --organization-gateway`, the developer types `y` and presses Enter in place of **Yes, continue**, and presses Enter alone in place of **No, cancel**. Claude Code saves nothing before the developer confirms.
* **`one of these is missing, too long, or can't be used`**: after the colon, the message names the settings to check. Correct the matching fields on the **Connection** page. Until you correct the fields, Claude Code refuses each prompt. Claude Code accepts a client ID of up to 512 characters, and scopes of up to 512 characters each. Versions before 2.1.345 accept a client ID of up to 128 characters and scopes of up to 512 characters in total.
  * **`clientId, clientSecret, scopes`**: fill in **Google OAuth client ID** and **Google OAuth client secret**, and check **Google OAuth scopes**
  * **`audience, userProject, authFlow, oidc`**: fill in **Workforce Identity audience**, in the form `//iam.googleapis.com/locations/global/workforcePools/POOL/providers/PROVIDER`. In **Workforce Identity IdP (OIDC)**, fill in **Client ID**, and either **Issuer URL** or both **Authorization URL** and **Token URL**. Each address starts with `https://`. If you filled in **Workforce Identity billing project**, check that it's a Google Cloud project ID or project number.
  * **`tenantId, clientId, authFlow`**: fill in **Entra ID tenant ID** and **Entra ID client ID**. The tenant ID is the **Directory (tenant) ID** of your app registration.
* **`Google Cloud refused this sign-in. Ask your admin to check the Workforce Identity settings.`**: the developer signed in at your identity provider, but Google Cloud refused to exchange the identity provider's ID token for a Google Cloud token. Check **Workforce Identity audience** and **Workforce Identity billing project** on the **Connection** page against your workforce pool and its provider in Google Cloud. Also check that the provider in Google Cloud has the same client ID as **Client ID** in **Workforce Identity IdP (OIDC)**.
* **`Microsoft Entra ID refused the sign-in (AADSTS7000218)`**: Claude Code shows this message with the `device-code` flow, which requires **Allow public client flows**. In your Entra app registration, under **Authentication**, set **Allow public client flows** to **Yes**.

### Status rows for in-app sign-in

To confirm an in-app sign-in, ask a developer to run `/status` in Claude Code, and check these rows:

* **Google Cloud sign-in**, if you use in-app Google sign-in: the row shows `signed in`, `accounts.google.com`, and the developer's Google account. If you filled in **Google OAuth scopes**, the row shows the account if your scopes include `openid` and `email`.
* **Google Cloud sign-in**, if Claude Code signs developers in with in-app Workforce Identity sign-in: the row shows `signed in` and your identity provider's host. The row also shows the developer's sign-in name, if the ID token from your identity provider has an `email`, `preferred_username`, `upn`, or `unique_name` claim.
* **Microsoft Foundry sign-in**, if Claude Code signs developers in with in-app Entra ID sign-in: the row shows `signed in` and `login.microsoftonline.com`. The row also shows the developer's Microsoft Entra ID account, if Microsoft's access token names the account.
* **No Google Cloud sign-in or Microsoft Foundry sign-in row**, if the sign-in flow of in-app Workforce Identity or Entra ID sign-in is `broker` and you haven't allowed browser sign-in in place of the broker: the developer's own credentials sign model requests, and the **Managed settings (remote)** row says `your admin can allow browser sign-in on the admin console's Claude Code page`

## Keep scheduled jobs and CI jobs running

A job that runs under a developer's sign-in can't start Claude Code after [the sign-in ends](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#when-a-sign-in-ends). The job gets the same message as a developer, and exit code 1. With Claude Code 2.1.347 and later, the job's output [shows the sign-in's end date in advance](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#warnings-before-a-sign-in-ends).

To keep such a job running, run `claude auth login` again in the job's account about every three weeks. Or run `claude auth logout` in that account, and run the job without the sign-in, with a provider and managed settings on its computer.

* **Where Claude Code signs developers in with in-app Google, Workforce Identity, or Entra ID sign-in**: the job's account also needs that in-app sign-in, so run `/login` in Claude Code in the job's account. If `claude auth login` signs in the same Claude account to your organization again before the sign-in to your organization ends, the in-app sign-in stays. After the sign-in to your organization has ended, run `/login` again.
* **If your identity provider returns no refresh token**: Claude Code renews in-app Workforce Identity or Entra ID sign-in with a refresh token. Without one, for example because **Omit offline\_access** is on, the in-app sign-in ends when its token expires. Give the job's computer its own credential instead, as **A computer that must keep its own credentials** describes under [What in-app sign-in changes for developers](#what-in-app-sign-in-changes-for-developers).

## See which developers downloaded your settings

To see which developers have downloaded your settings, turn on the **Report desktop usage to this organization** switch on the **Telemetry & updates** page under **Desktop 3P** in **Organization settings**. The switch also makes users' Claude Desktop apps report session, token, and estimated-cost counts to Anthropic, as described under [Usage analytics](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#usage-analytics). While the switch is on, the console shows [Claude Code settings downloads](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#claude-code-settings-downloads) in these places:

* **The Claude Code page**: how many members have downloaded your settings since the last saved change to your console settings, including a change to any group's policy
* **The Team table on the Desktop usage page**: the Claude Code version and time of each member's last download in the period that you choose on the page. While your saved JSON or any group's JSON has hooks, a **Hooks ignored** badge marks a download by a version before 2.1.336. The table shows a member's latest such download if it's the member's last download, or if it came in the 24 hours before the last download.

A download [shows only that Claude Code received your settings](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#claude-code-settings-downloads). To confirm that your hooks run, see [Check your hooks on every computer](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-hooks.md#check-your-hooks-on-every-computer).

## Keep managed settings beside the console

Keep the computer's managed settings only if you need something that the console can't set. Add your organization's ID to them as `forceLoginOrgUUID`. The computer then follows your console too, and refuses other organizations. If developers need an Anthropic API key, [name your organization on computers that need an API key](#name-your-organization-on-computers-that-need-an-api-key) instead.

**1. Check what changes**

While a developer is signed in, your connection replaces the computer's connection, and some managed settings stop applying. The computer's restrictions and allow rules apply together with your console settings, and the computer's default permission mode stays in effect. Read [Managed settings beside the console](#managed-settings-beside-the-console). Fix the conflicts that it lists, and move the settings that stop applying [into the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#where-each-setting-goes).

**2. Ask developers to remove their Anthropic API keys**

Claude Code doesn't start a session that has `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, or `apiKeyHelper` on a computer that sets `forceLoginOrgUUID`. If your managed settings set `apiKeyHelper`, remove it from them too. A gateway on your **Connection** page doesn't need those keys. If developers still need one of them, skip the next step, and [name your organization on computers that need an API key](#name-your-organization-on-computers-that-need-an-api-key) instead.

**3. Add forceLoginOrgUUID**

After you [turn on sign-in from Claude Code](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#turn-on-sign-in-from-claude-code), go to **Organization settings > Organization and access**, and copy the **Organization ID**, not the **Parent organization ID**. Add it to the managed settings, and deploy them to the [pilot developers'](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#setup-steps) computers first:

```json theme={null}
{
  "forceLoginOrgUUID": "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
}
```

If `forceLoginOrgUUID` already holds another organization's ID, list both: `"forceLoginOrgUUID": ["other-id", "your-id"]`.

### Name your organization on computers that need an API key

With `forceLoginOrgUUID`, Claude Code doesn't start a session that has `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, or `apiKeyHelper`. If developers need one of these, name your organization in `allowedAdminConsoleOrgUUIDs` instead. `allowedAdminConsoleOrgUUIDs` requires Claude Code 2.1.336 or later. Earlier versions ignore it, so the computer ignores your console.

After you [turn on sign-in from Claude Code](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#turn-on-sign-in-from-claude-code), go to **Organization settings > Organization and access**, and copy the **Organization ID**, not the **Parent organization ID**. Add it to the managed settings:

```json theme={null}
{
  "allowedAdminConsoleOrgUUIDs": ["xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"]
}
```

Claude Code 2.1.337 and later limit the [server-managed settings](https://code.claude.com/docs/en/server-managed-settings) of an organization that isn't in the list. Standard Claude Desktop 19.9903.0 and later do the same for the sessions that the app starts. Those sessions get the restrictions in that organization's settings, but not the environment variables, OpenTelemetry collector, plugins, or model. If your company also has a claude.ai or Claude Console organization with server-managed settings, add that organization's ID to the list before developers update to either version.

Then change these settings beside it:

* **`forceLoginOrgUUID`**: remove it. While it's set, Claude Code ignores `allowedAdminConsoleOrgUUIDs`.
* **`forceLoginMethod`**: remove it, whatever its value. While it's set, Claude Code doesn't start a session that has an Anthropic API key.
* **`parentSettingsBehavior`**: on a computer that also runs Claude Desktop on your provider, set it to `"merge"`. Without it, Claude Code ignores the settings that Claude Desktop passes to its sessions, including the sandbox for Code sessions.

Claude Code then handles API keys and sign-ins this way:

* **While a developer has never signed in, or has run `claude auth logout`**: Claude Code uses `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, or `apiKeyHelper`, unless the managed settings also set `enforceAnthropicSignIn`
* **After a sign-in ends**: Claude Code doesn't start, even with a key, until the developer takes one of the steps in [When a sign-in ends](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#when-a-sign-in-ends)
* **While a developer is signed in**: the computer follows your console. While Claude Code uses your connection, requests go there, and Claude Code doesn't use the key. If Claude Code doesn't use your connection, a key for the Anthropic API stays unused, but a key beside an address that's set on the computer still works. Your hooks and MCP servers still get `ANTHROPIC_API_KEY` and `ANTHROPIC_AUTH_TOKEN`.
* **Other organizations**: Claude Code refuses a sign-in to another organization that's managed in the console. `allowedAdminConsoleOrgUUIDs` doesn't refuse claude.ai or Claude Console logins, or API keys. While a developer isn't signed in to your organization, a login to a Team or Enterprise organization, or a login or API key of a Claude Console organization, can get that organization's [server-managed settings](https://code.claude.com/docs/en/server-managed-settings). If that organization isn't in `allowedAdminConsoleOrgUUIDs`, Claude Code limits those settings:
  * **In `claude -p`, the Agent SDK, and the VS Code extension**: Claude Code applies only the restrictions in those settings. Their hooks, environment variables, helpers, plugins, and allow rules don't apply.
  * **In an interactive terminal session**: those settings apply in place of the computer's managed settings, for example its hooks and deny rules. Claude Code asks the developer first only if those settings hold something that needs approval, such as hooks or environment variables, that the developer hasn't accepted before.
  * **MCP servers**: no session loads the MCP servers that those settings define
  * **Earlier versions**: in Claude Code versions before 2.1.337, those settings apply without these limits

The computer's managed settings and your console settings combine as described in [Managed settings beside the console](#managed-settings-beside-the-console). To confirm the setup, ask a developer on one of these computers to sign in and run `/status` in Claude Code. The **Setting sources** row includes `Enterprise managed settings (remote)`.

## Managed settings beside the console

If you [keep managed settings beside the console](#keep-managed-settings-beside-the-console), this is how the two sets of settings combine while a developer is signed in:

* **Many settings persist**: these include cloud credentials, proxy variables in `env`, model names, hooks, required versions, managed MCP servers, plugins, the default permission mode, `agent`, and `skillOverrides`. The default permission mode can be `bypassPermissions`, unless you turn on **Disable bypass permissions mode**.
* **Your connection replaces these `env` values**: the cloud provider, region, project, resource, provider base URL, and custom request headers. If you have a **Model list**, it replaces `availableModels`.
* **Addresses for your hooks, MCP servers, and credential helpers**: these programs don't get your gateway's address. They also don't get a base URL that isn't your cloud provider's own service address. They get the address that the managed settings or the developer set, or no address. Versions before 2.1.336 give these programs your gateway's address.
  * **If a program needs your address**: set the address in the managed `env`, for example as `ANTHROPIC_BASE_URL` for a gateway
  * **If a program starts `claude` with `--bare` or with another configuration directory**: that `claude` sends its requests to the address that the managed settings, the project's settings, or the developer set, or else to the Anthropic API or the cloud provider's default address. With `enforceAnthropicSignIn`, Claude Code refuses that `claude`.
* **Your collector replaces the computer's**: if you filled in **OTLP endpoint**, OpenTelemetry data goes only to your collector. Your OTLP fields replace the computer's OpenTelemetry address, protocol, resource attributes, and content settings. `CLAUDE_CODE_ENABLE_TELEMETRY` set to `0` on the computer doesn't turn off the export. To turn it off, use the [JSON](#claude-code-settings-as-json). `OTEL_LOG_ASSISTANT_RESPONSES` set to `0` on the computer still applies, with the limits under [Redact model responses](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#redact-model-responses).
* **Certificates for your collector**: exports to your collector don't use `OTEL_EXPORTER_OTLP_CERTIFICATE`, `OTEL_EXPORTER_OTLP_CLIENT_CERTIFICATE`, or `OTEL_EXPORTER_OTLP_CLIENT_KEY`, even over gRPC. Use `NODE_EXTRA_CA_CERTS` for a private CA, and `CLAUDE_CODE_CLIENT_CERT` and `CLAUDE_CODE_CLIENT_KEY` for a [client certificate](https://code.claude.com/docs/en/network-config#mtls-authentication).
* **These apply unless you set them in the console**: [`statusLine`](#settings-that-run-commands) and `allowedMcpServers`. If you set your own `allowedMcpServers`, in the JSON or with **Allowed plugin MCP servers**, the computer's allow rules for MCP tools, resources, and skills also stop applying.
* **This stops applying, and you can enter it in the console**: `companyAnnouncements`
* **These stop applying, and the console can't set them**: added directories, `claudeMdExcludes`, `autoMemoryEnabled`, and display preferences. The developer's own settings decide these.
* **Your proxy for sandboxed commands stops applying**: Claude Code ignores `sandbox.network.httpProxyPort` and `sandbox.network.socksProxyPort` in the computer's managed settings. The console can't set them. Sandboxed commands no longer go through your proxy. To limit the hosts that sandboxed commands reach, use **Allowed egress hosts**. Sandboxed commands can also reach the hosts in the computer's `sandbox.network.allowedDomains` and in its `WebFetch(domain:…)` allow rules. To block one of these hosts, add it to `sandbox.network.deniedDomains` in your JSON.
* **These apply together with your console settings**: `permissions.allow`, `permissions.deny`, `permissions.ask`, `deniedModels`, `deniedMcpServers`, `disabledMcpjsonServers`, `sandbox.network.deniedDomains`, `sandbox.filesystem.denyRead`, `sandbox.filesystem.denyWrite`, blocked marketplaces, and Auto mode's deny rules. Claude Code applies a `permissions.deny` or `permissions.ask` rule before an allow rule, whichever of the two sets of settings each rule comes from. The console can't remove the computer's allow rules. To limit an allow rule on the computer, add a deny or ask rule to your JSON.
* **Auto mode and the computer's broad allow rules**: in Auto mode and in plan mode, Auto mode's check ignores a broad allow rule, such as `Bash`, and checks each command itself. If you turn off **Allow Auto mode** or set `permissions.disableAutoMode` in your JSON, this check stops. Then the computer's broad allow rule lets Claude Code run commands without asking. To make Claude Code ask again, add an ask rule to your JSON.
* **`sandbox.filesystem.allowRead` persists**: sandboxed commands can read the paths in that list, even if your console settings deny them. On Linux, sandboxed commands can also read the folder of an `Edit` allow rule on the computer if your `sandbox.filesystem.denyRead` names that folder or a folder that contains it.
* **The stricter value applies**: switches that only restrict, such as `permissions.disableBypassPermissionsMode`, `allowManagedHooksOnly`, and `sandbox.enabled`
* **While Allow local MCP servers is off**: the local servers on the computer's `allowedMcpServers` list keep running, with or without `allowManagedMcpServersOnly`, unless your JSON has an `allowedMcpServers` list or you filled in **Allowed plugin MCP servers**. To start, a local server from a plugin that the managed settings turn on needs a `serverCommand` entry in the computer's list, or in your JSON's list if you have one. A server in `managed-mcp.json` that has `${VAR}` in its command or arguments needs an entry in the same list.

Before Claude Code 2.1.337, these settings from the computer's managed settings also stop applying when a developer signs in: `permissions.allow`, the default permission mode, `agent`, `skillOverrides`, `statusLine`, and, unless the computer also sets `allowManagedMcpServersOnly`, `allowedMcpServers`.

### Managed settings that conflict with the console

Check the computer's managed settings for these:

* **A private endpoint**: the managed settings can give Claude Code a private address for your provider, such as `ANTHROPIC_BEDROCK_BASE_URL` for a VPC endpoint. Your connection overrides that address, so if the provider's base URL field on the **Connection** page is empty, requests go to the provider's default address. To keep the private address, enter it in that field, such as **Bedrock base URL**. Claude Desktop and Claude Code then use that address.
* **The same base URL in the managed settings**: if the managed settings set the same address as your base URL, remove `ANTHROPIC_CUSTOM_HEADERS` and `CLAUDE_CODE_SKIP_BEDROCK_AUTH`, or the same variable for your provider, from them. Otherwise, Claude Code doesn't use your connection.
* **A cloud credential in the managed settings**: Claude Code doesn't use your connection if your base URL isn't your cloud provider's own service address and the managed settings set a cloud credential, such as `AWS_ACCESS_KEY_ID` or `GOOGLE_APPLICATION_CREDENTIALS`. A VPC endpoint counts as the provider's own service address. On Microsoft Foundry, no base URL counts as the provider's own service address. `/status` in Claude Code names the credential. To fix the problem, do one of these, and then ask developers to start Claude Code again:
  * **Remove the credential from the managed settings**: sessions, background jobs, and programs that already have the credential can keep using it, also at your base URL. If the credential must stop working on developers' computers, also revoke it at your cloud provider.
  * **Set your base URL in the managed settings too**: this option works only if the **Credential kind** isn't **Identity provider sign-in (OIDC)**, and if neither the managed settings nor the **Connection** page sets custom request headers. Enter the same address, for example as `ANTHROPIC_BEDROCK_BASE_URL`. On Microsoft Foundry, set `ANTHROPIC_FOUNDRY_BASE_URL` in place of `ANTHROPIC_FOUNDRY_RESOURCE`.
* **A cloud credential beside an in-app sign-in**: if the managed settings set one of these variables, Claude Code doesn't use or offer in-app Google, Workforce Identity, or Entra ID sign-in on that computer. Claude Code signs model requests with the credentials on the computer, for example with the file that `GOOGLE_APPLICATION_CREDENTIALS` names. The **Managed settings (remote)** row of `/status` in Claude Code names the variable and says `your organization's sign-in to its cloud provider is not used`.
  * **Google Cloud's Agent Platform**: `GOOGLE_APPLICATION_CREDENTIALS`, `GCE_METADATA_HOST`, `GCE_METADATA_IP`, or `METADATA_SERVER_DETECTION` set to `assume-present`, if **Vertex AI base URL** is empty or Google's own service address. With any other base URL, `METADATA_SERVER_DETECTION` doesn't stop the in-app sign-in. For the other three variables, see **A cloud credential in the managed settings**.
  * **Microsoft Foundry**: `ANTHROPIC_FOUNDRY_API_KEY`, `ANTHROPIC_FOUNDRY_AUTH_TOKEN`, `AZURE_CLIENT_SECRET`, `AZURE_CLIENT_CERTIFICATE_PATH`, `AZURE_FEDERATED_TOKEN_FILE`, `AZURE_PASSWORD`, `AZURE_CONFIG_DIR`, `AZD_CONFIG_DIR`, `IDENTITY_ENDPOINT`, `MSI_ENDPOINT`, `AZURE_POD_IDENTITY_AUTHORITY_HOST`, `AZURE_CLIENT_ID`, `AZURE_AUTHORITY_HOST`, or `AZURE_TOKEN_CREDENTIALS`, if **Azure AI Foundry base URL** is empty. With a base URL, `AZURE_CLIENT_ID`, `AZURE_AUTHORITY_HOST`, and `AZURE_TOKEN_CREDENTIALS` don't stop in-app Entra ID sign-in. For the other variables, see **A cloud credential in the managed settings**. For a Microsoft Foundry key, also see **A Microsoft Foundry key**.
* **A Microsoft Foundry key**: if the managed settings set `ANTHROPIC_FOUNDRY_API_KEY` or `ANTHROPIC_FOUNDRY_AUTH_TOKEN`, check which of these applies, and make the change in the managed settings. Don't set both `ANTHROPIC_FOUNDRY_RESOURCE` and `ANTHROPIC_FOUNDRY_BASE_URL`, because Foundry requests then fail.
  * **If the managed settings set `ANTHROPIC_FOUNDRY_RESOURCE`, or set neither that variable nor `ANTHROPIC_FOUNDRY_BASE_URL`**: make sure that `ANTHROPIC_FOUNDRY_RESOURCE` is set beside the Foundry key. Otherwise, outside Claude Desktop's sessions, Claude Code refuses each request to a Foundry resource once the computer has `forceLoginOrgUUID` or `allowedAdminConsoleOrgUUIDs`, even before a sign-in. If your provider is Microsoft Foundry, use the resource on your **Connection** page. With any other resource, Claude Code refuses each Foundry request after a sign-in.
  * **If the managed settings set `ANTHROPIC_FOUNDRY_BASE_URL` and your provider is Microsoft Foundry**: a sign-in overrides that base URL, and Claude Code then refuses each Foundry request. Replace it with `ANTHROPIC_FOUNDRY_RESOURCE`, set to the resource on your **Connection** page. To keep the address instead, leave it in the managed settings, and enter the same address in **Azure AI Foundry base URL** on the **Connection** page. Don't set custom request headers in either place.
* **`forceLoginMethod` and `forceLoginGatewayUrl`**: remove `forceLoginGatewayUrl`, and don't set `forceLoginMethod` to `console` or `gateway`. Otherwise, Claude Code refuses the sign-in to your organization.
* **`allowedProviders`**: add your provider to the list. For a gateway, add `customEndpoint`, and set `ANTHROPIC_BASE_URL` in the managed `env` to your **Gateway base URL**, with a lower-case host and no trailing slash. If a cloud provider's base URL isn't the provider's own service address, also add `customEndpoint`, and set that exact address in the managed `env`, for example as `ANTHROPIC_BEDROCK_BASE_URL`.
* **Model names**: `model`, `fallbackModel`, and `modelOverrides` persist. If those model names are for a different provider than your connection, remove them.
* **A [policy helper](https://code.claude.com/docs/en/settings-reference#policyhelper)**: the computer ignores your console, even with `forceLoginOrgUUID` or `allowedAdminConsoleOrgUUIDs`

### Remove your organization from the managed settings

To undo [Keep managed settings beside the console](#keep-managed-settings-beside-the-console):

1. In the managed settings, remove your organization's ID from `forceLoginOrgUUID` or `allowedAdminConsoleOrgUUIDs`. If your organization's ID is the only one, remove the setting.
2. Remove `enforceAnthropicSignIn` if you set it.
3. If any other managed setting remains on a computer, SSH host, or WSL distribution where Claude Desktop runs sessions on your provider, leave `parentSettingsBehavior` as it is. Without `"merge"`, Claude Code by default [ignores the policy that Claude Desktop passes to its sessions](https://claude.com/docs/third-party/claude-desktop/code.md#merge-the-two-policies), including the sandbox for Code sessions. Elsewhere, remove `parentSettingsBehavior` if you set it for the console.
4. Ask developers to run `claude auth logout` in their terminal, which removes the leftover sign-in and their other Claude Code logins.

## Where data goes

While a terminal uses your connection, model requests and their content go from the developer's terminal to your provider or gateway, or to your provider's base URL if you set one. For the sign-in and your settings, the terminal exchanges the following with Anthropic:

* **At sign-in**: after the developer approves in their browser, Claude Code receives a token that can read the developer's profile and the Claude Desktop configuration that applies to them, including your **Connection** settings. The token can't run a model.
* **At each download**: Claude Code sends that token to `api.anthropic.com` and receives the settings for that developer. While [usage analytics](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#claude-code-settings-downloads) is on, Anthropic records these downloads. A record includes the developer's Claude account ID, the time, and the Claude Code version.
* **To complete, renew, or end the sign-in**: Claude Code sends the sign-in's own tokens to `platform.claude.com`

With in-app Google sign-in, Claude Code also sends the authorization code and tokens of that Google sign-in, and your **Google OAuth client secret**, to Google at `oauth2.googleapis.com`.

In Claude Code 2.1.345 and later, in-app Workforce Identity sign-in and in-app Entra ID sign-in send the following:

* **In-app Workforce Identity sign-in**: Claude Code sends the authorization code and the refresh token of in-app Workforce Identity sign-in to your identity provider. Claude Code sends the ID token that your identity provider returns, your **Workforce Identity audience**, and your **Workforce Identity billing project** (or your **GCP project ID** if that field is empty) to Google at `sts.googleapis.com`, and receives a Google Cloud access token.
* **In-app Entra ID sign-in**: Claude Code sends your **Entra ID tenant ID** and **Entra ID client ID**, and the authorization code or device code, and the refresh token, of in-app Entra ID sign-in, to Microsoft at `login.microsoftonline.com`, and receives an access token for Azure AI services
* **The access token from either in-app sign-in**: the access token signs model requests, so Claude Code sends the access token to your cloud provider, or to your provider's base URL if you set one. If **Collector authentication** is **Reuse the inference credential**, Claude Code also sends the access token to your collector.

Claude Code's own telemetry includes the following:

* **Usage metrics**: the sign-in itself sends some [usage metrics](https://code.claude.com/docs/en/data-usage#telemetry-services) to `api.anthropic.com` and to Datadog (`http-intake.logs.us5.datadoghq.com`), even with **Block nonessential telemetry** on, because Claude Code downloads that setting after the sign-in
* **Error reports**: a session under your settings sends none
* **WebFetch domain check**: a session sends each page's host name to `api.anthropic.com`, unless you turn on **Skip WebFetch domain check**

If you filled in **OTLP endpoint**, Claude Code also sends OpenTelemetry data directly from the developer's computer to your collector, not through Anthropic.

* **Metrics and logs**: Claude Code sends these, and traces if **Export traces** is on
* **Content**: prompts, responses, tool details, tool content, and raw API bodies go only if you select them under **Content capture**. If you select prompts, responses go too. Raw API bodies hold full requests and responses, so they include prompts, responses, and tool content even if you didn't select those.
* **The developer's identity**: each record includes the computer's user name as `process.owner`. Unless **End-user attribution** is off, it also includes `enduser.id`. This is the name from the developer's sign-in to your gateway, your identity provider, or Microsoft Entra ID, or else their account's email address.
* **The computer's name**: if your JSON sets `OTEL_RESOURCE_INCLUDE_HOST` to `1` in `env`, each record also includes the computer's name and ID as `host.name` and `host.id`. This requires Claude Code 2.1.336 or later. Your value replaces the value in the developer's settings and in the computer's managed settings. If you set no **OTLP endpoint**, the name goes to the collector that the developer's or the computer's settings name.
* **A token, if you choose to send one**: if **Collector authentication** is **Reuse the inference credential**, Claude Code sends the collector the bearer token, if there is one, from your **Helper script**, your gateway's sign-in, or your identity provider. That token can also make model requests as the developer, so use this option only for a collector that you operate. After the token expires, Claude Code sends data without a valid token until the next model request. If your collector refuses that data, it's lost.
  * **With in-app Google sign-in**: Claude Code doesn't reuse the Google token, so it sends the collector no token. To send a credential, set an **OTLP headers helper script**, as **Sessions that don't use your connection** describes.
  * **With in-app Workforce Identity or Entra ID sign-in**: Claude Code 2.1.345 and later sends the collector the developer's access token. That token isn't limited to Claude. The Google Cloud token gives access to everything that the developer can reach in Google Cloud, and the Microsoft token gives access to the Azure AI services that the developer can reach. The sign-in screen in Claude Code shows the developer the collector's host, in the row `Telemetry collector that also gets your token`.
* **Sessions that don't use your connection**: these sessions have no token to reuse. Some of them still send to your collector, as **Which sessions send** lists. If your collector requires a token, it refuses their data. The **Telemetry** row in `/status` still shows `configured to send to`. Check at your collector that the data arrives. To send a credential with these sessions' data too, set an **OTLP headers helper script**, and [install it on each computer](https://claude.com/docs/third-party/claude-desktop/credential-helper.md#install-the-helper-for-claude-code-in-the-terminal). The script's headers go with the data from every session. If they include an `Authorization` header, that header replaces the reused token. The script runs only on a computer that [accepts your organization's commands](#settings-that-run-commands).
* **Which sessions send**: to check whether one session sends to your collector, ask the developer to run `/status` in Claude Code and read the **Telemetry** row. These sessions send nothing to your collector:
  * **On any computer**: a `claude ssh` session
  * **On a computer with no managed settings**: a session that uses a claude.ai login, an Anthropic API key, or a base URL of the developer's own
  * **On a computer whose managed settings name your organization**: a session that doesn't use your connection and can use a claude.ai login or `CLAUDE_CODE_OAUTH_TOKEN` for its model requests. A collector that the computer's managed settings name gets nothing from this session either. A session that uses a cloud provider that the developer set up, or a saved Claude Console key, sends to your collector. If the computer's managed settings name your organization in `allowedAdminConsoleOrgUUIDs`, a session that uses `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, or `apiKeyHelper` also sends to your collector. If the computer uses `forceLoginOrgUUID`, that session doesn't start. In Claude Code 2.1.331 to 2.1.333, a session that could use that login or token also sent to your collector.

Claude Code keeps these on the developer's computer, among other files:

* **The sign-in, and the sign-in to your gateway or [Amazon Bedrock proxy](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#prepare-your-gateway)**: in Claude Code's credential store. This is the Keychain on macOS, and the file `.credentials.json` in Claude Code's configuration directory on Linux, or on macOS if the Keychain refuses the write. On Windows, it's that file or Windows Credential Manager.
* **In-app Google, Workforce Identity, and Entra ID sign-in**: in the same store. On macOS, the tokens are in an encrypted file in the `.credentials.json.sealed` folder in Claude Code's configuration directory. The store holds only the key for that file. Claude Code deletes that file after 30 days without use.
  * **What Claude Code stores for in-app Workforce Identity sign-in**: the Google Cloud access token and your identity provider's refresh token, if your identity provider returns one. Claude Code doesn't store your identity provider's ID token.
  * **`claude auth logout`**: the command deletes the in-app sign-in from the computer. The command also revokes in-app Google sign-in at Google. The command revokes nothing at your identity provider or at Microsoft, so to stop a stored refresh token from working, revoke the developer's sessions at your identity provider or in Microsoft Entra ID.
  * **When the sign-in to your organization ends or changes**: Claude Code deletes the in-app sign-in without revoking it when the sign-in to your organization ends, and when `claude auth login` signs in another Claude account or another organization. If the same Claude account signs in to the same organization again, the in-app sign-in stays.
* **The stored copy of your settings**: in Claude Code's configuration directory, `~/.claude` by default. It doesn't hold your connection or your collector's address and headers.
* **A record of where your connection sent requests**: in `~/.claude.json`. The record holds your organization's ID and no credentials. For a cloud provider, it also holds the provider with its region, project, resource, base URL host, AWS profile, and Amazon Bedrock inference profiles, which can include an AWS account ID. For a gateway, it holds the gateway's host. If developers sign in to your gateway or Amazon Bedrock proxy through your identity provider, it also holds your identity provider's address. With in-app Workforce Identity sign-in, it holds your identity provider's address, and with in-app Entra ID sign-in, Microsoft's sign-in address with your tenant ID.

## Security considerations

A developer doesn't need administrator access to bypass your settings. These are some of the ways a developer can work without them, and what limits each one:

* **Signs in to another organization that's set up this way, on a computer with no managed settings**: the other organization's settings, including its OpenTelemetry collector, apply instead of your organization's settings. `forceLoginOrgUUID` or `allowedAdminConsoleOrgUUIDs` in the computer's managed settings limits this.
* **Signs in to your organization while still signed in to a Claude apps gateway, on a computer with no managed settings**: sessions stay on that gateway, and your settings don't apply. The sign-in then prints `Claude Code still uses the gateway at`. To fix it, the developer runs `claude auth logout` in their terminal and signs in to your organization again. If their own settings set `forceLoginMethod` to `gateway`, they first remove it and `forceLoginGatewayUrl`. `forceLoginOrgUUID` limits this. `/status` in Claude Code shows a session that follows a gateway's own settings as `Cloud gateway`, and the **Allow sign-in from Claude Code in terminals and IDEs** switch doesn't stop it.
* **Signs in with their own Claude account**: Claude Code ends the organization sign-in and removes the stored copy of your settings. `forceLoginOrgUUID` limits this, and `allowedAdminConsoleOrgUUIDs` doesn't. On a computer that requires the sign-in, a claude.ai login still starts sessions on the Anthropic API, without your settings.
* **Changes how Claude Code starts on their own computer**: the sign-in keys are checked on the developer's computer. Sessions can run on the Anthropic API under another login, without your settings. `allowedProviders` without `"anthropic"` in the computer's managed settings limits this, if developers don't need direct access to the Anthropic API. Otherwise, only controls outside Claude Code limit this.
* **Sends Claude Code's traffic through their own proxy and certificate authority**: the proxy can answer in place of Anthropic, so Claude Code can accept settings that Anthropic didn't send. Only controls outside Claude Code limit this.
* **Runs `claude mcp serve`, which gives another program access to Claude Code's tools**: calls from that program skip your permission rules. The sandbox from **Allowed egress hosts** still applies. Only controls outside Claude Code limit this.
* **Sets `sandbox.filesystem.allowRead` in their own settings**: sandboxed commands can then read those paths, even if you deny them with `sandbox.filesystem.denyRead`, `Read` deny rules, or **Block reads outside working directories**. Claude's file tools still follow your `Read` deny rules and **Block reads outside working directories**. `sandbox.filesystem.allowManagedReadPathsOnly` set to `true` in the computer's managed settings stops this for `sandbox.filesystem.denyRead` and `Read` deny rules. The console can't set this key. Don't set it if you use **Block reads outside working directories**, because that setting then [doesn't reach sandboxed commands](https://code.claude.com/docs/en/settings-reference#sandboxed-commands-under-the-block).
* **Installs a plugin that contains a [mod](https://code.claude.com/docs/en/plugins/mods/overview), loads one with `--plugin-dir`, or has Claude write one**: the mod runs code as the developer. Your deny rules, **Disabled built-in tools**, and **Built-in tool policy** don't apply to actions of the mod itself. `allowManagedHooksOnly` set to `true` in your JSON limits this. It also stops developers' own hooks, and hooks and mods in plugins that developers add, including plugins from your **Plugin marketplaces**.
* **Runs an old version that doesn't have the organization sign-in**: it ignores your settings and `enforceAnthropicSignIn`. `requiredMinimumVersion` in the computer's managed settings limits this. Don't set it on a computer that also runs Claude Desktop on your provider.

The sign-in keys and your own settings have limits too:

* **`forceLoginOrgUUID`**: the check runs on the developer's computer and isn't a security boundary. It doesn't check the organization of a saved Claude Console key or an [Anthropic profile](https://code.claude.com/docs/en/authentication#anthropic-profiles-and-federation-credentials). Unless you also [require the sign-in](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#require-the-sign-in-with-managed-settings), both still work on the Anthropic API, and a saved Claude Console key also works at an `ANTHROPIC_BASE_URL` that the developer sets.
* **`enforceAnthropicSignIn`**: it applies only when Claude Code can read the managed settings that set it. If you set neither `forceLoginOrgUUID` nor `allowedAdminConsoleOrgUUIDs`, no session starts on a cloud provider or a custom base URL.
* **OpenTelemetry export**: a developer can still stop it on their own computer, for example with a very short export timeout. They can also change the identity that it sends.
* **`claude mcp` commands**: commands such as `claude mcp list` can use an out-of-date stored copy of your settings. On a computer whose managed settings name your organization, these commands can ignore the `allowedMcpServers` list in your JSON. While **Allow local MCP servers** is off, `claude mcp add` can then refuse a local server on that list. `enforceAnthropicSignIn` in the computer's managed settings makes `claude mcp` commands download your settings first. Don't set it on a computer that also runs Claude Desktop on your provider.
* **Settings that run commands**: these settings can run a command on the developer's computer, in some cases without asking the developer. They are **AWS profile name**, **AWS config directory**, **GCP credentials file path**, and **Helper script** on your **Connection** page, **OTLP headers helper script** on your **Telemetry & updates** page, and `hooks` and `statusLine` in your JSON. Give the Owner role, and any other access to the **Desktop 3P** pages, the **Claude Code** page, or groups' policies, only to people you trust to run programs on developers' computers.

To enforce budgets and rate limits and to log each model request, use an LLM gateway.
