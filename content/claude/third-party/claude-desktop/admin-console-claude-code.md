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

# Manage Claude Code in the terminal from the Enterprise Admin Console

> Stop deploying managed-settings.json. Apply Enterprise Admin Console settings to Claude Code in the terminal and in VS Code when developers sign in.

The [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md) can administer settings for Claude Code in the terminal and in VS Code. Each developer signs in to your organization from Claude Code, and Claude Code applies your settings as managed settings and sends model requests to the provider on your **Connection** page.

You can use this to stop deploying `managed-settings.json`. You move most of those settings into the console and remove the file from developers' computers. Developers then get your settings when they sign in.

## Setup steps

Check the [requirements](#before-you-start), then follow these steps in order:

1. [Review the settings you already saved](#review-the-settings-you-already-saved).
2. [Prepare your connection](#prepare-your-connection) to your provider or gateway.
3. If developers' computers have Claude Code managed settings, [move them into the console](#move-your-managed-settings-into-the-console).
4. [Turn on sign-in from Claude Code](#turn-on-sign-in-from-claude-code), for a pilot group first if you can. If you can't, choose a few developers as your pilot.
5. If developers' computers have Claude Code managed settings, [remove them](#remove-the-managed-settings-from-the-computers) from the pilot developers' computers. If you need to keep some, [keep managed settings beside the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-managed-settings-beside-the-console) instead.
6. On the same day, [send the pilot developers the sign-in instructions](#send-developers-the-sign-in-instructions).
7. [Check that your settings apply](#check-that-your-settings-apply). Then turn on sign-in for everyone else, repeat step 5 on their computers, and send them the instructions.
8. If you want to, [require the sign-in with a small managed settings file](#require-the-sign-in-with-managed-settings).

## How console settings reach Claude Code

While a developer is signed in to your organization from Claude Code, Claude Code does the following on the developer's computer:

* It sends its model requests to your connection, which is the provider or gateway on your **Connection** page
* It follows your console settings, and the developer's own settings files can't override them

Signing in is each developer's choice. If a developer doesn't sign in, or signs in with other credentials, your settings aren't applied in the terminal or in VS Code. The console can't require the sign-in. A small managed settings file on the developer's computer can, but that file also stops Claude Desktop from working on that computer. See [Require the sign-in with managed settings](#require-the-sign-in-with-managed-settings).

While a terminal uses your connection, model requests and their content go from the developer's terminal to your provider or gateway, or to your provider's base URL if you set one. If you set an OpenTelemetry collector, the terminal also sends it telemetry, with the content that you selected. Claude Code contacts Anthropic for the sign-in, for your settings, and for a few other things, such as its own telemetry. For details, see [Where data goes](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#where-data-goes).

## Which settings take priority

Claude Code can get settings from three places, from lowest to highest priority:

1. **The developer's own settings files.**
2. **Your console settings.** They arrive when the developer signs in to your organization.
3. **The computer's managed settings.** These are Claude Code settings that you deploy to the developer's computer: a `managed-settings.json` file, an MDM profile on macOS, or a registry policy on Windows. The configuration profile that you deploy for Claude Desktop doesn't count. A registry policy under `HKCU` doesn't count either. A sign-in replaces that policy's settings, except its retention period (`cleanupPeriodDays`).

Each developer's computer has either:

* **No Claude Code managed settings**: a developer signs in, and your settings apply
* **Claude Code managed settings**: Claude Code in the terminal and in VS Code ignores your console completely. Even one setting counts, such as a proxy variable.

To make a computer with managed settings follow your console, do one of these:

* **Remove its Claude Code managed settings**: first [move the settings into the console](#move-your-managed-settings-into-the-console), and then [remove all of them](#remove-the-managed-settings-from-the-computers). After that, you deploy no Claude Code settings to the computer.
* **Keep them, and name your organization in them**: do this if you need a setting that the console can't set, or if you want to require the sign-in. See [Keep managed settings beside the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-managed-settings-beside-the-console), which also covers [computers that need an API key](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#name-your-organization-on-computers-that-need-an-api-key).

## Before you start

Ensure that:

* You're an Owner or Primary Owner of the organization
* You saved the **Connection** page under **Organization settings > Desktop 3P**, with a provider other than Claude Platform on AWS or Claude Models on Google Cloud (Anthropic managed)
* Your developers are members of your organization, like your Claude Desktop users
* Your developers have Claude Code 2.1.336 or later, and the same version of the VS Code extension. Earlier versions ignore the console or follow only part of it. In-app Google, Workforce Identity, and Entra ID sign-in need a later version, so [prepare in-app sign-in](#prepare-in-app-sign-in-to-your-cloud-provider) before developers update.
* Developers on Claude Code's [`stable` release channel](https://code.claude.com/docs/en/setup#configure-release-channel) switch to `latest`, unless `stable` has reached the version that you need. `stable` is about a week behind `latest`. Homebrew's `claude-code` cask and the apt, dnf, and apk install commands in Claude Code's docs use `stable`.
* If you use a **Helper script** on the **Connection** page or an **OTLP headers helper script** on the **Telemetry & updates** page, you [installed it for Claude Code in the terminal](https://claude.com/docs/third-party/claude-desktop/credential-helper.md#install-the-helper-for-claude-code-in-the-terminal). A script that works in Claude Desktop can fail in the terminal.
* The developer's terminal can reach `api.anthropic.com`, `platform.claude.com`, and your OpenTelemetry collector, if you set one
* The developer's browser can reach `claude.com`, `claude.ai`, `assets-proxy.anthropic.com`, `platform.claude.com`, `hcaptcha.com`, `*.hcaptcha.com`, `challenges.cloudflare.com`, and, if your organization uses single sign-on, `api.workos.com` and `sso.claude.com`

## Review the settings you already saved

Claude Code follows some of the fields on the **Desktop 3P** pages. The values that you saved for Claude Desktop also apply in the terminal. Go to **Organization settings > Desktop 3P**, and check that each value also works for developers.

These fields can change what developers can do, or what you collect from them:

* **OTLP endpoint**, on the **Telemetry & updates** page: if you filled this in, terminals also send OpenTelemetry data to your collector. This includes what you selected under **Content capture**, such as prompts and responses. A different collector that the computer's managed settings name [stops getting that data](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#managed-settings-beside-the-console). Claude Code doesn't ask developers first, so [tell them](#send-developers-the-sign-in-instructions). To exclude terminals, add `"env": {"CLAUDE_CODE_ENABLE_TELEMETRY": "0"}` to your [JSON on the **Claude Code** page](#add-claude-code-settings-as-json). This also stops export to a collector that the computer's managed settings name.
* **Allowed egress hosts**, on the **Capabilities** page: if you filled this in, Claude's shell commands run in a sandbox on macOS, Linux, and WSL2. A command that needs a host outside your list, such as a package install, fails. A list that has a `*` entry, or only the entries **Package managers** and **Public web pages (web fetch)**, has no effect in the terminal.
* **Built-in tool policy**, on the **Capabilities** page: if you set an entry to `ask`, Claude Code asks the developer before each call that matches it. In a script that runs `claude -p`, nobody can answer, so Claude Code refuses the call.
* **Allowed plugin MCP servers**, on the **Connectors** page: if you filled this in, Claude Code ignores the MCP servers that developers or their projects set up themselves
* **Allow local MCP servers**, on the **Connectors** page: if this is off, Claude Code 2.1.335 or later doesn't start the local (stdio) MCP servers that developers, projects, and plugins add. Those servers disappear from `/mcp` in Claude Code, so tell developers. A hook that checks tool calls through one of those servers stops checking the calls. The switch doesn't cover servers at a URL, including a `localhost` address. To keep a local server running, or to stop local servers on earlier versions, see [Keep a local MCP server running](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-a-local-mcp-server-running).
* **Block nonessential telemetry**, on the **Telemetry & updates** page: if this is on, Claude Code turns off its automatic updates
* **Model list**, on the **Connection** page: developers can pick only the models on your list
* **Credential kind**, on the **Connection** page: if Claude Desktop signs users in to Google Cloud or Microsoft Foundry, Claude Code requires the same sign-in in place of the developer's own cloud credentials, depending on the Claude Code version and your sign-in flow. See [Prepare in-app sign-in to your cloud provider](#prepare-in-app-sign-in-to-your-cloud-provider).
* **Bedrock base URL**, or the same field for another cloud provider, on the **Connection** page: if you filled this in, Claude Code sends model requests to that address. Whoever runs that address receives developers' prompts and what signs each request. See [Check the base URL of a cloud provider](#check-the-base-url-of-a-cloud-provider).

For the full list of fields that Claude Code follows, see [Console settings that Claude Code follows](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#console-settings-that-claude-code-follows).

### Add Claude Code settings as JSON

The **Claude Code** page takes JSON in the same format as `managed-settings.json`. Use it for restrictions that have no console field, such as deny rules or a list of blocked models.

Go to **Organization settings > Products > Claude Code**, enter the settings as a JSON object, and click **Save changes**. This example denies reads of the `secrets` folder in the current directory, blocks one model, and turns off workflows:

```json theme={null}
{
  "permissions": {
    "deny": ["Read(./secrets/**)"]
  },
  "deniedModels": ["claude-opus-4-6"],
  "disableWorkflows": true
}
```

Unlike `managed-settings.json`, the JSON takes only [a fixed list of settings](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#settings-that-claude-code-applies), and Claude Code ignores the rest. Apart from [`hooks` and `statusLine`](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-hooks#add-hooks-and-a-status-line-as-json), no setting in the JSON can run a command or grant a permission. Allow rules and the default permission mode in the JSON don't apply. No setting in the JSON can sign in, choose a provider, or choose a model.

A warning under the editor names the settings that Claude Code ignores. To see what a developer's version of Claude Code ignored, [check that your settings apply](#check-that-your-settings-apply).

The hooks and restrictions in the JSON also apply in Code sessions in Claude Desktop, whether or not developers sign in from Claude Code. This requires Claude Desktop 19.56994.0 or later. Before developers update, check these points:

* **Hooks that you already saved**: they start to run in Code sessions. If `onFailure` is `block`, install the hook's program on every computer that runs Claude Desktop, or Claude Code blocks each tool call that the hook matches.
* **`allowManagedHooksOnly` and `disableAllHooks`**: in Code sessions, these settings also turn off the hooks of the plugins that you deliver through Claude Desktop. To keep such a hook with `allowManagedHooksOnly`, add it to the JSON.
* **`disableSideloadFlags`**: if this is `true` in the JSON, Code sessions start without the plugins that you deliver through Claude Desktop, so the plugins' hooks stop too
* **Computers with Claude Code managed settings**: add `"parentSettingsBehavior": "merge"` to those settings. Otherwise, Claude Code [ignores the JSON in Code sessions](https://claude.com/docs/third-party/claude-desktop/code.md#merge-the-two-policies). If those settings also set `allowManagedHooksOnly` to `true`, add your hooks to them too, because the JSON's hooks don't run in Code sessions there.
* **SSH and WSL sessions, and tasks and chats in the Claude tab**: they follow only the fields on the **Desktop 3P** pages

> [!WARNING]
>
> You can also [add hooks and a status line](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-hooks.md#add-hooks-and-a-status-line-as-json). Both settings run commands on the developer's computer, and Claude Code doesn't ask the developer first. Values that you already saved for these two settings apply as soon as a developer has Claude Code 2.1.336 or later. Check the JSON on the **Claude Code** page and in each group's policy.

## Prepare your connection

Ensure that your developers have access to your provider. The sign-in to your organization tells Claude Code where to send requests, but it doesn't give the developer access. What each developer needs depends on your connection:

* **A gateway, or an [Amazon Bedrock proxy that uses Identity provider sign-in (OIDC)](https://claude.com/docs/third-party/claude-desktop/bedrock.md#sign-in-with-your-identity-provider)**: each developer must be able to sign in to the gateway or proxy. [Prepare your gateway](#prepare-your-gateway).
* **In-app Google, Workforce Identity, or Entra ID sign-in**: [prepare in-app sign-in to your cloud provider](#prepare-in-app-sign-in-to-your-cloud-provider)
* **Any other cloud provider connection**: each developer needs cloud credentials

If you set a base URL for a cloud provider, or you use AWS GovCloud, also make the matching check:

> [accordion] Check the base URL of a cloud provider
>
> If you filled in **Bedrock base URL**, or the same field for another cloud provider, Claude Code sends model requests to that address, as Claude Desktop does. Versions before 2.1.336 use the provider set on the computer, and don't start if the computer sets none.
>
> Check these points:
>
> * **Who runs the address**: whoever runs it receives developers' prompts and what signs each request. That's a token from your **Helper script** or identity provider, a Google Cloud or Azure token, or an AWS signature and session token. It can come from a developer's own cloud sign-in.
> * **Redirects**: enter the final address, because Claude Code doesn't follow a redirect of a model request to another server
> * **The approval prompt**: each developer [approves the address](#what-developers-see-at-sign-in) before an interactive terminal session uses it. Tell developers to expect the prompt.
> * **Sign-in through your identity provider**: if developers sign in to the address this way, [prepare your gateway](#prepare-your-gateway) first
> * **Managed settings on developers' computers**: a cloud credential or custom request headers in the managed settings can stop Claude Code from using your connection. See [Managed settings that conflict with the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#managed-settings-that-conflict-with-the-console).

> [accordion] Check the hosts for AWS GovCloud
>
> If you use Amazon Bedrock in AWS GovCloud with no **Bedrock base URL**, ensure that the developer's terminal can reach the FIPS endpoints, `bedrock-runtime-fips.<region>.amazonaws.com` and `bedrock-fips.<region>.amazonaws.com`. Claude Desktop uses the same endpoints. Versions before 2.1.336 use `bedrock-runtime.<region>.amazonaws.com` and `bedrock.<region>.amazonaws.com`, so allow both sets of hosts while developers update.

### Prepare your gateway

Follow these steps if your **Connection** page uses a gateway, or an Amazon Bedrock proxy with **Identity provider sign-in (OIDC)** as the **Credential kind**. An Amazon Bedrock proxy is a server that you enter as the **Bedrock base URL**, other than Amazon Bedrock's own endpoints. With **Identity provider sign-in (OIDC)**, developers sign in to the proxy with `/login` in Claude Code, and they need no AWS credentials.

1. If developers sign in through your identity provider, [register the redirect URI for the terminal](#register-the-redirect-uri-for-the-terminal).
2. If your sign-in flow is `broker`, Claude Code in the terminal can't use your gateway or Amazon Bedrock proxy until you [allow browser sign-in](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#allow-browser-sign-in-where-your-gateway-uses-the-entra-broker). Follow those steps now, but leave the last one, **Turn on both switches**, until you [turn on sign-in from Claude Code](#turn-on-sign-in-from-claude-code).

### Prepare in-app sign-in to your cloud provider

Follow this section if Claude Desktop signs your users in to your cloud provider with [in-app Google sign-in](https://claude.com/docs/third-party/claude-desktop/vertex.md#in-app-google-sign-in), [in-app Workforce Identity sign-in](https://claude.com/docs/third-party/claude-desktop/vertex.md#in-app-workforce-identity-sign-in), or [in-app Entra ID sign-in](https://claude.com/docs/third-party/claude-desktop/foundry.md#in-app-entra-id-sign-in). Claude Code uses the same fields on your **Connection** page as Claude Desktop, and signs developers in from these versions:

* **In-app Google sign-in**: 2.1.340 and later
* **In-app Workforce Identity or Entra ID sign-in**: 2.1.345 and later, unless the sign-in flow is `broker` and you haven't allowed browser sign-in

Where Claude Code signs developers in, it refuses each prompt until the developer signs in with `/login`, and the developer's own cloud credentials don't sign model requests. With in-app Workforce Identity or Entra ID sign-in, Claude Code then also sends the developer's access token to your OpenTelemetry collector if **Collector authentication** is **Reuse the inference credential**. Before developers get this change, [tell them what changes](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#what-in-app-sign-in-changes-for-developers).

Set up your sign-in before developers update to the Claude Code version that has it:

> [accordion] In-app Google sign-in
>
> On the **Connection** page, this sign-in is **Vertex AI** with **Interactive sign-in**.
>
> * **Version**: Claude Code 2.1.340 or later. On earlier versions, each developer needs their own Google Cloud credentials instead.
> * **Account**: each developer signs in with a Google account that has access to your project
> * **Network**: the developer's terminal must reach `oauth2.googleapis.com`, and the developer's browser must reach `accounts.google.com`
> * **Registration**: nothing more to register. Claude Code uses the OAuth client that you created for Claude Desktop.

> [accordion] In-app Workforce Identity sign-in
>
> On the **Connection** page, this sign-in is **Vertex AI** with **Workforce Identity**.
>
> * **Version**: Claude Code 2.1.345 or later. On earlier versions, each developer needs their own Google Cloud credentials instead.
> * **Account**: each developer signs in through your identity provider, with an account that your workforce pool gives access to your project
> * **Network**: the developer's terminal must reach your identity provider and `sts.googleapis.com`, and the developer's browser must reach your identity provider
> * **Registration**: if **Workforce Identity sign-in flow** is `browser` or empty, [register the redirect URI for the terminal](#register-the-redirect-uri-for-the-terminal). For `broker`, see [In-app sign-in with the broker flow](#in-app-sign-in-with-the-broker-flow).
>
> Once [sign-in from Claude Code](#turn-on-sign-in-from-claude-code) is on, confirm the registration. Ask one developer who has Claude Code 2.1.345 or later to run `/login` in Claude Code and sign in at your identity provider. The **Google Cloud sign-in** row of `/status` in Claude Code then shows `signed in`.

> [accordion] In-app Entra ID sign-in
>
> On the **Connection** page, this sign-in is **Foundry** with **Interactive sign-in**.
>
> * **Version**: Claude Code 2.1.345 or later. On earlier versions, each developer needs their own Azure credentials instead, or a Microsoft Foundry key if **Azure AI Foundry base URL** is empty.
> * **Account**: each developer signs in with a Microsoft Entra ID account that has access to your Microsoft Foundry resource
> * **Network**: the developer's terminal and browser must reach `login.microsoftonline.com`. If **Entra ID sign-in flow** is `device-code` or empty, the developer's browser must also reach `microsoft.com`.
> * **Registration**: follow the case for your **Entra ID sign-in flow**
>   * **`device-code`, or empty**: nothing more to register. Claude Code needs **Allow public client flows** on the app registration, as Claude Desktop does.
>   * **`browser`**: nothing more to register. Claude Code uses the redirect URI `http://127.0.0.1/callback`, which you registered for Claude Desktop.
>   * **`broker`**: see [In-app sign-in with the broker flow](#in-app-sign-in-with-the-broker-flow)

> [accordion] In-app sign-in with the broker flow
>
> If **Workforce Identity sign-in flow** or **Entra ID sign-in flow** is `broker`, Claude Code 2.1.345 and later signs developers in only after you allow browser sign-in in place of the broker. Browser sign-in is optional, and needs a redirect URI that ends in `/gateway-sign-in/callback`. Until you allow it, each developer needs their own Google Cloud or Azure credentials, as on earlier versions.
>
> If you allow browser sign-in in place of the broker, follow the steps in [Allow browser sign-in where your gateway uses the Entra broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#allow-browser-sign-in-where-your-gateway-uses-the-entra-broker) now, but leave the last step, **Turn on both switches**, until you [turn on sign-in from Claude Code](#turn-on-sign-in-from-claude-code). If sign-in from Claude Code is already on, take the last step after you tell developers.

### Register the redirect URI for the terminal

Register this URI if developers sign in through your identity provider to a gateway or an Amazon Bedrock proxy, or with in-app Workforce Identity sign-in.

At your identity provider, add the terminal's redirect URI to the application that you registered for the same sign-in in Claude Desktop. The URI that you registered for Claude Desktop doesn't work for the terminal. Keep both.

* **Microsoft Entra ID**: under **Mobile and desktop applications**, add `http://127.0.0.1/gateway-sign-in/callback`. If the portal refuses the address, add it in the app manifest as a redirect URI for a public client (mobile and desktop).
* **A provider that also matches the port, such as Okta**: add `http://127.0.0.1:53180/gateway-sign-in/callback`, with your **Redirect port** in place of `53180`
* **A Redirect host of `localhost`**: use `localhost` in place of `127.0.0.1`

> [!WARNING]
>
> If the sign-in flow isn't `broker`, register the URI before developers use these Claude Code versions:
>
> * **2.1.336 or later, with sign-in to an Amazon Bedrock proxy through your identity provider**: until you register the URI, developers who are signed in to your organization can't sign in to the proxy. Claude Code then refuses each prompt with a message that begins `You are not signed in to your organization's gateway`. After you register the URI, developers run `/login` in Claude Code.
> * **2.1.345 or later, with in-app Workforce Identity sign-in**: until you register the URI, `/login` ends on your identity provider's error page, so developers who are signed in to your organization can't send prompts.

## Move your managed settings into the console

Skip this section if developers' computers have no Claude Code managed settings.

Move the settings into the console now. You remove them from the computers later, after you turn on sign-in.

### Where each setting goes

Go through your `managed-settings.json`, MDM profile, or registry policy, and put each setting where the console keeps it:

* **Provider, region, project or resource, base URL, and custom request headers**: check that the **Connection** page has them
* **`availableModels`**: use the **Model list** on the **Connection** page. Put your default `model` first.
* **The sandbox and the hosts it allows**: use **Allowed egress hosts** on the **Capabilities** page. The sandbox settings in the JSON can't turn the sandbox on, so list hosts in this field, with no `*` entry.
* **Restrictions**: copy them into the [JSON on the **Claude Code** page](#add-claude-code-settings-as-json). Examples are `permissions.deny`, `permissions.ask`, `deniedModels`, `deniedMcpServers`, and `sandbox.filesystem.denyRead`. For the rest, see [Settings that Claude Code applies](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#settings-that-claude-code-applies). The JSON applies to every developer. For settings that differ by team, use a group's policy.
* **Hooks and `statusLine`**: copy them into the JSON too. See [Add hooks and a status line as JSON](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-hooks.md#add-hooks-and-a-status-line-as-json).
* **`apiKeyHelper`**: use the **Helper script** on the **Connection** page. It takes the path to a program, not a shell command. You still need to [install that program on each computer](https://claude.com/docs/third-party/claude-desktop/credential-helper.md#install-the-helper-for-claude-code-in-the-terminal).
* **OpenTelemetry export (`CLAUDE_CODE_ENABLE_TELEMETRY` and the `OTEL_` variables)**: use **OTLP endpoint** and the other OTLP fields on the **Telemetry & updates** page. If you [keep managed settings beside the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-managed-settings-beside-the-console), leave these variables in them until each computer has Claude Code 2.1.331, or 2.1.336 if the computer uses `allowedAdminConsoleOrgUUIDs`. Earlier versions export only where these variables say. If your collector requires a token and some sessions don't use your connection, set an **OTLP headers helper script** before you remove these variables. See [Where data goes](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#where-data-goes).

The fields on the **Desktop 3P** pages also apply to Claude Desktop, so check that each value also works in Claude Desktop.

If an entry under `sandbox` or in `disabledMcpjsonServers` starts with `//`, remove one slash, because Claude Code ignores such an entry. Leave `//` in deny and ask rules.

### Settings that the console can't set

Check your managed settings for these before you remove them.

Developers set these themselves from now on:

* **Proxy and certificate variables**: ask developers to set `HTTPS_PROXY` or `NODE_EXTRA_CA_CERTS` in their shell or in their own settings file
* **Cloud credentials in `env`**: each developer needs their own, unless they sign in to an Amazon Bedrock proxy through your identity provider, or Claude Code signs them in with in-app Google, Workforce Identity, or Entra ID sign-in. The **Connection** page can name an AWS profile, a credentials file, or a helper script, but these must already be on the computer.
* **Added directories, `claudeMdExcludes`, and `autoMemoryEnabled`**: the developer's own settings decide these, even if you keep managed settings

These need managed settings on the computer. If you can't do without one, [keep managed settings beside the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-managed-settings-beside-the-console):

* **Requiring the sign-in**: a managed settings file applies to every session on the computer. Console settings apply only while the developer is signed in, and a sign-in lasts up to about a month. Without a file, a developer can sign in to another organization, or not sign in at all. See [Require the sign-in with managed settings](#require-the-sign-in-with-managed-settings).
* **The plugins and MCP servers that you install for developers**: the console can't install them in the terminal
* **Allow rules (`permissions.allow`), the default permission mode, `agent`, and `skillOverrides`**: the console can't set these. The computer's values stay in force after the sign-in. This requires Claude Code 2.1.337 or later.
* **`requiredMinimumVersion`, `cleanupPeriodDays`, `allowedProviders`, and the managed `CLAUDE.md` text**: the console has no place for these. Claude Code also ignores anything else that isn't on [the JSON's list](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#settings-that-claude-code-applies).
* **`strictKnownMarketplaces`, `allowManagedPermissionRulesOnly`, `sandbox.filesystem.allowManagedReadPathsOnly`, and Auto mode's deny rules (`autoMode`)**: Claude Code ignores these in the JSON. The **Auto mode rules** field, on the **Capabilities** page, applies to [tasks](https://claude.com/docs/third-party/claude-desktop/unified-claude.md#what-users-see-with-unified-claude) and Code sessions in Claude Desktop, not to Claude Code in the terminal or in VS Code.

After you remove the managed settings from a computer, their rules also stop applying in Code sessions in Claude Desktop, unless a field on the **Desktop 3P** pages sets them. On Claude Desktop 19.56994.0 or later, restrictions in your JSON also keep applying in Code sessions.

## Turn on sign-in from Claude Code

Turn on the **Allow sign-in from Claude Code in terminals and IDEs** switch, for a pilot group first if you can:

* **For a pilot group, if your organization has a parent organization**: go to **Organization settings > People > Permission policies**, and open the group's policy. In the **Claude Code** section, turn on the switch, and click **Save changes**.
* **For everyone**: go to **Organization settings > Products > Claude Code**, turn on the switch, and click **Save changes**
* **If the sign-in flow of your gateway or Amazon Bedrock proxy is `broker`**: take the last step of [Allow browser sign-in where your gateway uses the Entra broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#allow-browser-sign-in-where-your-gateway-uses-the-entra-broker) instead. It turns on both switches, for a group or for everyone.
* **If the sign-in flow of in-app Workforce Identity or Entra ID sign-in is `broker`, and you want Claude Code to sign developers in with the browser**: take the last step of [Allow browser sign-in where your gateway uses the Entra broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#allow-browser-sign-in-where-your-gateway-uses-the-entra-broker) instead, after the first two steps there. If you turn on only the first switch, the developers' own Google Cloud or Azure credentials sign model requests.

The switch is off by default, and it doesn't affect Claude Desktop. While it's off, a developer who tries to sign in sees a message: `You chose an organization that is managed in Anthropic's Enterprise Admin Console`, and Claude Code doesn't save the sign-in.

If you turn the switch off later, Claude Code won't start for signed-in developers, and it shows why. A session that's already open can keep using your connection and the settings that it already has until the developer exits the session. To stop that session's model requests sooner, [remove the developer's access to your provider or gateway](#remove-a-developer).

## Remove the managed settings from the computers

Skip this section if developers' computers have no Claude Code managed settings.

Remove the `managed-settings.json` file and any drop-in files, the MDM profile, or the registry policy for Claude Code from the pilot developers' computers. Leave the Claude Desktop configuration profile in place.

* **Remove all of it**: if one setting stays behind, the computer still ignores your console. A developer who signs in there sees a message: `Signed in to the organization` and `The organization's settings won't apply on this computer, because the computer's own managed settings take priority.` Their own Claude login or API key can also stop working, until you finish the removal or they run `claude auth logout`.
* **Send the sign-in instructions straight away**: until a developer signs in, neither the old file nor your console settings apply on that computer

## Send developers the sign-in instructions

Send each developer a message with these items.

* The name of the organization to select in the browser
* How to get credentials for your provider, or how to sign in to your gateway, Amazon Bedrock proxy, Google Cloud, or Microsoft Foundry
* How to set a proxy or a certificate, if your managed settings used to set one
* What your OpenTelemetry collector gets from their sessions, if you set one
* What your administrators can see when Claude Code downloads your settings, if [usage analytics](https://claude.com/docs/third-party/claude-desktop/admin-console-analytics.md#claude-code-settings-downloads) is on
* The sign-in steps, and what the sign-in changes

You can start from this text:

```text wrap theme={null}
We now manage Claude Code from our admin console. Please sign in on each computer you use.

1. Install or update the claude command to 2.1.336 or later. <If we use in-app Google sign-in:> You need 2.1.340 or later. <If we use in-app Workforce Identity or Entra ID sign-in:> You need 2.1.345 or later. If the update stops at an earlier version, switch to the latest release channel (https://code.claude.com/docs/en/setup#configure-release-channel). If you use the VS Code extension, update it too.
2. <How to get credentials for our provider. How to set our proxy or certificate, if you need one.>
3. In your terminal, run: claude auth login
4. The browser may ask you to sign in with your email. Select <organization name> and click Authorize. If the browser shows a code, paste it into the terminal.
5. Check that the terminal prints "Signed in to the organization". If it also says that the settings won't apply on this computer, send us that message. If it prints "Login successful." instead, you picked another account, so run the command again.
6. Close any open Claude Code sessions. Then run: claude <If we use a gateway or set a base URL:> Claude Code asks you to approve our address. Select: Yes, I trust these settings
7. <If our gateway or Amazon Bedrock proxy has its own sign-in, or Claude Code signs us in with in-app Google, Workforce Identity, or Entra ID sign-in:> In Claude Code, run /login and follow the steps.
   <If that sign-in goes through our identity provider, Google, or Microsoft Entra ID:> If you use VS Code, run this in a terminal instead: claude auth login --organization-gateway
   <If our Entra ID sign-in flow is device-code or empty:> Enter the code from Claude Code on Microsoft's page in your browser. Claude Code then asks you to confirm the sign-in. Select "Yes, continue" only if Claude Code shows your own account, or, if Claude Code shows no account, only if you entered the code yourself. Otherwise, select "No, cancel". In claude auth login --organization-gateway, type y and press Enter in place of "Yes, continue", and press Enter alone in place of "No, cancel".

While you're signed in, every Claude Code session on this computer uses our provider and settings, in any project, in the terminal and in VS Code. Remote Control, cloud sessions, voice mode, and connectors from your claude.ai account aren't available.

<If we set an OpenTelemetry collector:> Claude Code also sends telemetry about your sessions to us. It includes your computer user name and usage figures such as token counts. <If End-user attribution is on:> It also includes your sign-in name or email. <If we collect computer names:> It also includes your computer's name and ID. <If we capture content:> It also includes your prompts, Claude's responses, and tool inputs and outputs. We choose what it includes. To see where it goes and what it includes, run /status in Claude Code and read the Telemetry row.

<If usage analytics is on:> Claude Code downloads our settings when you sign in, at each start, and every hour while a session is open. Anthropic records these downloads. A record includes your Claude account ID, the time, and your Claude Code version. Our administrators can see these records next to your name and email.

The sign-in lasts up to about a month. When Claude Code says that your organization sign-in has ended, run claude auth login again. <If step 7 applies to us:> Then do step 7 again.
```

### What developers see at sign-in

Developers may also see these, or ask you about them:

* **`The organization's settings won't apply on this computer`**: the computer has Claude Code managed settings, so the computer ignores your console. For the ways to fix this, see [Which settings take priority](#which-settings-take-priority).
* **Managed settings require approval**: in an interactive terminal session, Claude Code asks the developer to approve some of your settings before it uses them, such as your gateway's address or your provider's base URL. To approve, the developer selects **Yes, I trust these settings**. If they decline, Claude Code exits and asks again at the next start. `claude -p` and the VS Code extension don't ask, and they use the settings immediately.
* **Select login method**: the developer selects **Your organization** if it's listed, and otherwise **Claude account with subscription**. Then they select your organization in the browser again.
* **`Could not load AWS credentials`, or the same for Google Cloud or Azure**: the developer has no working credentials for your cloud provider
* **A gateway or Amazon Bedrock proxy that has its own sign-in**: the developer signs in a second time, with `/login` in Claude Code. Until they do, Claude Code refuses each prompt and tells them what to do. If the sign-in goes through your identity provider, developers who use VS Code run `claude auth login --organization-gateway` in a terminal instead. With an Amazon Bedrock proxy, developers who use VS Code then start the conversation again.
* **`ask your administrator to add the address ending in /gateway-sign-in/callback`**: with a gateway, an Amazon Bedrock proxy, in-app Workforce Identity sign-in, or browser sign-in in place of the `broker` flow, Claude Code shows this hint while the developer signs in with the browser. If the sign-in page says that the redirect address isn't registered, [register the redirect URI for the terminal](#register-the-redirect-uri-for-the-terminal). If the sign-in flow is `broker`, [add the redirect URI for browser sign-in](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#allow-browser-sign-in-where-your-gateway-uses-the-entra-broker).
* **The VS Code panel stays on its sign-in screen, with a gateway**: the developer updates the VS Code extension to 2.1.336 or later
* **`Your organization blocks MCP servers that run on this computer`, or `limited by your admin` in `/mcp`**: **Allow local MCP servers** is off. `claude mcp add` also refuses a local server, with the message `not allowed by enterprise policy`. To allow a server, see [Keep a local MCP server running](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-a-local-mcp-server-running).
* **How to get their own account back**: the developer runs `claude auth login` and selects their own account. To sign out of everything, they run `claude auth logout`. Developers who use VS Code run these commands in a terminal.

For messages from in-app Google, Workforce Identity, or Entra ID sign-in, see [In-app sign-in messages](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#in-app-sign-in-messages).

## Check that your settings apply

Ask one developer to start `claude` and run `/status` in Claude Code. Check these rows:

* **Setting sources**: the row includes `Enterprise managed settings (remote)`. That's Claude Code's name for your console settings.
* **API provider**, if you use a cloud provider: the row names your provider and ends with `(chosen by your organization)`
* **Bedrock base URL**, or the same row for another cloud provider, if you set a base URL: the row shows your address
* **Anthropic base URL**, if you use a gateway: the row shows your gateway's address, and no row says that your connection `isn't used`
* **Gateway sign-in**, if developers sign in through your identity provider: the row shows the developer's sign-in name and your identity provider's host
* **Google Cloud sign-in** or **Microsoft Foundry sign-in**, if Claude Code signs developers in to your cloud provider: the row shows `signed in`. For details, or if the row is missing, see [Status rows for in-app sign-in](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#status-rows-for-in-app-sign-in).
* **Telemetry**, if you filled in **OTLP endpoint**: the row shows your collector's host with `(set by your organization)` and the content that Claude Code sends
* **Managed settings (remote)**: this row appears only if Claude Code has something to tell you. It gives the cause of any problem, and it names the settings in your JSON that Claude Code ignored. It also names which [settings that run commands](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#settings-that-run-commands) Claude Code took from your JSON. The row also tells you when **Allow local MCP servers** is off. If it says that your connection `isn't used`, it names the cause. See [A gateway or base URL that Claude Code can't use](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#credentials-and-gateways), [Managed settings that conflict with the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#managed-settings-that-conflict-with-the-console), or, if it names `hooks`, [Settings that run commands](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#settings-that-run-commands).

You can also [see which developers downloaded your settings](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#see-which-developers-downloaded-your-settings) and [check your hooks on every computer](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-hooks.md#check-your-hooks-on-every-computer).

## Require the sign-in with managed settings

The console alone can't require the sign-in. The console settings that Claude Code applies at sign-in are a client-side control, not a security boundary. If a developer signs out or never signs in, they can keep using Claude Code with their own provider, Claude login, or API key in the terminal and in VS Code, and none of your settings apply there.

> [!WARNING]
>
> Don't set `enforceAnthropicSignIn` or `requiredMinimumVersion` on a computer that also runs Claude Desktop on your provider.
>
> * **`enforceAnthropicSignIn`**: Claude Code also refuses the sessions that Claude Desktop starts, even when the developer is signed in. This stops sessions in the Claude and Code tabs, and scheduled tasks.
> * **`requiredMinimumVersion`**: Claude Desktop runs its own copy of Claude Code, which updates only with Claude Desktop. While that copy is older than the minimum, none of Claude Desktop's sessions start.
>
> On those computers, deploy `forceLoginOrgUUID` without those keys, and put `"parentSettingsBehavior": "merge"` next to it. The computer then refuses other organizations, but it doesn't require the sign-in. Without `parentSettingsBehavior`, Claude Code ignores the settings that Claude Desktop passes to its sessions, including the sandbox for Code sessions.

To require the sign-in, first turn on sign-in from Claude Code. If you removed your managed settings, you then deploy one small file, the only one that you still deploy. If you kept them, you add the keys to them. These are the keys:

```json theme={null}
{
  "forceLoginOrgUUID": "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
  "enforceAnthropicSignIn": true,
  "requiredMinimumVersion": "2.1.336"
}
```

* **`forceLoginOrgUUID`**: makes the computer follow your console and refuse other organizations, as described in [Keep managed settings beside the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-managed-settings-beside-the-console). By itself, it doesn't require the sign-in. A developer who never signed in, or who signed out with `claude auth logout`, can still start a session on a cloud provider. Ask developers to remove their Anthropic API keys first, because Claude Code doesn't start a session that has one. On a computer that uses `allowedAdminConsoleOrgUUIDs`, keep that setting in place of `forceLoginOrgUUID`.
* **`enforceAnthropicSignIn`**: a session on a cloud provider or a gateway starts only if the developer is signed in to your organization. Write `true` without quotation marks, or Claude Code doesn't start.
* **`requiredMinimumVersion`**: blocks earlier versions, including the ones that ignore `enforceAnthropicSignIn`. Developers on Claude Code's [`stable` release channel](https://code.claude.com/docs/en/setup#configure-release-channel) can't start Claude Code until that channel reaches this version. Move them to `latest` before you deploy this key.

If you set a retention period under `HKCU` on Windows, add it to this file as `cleanupPeriodDays`. Claude Code ignores `HKCU` once the computer has managed settings.

To test the requirement, ask a developer who has never signed in, or who has run `claude auth logout`, to run `claude`. Claude Code prints a message, `This computer's managed settings require a sign-in to Anthropic`, and exits. If Claude Code starts instead, check that its version is 2.1.336 or later, and that developers' accounts can read the file.

For other ways around your settings, see [Security considerations](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#security-considerations).

## When setting changes take effect

Claude Code downloads your current settings every time it starts. An open session checks again every hour and applies most changes without a restart. A change to your connection, your **Model list**, or your OpenTelemetry export applies the next time the developer starts Claude Code.

While a developer is signed in, Claude Code doesn't start if it can't reach Anthropic to download your settings.

## When a sign-in ends

A sign-in lasts up to about a month. After the sign-in ends, Claude Code doesn't start. It prints a message that begins `Claude Code didn't start because your organization sign-in has ended`, and exits. The same thing happens at each later start until the developer takes one of these steps:

* **Sign in to your organization again**: the developer runs `claude auth login` in their terminal and selects your organization. In VS Code, the developer clicks **Sign in again** in the chat tab and selects your organization. If VS Code doesn't show **Sign in again**, the developer uses the terminal. When the sign-in ends, Claude Code also removes the developer's sign-in to your gateway or Amazon Bedrock proxy, or their in-app Google, Workforce Identity, or Entra ID sign-in. To sign in there again, the developer runs `/login` in Claude Code. If that sign-in goes through your identity provider, Google, or Microsoft Entra ID, developers who use VS Code run `claude auth login --organization-gateway` in a terminal instead.
* **Use their own account**: the developer runs `claude auth login` in their terminal and selects their own account, if the computer's managed settings allow that account
* **Sign out**: the developer runs `claude auth logout` in their terminal. This command signs the developer out of all accounts and removes the developer's saved MCP server logins and plugin secrets.

After the developer uses their own account or signs out, your console settings don't apply to Claude Code on that computer. On a computer whose managed settings set `enforceAnthropicSignIn`, the message names only the first step.

Plan for these cases:

* **Computers with another provider**: after the sign-in ends, Claude Code doesn't switch to the developer's own cloud provider account, or to a provider or key in managed settings that name your organization. Claude Code doesn't start on these computers either.
* **Scheduled jobs and CI jobs**: a job that runs under a developer's sign-in can't start Claude Code after the sign-in ends. See [Keep scheduled jobs and CI jobs running](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#keep-scheduled-jobs-and-ci-jobs-running).

Versions before 2.1.336 refuse at most one start, and can then start without your connection. In Claude Code 2.1.336, the message begins `Claude Code did not start because your sign-in to your organization has ended`.

### Warnings before a sign-in ends

In the last 7 days before the end date of a sign-in to your organization, Claude Code 2.1.347 and later warns the developer about that date:

* **Interactive terminal sessions**: the start screen shows a warning such as `Your organization sign-in expires in 3 days`. The VS Code chat tab doesn't show the warning.
* **`claude -p` with text output**: Claude Code prints a line to stderr that begins `Warning: your organization sign-in expires`

To sign in again before the end date, the developer runs `claude auth login` in their terminal and selects your organization.

To check the end date, the developer runs `claude auth status --text` in their terminal. For jobs that use the Agent SDK or JSON output, read the date from `credential_expires_at` in any result message.

## Remove a developer

When a developer leaves, do these steps in order:

**1. Remove their access to your provider or gateway**

Removing them from the organization doesn't change that access. Also take the step for the way they sign in:

* **A gateway or an Amazon Bedrock proxy, through an identity provider**: revoke their sessions at the identity provider
* **In-app Google sign-in**: remove their Google account's access to your project
* **In-app Workforce Identity sign-in**: revoke their sessions at your identity provider
* **In-app Entra ID sign-in**: revoke their sessions in Microsoft Entra ID

With a gateway, an Amazon Bedrock proxy, or in-app Workforce Identity or Entra ID sign-in, Claude Code can keep using a token that it already holds until that token expires.

**2. Ask them to sign out**

The developer runs `claude auth logout` in their terminal. The command signs the developer out and deletes the stored copy of your settings. If they can't run the command, go on to the next step.

**3. Remove them from the organization**

Anthropic then revokes the developer's sign-in, and later sessions don't use your connection. If the developer didn't sign out, Claude Code then doesn't start on their computer until they run `claude auth logout` or sign in to their own account. A session that's already open can keep using your connection until the developer exits it.
