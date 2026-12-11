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

# MCP, plugins, skills, and hooks

> Extend Claude Desktop on 3P with connectors, plugin marketplaces, organization plugins, skills, and hooks for administrators and end users

Claude Desktop on third-party (3P) supports [MCP connectors](https://claude.com/docs/connectors/getting-started.md), [skills](https://claude.com/docs/skills/overview.md), and [plugins](https://claude.com/docs/plugins/overview.md), as standard Claude Desktop does. The key difference is that administrators provision them through managed configuration and the filesystem.

There are three layers, in order of precedence:

| Layer | Provisioned by | Delivered via |
| - | - | - |
| Managed MCP servers | Admin | `managedMcpServers` configuration key |
| Organization plugins | Admin | A [plugin marketplace](#plugin-marketplaces-admin) hosted in git or over HTTPS (recommended), or a [system-wide directory](#organization-plugins-admin) on each device |
| User extensions | End user | In-app Connectors and Plugins UI |

Admins can restrict or disable each kind of user extension; see [Controlling user extensions](#controlling-user-extensions).

## Managed MCP servers (admin)

Use the `managedMcpServers` configuration key to deploy MCP servers (remote HTTP/SSE or local stdio command) to every device. These appear in the user's connector list automatically, can't be removed by the user, and support per-tool policy locks (`allow` / `ask` / `blocked`). The same key also activates the servers bundled inside the app (Microsoft 365, web search, and GitHub); see [Built-in connectors](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md).

The **Connectors** section of the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) provides a form for each server: name, per-tool policy, headers or a headers helper script, transport, and URL.

![In-app configuration window showing a managed MCP server named sentry, with fields for name, tool policy, headers, headers helper script, Streamable HTTP transport, and URL.](https://mintcdn.com/claude-ai/JnLDSb03Rtghdgpj/images/third-party/config-window-managed-mcp.png?fit=max\&auto=format\&n=JnLDSb03Rtghdgpj\&q=85\&s=294cce4e42a951fc5479c36676c3b3b5)

A managed MCP server in the Connectors section of the in-app configuration window.

In the exported configuration, each server is one entry in the `managedMcpServers` array:

```json theme={null}
[
  {
    "name": "internal-search",
    "transport": "http",
    "url": "https://mcp.example.corp",
    "oauth": true,
    "toolPolicy": { "search": "allow", "delete_document": "blocked" }
  },
  {
    "name": "ticketing",
    "transport": "http",
    "url": "https://tickets.example.corp/mcp",
    "headersHelper": "/usr/local/bin/corp-sso-token",
    "headersHelperTtlSec": 900
  }
]
```

> [!NOTE]
>
> Every entry other than a [built-in server](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md) needs a `transport`. Claude Desktop doesn't read `type`, the field name that a plugin's `.mcp.json` file uses. It drops an entry that has no `transport` and reports a configuration error.

See the [`managedMcpServers` schema](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) in the configuration reference for every field, including static headers, OAuth, and the headers-helper executable for short-lived tokens.

In the in-app configuration window, each server you add under **Connectors** has a **Test this connection** button that runs a live MCP `initialize` and `tools/list` against the server using the headers or OAuth settings you've entered, then shows the round-trip latency, the discovered tool list, or the error returned. Use it to validate reachability and credentials before exporting the configuration.

Give each remote server's final address in `url`. Claude Desktop doesn't follow HTTP redirects from a managed MCP server. Claude Desktop also doesn't follow HTTP redirects from the MCP server's OAuth authorization server when Claude Desktop fetches the authorization server's metadata or requests and refreshes tokens. If one of these requests is answered with a redirect, for example to the same address with a trailing slash, the server doesn't connect, and **Test this connection** reports that redirects are not followed. Remote servers that [organization plugins](#organization-plugins-admin) declare in `.mcp.json` follow the same redirect rule.

> [!NOTE]
>
> If a user [adds a local MCP server in Settings](#user-extensions) with the same or a similar name as one of your servers, Claude Desktop uses your server and doesn't start the user's server in Chat, Cowork, or Code. The **Local MCP servers** list in Settings shows the user's server as **Replaced by organization’s server**. To use both, the user renames their server in the file that **Edit config** opens.

### OAuth sign-in

For a remote server entry with `oauth` set, Claude Desktop signs each user in through the system browser and receives the authorization code on a fixed loopback address. Register this redirect URI on the OAuth client, or allow it on your authorization server if clients register themselves:

```text theme={null}
http://127.0.0.1:53280/callback
```

The value is the same on every device and for every delivery method (device management, a local configuration file, or a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md)). On identity providers that accept any port on a loopback redirect URI (the [RFC 8252](https://datatracker.ietf.org/doc/html/rfc8252#section-7.3) native-app pattern), a registration of `http://127.0.0.1/callback` also matches.

With `"oauth": true`, Claude Desktop registers its own public client through dynamic client registration and lists this URI as the client's only redirect URI, so the authorization server must offer a registration endpoint and accept an `http` loopback redirect URI. With a client you registered yourself, set `oauth.clientId` and add the URI to that registration. If the registration uses `localhost` or another port, set `oauth.callbackHost` or `oauth.callbackPort` to match; both require `clientId`. [Set up sign-in for managed MCP servers](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md) explains how to tell which servers need a client that you register, when a client secret is also required, and where the secret goes.

An `http` or `sse` entry with no `oauth`, no `headersHelper`, and no `Authorization` header is treated as `"oauth": true` when its server asks for authentication. This redirect URI applies to MCP server sign-in only. [Gateway single sign-on](https://claude.com/docs/third-party/claude-desktop/gateway.md#set-up-single-sign-on) and [bootstrap sign-in](https://claude.com/docs/third-party/claude-desktop/bootstrap.md#provider-notes) register their own loopback redirect URI.

#### How OAuth sign-in works

Claude Desktop starts sign-in when the MCP server answers an unauthenticated request with HTTP `401`. A redirect to a web sign-in page does not start sign-in, so a gateway in front of the server must answer an unauthenticated MCP request with `401` rather than `302`.

At launch, Claude Desktop connects to every managed server without user interaction. A server with a stored token connects silently, and Claude Desktop refreshes the token first when it is near expiry. A server with no usable token appears under **Plugins > Your plugins > Show all** with a button that starts sign-in, and no browser window opens until the user selects it.

When the user selects **Connect** or **Reconnect**, Claude Desktop:

1. Starts a temporary HTTP listener on `127.0.0.1:53280` (or the host and port set in `oauth.callbackHost` and `oauth.callbackPort`). If another process holds the port, sign-in fails with a port-in-use error.
2. Reads the `401` response. The `resource_metadata` URL in its `WWW-Authenticate: Bearer` header, or else the server's `/.well-known/oauth-protected-resource` URL, leads to the protected-resource metadata. The metadata's `resource` must be the server URL or a parent path on the same origin. Claude Desktop uses the first authorization server that the metadata lists. When the server publishes no protected-resource metadata, Claude Desktop looks for authorization-server metadata on the MCP server's own origin. Claude Desktop then fetches the authorization server's metadata from `/.well-known/oauth-authorization-server` or `/.well-known/openid-configuration`, and the `issuer` in the metadata must match the authorization server URL, or sign-in stops.
3. Uses the client from `oauth.clientId`, or registers one at the authorization server's registration endpoint and stores it for later sign-ins.
4. Opens the authorization URL in the system browser with a PKCE (`S256`) challenge and a `state` value. The authorization endpoint must use `https`. When the server publishes protected-resource metadata, Claude Desktop sends the metadata's `resource` value as the OAuth `resource` parameter on this request. With [`oauth.omitResource`](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in#omit-the-resource-parameter) set to `true`, Claude Desktop sends no `resource` parameter for that server.
5. Waits up to 120 seconds for the browser to return to the redirect URI, exchanges the code at the token endpoint, and connects to the server with the resulting access token. The listener closes when sign-in completes or fails.

With Claude Desktop 18.35363.0 or later, Claude Desktop sends an entry's `headers`, and the output of the entry's `headersHelper`, only to the origin of the entry's `url`: the same scheme, host, and port. A sign-in request to any other origin, such as an authorization server on another host, goes without those headers, even if you named that server in `oauth`. If a gateway in front of that other origin accepts only requests that carry one of your headers, sign-in fails. To fix this, move those sign-in addresses to the MCP server's origin, or have that gateway accept sign-in requests without the header. When another origin answers such a request with HTTP `401` or `403`, `main.log` names the entry, the host, and the headers that Claude Desktop left out.

To name the authorization server yourself instead of discovering it, set `oauth.clientId` together with one of `oauth.tenantId` plus `oauth.scope` (Microsoft Entra ID), a single `oauth.authorizationServer` entry (the issuer URL exactly as that server's metadata states it), or `oauth.authorizationUrl` and `oauth.tokenUrl` for a provider that serves no discovery document. With several `oauth.authorizationServer` entries, discovery runs as in step 2 and the discovered authorization server must match one of them.

Tokens are stored on the device, encrypted with the operating system's secure storage (see [Credentials](https://claude.com/docs/third-party/claude-desktop/data-storage.md#credentials)), and refreshed in the background before they expire. When the authorization request carries a scope and the authorization server's metadata lists `offline_access`, Claude Desktop adds `offline_access` so that a refresh token is issued; see `oauth.scope` and `oauth.appendOfflineAccess` in the [configuration reference](https://claude.com/docs/third-party/claude-desktop/configuration.md#managedmcpservers) to change the requested scopes. If the authorization server rejects the refresh token or the client, for example with `invalid_grant` or `invalid_client`, the MCP server's row under **Plugins > Your plugins** shows a **Reconnect** button. The row also shows **Reconnect** when a sign-in through the system browser returned no refresh token and the access token expires. The user selects **Reconnect** to sign in again. For a refresh that the authorization server refuses with another error while the MCP server is connected, see [Troubleshoot sign-in](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md#troubleshoot-sign-in). A stored sign-in belongs to the server's `url` and to the scopes in `oauth.scope`, so after you change either, each user signs in again.

> [!NOTE]
>
> If your authorization server rotates refresh tokens, have it keep accepting the previous refresh token for a grace period of at least 30 seconds. Without a grace period, a refresh request that gets no reply in time can end the user's sign-in, and the user has to select **Reconnect** under **Plugins > Your plugins** to sign in again.

If sign-in fails (the callback does not arrive within 120 seconds, the authorization server rejects the registration, or the identity provider completes sign-in from a host other than the authorization endpoint's), the user sees a connection error, the server keeps its **Connect** or **Reconnect** button, and `main.log` in the [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) records the reason. When the authorization server rejects the redirect URI at its authorization endpoint, `main.log` records the callback timeout. For an identity provider that completes sign-in from a different host than its authorization endpoint, list that host in `oauth.additionalRedirectReferrerHosts`. The log names the rejected host.

For a server whose OAuth sign-in goes to Microsoft Entra ID, you can run that sign-in through the [OS identity broker](https://claude.com/docs/third-party/claude-desktop/entra-broker.md) instead of the system browser by setting `authFlow` to `broker` inside the entry's `oauth` object, alongside `tenantId`, `clientId`, and `scope`. On a device where the broker is unavailable, sign-in for that server falls back to the system browser, so keep the loopback redirect URI registered as well if any devices lack the broker. With `authFlow` set to `broker`, sign-in for that server works with commercial and Microsoft 365 GCC tenants only. For a GCC High or DoD tenant, see [GCC High and DoD tenants](https://claude.com/docs/third-party/claude-desktop/entra-broker.md#gcc-high-and-dod-tenants).

### Short-lived credentials with a headers helper

For short-lived header credentials, configure a headers helper per server:

| Key | Default | What it does |
| - | - | - |
| `headersHelper` | None | Executable that prints the request headers as a flat JSON object to stdout. |
| `headersHelperArgs` | None | List of arguments passed to the helper, one argument per item, in order. Arguments are visible in the app log and to other processes on the device, so don't put secrets in them. An app version that doesn't read this key runs the helper with no arguments. |
| `headersHelperTtlSec` | 300 | Seconds the returned headers stay valid. |
| `headersHelperRefreshBufferSec` | 60 | Seconds before expiry that the helper re-runs. Set it above the helper's typical runtime. |

The helper follows the [`inferenceCredentialHelper`](https://claude.com/docs/third-party/claude-desktop/credential-helper) execution model, with these differences: a 30-second time limit, no `CLAUDE_HELPER_CONTEXT`, and no prompting for input. The helper applies only to servers provisioned through managed configuration and never replaces the `Authorization` header on `oauth` entries.

While the connection is open, Claude Desktop re-runs the helper on the TTL schedule, and also when the server rejects a request with HTTP 401 or 403. When the helper then returns new headers, Claude Desktop retries the rejected request once with them. A failed helper run does not interrupt the connection; Claude Desktop keeps the current headers and retries on its schedule. If the helper fails while the server is connecting, Claude Desktop shows the server as needing authentication.

### Supported MCP servers

Any MCP server reachable from the user's device over HTTPS works with Claude Desktop on 3P, including public servers from third parties and internal servers you build and host (including on internal gateways).

> [!NOTE]
>
> When a remote server in `managedMcpServers` requires a TLS client certificate (mutual TLS), Claude Desktop presents the first matching certificate from the operating system's certificate store. Claude Desktop first connects without a certificate each time, so the server's logs show refused connections. It connects again with the certificate if the server rejects the TLS handshake, resets the connection, or answers with HTTP 400, 403, 495, or 496. After any other answer, such as HTTP 401, Claude Desktop doesn't present the certificate.
>
> If the server accepts the connection without a certificate, tool calls reach the server without one. So have the server reject the TLS handshake or answer HTTP 403 when no certificate is presented. **Test this connection** can pass whether or not the server rejects connections without a certificate, so also check that the server connects under **Plugins > Your plugins > Show all**.
>
> Claude Desktop presents no certificate to a server that only a plugin declares, or to an authorization server on another host. For these two kinds of server, put a gateway or reverse proxy that asks for no client certificate in front of the endpoint. Authenticate the connection to a plugin's server with headers or OAuth. An authorization server on another host gets none of the entry's `headers` or `headersHelper` output, as [How OAuth sign-in works](#how-oauth-sign-in-works) says.

The [Claude connector directory](https://claude.com/connectors) is the canonical catalog of vetted servers. **Every connector in the directory that is not labeled "Made by Anthropic" is accessible in Claude Desktop on 3P** and can be deployed via `managedMcpServers` or installed by users. Connectors labeled "Made by Anthropic" are hosted on Anthropic infrastructure and are available only in standard Claude Desktop.

> [!NOTE]
>
> Some connectors return [MCP Apps](https://claude.com/docs/connectors/building/mcp-apps/getting-started.md), interactive widgets that Claude Desktop renders in place of a plain-text tool result. Each widget loads in a sandboxed iframe on `*.claudemcpcontent.com`, and setting [`disableNonessentialServices`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialservices) to `true` blocks that origin, so the conversation shows an error in place of the widget. The same key also blocks artifact previews and connector favicons. To keep MCP Apps rendering, leave `disableNonessentialServices` unset or `false`, and allow the widget hosts listed under [Required egress paths](https://claude.com/docs/third-party/claude-desktop/telemetry.md#required-egress-paths) at your perimeter firewall.
>
> In a Code session on the device or in WSL, an MCP server that Claude Code connects itself can also return an MCP App. Claude Desktop shows that widget in a frame that the app serves itself, not on `*.claudemcpcontent.com`. The widget can load only from public websites that it names and that [`coworkEgressAllowedHosts`](https://claude.com/docs/third-party/claude-desktop/web-tools#how-the-egress-allowlist-applies-in-code-sessions) allows, so a widget that needs any other host can stay blank. With the key unset, the widget follows the rule that [Unset allowlist in Code sessions](https://claude.com/docs/third-party/claude-desktop/web-tools.md#unset-allowlist-in-code-sessions) gives for shell commands: it loads from no website where the unset key turns on the sandbox, and from every public website that it names on a device whose only configuration is the local configuration file. The widget can't call tools. With `disableNonessentialServices` set to `true`, the conversation shows the plain tool result instead. Code sessions on an SSH host don't show these widgets. In an organization managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), Claude Desktop doesn't show them if the organization is [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans). These widgets require Claude Desktop 19.9903.0 or later.

## Plugin marketplaces (admin)

A **plugin marketplace** is a catalog file (`marketplace.json`) that lists one or more Claude plugins. You host it either as a git repository or as a plain file over HTTPS. Claude Desktop fetches it on each device and keeps its plugins in sync with the revision you pin. Users find the plugins on the **Plugins** page, in both **Cowork** and [**Code**](https://claude.com/docs/third-party/claude-desktop/code.md), in a section that has the marketplace's name and the label **Managed by your organization**. The section is below **Your plugins**. You control which plugins are available, which install automatically, and which are required.

This is the recommended way to distribute organization plugins. Claude Desktop clones a git-hosted marketplace with the git already installed on each device, so include git in your device baseline: Git for Windows on Windows, the Xcode Command Line Tools on macOS, and the `git` package on Linux. Devices without git can use a [marketplace hosted over HTTPS](#host-the-marketplace-over-https-instead-of-git) instead. Use the [system-wide directory](#organization-plugins-admin) when end-user devices cannot reach a git server or an HTTPS file host.

### Create the marketplace repository

A marketplace repository contains a `.claude-plugin/marketplace.json` file at its root that lists each plugin and its location. The format is shared with Claude Code; see [Create and distribute a plugin marketplace](https://code.claude.com/docs/en/plugin-marketplaces) for the full schema and walkthrough.

```json .claude-plugin/marketplace.json theme={null}
{
  "name": "acme-internal",
  "owner": { "name": "Acme IT" },
  "plugins": [
    {
      "name": "expense-policy",
      "source": "./plugins/expense-policy",
      "description": "Answers questions about Acme travel and expense policy"
    }
  ]
}
```

Put plugin content in the marketplace repository with a relative `source` path, or point the plugin's `source` at another git repository. That repository can be on your marketplace's git host, `github.com`, `gitlab.com`, or `bitbucket.org`. Claude Desktop clones it when a user installs the plugin, or when your [`installationPreference`](#marketplace-installation-preferences) installs the plugin:

* **Credential**: Claude Desktop uses your [marketplace credential](#marketplace-credentials) for the clone only if the plugin's repository is on the same git host as your marketplace. On a host that many organizations share, such as `github.com`, both repositories must also have the same owner.
* **Pinned marketplace**: if you pin the marketplace to a commit, a plugin from another repository installs automatically only when its `source` has a full commit SHA in `sha`. Users can still install the plugin themselves.
* **`"auto_install"` or `"required"` marketplace with a credential and no pin**: a plugin from another repository installs automatically at the commit in `sha`, or at the newest commit if its `source` has no `sha`. Give the `source` a `sha` if your organization doesn't control that repository.
* **`"auto_install"` or `"required"` marketplace with no credential and no pin**: a plugin from another repository installs automatically only when its `source` has a full commit SHA in `sha`. Users can still install the plugin themselves. The same rule applies to [Anthropic's marketplaces that need no pin](#marketplace-installation-preferences), with or without a credential.

If `marketplace.json` sets `metadata.pluginRoot` to a value other than `.` or `./`, write the `source` of each plugin in the marketplace repository as `./` followed by the full path of the plugin's folder from the marketplace repository's root, with forward slashes. Claude Desktop doesn't add `pluginRoot` to the path. Claude Desktop leaves out a plugin whose `source` is missing or written another way, such as a bare folder name. Where such a plugin is already installed, it stops loading at the marketplace's next successful sync. Before Claude Desktop 19.9903.0, the app looks for a bare name at the marketplace repository's root.

Claude Desktop doesn't fetch git submodules, so Claude Desktop doesn't install a plugin whose folder is a submodule, and that plugin doesn't appear in the marketplace's section of the **Plugins** page. The **Plugins** page shows the notice "Some plugin files couldn’t load", which names the plugin. If the marketplace's [`installationPreference`](#marketplace-installation-preferences) is `"auto_install"` or `"required"`, the **Plugins** page also shows the banner "1 configured marketplace couldn’t load", which names the plugin, and Claude Desktop still installs the marketplace's other plugins. To clear the notice and the banner, replace the submodule with the plugin's files, and update `ref` if it pins a commit.

The marketplace `name` must match `^[A-Za-z0-9]([A-Za-z0-9._-]{0,126}[A-Za-z0-9_-])?$` and must not be one of the reserved values `unknown`, `org`, or `org-provisioned`.

### Host the marketplace over HTTPS instead of git

When end-user devices do not have git available, or when you already run an internal web server, artifact repository, or object store, you can serve the marketplace as static files over HTTPS instead. Claude Desktop downloads the manifest and each plugin archive itself, so the device doesn't need git, and the fetch goes through the same proxy and TLS path as the rest of the app.

Serve a `marketplace.json` file at any HTTPS path and package each plugin as a zip archive on the **same origin** as the manifest:

```json marketplace.json theme={null}
{
  "name": "acme-internal",
  "owner": { "name": "Acme IT" },
  "plugins": [
    {
      "name": "expense-policy",
      "description": "Answers questions about Acme travel and expense policy",
      "source": {
        "source": "archive",
        "url": "https://plugins.acme.example.com/claude/expense-policy-1.3.0.zip",
        "sha256": "9f2c04d1...b8e7 (64-character hex SHA-256 of the zip)"
      }
    }
  ]
}
```

Then add a `"source": "url"` entry to `allowedPluginMarketplaces` whose `url` points at this manifest (see the [field table](#configure-the-marketplace) below). Claude Desktop verifies each archive's `sha256` before unpacking it. The zip must contain the plugin at its root (a single wrapping folder is tolerated), including `.claude-plugin/plugin.json`.

Archive URLs must share the manifest's origin. Claude Desktop sends the [marketplace credential](#marketplace-credentials) only to that origin. A plugin whose archive is on a different origin doesn't appear in the [marketplace's section of the **Plugins** page](#plugin-marketplaces-admin).

A plugin's `source` can also point at a git repository, as in a [marketplace repository](#create-the-marketplace-repository):

* **Access**: Claude Desktop clones that repository without a credential, so the device needs git and your perimeter firewall must allow the repository's host.
* **Automatic installation**: the plugin installs automatically only when its `source` has a full commit SHA in `sha`.

If any archive in a fetch fails to download or fails its digest check, Claude Desktop installs nothing from that fetch and retries on the next sync.

### Configure the marketplace

If your organization is managed from the Enterprise Admin Console, add marketplaces on the [**Plugins** page under **Desktop 3P**](https://claude.com/docs/third-party/claude-desktop/admin-console.md#plugin-marketplaces) in the console. Otherwise, you can add marketplaces directly in the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md): in the **Plugins** section, click **Add marketplace** and choose **Blank**, **GitHub repo**, **Git URL**, or **Marketplace URL**. The form validates the entry and exports the encoded JSON for you.

![In-app configuration window Plugins section showing the plugin marketplaces card with an open Add marketplace menu offering Blank, GitHub repo, and Git URL, above the organization plugins folder path with two loaded plugins.](https://mintcdn.com/claude-ai/JnLDSb03Rtghdgpj/images/third-party/config-window-plugin-marketplaces.png?fit=max\&auto=format\&n=JnLDSb03Rtghdgpj\&q=85\&s=a9bdd6d5bdbf22716340aedf1cc2d16b)

The Plugins section of the in-app configuration window, with the Add marketplace menu and the organization plugins folder.

To write the configuration yourself instead, add the repository to the [`allowedPluginMarketplaces`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmarketplaces) configuration key. In an MDM profile the value is a JSON array encoded as a string (see [Value types](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#value-types)). In a local configuration file or a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) response, the value is a native JSON array.

```xml .mobileconfig (macOS) theme={null}
<key>allowedPluginMarketplaces</key>
<string>[{"source":"github","repo":"acme-corp/claude-plugins","ref":"a1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0","credentialKind":"userGit","installationPreference":"auto_install"}]</string>
```

On Windows, write the same string to the `allowedPluginMarketplaces` value in the registry policy key your deployment already uses (`HKLM\SOFTWARE\Policies\Claude` for machine policy). Keep the value in the same hive as the rest of your configuration: when machine policy is present, the app ignores user policy entirely; see [Deploy the configuration](https://claude.com/docs/third-party/claude-desktop/mdm.md#4-deploy-the-configuration) for the exact rule. For GitLab, Bitbucket, or a self-hosted git server, use `"source": "git"` with a full HTTPS `url` instead of `repo`. For a [marketplace hosted over HTTPS without git](#host-the-marketplace-over-https-instead-of-git), use `"source": "url"` with `url` pointing at the `marketplace.json` file:

```json theme={null}
[{"source":"url","url":"https://plugins.acme.example.com/claude/marketplace.json","credentialKind":"inferenceCredential","installationPreference":"available"}]
```

| Field | Description |
| - | - |
| `source` | **Required.** `"github"` (with `repo`), `"git"` (with `url`), or `"url"` (with `url` pointing at a hosted `marketplace.json`). |
| `repo` | GitHub repository in `owner/name` format. `github` sources only. |
| `url` | For `git` sources, the full HTTPS clone URL. For `url` sources, the HTTPS address of the `marketplace.json` file. Use a bare URL with no embedded credentials or query string, and set `credentialKind` for authentication. Remove any user name and `@` before the host name, such as `<org>@` in an Azure DevOps clone URL. |
| `ref` | Branch name, tag name, or full 40-character commit SHA. Git sources only. When `installationPreference` is `"auto_install"` or `"required"`, some entries need a full commit SHA in `ref`. See [Marketplace installation preferences](#marketplace-installation-preferences). |
| `path` | Subdirectory containing `.claude-plugin/marketplace.json` when not at the repository root. Git sources only. |
| `manifestSha256` | 64-character hex SHA-256 of the exact `marketplace.json` file to accept. `url` sources only. Claude Desktop refuses a served manifest with any other digest. **Required** on a [public host](#marketplace-installation-preferences) when `installationPreference` is `"auto_install"` or `"required"`. |
| `expectedName` | If set, the fetch is rejected unless the `name` in `marketplace.json` matches this value exactly, so a change to the manifest name can't silently replace another configured marketplace. Set it on the new entry when you [move a marketplace to a new source](#move-a-marketplace-to-a-new-source) to keep users' installed plugins. |
| `credentialKind` | `"anonymous"` (default), `"userGit"`, `"credentialHelper"`, or (for `url` sources) `"inferenceCredential"`. See [Marketplace credentials](#marketplace-credentials). |
| `credentialHelper` | Path to an executable that prints an access token on stdout. Required, and only valid, when `credentialKind` is `"credentialHelper"`. |
| `installationPreference` | `"available"` (default), `"auto_install"`, or `"required"`. See [Marketplace installation preferences](#marketplace-installation-preferences). |

You can configure multiple marketplaces, and each appears as its own section on the **Plugins** page in Claude Desktop. If an admin-configured marketplace has the same `repo`, `url`, or manifest `name` as one the user added themselves, the admin entry replaces the user's entry.

### Marketplace installation preferences

| `installationPreference` | Behavior |
| - | - |
| `"available"` | Plugins appear in the marketplace's section of the **Plugins** page for users to install manually. Nothing is installed automatically. |
| `"auto_install"` | Every plugin is installed automatically, including a plugin that you add to the marketplace later. Users can uninstall individual plugins, and a plugin that a user uninstalls stays uninstalled, even when you change `ref`. |
| `"required"` | Every plugin is installed automatically and re-asserted on every sync. Users cannot uninstall or disable required plugins. |

> [!WARNING]
>
> The plugins of an `"auto_install"` or `"required"` marketplace reach every device without a question to the user, and the plugins' hooks and programs run there. A content pin lets you decide exactly which plugin content reaches each device. Whether an entry needs a pin depends on where the marketplace is hosted:
>
> * **Git source on a public host, with no credential or with a public repository**: set `ref` to a full commit SHA. A `github` source is always on a public host.
> * **`url` source on a public host**: set `manifestSha256`, whatever the entry's `credentialKind` is.
> * **Private Git repository with `credentialKind` set to `"userGit"` or `"credentialHelper"`**: the pin is optional. Without a pin, every device installs whatever is pushed to the branch or tag in `ref`, or to the default branch if you leave `ref` out, with no further action from you. To approve each version before devices get it, set `ref` to a full commit SHA.
> * **Git or `url` source on any other host**: the pin is optional, with or without a credential, because Claude Desktop treats a host that isn't public as your organization's own server. Without a pin, every device installs the newest version of the repository or of `marketplace.json`, with no further action from you. Whoever runs that server, or can change the repository or the file, then decides what runs on every device. To approve each version before devices get it, set the pin.
> * **Four of Anthropic's marketplaces**: the pin is optional for a `github` entry whose `repo` is `anthropics/knowledge-work-plugins`, `anthropics/financial-services`, `anthropics/claude-for-legal`, or `anthropics/life-sciences`, if the entry has no `ref`. Every device then follows the newest version that Anthropic publishes. With a branch or tag in `ref`, the entry needs a full commit SHA instead. `anthropics/claude-plugins-official` always needs a full commit SHA.
>
> In a `url` marketplace, give every archive a `sha256`, with or without `manifestSha256`, because Claude Desktop skips an archive without one.
>
> An entry that needs a pin and has none behaves as `"available"`. So does an entry with no credential whose `ref` looks like a commit SHA but isn't a full one, or that has `manifestSha256` on a Git source or `ref` on a `url` source.

The public hosts are the hosts below and their subdomains. Claude Desktop treats a public host that isn't listed here as your organization's own server, so pin an entry on any host where people outside your organization can publish.

* **Code hosts**: `github.com`, `gitlab.com`, `bitbucket.org`, `dev.azure.com`, `visualstudio.com`, `codeberg.org`, `sr.ht`, `gitea.com`, `gitee.com`, `huggingface.co`
* **File hosts**: `githubusercontent.com`, `github.io`, `gitlab.io`, `bitbucket.io`, `codeberg.page`, `jsdelivr.net`, `unpkg.com`, `pages.dev`, `workers.dev`, `r2.dev`, `netlify.app`, `vercel.app`, `web.app`, `firebaseapp.com`, `cloudfront.net`, `digitaloceanspaces.com`, `amazonaws.com`, `amazonaws.com.cn`, `googleapis.com`, `core.windows.net`

Before Claude Desktop 19.9903.0, these `"auto_install"` or `"required"` entries behaved as `"available"` until they had a pin: a Git entry with no credential or a `url` entry on your organization's own server, and a `github` entry with no `ref` for one of Anthropic's four marketplaces. If your configuration holds one of these entries with no pin, its plugins start to install when a device updates. This includes a `url` entry on your inference gateway's or bootstrap server's origin, if that origin isn't on a public host: every plugin in the marketplace installs, not only the plugins that `marketplace.json` marks. To keep the plugins optional, set the entry's `installationPreference` to `"available"` before devices update. To install one version only, set the pin.

For an `"auto_install"` or `"required"` entry that has a credential and no pin, other than one of Anthropic's four marketplaces, Claude Desktop checks at each fetch that nobody can read the repository without a credential, if the repository is on one of the code hosts above. If the repository is public, or the host gives no clear answer, Claude Desktop installs and updates nothing from that marketplace by itself, and `main.log` says "anyone can read its repository" or "couldn't check its repository". Users keep the plugins that they have, and can still install and update plugins themselves. On any other host, such as your own GitLab or GitHub Enterprise server, Claude Desktop doesn't check, so such an entry installs and updates by itself even if anyone can read the repository.

For an `"auto_install"` or `"required"` Git entry that has no credential and no pin, Claude Desktop checks at each fetch where the entry's `url` leads. If the server redirects git to a public host, Claude Desktop installs and updates nothing from that marketplace by itself, and `main.log` says "its address leads to a public host". If the server gives no answer, Claude Desktop installs and updates nothing from that marketplace by itself.

#### Per-plugin auto-install from a trusted origin

A `url` marketplace served from your deployment's own [inference gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md) origin (`inferenceGatewayBaseUrl`) or [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) origin (`bootstrapUrl`) can mark individual plugins for automatic installation inside `marketplace.json` itself, without a `manifestSha256` pin in configuration. Leave the entry's `installationPreference` at `"available"` and set `installationPreference` on each plugin you want installed automatically:

```json marketplace.json theme={null}
{
  "name": "acme-internal",
  "owner": { "name": "Acme IT" },
  "plugins": [
    {
      "name": "expense-policy",
      "installationPreference": "auto_install",
      "source": {
        "source": "archive",
        "url": "https://plugins.acme.example.com/claude/expense-policy-1.3.0.zip",
        "sha256": "9f2c04d1...b8e7"
      }
    }
  ]
}
```

Each plugin marked this way still needs a `sha256` on its archive. Claude Desktop picks up a newly published version without a configuration change or an app relaunch, as described in [Roll out marketplace updates](#roll-out-marketplace-updates). A plugin marked `"auto_install"` that the user removes stays removed. Users can't remove or turn off a plugin marked `"required"`, and Claude Desktop installs it again for a user who removed it under an earlier version.

Claude Desktop honors these per-plugin marks only when the manifest is served from your inference gateway's or bootstrap server's own origin, because those hosts already carry your deployment's configuration and credentials. On any other origin the marks are ignored, and the marketplace behaves as `"available"`. If you set the entry's own `installationPreference` to `"auto_install"` or `"required"`, that preference applies to every plugin in the marketplace, and the per-plugin marks don't count. The entry then needs the [`manifestSha256` pin](#marketplace-installation-preferences) only on a public host.

### Marketplace credentials

Claude Desktop fetches the marketplaces in `allowedPluginMarketplaces` on the host operating system, outside the Cowork VM. The credential is used only for this fetch and is never passed into the VM or exposed to the model.

| `credentialKind` | How it authenticates |
| - | - |
| `"anonymous"` | No credential is sent. Use for public repositories or unauthenticated file hosts. |
| `"userGit"` | Uses the git credential helpers already configured for the signed-in OS user (for example, `git-credential-manager`, macOS Keychain, or a GitHub CLI credential helper). Use when each user already has read access through their own account. For `url` sources, the same credential is sent as HTTP Basic on the manifest and archive requests. |
| `"credentialHelper"` | Runs the executable at `credentialHelper`. If it prints a bare token, the token is used as the git password for username `x-access-token` (accepted by GitHub, GitLab, and Azure DevOps) and, for `url` sources, sent as `Authorization: Bearer <token>` on the manifest and archive requests. For hosts that need a particular username, print git-credential lines `username=<user>` and `password=<token>` instead (for example `x-token-auth` for Bitbucket Data Center access tokens, or `gitlab+deploy-token-N` for a GitLab deploy token); `url` sources then use HTTP Basic. Print `authtype=Bearer` and `credential=<token>` to force a bearer header. For `url` sources, the helper can instead print a flat JSON object of HTTP headers, such as `{"Authorization": "Bearer …", "X-Tenant": "acme"}` (the form a managed MCP server's `headersHelper` prints, not an inference credential helper's `{"token": …}` object), and Claude Desktop sends every header in it on each request to that marketplace. `github` and `git` sources refuse this form. Output that opens with `{` must be a valid header object, or the fetch is refused. See [How a marketplace credential helper runs](#how-a-marketplace-credential-helper-runs). |
| `"inferenceCredential"` | `url` sources only. Sends the credentials Claude Desktop already sends to your inference gateway or to your [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md), so a marketplace hosted on either is private to signed-in members without a separate credential. On the gateway's origin it sends the same `Authorization` bearer as inference and works for [gateway single sign-on](https://claude.com/docs/third-party/claude-desktop/gateway.md#single-sign-on-with-your-identity-provider), a [credential helper](https://claude.com/docs/third-party/claude-desktop/credential-helper.md), and bearer-scheme API keys. On the bootstrap server's origin it sends the bootstrap sign-in token or your `bootstrapHeaders` and `bootstrapHeadersHelper` headers. Claude Desktop sends a credential only when the marketplace URL is on one of those two origins. When there is nothing to send yet (no sign-in held and no bootstrap headers configured, or a gateway API key sent as `x-api-key` rather than a bearer), no request is made and the entry reports why in the diagnostic report. |

Because the fetch happens on the host, the marketplace host does not need to be on the [`coworkEgressAllowedHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#coworkegressallowedhosts) allowlist. It does need to be reachable from end-user devices.

### Git configuration for marketplace clones

When Claude Desktop clones a git marketplace, git reads the device's system-level configuration and skips the user's own configuration, so a setting made with `git config --global` works in the user's terminal and has no effect on the clone. Claude Desktop looks up a [`"userGit"` credential](#marketplace-credentials) separately from the clone. For that lookup, git reads the user's own configuration as well as the system-level configuration, so the lookup uses the user's credential helper.

Put the settings the clone needs, such as `http.sslBackend`, in the system-level file on each device. On Windows, write each setting with `git config --system <key> <value>` in a terminal opened as an administrator.

* **More than one git on a Windows device**: Claude Desktop runs the first `git` on the user's `PATH`, and each git installation reads its own system-level file. In the user's terminal on the device, `git config --system --show-origin --list` lists the system-level settings of that first `git`, each with the path of the file that holds the setting.
* **Certificate verification**: setting `http.sslVerify` to `false`, for every address or for the marketplace's address, doesn't turn off certificate verification for the clone.
* **Certificate authorities that Claude Desktop distrusts**: where the system-level configuration names a certificate file in `http.sslCAInfo`, Claude Desktop gives git a copy of that file without the certificate authorities that Claude Desktop distrusts. With Apple's git on macOS, Claude Desktop does the same with git's default certificate file, and git still accepts a certificate that macOS itself trusts. In other cases, such as where git uses the certificate store of Windows or Linux, Claude Desktop doesn't change what git trusts. Where git uses the copy, a marketplace can stop syncing if its host's certificate leads only to one of these authorities, and the plugins that are already installed stay. To fix the sync, give the host a certificate from another authority. To keep the host's certificate, set `http.<url>.sslCAInfo` in the system-level configuration to a certificate file that lists the authority.

### Troubleshoot a git marketplace that fails to load

When a marketplace fails to load, Claude Desktop shows the reason in a banner on the **Plugins** page. After you fix the cause on the device, click **Retry** in the banner. The marketplace's plugins then appear on the **Plugins** page without an app restart.

#### `CRYPT_E_NO_REVOCATION_CHECK (0x80092012)`

On Windows, git couldn't check whether a certificate has been revoked, for example because a TLS-inspecting proxy issued the server's certificate without a certificate revocation list (CRL) address. With `http.sslBackend` unset, Git for Windows still uses Windows' own TLS (Schannel) and refuses the server's certificate. With `http.sslBackend` set to `schannel` in a file that the clone reads, Git for Windows accepts the certificate, unless `http.schannelCheckRevoke` is `true` for the server's address. If `http.sslBackend` is set only in the user's own configuration, git works in the user's terminal and fails in Claude Desktop.

On each Windows device that shows the error, run these commands in a terminal opened as an administrator. For a `"source": "github"` entry, run them as shown. For a `"source": "git"` entry, replace `https://github.com/` in both commands with `https://`, the host name and any port from the entry's `url`, and a closing slash, such as `https://git.example.com:8443/`.

```powershell theme={null}
git config --system http.https://github.com/.sslBackend schannel
git config --system http.https://github.com/.schannelCheckRevoke best-effort
```

Click **Retry** in the banner, and the marketplace's plugins appear. With these settings, git clones from that server instead of stopping at this error, and still refuses a certificate that Windows finds revoked. Git's connections to other servers don't change.

If the error stays after **Retry**, check the address in both commands. Git gives no warning for an address that doesn't match the marketplace's address.

To leave git's settings as they are, have the proxy issue certificates with a CRL address that the devices can reach.

#### `host git credential helper returned no credential`

With `credentialKind` set to `"userGit"`, Claude Desktop asks the user's git credential helper for a credential that the helper already holds for the repository's host. This message means the helper returned no credential. Have the user run `git ls-remote <repository URL>` in their own terminal and complete the sign-in, so that their credential helper stores the credential. Then have the user click **Retry** in the banner.

### Roll out marketplace updates

Publish a new version in the way that matches the marketplace's entry in `allowedPluginMarketplaces`:

* **Git marketplace pinned to a commit**: commit the change to the repository, update `ref` to the new commit SHA, and distribute the updated managed configuration
* **Git marketplace on a branch or tag**: push the change to the branch, or move the tag, with no configuration change
* **`url` marketplace with a `manifestSha256` pin**: publish the new archive, update its `url` and `sha256` in `marketplace.json`, and update `manifestSha256` in configuration to the new file's digest
* **`url` marketplace with no `manifestSha256` pin**: publish the new archive, then the new `marketplace.json`, with no configuration change. A marketplace that uses [per-plugin auto-install from a trusted origin](#per-plugin-auto-install-from-a-trusted-origin) is of this kind

Devices sync to the new revision on the next app launch or periodic re-fetch, about every 10 minutes. A pinned marketplace syncs when the device receives the new pin.

When you push a change to a plugin's own repository, devices don't get it until the marketplace changes, or until a user refreshes the marketplace or updates the plugin.

Claude Desktop also checks a git marketplace that isn't pinned to a commit, and a `url` marketplace with no `manifestSha256` pin, when a user opens a new Chat, Cowork, or Code session, returns to the app with that new session still open, opens Plugins or Settings, or sends the session's first message:

* **What users see**: a new skill in a plugin the user has installed, or in a plugin marked for automatic installation, shows when the user types `/` in the message box, and Claude can use it in that session
* **What counts as a change**: for a git marketplace, the branch or tag it follows points to a different commit. For a `url` marketplace, Claude Desktop compares the bytes of `marketplace.json` with the copy it installed, so a new zip at the same URL goes unseen until that file changes. When you replace a zip, update its `sha256` in `marketplace.json`, or the plugin's `version` if the archive lists no `sha256`. When nothing has changed, serve the same bytes of `marketplace.json`, with no timestamp or other value that differs between requests
* **What your server gets**: each device asks a git server for the latest commit, or requests `marketplace.json`, at most once every 10 seconds per marketplace. After any change, each device clones the repository again, or downloads every archive that `marketplace.json` lists
* **If the server is slow or an update fails**: a session waits up to 5 seconds for the marketplace's answer and up to 30 seconds in all, then starts with the copy it has. After a check that fails or gets no answer, or a new version that doesn't install, new sessions don't ask that marketplace again for five minutes
* **With `userGit` or `credentialHelper`**: when a user opens or returns to a new session, or opens Plugins or Settings, Claude Desktop checks at most once every five minutes. A new skill can be missing from the `/` list until the user sends the first message

To remove a marketplace, delete its entry; Claude Desktop unregisters it and uninstalls its plugins on the next sync.

### How a marketplace credential helper runs

When an entry's `credentialKind` is `"credentialHelper"`, Claude Desktop runs the executable at `credentialHelper` as the signed-in OS user and reads [its output](#marketplace-credentials). The executable must exit with code `0` and finish without prompting the user. It runs differently from an [`inferenceCredentialHelper`](https://claude.com/docs/third-party/claude-desktop/credential-helper) in these ways:

* **Arguments and path**: Claude Desktop passes no arguments. Each entry takes one `credentialHelper` path, used on every operating system. To use a different path on some devices, give those devices their own configuration.
* **Context**: Claude Desktop doesn't tell the executable which marketplace it runs for, and doesn't set `CLAUDE_HELPER_CONTEXT`. Give marketplaces that need different credentials their own executables.
* **Time limit and caching**: each run must finish within 30 seconds, but a new session waits 5 seconds for an update check. `inferenceCredentialHelperTtlSec` doesn't apply. The executable runs when Claude Desktop fetches the marketplace, such as at first install and when its pin changes. For a marketplace that isn't pinned to a commit or a `manifestSha256`, it also runs at each [update check](#roll-out-marketplace-updates).
* **Failures**: when a run for a new version fails, users keep the version they have.
* **Proxy**: the executable gets `HTTPS_PROXY` and `HTTP_PROXY` for the marketplace's host. If the server that issues your token needs a different proxy, set it inside the executable. For details, see [Traffic that bypasses the app proxy](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#traffic-that-bypasses-the-app-proxy).

### Move a marketplace to a new source

Claude Desktop identifies a marketplace entry by its `repo` or `url` and its `path`. If you change one of them, for example to move from a git repository to a hosted `marketplace.json`, Claude Desktop treats the change as removing one marketplace and adding another, and uninstalls the plugins users installed from the old one. Changing `ref` is an update, not a move.

To keep users' installed plugins, first make sure that every device is running Claude Desktop 3.6556.1 or later. Earlier versions of Claude Desktop uninstall those plugins when they sync after the move. Then make the move:

**1. Keep the marketplace and plugin names**

In the new source's `marketplace.json`, keep the marketplace `name` and the plugin names the same as in the old source. Point each plugin's `source` at content in the new marketplace's [own repository](#create-the-marketplace-repository) or [archives](#host-the-marketplace-over-https-instead-of-git), or at the plugin's own git repository.

**2. Swap the entries in one configuration change**

In `allowedPluginMarketplaces`, delete the old entry and add the new entry with `expectedName` set to that `name`. The value must match exactly, including letter case. If you delete the old entry in an earlier change, devices that sync in between uninstall the plugins.

**3. Leave expectedName set on the new entry**

Without `expectedName`, a device that hasn't yet loaded the new source removes the old marketplace and uninstalls its plugins.

On the next sync, the plugins that users installed from the marketplace stay installed and load from the new source. Under `"available"`, each one stays on or off as the user left it. The new entry's `installationPreference` applies as it does for a new marketplace.

Move a marketplace this way when the new source contains the same marketplace. At a user's next session, the plugins that the user installed run what the new source lists under the same plugin names.

* **If a device can't fetch the new source or rejects it**: the plugins from that marketplace stop loading on that device, and the **Plugins** page shows the reason in a banner. That device also uninstalls a plugin that a Claude Desktop version before 1.44121.0 installed outside the marketplace's folder on the device. Once the device loads the new source, the plugins that stayed installed load again without a reinstall, and the user can install the uninstalled plugin again if the [marketplace's section of the **Plugins** page](#plugin-marketplaces-admin) lists it.
* **If Claude Desktop drops an entry in `allowedPluginMarketplaces` as invalid**: the move waits, and the plugins already installed from the old source keep loading, until you fix the entry.

## Organization plugins (admin)

> [!TIP]
>
> For most deployments, distribute organization plugins via a [plugin marketplace](#plugin-marketplaces-admin) instead. Use the system-wide directory when end-user devices cannot reach a git server or an HTTPS file host.

[Plugins](https://claude.com/docs/plugins/overview.md) bundle MCP connectors, skills, slash commands, hooks, and sub-agents into a single directory. With this method, admins distribute plugins by placing them in a system-wide directory on each device, typically via the same MDM or software-distribution channel used for the app itself. Plugins distributed this way are available in Cowork sessions and Chat conversations. Code sessions do not load their skills, commands, sub-agents, or hooks, so a plugin that must reach Code sessions has to be distributed through a [plugin marketplace](#plugin-marketplaces-admin) instead.

### Plugin directory location

| Platform | Path |
| - | - |
| macOS | `/Library/Application Support/Claude/org-plugins/` |
| Windows | `C:\Program Files\Claude\org-plugins\` |
| Linux | `/etc/claude-desktop/org-plugins/` |

On Linux, Claude Desktop 18.35363.0 or later reads the directory. An earlier version reads none, so for Linux devices on an earlier version, use a [plugin marketplace](#plugin-marketplaces-admin).

Claude Desktop treats this directory, when it exists, as a source that an admin provisioned, so only administrators should be able to create or modify it:

* **macOS**: make `root` the owner of the directory, everything in it, and the `Claude` folder above it. Give group and others no write access to any of them.
* **Windows**: Claude Desktop reads the directory from `Program Files` (not `ProgramData`) so that only administrators can create or modify it
* **Linux**: make `root` the owner of the directory, everything in it, and the `/etc/claude-desktop` folder above it. Give group and others read access but no write access: mode `755` for folders and for the programs and scripts that a plugin runs, and `644` for other files. If a plugin is a link to another folder, do the same for that folder, everything in it, and the folders that hold it. To create the folders, run `sudo install -d -m 755 /etc/claude-desktop /etc/claude-desktop/org-plugins`.

A plugin's local MCP server runs as the user, so have the server keep its caches and logs outside this directory, such as in the user's home folder.

### Plugin structure

Each subdirectory of `org-plugins/` is one plugin. The directory name is the plugin's canonical name.

```text theme={null}
org-plugins/
└── code-reviewer/
    ├── .claude-plugin/
    │   └── plugin.json
    ├── version.json
    ├── .mcp.json
    ├── agents/
    │   └── code-reviewer.md
    ├── commands/
    │   └── find-all-bugs.md
    └── skills/
        └── security-review/
            └── SKILL.md
```

| File | Purpose |
| - | - |
| `.claude-plugin/plugin.json` | Plugin manifest (name, description, version). Required unless a top-level `SKILL.md` serves as the manifest; see the note below this table. A directory with neither is ignored. |
| `version.json` | `{"version": "1.2.3"}`. When this string changes, Claude Desktop re-syncs the plugin on next launch. There's no semver ordering, so a downgrade also triggers a re-sync. If absent, the directory's modification time is used instead. |
| `.mcp.json` | MCP servers bundled with this plugin. A JSON object keyed by server name: `{"mcpServers": {"<name>": {"type": "http", "url": "...", "oauth": true}}}`. A remote entry uses `type` (`http` or `sse`), not `transport`, and supports `url`, `headers`, and `oauth` only. `toolPolicy`, `headersHelper`, and `headersHelperTtlSec` aren't read from this file. The form `"oauth": true` is for plugins in `org-plugins/`. For a marketplace plugin or a user-added plugin, see [Remote MCP servers in plugins](#remote-mcp-servers-in-plugins). A local entry gives a `command` with optional `args` and `env` (`type` is `"stdio"` or omitted). Give `command` as a program name on `PATH` or an absolute path, using `${CLAUDE_PLUGIN_ROOT}` for the plugin's directory under `org-plugins/`. Claude Desktop starts these local servers itself, including when [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) is `false`. A local entry that references `${user_config.<key>}` is skipped, because per-user plugin settings aren't available to organization plugins. The diagnostic report's **MCP servers** section lists each server, with the reason for any server that was skipped. |
| `agents/` | Sub-agent definitions. |
| `commands/` | Slash-command definitions. |
| `skills/` | [Skill](https://claude.com/docs/skills/overview.md) directories. |
| `hooks/` | Hook definitions that run on agent lifecycle events. See [Plugin hooks](#plugin-hooks) for where they run. |

> [!NOTE]
>
> Each entry in `org-plugins/` must carry a valid manifest: a `.claude-plugin/plugin.json`, or a top-level `SKILL.md` whose frontmatter declares `agents` or `mcpServers` (a skill folder that also acts as a plugin). A plain skill folder does not qualify on its own. To distribute a single skill, place it under `skills/<name>/SKILL.md` in a plugin that has a `plugin.json`. A directory with no valid manifest is not loaded and never appears in the user's plugin browser. The diagnostic report's **MCP servers** section shows the rejected entry and why. To distribute an MCP connector, declare it in a plugin's `.mcp.json` or use [`managedMcpServers`](#managed-mcp-servers-admin). Claude Desktop doesn't start a desktop extension (`.mcpb`) that a plugin in `org-plugins/` names in its manifest.

See the [plugins reference](https://code.claude.com/docs/en/plugins) for the full file format of each component, including the hooks schema.

> [!NOTE]
>
> Symlinks inside a plugin are followed as long as the target resolves to a path inside the plugin directory. Symlinks that point outside the plugin (for example, `skills/foo/SKILL.md → /etc/hosts`) are skipped. A symlinked top-level plugin directory (for example, `org-plugins/my-plugin → /opt/shared/my-plugin`) is also followed, so make sure that only administrators can modify the link's target and the folders that hold it.

> [!NOTE]
>
> A plugin's `.mcp.json` can't set a `toolPolicy`. To set tool permissions for a plugin's server, see [Set tool permissions for a plugin server](#set-tool-permissions-for-a-plugin-server).

### Auto-installing organization plugins

By default, organization plugins appear in the user's plugin browser as available to install, and each user opts in. To install a plugin automatically for every user, set `installationPreference` in the plugin's `.claude-plugin/plugin.json`:

```json theme={null}
{
  "name": "code-reviewer",
  "version": "1.0.0",
  "description": "Internal code review assistant",
  "installationPreference": "required"
}
```

| Value | Behavior |
| - | - |
| `"required"` | Installs automatically the next time the app syncs organization plugins (at launch or when a session starts). The Uninstall action is hidden. If a user's installed copy is removed, it reinstalls on the next sync. |
| `"auto_install"` | Installs automatically on the next sync. Users can uninstall it, and it stays uninstalled for that user. |
| `"available"` (or omitted) | Default. Users install manually from the plugin browser. |

Changing a plugin's `installationPreference` takes effect at each user's next sync.

### Updating organization plugins

To roll out a new version of a plugin:

1. Update the plugin contents in `org-plugins/<name>/` via your software-distribution tool
2. Bump the `version` string in `version.json`
3. Users pick up the change on their next app launch

To withdraw a plugin, remove its folder from `org-plugins/`. On Claude Desktop 1.46388.1 or later, each user's installed copy is unregistered the next time the app syncs organization plugins (at launch or when a session starts); earlier versions leave the copy installed.

## Remote MCP servers in plugins

A plugin can declare remote MCP servers in its `.mcp.json` file, and Claude Desktop shows each one as a connector. For a plugin from one of your [marketplaces](#plugin-marketplaces-admin), or a plugin that a user added, Claude can use these servers in the Cowork sessions, Chat conversations, and Code sessions that load the plugin. If a server requires OAuth sign-in, Claude can use it in Cowork sessions, Chat conversations, and local Code sessions after the user [signs in](#sign-in-to-a-plugin-server). The user signs in once for **Code** and once for the rest of Claude Desktop.

In a marketplace plugin or a user-added plugin, a remote server's entry in `.mcp.json` needs no `oauth` field, even if the server requires OAuth sign-in. If you set `oauth`, make it an object, as [MCP in Claude Code](https://code.claude.com/docs/en/mcp#authenticate-with-remote-mcp-servers) shows, and not `true` as in the `org-plugins/` directory. Claude Code skips a server whose entry says `"oauth": true`. If users sign in outside **Code**, leave `clientId` out of the object, as described under [Requirements for plugin server sign-in outside Code](#requirements-for-plugin-server-sign-in-outside-code). If a server takes its token from a script, set `headersHelper` on a [`managedMcpServers` entry that replaces the plugin server](#replace-a-plugin-server-with-a-managed-mcp-server), not in the plugin's `.mcp.json` file.

Claude Code reads this `.mcp.json` file and skips a server whose entry it can't read. Claude Desktop still shows a skipped server as a connector, but Claude can't use it. To check a plugin's entries before you publish it, run [`claude plugin validate <plugin-folder>`](https://code.claude.com/docs/en/plugins/cli-reference#plugin-validate) in your terminal, on the plugin's own folder and not the marketplace's folder. The command checks the entries against the version of Claude Code that runs it, so it can accept an entry that the version in your users' Claude Desktop skips.

> [!NOTE]
>
> For the servers of plugins in the `org-plugins/` directory, see [Organization plugins](#organization-plugins-admin).

### Sign in to a plugin server

Users sign in to a server of a marketplace plugin or a user-added plugin separately for **Code** and for the rest of Claude Desktop:

* **Outside Code**: anywhere in Claude Desktop other than **Code**, the user goes to **Plugins**, selects the plugin, and clicks the button in the server's row under **Connectors**. On the page that opens, the user clicks **Connect** and completes the sign-in in the browser. One sign-in covers the user's Cowork sessions, Chat conversations, and scheduled Cowork tasks on the device, and it works where [Code is turned off](https://claude.com/docs/third-party/claude-desktop/code.md#disabling-code). A scheduled task's run asks for approval of the server's tools as it does for other MCP tools that have no `toolPolicy` entry, as described under [Tool approvals on scheduled tasks](https://claude.com/docs/third-party/claude-desktop/configuration.md#tool-approvals-on-scheduled-tasks). This sign-in has [requirements](#requirements-for-plugin-server-sign-in-outside-code).
* **In Code**: with **Code** open, the user goes to **Plugins**, selects the plugin, clicks **Connect** in the server's row under **Connectors**, and completes the sign-in in the browser. The sign-in covers local Code sessions. While no local Code session that loads the plugin is running, the **Connect** button in **Code** is unavailable, and its tooltip reads "Open a Code session that loads this connector, then try again".

Outside **Code**, the button in the server's row reads **Check status** until Claude Desktop knows whether the user is signed in. The row then reads "Connected", with the button **View details**, or "Not connected", with the button **Connect**. Claude Desktop checks the sign-in when the user clicks the button and the server's page opens.

In a Cowork session or Chat conversation that needs the sign-in, a banner that reads "Claude can't access `<server-name>`." can also offer **Connect**.

To end a sign-in made outside **Code**, the user opens the server's page in the same way and clicks **Disconnect**. Claude Desktop removes the sign-in from the device and revokes it at the authorization server, if that server supports revocation.

### Requirements for plugin server sign-in outside Code

A sign-in outside **Code** has these main requirements:

* **Claude Desktop opens `claude://` links**: the browser returns the user to Claude Desktop through a `claude://` link. Leave [`disableDeepLinkRegistration`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeeplinkregistration) unset or `false`, and let users' browsers open `claude://` links.
* **The plugin doesn't name its own OAuth client**: the server's entry in `.mcp.json` doesn't set `oauth.clientId`
* **The server's entry uses no placeholder or headers helper**: its `url` and `headers` hold no `${…}` placeholder, and it doesn't set `headersHelper`
* **The authorization server supports dynamic client registration**: it offers a registration endpoint and accepts the redirect URI `claude://claude.ai/mcp-auth-callback/sdk`. The registration request names the client `Claude Code (plugin:<plugin-name>:<server-name>)`, where `<plugin-name>` is the `name` in the plugin's `.claude-plugin/plugin.json` file and `<server-name>` is the server's key in `.mcp.json`. If the authorization server registers only the client names that you list, add this name for each plugin server. Each user's first sign-in on a device registers a new client, and so does a sign-in after the user clicks **Disconnect**, so allow for any limit that the authorization server sets on registrations, for example per network address and hour.

When a requirement isn't met, users see one of the following:

* **No Connect button**: if `disableDeepLinkRegistration` is `true`, if the operating system doesn't open `claude://` links with Claude Desktop, if the plugin names its own OAuth client, or if [Claude Code skipped the server's entry](#remote-mcp-servers-in-plugins), the server's page reads "Claude can't sign you in to `<server-name>` through this plugin. Ask your admin to set it up as a managed connector." A managed connector is a [`managedMcpServers` entry that replaces the plugin server](#replace-a-plugin-server-with-a-managed-mcp-server). If either [list of plugin servers](#limit-plugin-servers-and-end-sign-ins) is set, a skipped entry's page reads the message for a blocked server instead.
* **No Connect button, because of a placeholder or headers helper**: the page reads "This connector is provided by a plugin, and you cannot sign in to it here. If it needs no sign-in, it connects by itself. If Claude cannot use it, ask your admin to set it up as a managed connector."
* **A message after Connect**: if the authorization server offers no registration endpoint, or refuses the redirect URI when Claude Desktop registers, the page offers **Connect**. After the click, the page reads "Claude couldn't sign you in to `<server-name>` through this plugin. Ask your admin to set it up as a managed connector."
* **A time-out**: if the `claude://` link doesn't reach Claude Desktop within five minutes, a message reads "Sign-in for `<server-name>` timed out. Select Connect to try again."

A sign-in times out when something keeps the `claude://` link from reaching Claude Desktop, for example:

* **The browser doesn't open the link**: a browser policy blocks `claude://` links, or the user doesn't let the browser open Claude Desktop. In Microsoft Edge, for example, a `URLBlocklist` entry such as `claude://*` blocks the link, and an `AutoLaunchProtocolsFromOrigins` entry with the protocol `claude` and the authorization server's origin opens it without asking the user.
* **The consent page's Content Security Policy blocks the link**: the consent page is the authorization server's page where the user approves the sign-in. If it carries a `Content-Security-Policy` header whose `form-action` directive doesn't allow `claude:`, Google Chrome, for example, blocks the link and shows no error on the page. Check any such header that a proxy or web application firewall in front of the authorization server sets.

### Set tool permissions for a plugin server

To set tool permissions for a server that a plugin provides, set [`orgPluginSettings`](https://claude.com/docs/third-party/claude-desktop/configuration#orgpluginsettings), keyed on the server's `name`. Or add a [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) entry with `"transport": "policy-only"`, the server's `name`, and a `toolPolicy`. Write the name exactly as the plugin's `.mcp.json` declares it. A `policy-only` entry connects to nothing, and it takes precedence over `orgPluginSettings` for that server.

`"ask"` and `"blocked"` apply to every plugin's server of that name. A regular `managedMcpServers` entry that matches a plugin's server by URL or name can set them too.

For a plugin from a marketplace, `"allow"` removes the approval prompt only when all of these are true:

* The marketplace is in [`allowedPluginMarketplaces`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmarketplaces).
* The session is a Cowork session or a Chat conversation. That includes a scheduled run, with nobody at the computer.
* The session is in **Manual**. In **Auto**, the safety classifier still reviews each call.
* No `"ask"` or `"blocked"` value covers the tool. On these servers, a wildcard `"ask"` or `"blocked"` outranks an exact `"allow"`. If the server also has a `policy-only` entry, Claude Desktop ignores a value in `orgPluginSettings` for that server.

An `"allow"` matches the server's name, not its address, so it covers a server of that name in every plugin from your marketplaces. To limit the addresses that plugin servers can use, set [`allowedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmcpservers). If a device's own Claude Code managed settings replace your plugin server lists, the `"allow"` doesn't remove the approval prompt on that device.

### Approvals that users keep for a plugin server

In a Cowork session or a Chat conversation, the approval prompt for a tool of a plugin's remote server offers **Allow for all tasks**. Claude Desktop saves that approval on the device. Claude then uses the tool without asking in later sessions and conversations that are in **Manual**. In **Auto**, the safety classifier still reviews each call.

The approval covers that tool of that plugin's server at that address. A user can give it for any plugin, not only one from your marketplaces. Users remove their approvals under **Plugins**, on the plugin's page.

Your settings take precedence:

* **`"ask"` or `"blocked"` on the tool**: Claude doesn't use the approval.
* **[`mcpPersistentAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcppersistentalwaysallowenabled) set to `false`**: the prompt doesn't offer **Allow for all tasks**, and Claude doesn't use saved approvals.
* **[`mcpWriteToolsAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpwritetoolsalwaysallowenabled) set to `false`**: for a tool that the server doesn't mark as read-only, the prompt doesn't offer **Allow for all tasks**, and Claude doesn't use saved approvals. Scheduled runs still use them.
* **[`mcpScheduledTaskApprovalLifetimeDays`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpscheduledtaskapprovallifetimedays) set to any value**: scheduled runs don't use these approvals. While the key is unset, an approval also covers scheduled runs with nobody at the computer, and the prompt says so.

Your settings don't delete saved approvals. Claude uses each saved approval again once you lift the setting.

A change that Claude Desktop downloads from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#configuration-updates) or a [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) usually waits for the app to restart. Until the app restarts, a change to the tool's policy or the plugin server lists can bring the approval prompt back, including for a tool that you set to `"allow"`.

### Replace a plugin server with a managed MCP server

If a [`managedMcpServers`](#managed-mcp-servers-admin) entry has the same `url` or the same name as a plugin's remote server, Claude Desktop uses your entry in place of the plugin server. Give the entry a `transport`, the plugin server's `url`, and `oauth`, as described under [OAuth sign-in](#oauth-sign-in). If the server takes a token from a script instead of an OAuth sign-in, give the entry `headersHelper` in place of `oauth`, as described under [Short-lived credentials with a headers helper](#short-lived-credentials-with-a-headers-helper). With `oauth`, each user clicks **Connect** next to your entry's name under **Plugins > Your plugins > Show all** and signs in once for Cowork sessions, Chat conversations, and Code sessions.

### Limit plugin servers and end sign-ins

To choose which plugin servers sessions connect to, set [`allowedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmcpservers) or [`deniedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#deniedpluginmcpservers). Users can't sign in to a server that these lists keep out. Outside **Code**, the button in its row keeps reading **Check status**, and its page reads "Your organization’s policy may not allow `<server-name>` to run. Ask your admin if you need it." While either list is set, the page reads the same for a server whose entry Claude Code skipped, so also check the entry as described under [Remote MCP servers in plugins](#remote-mcp-servers-in-plugins).

With `allowedPluginMcpServers` set to an empty list, the row of a plugin's remote server instead reads "Disabled by your organization", and the server's page reads "Your organization’s policy doesn’t allow `<server-name>` to run. Ask your admin if you need it."

The lists and the sign-ins have these limits:

* **OAuth hosts aren't checked**: both lists match the server's own `url`. They don't check the hosts that sign-in, registration, and token requests go to. The server's OAuth metadata or the plugin's `.mcp.json` file can point those requests at other hosts.
* **Blocking doesn't revoke**: after you block a server or remove its plugin, new sessions don't connect to it. Sign-ins that users already made stay on their devices and aren't revoked. To end them, revoke them at the server's authorization server.
* **Storage**: on Windows and Linux, sign-ins to plugin servers are stored in a file that isn't encrypted. For where sign-ins to plugin servers and to managed MCP servers are stored, see [Credentials](https://claude.com/docs/third-party/claude-desktop/data-storage.md#credentials).

## Plugin hooks

[Hooks](https://code.claude.com/docs/en/hooks) bundled in a plugin, under `hooks/` or declared in its manifest, run in these places:

* **Cowork sessions** run hooks from marketplace plugins, from plugins in the `org-plugins/` directory, and from plugins users add themselves.
* **Code sessions** run hooks from marketplace plugins (Claude Desktop 1.32352.0 or later), from plugins users upload in the app, and from plugins the user installed for Claude Code. In a remote SSH session, those hooks run on the host, within the requirements and limits under [Plugin hooks on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#plugin-hooks-on-the-remote-host). Hooks from plugins in the `org-plugins/` directory do not run in Code sessions.
* **Chat conversations** run hooks from the same plugins as Cowork sessions, on Claude Desktop 1.52386.0 or later.

With [Unified Claude](https://claude.com/docs/third-party/claude-desktop/unified-claude.md) on, a Cowork session started from the home screen runs the same hooks as any other Cowork session.

A `UserPromptSubmit` hook that blocks a prompt stops that turn and shows the hook's reason to the user. When a conversation or session is created, Claude Desktop also sends its first message to your inference provider in a separate request, without tools, to generate the title shown in the sidebar. That request does not pass through hooks, so a first message that a hook blocks still reaches your provider for titling.

Claude Code [managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) deployed on the device govern these hooks on that device as they do in the Claude Code CLI: `disableAllHooks` turns them off, and `allowManagedHooksOnly` keeps only the hooks that those managed settings define and the hooks of plugins that they install and turn on. See [Turn off user hooks](#turn-off-user-hooks).

> [!NOTE]
>
> For what a plugin's [mod](https://code.claude.com/docs/en/plugins/mods/overview) can do without the user's approval, and how to stop users' own mods from loading, see [Claude Code mods](https://claude.com/docs/third-party/claude-desktop/code.md#claude-code-mods).

### Run a hook for every user

You can deliver a hook that has to run for every user, such as one that logs each prompt, in a plugin or in Claude Code managed settings:

* **In a plugin**: add the plugin's marketplace to [`allowedPluginMarketplaces`](#configure-the-marketplace) with `installationPreference` set to [`"required"`](#marketplace-installation-preferences). Once Claude Desktop has fetched the marketplace, the plugin's hooks run from the first message of each Cowork session, Chat conversation, and local Code session. In a local Code session, a user can turn them off with [`disableAllHooks`](https://code.claude.com/docs/en/settings-reference#disableallhooks) in their own or a project's Claude Code settings.
* **In Claude Code managed settings**: write the hooks under the [`hooks`](https://code.claude.com/docs/en/settings-reference#hooks) key of the Claude Code [managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) on each device, and put any script that they call on the device too, where users can't change it. These hooks run in Cowork sessions, Chat conversations, and local Code sessions with no plugin to install, and a user's `disableAllHooks` doesn't stop them. If these are the device's first Claude Code managed settings, also set `parentSettingsBehavior` to `"merge"` in them, or Claude Code ignores the [managed policy](https://claude.com/docs/third-party/claude-desktop/code.md#applied-as-managed-policy) values that Claude Desktop supplies. Code sessions that get server-managed settings or a Claude apps gateway's `code` settings [follow those settings by default](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings), so add the hooks to those settings too.

In an SSH remote session, a plugin's hooks can run if Claude Desktop copies them to the host (see [Plugin hooks on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#plugin-hooks-on-the-remote-host)). Claude Code on the host doesn't read the device's managed settings. For a hook that has to run in every remote session, deploy Claude Code managed settings [on the host](https://code.claude.com/docs/en/managed-settings#where-each-mechanism-stores-the-policy) in the same way. To turn off users' own hooks there too, deploy the example under [Turn off user hooks](#turn-off-user-hooks).

In Cowork sessions and Chat conversations, a hook whose `if` names a shell command, such as `Bash(git push *)`, doesn't run. Leave out `if`, keep `Bash` as the matcher, and have the hook's script check `tool_input.command`. In those sessions, the script sees the tool name `mcp__workspace__bash`.

### Turn off user hooks

To stop users' own hooks, set [`allowManagedHooksOnly`](https://code.claude.com/docs/en/settings-reference#what-runs-under-allowmanagedhooksonly) to `true` in the Claude Code [managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) on each device. The setting also stops the hooks of the plugins that Claude Desktop delivers, including plugins from a `"required"` marketplace. Hooks under the managed settings' own `hooks` key keep running, and so do the hooks of a plugin that the same managed settings install and turn on, as this file does:

```json managed-settings.json theme={null}
{
  "parentSettingsBehavior": "merge",
  "allowManagedHooksOnly": true,
  "extraKnownMarketplaces": {
    "acme-internal": {
      "source": { "source": "git", "url": "https://git.acme.example.com/claude-plugins.git" }
    }
  },
  "enabledPlugins": {
    "prompt-guard@acme-internal": true
  },
  "env": {
    "CLAUDE_CODE_SYNC_PLUGIN_INSTALL": "1"
  }
}
```

Replace `acme-internal` with the `name` in your marketplace's `marketplace.json`, and `prompt-guard` with the plugin's name in that file. Keep the plugin's files in the marketplace repository, under a [relative `source` path](#create-the-marketplace-repository). For other marketplace source types, and for the git credentials that a private repository needs, see [Require a marketplace and its plugins](https://code.claude.com/docs/en/plugins/org#require-a-marketplace-and-its-plugins).

* **Deploy the file to [Claude Code's policy locations](https://code.claude.com/docs/en/managed-settings#where-each-mechanism-stores-the-policy)**, not to [Claude Desktop's](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#where-claude-desktop-reads-configuration-on-a-device). If the device or host already has Claude Code managed settings, add the keys to them and leave their `parentSettingsBehavior` as it is.
* **If these are the device's first Claude Code managed settings, keep `parentSettingsBehavior`.** Without it, Claude Code ignores the sandbox and the other [managed policy](https://claude.com/docs/third-party/claude-desktop/code.md#applied-as-managed-policy) values that Claude Desktop supplies, except in a Code session that gets [`code` settings from a Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway-config#apply-code-settings-in-the-code-tab).
* **If Code sessions get server-managed settings or a Claude apps gateway's `code` settings, add the keys to those settings too, and leave their `parentSettingsBehavior` as it is.** By default, those sessions [follow those settings instead of the device's file](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings), so the device's file doesn't stop users' hooks or install the plugin in those sessions. Those settings also apply to Claude Code outside Claude Desktop, such as in the terminal.
* **Keep `CLAUDE_CODE_SYNC_PLUGIN_INSTALL`.** It makes a session's first message wait until Claude Code has cloned the marketplace and installed the plugin. Without it, Claude Code installs from a git marketplace in the background, for a later session. So the plugin's hooks don't run in a user's first Code sessions, and a new Cowork session or Chat conversation can start without them. With it, each new Cowork session and Chat conversation clones the marketplace before its first reply, so keep the repository small.
* **Keep `extraKnownMarketplaces` even if the marketplace is already in `allowedPluginMarketplaces`.** Claude Code [ignores the copy that Claude Desktop delivers](https://code.claude.com/docs/en/plugins/loading#name-conflicts) of a plugin named in `enabledPlugins`, so without the entry the plugin doesn't load. Claude Code's own clone follows a branch or tag, not the commit that you pinned for Claude Desktop.
* **If [`userPluginMarketplacesEnabled`](#controlling-user-extensions) is `false`**, or the managed settings already have a `strictKnownMarketplaces` list, also add the same `source` object to [`strictKnownMarketplaces`](https://code.claude.com/docs/en/settings-reference#strictknownmarketplaces) in this file, or Claude Code refuses the marketplace. That list [replaces the one that Claude Desktop supplies](https://code.claude.com/docs/en/managed-settings#let-an-embedding-host-add-policy).

To confirm the setup, sign in to a device as a user who has never loaded the plugin. Send a first message in a new Cowork session and in a new Code session, and check that your hook ran each time.

> [!WARNING]
>
> If Claude Code can't clone the marketplace, the session continues without the plugin and its hooks, and nothing in the conversation says so. A git server that never answers delays the first message by about two minutes, or less if you set [`CLAUDE_CODE_SYNC_PLUGIN_INSTALL_TIMEOUT_MS`](https://code.claude.com/docs/en/env-vars). Put a hook that has to run even when the clone fails, or that users must not be able to change, under the managed settings' `hooks` key.

### Hooks on Windows devices without Git for Windows

On a Windows device without Git for Windows, Claude Code runs a [hook](https://code.claude.com/docs/en/hooks) in PowerShell when the hook sets neither `shell` nor `args`. Hooks in Cowork sessions run the same way, on the device itself and not in Cowork's virtual machine. PowerShell rejects some commands that Bash accepts, such as a quoted program path followed by arguments.

On such a device, a [`PreToolUse`](https://code.claude.com/docs/en/hooks#pretooluse) or [`PermissionRequest`](https://code.claude.com/docs/en/hooks#permissionrequest) hook that was written for Bash can block every tool call that it matches. For example, the hook fails in PowerShell, or its command is only a quoted path, which PowerShell prints instead of running the program. The hook error that Claude receives can include `blocking because Git Bash wasn't found`. Adding only `"shell": "powershell"` or `"onFailure": "continue"` to the hook doesn't fix it: the tool calls can stay blocked, or they go ahead without the hook's check.

If your Windows devices have hooks, in a plugin or in Claude Code [managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings), make one of these changes:

* **Keep a hook written for Bash**: install Git for Windows in its default location (`C:\Program Files\Git`) on each device, remove `"shell": "powershell"` from the hook if it has it, then quit and reopen Claude Desktop
* **Run the hook without a shell**: write the hook in [exec form](https://code.claude.com/docs/en/hooks#exec-form-and-shell-form), with an executable such as an `.exe` (not a `.cmd` or `.bat` file) in `command` and its arguments in `args` (`"args": []` if it has none). Write the path without quotes of its own, even when it has spaces, as in `"command": "C:\\Program Files\\Guard\\guard.exe"`. Write the project folder as `${CLAUDE_PROJECT_DIR}`, braces included, since no shell expands `$CLAUDE_PROJECT_DIR` there. A Bash script can't run this way without Git.
* **Keep a hook written for PowerShell**: set `"shell": "powershell"` and `"onFailure": "block"` on it, and start its program with the call operator, as in `"command": "& \"C:\\path\\guard.exe\""`. Make the program the last thing that the command runs, and in a `PreToolUse` hook have it exit with 0 to let the tool call go on and with 2 to block it. A `.ps1` script does so through its own `exit 0` or `exit 2`. A script whose last line runs a program ends with 0 even when that program exits with 2, so start the program from the command and not from inside a script. Don't redirect the program's stderr in the command, and don't end the command with `exit $LASTEXITCODE`. If the program can't start, `exit $LASTEXITCODE` exits with 0 and the tool call goes ahead, even with `"onFailure": "block"`.

After either of the first two changes, a hook that fails or times out lets the tool call go ahead. To stop the tool call instead, add [`"onFailure": "block"`](https://code.claude.com/docs/en/hooks#block-the-action-when-a-hook-fails) to the hook.

## User extensions

Unless restricted by an admin, end users can add their own extensions through the in-app UI:

* **Plugins:** install plugins (which can bundle skills, hooks, slash commands, and sub-agents) from the Plugins settings page
* **Skills:** create and upload their own [skills](https://claude.com/docs/skills/overview.md), including by asking Claude to save one in a conversation
* **Local MCP servers:** add local MCP server processes from **Settings > Developer**. If Settings has no **Developer** page, as happens where you set [`isDesktopExtensionEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#isdesktopextensionenabled) to `true`, users go to **Settings > Desktop app**, click **Manage** next to **Extensions**, and scroll to **Local MCP servers**

End users cannot add remote MCP servers from the app's settings or install desktop extension files (`.mcpb`) themselves. Remote servers come from admin-provisioned `managedMcpServers`, from organization plugins, and from other plugins that bundle them, including plugins users install (see [Remote MCP servers in plugins](#remote-mcp-servers-in-plugins)). A Code session can also load the servers a user defines in Claude Code's own configuration (`~/.claude.json`, a project's `.mcp.json`, or `claude mcp add`). To limit plugin-bundled servers, see [Controlling user extensions](#controlling-user-extensions). To limit the servers a Code session loads, see [Applied as managed policy](https://claude.com/docs/third-party/claude-desktop/code.md#applied-as-managed-policy).

User-added extensions are stored in the user's [local data directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md) and apply only to that device. A plugin that a user uploads loads in Cowork sessions, Chat conversations, scheduled tasks, and Code sessions, whichever part of the app they upload it from. The uploaded plugin doesn't load where a plugin of the same name from your organization loads. A plugin that a user uploaded with an earlier version of Claude Desktop stays where it was until they upload it again. A marketplace that a user adds, and the plugins they install from it, stay in the part of the app where they added it: **Code** or the rest of Claude Desktop.

In the app, when a user installs, uploads, or turns on a plugin that your organization didn't provide, Claude Desktop first asks whether to continue, because the plugin may run code on the device. Claude Desktop doesn't save the answer, so it asks at each install, upload, and turn-on, in **Cowork** and in **Code**. It doesn't ask when a session starts, when a plugin updates, or about a plugin that is already on. Plugins from your [marketplaces](#plugin-marketplaces-admin) and from the [`org-plugins/` directory](#organization-plugins-admin) install and turn on without the question.

> [!NOTE]
>
> If a user adds a marketplace themselves and the **Add marketplace** dialog shows "This marketplace could not be accessed. Private repositories are only supported using the GitHub owner/repo format.", the marketplace's host refused access. To give users the plugins of a private marketplace, add it to [`allowedPluginMarketplaces`](#configure-the-marketplace) with a [marketplace credential](#marketplace-credentials).

To let users add a marketplace outside **Code** on a device that runs Cowork, add the marketplace's host, such as `github.com`, to [`coworkEgressAllowedHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#coworkegressallowedhosts). Claude Desktop fetches that marketplace, and each plugin that the user installs or updates from it, inside the Cowork sandbox, where `coworkEgressAllowedHosts` applies.

* **Plugins on other hosts**: a marketplace can name another host for a plugin's files, for example when a marketplace on your own Git server keeps a plugin in a repository on `github.com`. Also add that host to `coworkEgressAllowedHosts`.
* **Packages that a plugin lists**: a plugin can list npm packages in a lockfile, and Claude Code downloads them when the user installs or updates the plugin. Also add the hosts in the lockfile's download links, such as `registry.npmjs.org`, to `coworkEgressAllowedHosts`. If the download fails, the plugin is still installed, without the packages. On Claude Desktop 18.19841.1 and later, the user then sees "Field notes is installed, but some packages that come with it couldn’t be installed. If Field notes needs them, parts of it may not work.", with the plugin's name in place of "Field notes".
* **What else can reach these hosts**: Claude's [web fetch and shell commands](https://claude.com/docs/third-party/claude-desktop/web-tools.md#web-fetch) can also reach a host that you add for a marketplace or for a plugin's packages. When many organizations share that host, such as `registry.npmjs.org`, a command can send data to an account outside your organization.
* **What users see when the marketplace's host is missing**: when `coworkEgressAllowedHosts` is unset or doesn't allow the marketplace's host, the **Add marketplace** dialog shows "Network access to “github.com” is blocked by egress settings.", with the marketplace's host in place of `github.com`.

Claude Desktop keeps its own record of the skills each user creates or uploads, and it removes a skill folder that the record doesn't list. To deliver skills to users, use [organization plugins](#organization-plugins-admin) or a [plugin marketplace](#plugin-marketplaces-admin).

### Automatic plugin updates in local Code sessions

In Claude Desktop 7.37095.0 or later, Claude Code updates plugins in local Code sessions without asking the user, as Claude Code does in a terminal. Within about ten minutes after a local Code session starts, Claude Code refreshes each marketplace that has auto-update on and updates the plugins installed from that marketplace. Claude Desktop shows no message about the update.

* **Which marketplaces update**: auto-update is on by default for most of [Anthropic's marketplaces](https://code.claude.com/docs/en/plugins/anthropic-marketplaces) and for Anthropic's list of plugins, which Claude Code treats as a marketplace. Auto-update is off by default for other marketplaces. Claude Desktop doesn't add Anthropic's marketplaces on a third-party install, but Claude Code adds the official marketplace when a user first starts Claude Code in a terminal on the device. A user can turn on auto-update for a marketplace, and so can Claude Code's managed settings or the settings of a repository that the user trusts. See [Which marketplaces and plugins auto-update](https://code.claude.com/docs/en/plugins/loading#which-marketplaces-and-plugins-auto-update).
* **Marketplaces in `allowedPluginMarketplaces`**: Claude Code doesn't update these marketplaces. Claude Desktop syncs them as described in [Roll out marketplace updates](#roll-out-marketplace-updates), so a marketplace that you pinned stays at your pin.
* **What an update brings**: the new version's hooks and MCP servers run, at the latest, when the user's next Code session starts. Claude Code also installs missing plugins that the new version depends on. When a marketplace stops listing a plugin, and that marketplace tells Claude Code to remove plugins that the marketplace no longer lists, Claude Code uninstalls the plugin and deletes the plugin's saved options and data folder.
* **Network**: Claude Code fetches each marketplace from the marketplace's own host, with the user's Git credentials. A marketplace can name another host for a plugin's files, and Claude Code then fetches the files from that host. Claude Code fetches Anthropic's official marketplace from `downloads.claude.ai`, or from GitHub if that request fails, and reads Anthropic's list of plugins from `api.anthropic.com`. Claude Code makes these requests outside the sandbox, so [`coworkEgressAllowedHosts`](https://claude.com/docs/third-party/claude-desktop/configuration#coworkegressallowedhosts) doesn't limit them.
* **Sessions where Claude Code doesn't run these updates**: Cowork sessions, Chat conversations, local Code sessions when `inferenceGatewayAuthScheme` is `x-api-key`, Code sessions on an SSH host or in WSL, and Code sessions that [your organization's launcher](https://claude.com/docs/third-party/claude-desktop/code.md#start-code-sessions-through-a-corporate-launcher) starts, when the launcher passes on the environment variables that it receives. A plugin that a local Code session updated can still reach an SSH host, because Claude Desktop copies the device's enabled plugins to the host when an SSH session starts.

To stop these updates, set one of the following keys. Each key also has another effect:

* **[`disableAutoUpdates`](https://claude.com/docs/third-party/claude-desktop/configuration#disableautoupdates) set to `true`** also stops Claude Desktop's own updates.
* **[`disableNonessentialTelemetry`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialtelemetry) set to `true`** also stops product analytics and Claude Code's other nonessential requests to Anthropic. With a bootstrap server, this key is `true` by default. With the Enterprise Admin Console, turn on the **Block nonessential telemetry** switch on the **Telemetry & updates** page.
* **[`userPluginMarketplacesEnabled`](#controlling-user-extensions) set to `false`** also hides every marketplace that your organization didn't provision, and the app stops loading plugins from those marketplaces.

To stop these updates without those effects, set `DISABLE_AUTOUPDATER` to `1` in the `env` block of [Claude Code's managed settings](https://code.claude.com/docs/en/settings#settings-files). Where a user also runs Claude Code in a terminal on the device, this setting stops Claude Code's own updates and plugin updates in the terminal too. In the same managed settings, set `parentSettingsBehavior` to `"merge"`, because otherwise Claude Code [ignores the policy that Claude Desktop supplies](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings).

If your organization uses the Enterprise Admin Console and lets developers sign in from Claude Code, these managed settings make Claude Code in the terminal and in VS Code ignore your console settings on the device. In that case, use one of the three keys in the list above instead, or follow [Keep managed settings beside the console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#keep-managed-settings-beside-the-console).

The [Restricted and Locked down profiles](https://claude.com/docs/third-party/claude-desktop/configuration.md#recommended-security-profiles) each set at least one of these keys. A key stops the updates in Code sessions that start after the key reaches the device, and a Code session that started earlier can still update plugins. After you remove a key, the updates start again at the next launch of Claude Desktop. Claude Code's [`FORCE_AUTOUPDATE_PLUGINS`](https://code.claude.com/docs/en/env-vars) variable turns the updates on despite these keys and `DISABLE_AUTOUPDATER`. The variable also turns the updates on in every kind of Code session named under **Sessions where Claude Code doesn't run these updates**. A user can set the variable in their own Claude Code settings.

## Controlling user extensions

Admins can restrict or disable each user-extension surface independently via managed configuration:

| Key | Default | Effect when `false` |
| - | - | - |
| `isLocalDevMcpEnabled` | `true` | Users cannot add their own local MCP servers in Settings. Unless [Claude Code's own managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) take precedence over the app's restrictions, local MCP servers bundled in marketplace plugins or in plugins users add themselves don't start. |
| `isDesktopExtensionEnabled` | `false` | Installed desktop extensions (`.mcpb`) don't load. An MCP server that a plugin bundles as a `.mcpb` file can still start. To keep such a server from starting, see [`isLocalDevMcpEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#islocaldevmcpenabled) and [`allowedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmcpservers). |
| `isDesktopExtensionSignatureRequired` | `false` | (When `true`) Claude Desktop refuses to install an unsigned desktop extension (`.mcpb`). It doesn't check whether a `.mcpb` file that a plugin bundles is signed. |
| `skillCreationEnabled` | `true` | Users cannot create or upload skills in the app. Claude does not offer to create or update skills in conversations. |
| `userPluginMarketplacesEnabled` | `true` | Users cannot add plugin marketplaces of their own, and the add-marketplace options are hidden. Marketplaces your organization did not [provision](#plugin-marketplaces-admin) are hidden too, and the app neither installs nor loads their plugins. In Code sessions, plugins kept in `.claude/skills` folders don't load either, so their hooks and MCP servers don't run, and the `/plugin-authoring` command is off. Plain skills in those folders still load. The organization plugins directory, plugins users uploaded, and marketplaces you provision with `allowedPluginMarketplaces` are unaffected. Before Claude Desktop 6.28899.2, plugins in `.claude/skills` folders could load. |
| `userPluginUploadsEnabled` | `true` | Users cannot upload plugin files or create plugins with Claude; every in-app option for adding a plugin of their own is hidden. Plugins from your marketplaces and the organization plugins directory are unaffected. |

Setting `isLocalDevMcpEnabled` to `false` and leaving `isDesktopExtensionEnabled` at `false` restricts MCP servers to these:

* **Your servers**: the servers in `managedMcpServers`, and the servers of plugins in the [organization plugins directory](#organization-plugins-admin), local servers included
* **Remote servers that other installed plugins bundle**, whether the plugins come from your marketplaces or from users. To limit plugin-bundled servers to ones you name, set [`allowedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmcpservers) to a list of URL patterns. An empty list admits no plugin-bundled server
* **In Code sessions, remote servers that users define in Claude Code's own configuration**. For the keys that stop them, see [Applied as managed policy](https://claude.com/docs/third-party/claude-desktop/code.md#applied-as-managed-policy)

Skills that are already on a device keep working after you set [`skillCreationEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skillcreationenabled) to `false`, and uploaded plugins stay in place after you set `userPluginUploadsEnabled` to `false`. See the [Locked down profile](https://claude.com/docs/third-party/claude-desktop/configuration.md#recommended-security-profiles) for a complete example.

[`userPluginMarketplacesEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#userpluginmarketplacesenabled) set to `false` also hides marketplaces that Claude Code registered from a terminal on the same device. By default, Claude Code registers [Anthropic's official marketplace](https://code.claude.com/docs/en/plugins/anthropic-marketplaces) this way, so [provision](#plugin-marketplaces-admin) that marketplace if users need it. Plugins already installed from a hidden marketplace stay on the device, but they don't appear or load in the app until you remove the key or set it back to `true`.

`userPluginMarketplacesEnabled` doesn't govern Claude Code in a terminal. To limit the marketplaces Claude Code can use in a terminal, set [marketplace restrictions in its managed settings](https://code.claude.com/docs/en/plugins/org#restrict-what-users-can-install). If you deploy Claude Code managed settings to the device, restrict marketplaces there too, because in Code sessions those settings can take precedence over the app's restrictions.

## Skill scanning

> [!NOTE]
>
> Skill scanning is off until an administrator [turns it on](#turn-on-skill-scanning).

Skill scanning checks the [skills](https://claude.com/docs/skills/overview.md) that users create or upload in the app. It looks for signs that a skill is malicious, such as hidden code execution, credential exposure, or data exfiltration. With scanning on, a scan starts each time a user creates, uploads, or edits a skill in the app. The user can't use the skill until the scan finishes, and the app blocks a skill that fails the scan.

Claude Desktop doesn't scan plugins, or the skills inside them. To stop users from adding their own plugins, see [Controlling user extensions](#controlling-user-extensions).

Before you turn on scanning, check how it affects skills:

* **Refused skills**: Claude Desktop doesn't save a skill that is too large for a scan or that contains files a scan can't read. See [Size and file type limits for skills](#size-and-file-type-limits-for-skills).
* **Changed files**: when a skill passes a scan or gets a caution, Claude Desktop changes some characters in its files, and a skill that depends on those characters can stop working. See [Changes to skill files after a scan](#changes-to-skill-files-after-a-scan).

### Turn on skill scanning

In the Enterprise Admin Console:

1. In **Organization settings**, go to the **Capabilities** page under **Desktop 3P**.
2. Under **General restrictions**, turn on the **Scan user-created skills** switch.
3. Click **Save changes**.

The console shows the **Scan user-created skills** switch only while **Allow user-created skills** is on.

A [group's permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) has the same switch, and its setting overrides the organization's setting for that group.

You can also turn on scanning in these ways:

* Set [`skillScanningEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#skillscanningenabled) to `true` in the [MDM profile](https://claude.com/docs/third-party/claude-desktop/mdm.md) or the [bootstrap response](https://claude.com/docs/third-party/claude-desktop/bootstrap.md). A device that the console or a bootstrap server manages [ignores](https://claude.com/docs/third-party/claude-desktop/admin-console.md#which-settings-apply-on-a-device-with-a-managed-profile) the MDM profile's value for this setting.
* Turn on the same switch under **Capabilities** in the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), then click **Apply Changes**. The change takes effect after the app relaunches.

Changes from the console, a bootstrap server, or MDM take effect at the app's next [configuration check](https://claude.com/docs/third-party/claude-desktop/admin-console.md#configuration-updates), and users don't have to relaunch the app.

### How a scan works

The app sends the text of the skill's files to a Claude model on your organization's own inference provider, using the same credential that the user's sessions use.

How well a scan detects a malicious skill depends on the model that runs it. A scan runs on one model from your organization's [model list](https://claude.com/docs/third-party/claude-desktop/models.md#model-list-and-default-model). Claude Desktop chooses the model as follows:

* **Order of preference**: Claude Desktop prefers an Opus model, then a Sonnet model, then a Haiku model, but only among the models it can recognize. If Claude Desktop recognizes none of your models, it still runs the scan on another model from the list.
* **Recognized models**: Claude Desktop recognizes a model when the model ID contains "opus", "sonnet", or "haiku". It also recognizes a model when you set `anthropicFamilyTier` to `opus`, `sonnet`, or `haiku` on that model in [`inferenceModels`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencemodels). If your model IDs are gateway routing aliases, Claude Desktop may not recognize them, so set `anthropicFamilyTier` on the model that should run scans. `anthropicFamilyTier` also makes that model [stand in for its tier](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemodels) in Cowork and Code sessions.
* **Larger skills**: when a skill has a text file over 100 KB, or has more than 400 KB of text in total, Claude Desktop runs the scan on Claude Opus 5.5. If your model list doesn't have Claude Opus 5.5, Claude Desktop runs the scan on Claude Sonnet 5.5. See [Size and file type limits for skills](#size-and-file-type-limits-for-skills).

Your organization pays its inference provider for scans. A scan's tokens count toward the user's [token limit](https://claude.com/docs/third-party/claude-desktop/configuration.md#inferencemaxtokensperwindow).

A scan ends in one of these results:

* **Pass**: the user can use the skill.
* **Caution**: the scan found something that could be unsafe but couldn't confirm that the skill is unsafe. The user can use the skill.
* **Blocked**: the skill failed the scan, and the user can't use it. The user can correct the skill and upload it again, which starts a new scan.
* **Not reviewed**: the scan didn't produce a result, and the user can't use the skill. This happens, for example, when the provider returns an error or the user is over their token limit. Once the cause is fixed, the user can click **Retry** on the skill's page.

Neither a user nor an administrator can approve a blocked skill. Turning scanning off doesn't unblock it. But while scanning is off, a user who edits a **Blocked** or **Not reviewed** skill, or uploads it again, can use it, because the app no longer scans it.

The Enterprise Admin Console doesn't show scan results. To collect them, set [`otlpEndpoint`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint). Claude Desktop then sends scan records to your own [OpenTelemetry collector](https://claude.com/docs/third-party/claude-desktop/telemetry.md#sending-telemetry-to-your-own-collector) as log records whose body is `custom3p_skill_scan_completed`. It sends no scan records while [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) is `off`. A scan record identifies the user and includes the skill's name, the result, and the model's summary of the skill when there is one. The summary can quote the skill, and Claude Desktop sends it even when [content capture](https://claude.com/docs/third-party/claude-desktop/telemetry.md#content-capture) is off. To keep the summary out of your backend, drop the `scan_summary` attribute in the collector.

### Size and file type limits for skills

While skill scanning is on, Claude Desktop doesn't save a skill that contains any of these:

* More text than your organization's size limits allow
* A file that isn't UTF-8 text, such as a Word, Excel, or PowerPoint file
* A compiled program or an archive, such as an `.exe`, `.jar`, or `.tar` file
* A version-control, build, or dependency folder, such as `.git`, `dist`, `node_modules`, or `.venv`

Claude Desktop sets the size limits from your organization's [model list](https://claude.com/docs/third-party/claude-desktop/models.md#model-list-and-default-model):

| Your model list | Largest text file | All text in the skill |
| - | - | - |
| Has Claude Opus 5.5 or Claude Sonnet 5.5 | 1 MB (1,000,000 bytes) | 1 MB (1,000,000 bytes) |
| Has neither model | 100 KB (100,000 bytes) | 400 KB (400,000 bytes) |

Some entries for these two models don't allow the 1 MB limits, such as a gateway routing alias without `behavesAs`. See [Models that allow larger skills](#models-that-allow-larger-skills). Before Claude Desktop 18.35363.0, the limits are 100 KB and 400 KB for every model list.

Each file in a skill also uses a small part of the limit for all text, so one file can't fill the whole 1 MB. A scan [skips some files](#what-skill-scanning-doesn%E2%80%99t-cover), such as PNG and JPEG images and PDFs, so these limits don't apply to them.

The app tells the user why it didn't save the skill. For a skill that is too large, the message gives the limit that the skill is over. Claude Desktop doesn't start a scan, so the attempt uses no scan tokens and produces no [scan record](#how-a-scan-works). To stay within the limits, a user can shorten a large file, split one skill into two, or leave out files that the skill doesn't need when it runs, such as tests. Where the 100 KB limit applies, a user can also split a large file.

#### Models that allow larger skills

To allow skills of up to 1 MB, add Claude Opus 5.5 or Claude Sonnet 5.5 to your model list. An entry allows the 1 MB limits when its model ID is one that providers use for these models, such as `claude-opus-5-5` or `us.anthropic.claude-sonnet-5-5`.

Any other model ID, such as the gateway routing alias `acme-claude-opus-5-5` or an Amazon Bedrock application inference profile ARN, doesn't allow the 1 MB limits on its own. If the ID routes to Claude Opus 5.5 or Claude Sonnet 5.5, set `behavesAs` to `claude-opus-5-5` or `claude-sonnet-5-5` on the `inferenceModels` entry for that ID. `behavesAs` also changes [how sessions on that ID behave](https://claude.com/docs/third-party/claude-desktop/models.md#map-an-unrecognized-model-id-to-a-claude-model). `anthropicFamilyTier` doesn't change the size limits.

To check which limits apply on a device that has scanning on, go to **Help > Troubleshooting > Generate Diagnostic Report**, click **Export to file**, and open `skills.txt` in the saved `.zip` file. The line that starts with `Scan size limits in force:` gives both limits in bytes. The same line names the models that scan larger skills, or says why the 100 KB and 400 KB limits apply.

#### Cost and context window for larger skills

A skill over the 100 KB or 400 KB limit costs more to scan and can need a larger context window from your inference provider:

* **Cost**: each save starts a new scan, and one scan of a 1 MB skill can use several hundred thousand input tokens.
* **Context window**: a 1 MB skill can be longer than 200K tokens, so its scan relies on the model's 1M-token context window. If your provider or your gateway rejects requests of that length, the scan fails and the skill shows **Not reviewed**. **Retry** fails in the same way. If the save was an edit, the user can't use the earlier version either, because the save replaced it.

#### Keep the smaller size limits

To keep the 100 KB and 400 KB limits, for example because your provider rejects requests over 200K tokens, set `supports1m` to `false` on each Claude Opus 5.5 and Claude Sonnet 5.5 entry in [`inferenceModels`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencemodels). An entry that leaves `supports1m` unset still allows the 1 MB limits. Use your own model IDs in place of the IDs in this example:

```json theme={null}
{
  "inferenceModels": [
    { "name": "claude-opus-5-5", "supports1m": false },
    { "name": "claude-sonnet-5-5", "supports1m": false }
  ]
}
```

Claude Desktop then refuses a larger skill when the user saves it, and [`skills.txt`](#models-that-allow-larger-skills) shows the 100 KB and 400 KB limits. Users' sessions and the model picker behave as if the entry didn't set `supports1m`.

When [model discovery](https://claude.com/docs/third-party/claude-desktop/models.md#model-list-and-default-model) fills the model list, `inferenceModels` has no entries to change. List every model that you offer in `inferenceModels`, and set `supports1m` to `false` on these two models. With a gateway, you can instead have the gateway return `supports_1m: false` for these two models in its [model list](https://claude.com/docs/third-party/claude-desktop/gateway.md#models).

### Changes to skill files after a scan

When a skill gets a **Pass** or **Caution** result, Claude Desktop changes some characters in the skill's text files. The app doesn't tell the user or the administrator about the changes, and it doesn't keep a copy of the original files. Turning on scanning doesn't change the skills that users already saved. Claude Desktop scans such a skill the next time the user saves it, and its files can change then.

The model that runs a scan doesn't see some characters, but a program that runs the file acts on every character. Claude Desktop removes or replaces these characters before it sends the text to the model, and then saves the same text. For the limits of these changes, see [What skill scanning doesn't cover](#what-skill-scanning-doesn%E2%80%99t-cover).

Claude Desktop makes these changes, and a few similar ones, to a text file:

| In the user's file | In the saved file |
| - | - |
| Windows line endings | Unix line endings, including in `.bat` and `.cmd` files |
| A carriage return on its own | Removed, which joins the lines |
| Single and double curly quotes | Similar-looking characters (U+02BB, U+02BC, U+201F, and U+02EE) that shells, Python, JavaScript, JSON, and YAML don't treat as quotation marks |
| Other kinds of space, such as a no-break space or a thin space | Plain spaces |
| A raw escape character, most other control characters, and icon-font characters (U+E000 to U+F8FF) | Removed |
| Invisible characters, such as a zero-width space, a soft hyphen, or a byte-order mark | Removed, unless the character before or after is non-ASCII, as in emoji and in scripts such as Persian and Hindi |

In PowerShell files, such as `.ps1` files, curly quotes become straight quotes and a carriage return on its own becomes a line feed. A PowerShell file that contains non-ASCII characters can also gain a byte-order mark and a line break at its start.

Claude Desktop doesn't change file names, and it doesn't change the [files that a scan skips](#what-skill-scanning-doesn%E2%80%99t-cover).

A skill that depends on the original characters can stop working after the scan, as in these examples:

* **Windows batch files**: `cmd.exe` can fail to find a `goto` or `call` label in a file that has Unix line endings.
* **Signed or hashed files**: a changed PowerShell script doesn't match its signature, and a changed file doesn't match a stored hash.
* **Mentions of the skill's own files**: if a file name contains a changed character, as in `What’s New.md`, a mention of the file in `SKILL.md` changes but the name doesn't, so the two don't match.

You can't exempt a skill from these changes, and turning scanning off doesn't restore the original files. While scanning is off, a user can upload their own copy of the skill again, and Claude Desktop saves it unchanged.

To give users a skill that depends on these characters, deliver it as an organization plugin, through a [plugin marketplace](#plugin-marketplaces-admin) or the [system-wide directory](#organization-plugins-admin). Claude Desktop doesn't scan plugins or change their files, so review the skill's files yourself first.

### What skill scanning doesn't cover

Besides plugins, the app doesn't scan these:

* Skills that users saved before you turned on scanning. The app scans such a skill the next time the user saves it.
* Changes that someone makes directly to a skill's files on disk.
* Files inside a skill that the scan skips because of their file names, for example PNG and JPEG images, PDFs, and dependency lock files such as `package-lock.json`. The scan doesn't look at what is in these files, so it doesn't read a script that is saved as `logo.png`.
* Skills that aren't saved in the app at all, for example [Claude Code skills](https://code.claude.com/docs/en/skills) in `.claude/skills` folders on the device. A [Code session](https://claude.com/docs/third-party/claude-desktop/code.md) in Claude Desktop loads those skills too.

After [these changes to a skill's files](#changes-to-skill-files-after-a-scan), a program can still read a file differently from the model. For example, Windows PowerShell 5.1 and `cmd.exe` can interpret non-ASCII characters according to the device's code page.

A pass means that the scan found no sign that the skill is malicious. It isn't a guarantee that the skill is safe.
