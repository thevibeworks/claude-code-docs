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

# Add managed MCP servers

> Deploy remote or local MCP servers to Claude Desktop on 3P, and authenticate with OAuth, a headers helper, or a TLS client certificate.

A managed MCP server is a remote (HTTP or SSE) or local (stdio) connector that you deploy to users' devices. It appears in each user's connector list automatically, and users can't remove it.

> [!NOTE]
>
> For the Microsoft 365, web search, and GitHub servers that ship inside the app, see [Built-in connectors](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md).

## Add a server

**1. Create the entry**

Add the server where you manage your configuration:

* **Enterprise Admin Console**: in **Organization settings**, go to the **Connectors** page under **Desktop 3P**. Under **Managed MCP servers**, click **Add > Blank**.
* **[In-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md)**: go to **Connectors** and click **Add server**
* **MDM or a bootstrap server**: add an entry to the [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) key, as in this example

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
    "headersHelper": "/opt/corp/bin/corp-sso-token",
    "headersHelperTtlSec": 900
  }
]
```

The `headersHelper` path in this example is for macOS and Linux. [Short-lived credentials with a headers helper](#short-lived-credentials-with-a-headers-helper) says where to install a helper or a local server's program, and how to write the path for Windows devices.

**2. Set up authentication**

If the server requires authentication, use [OAuth sign-in](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md), a [headers helper](#short-lived-credentials-with-a-headers-helper), or a [TLS client certificate](#tls-client-certificates).

**3. Set tool permissions**

Optionally, set each tool to `allow`, `ask`, or `blocked` in the entry's [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#tool-permissions-for-managed-mcp-servers).

In Claude Desktop 19.28495.1 or later, **Test this connection** in the in-app configuration window groups a remote server's tools as **Read-only tools**, **Write/delete tools**, and **Other tools**, as the server marks them. Choosing **allow**, **ask**, or **blocked** beside a group writes a `toolPolicy` row for each tool that the server lists at that time.

**4. Test and deploy**

In the in-app configuration window, click **Test this connection** to see the server's tools or the error that it returns. After you save or deploy the configuration, check that the server connects under **Plugins > Your plugins > Show all** in Claude Desktop.

![In-app configuration window showing a managed MCP server named sentry, with fields for name, tool policy, headers, headers helper script, Streamable HTTP transport, and URL.](https://mintcdn.com/claude-ai/JnLDSb03Rtghdgpj/images/third-party/config-window-managed-mcp.png?fit=max\&auto=format\&n=JnLDSb03Rtghdgpj\&q=85\&s=294cce4e42a951fc5479c36676c3b3b5)

A managed MCP server in the Connectors section of the in-app configuration window.

## Supported MCP servers

You can deploy any MCP server that users' devices can reach over HTTPS, whether it's public or internal. That includes the connectors in the [Claude connector directory](https://claude.com/connectors) that aren't labeled "Made by Anthropic".

Connectors with that label are hosted on Anthropic infrastructure. Apart from [Microsoft 365](https://claude.com/docs/third-party/claude-desktop/connectors-m365-remote.md), they're available only in standard Claude Desktop.

## Short-lived credentials with a headers helper

To send a token in a request header, use a helper script rather than the entry's `headers`, which are for values that aren't secret. Set these keys on the server's entry:

| Key | Default | What it does |
| - | - | - |
| `headersHelper` | None | Executable that prints the request headers as a flat JSON object to stdout. |
| `headersHelperArgs` | None | List of arguments passed to the helper, one argument per item, in order. Arguments are visible in the app log and to other processes on the device, so don't put secrets in them. An app version that doesn't read this key runs the helper with no arguments. |
| `headersHelperTtlSec` | 300 | Seconds the returned headers stay valid. |
| `headersHelperRefreshBufferSec` | 60 | Seconds before expiry that the helper re-runs. Set it above the helper's typical runtime. |

Install the helper on every device in a folder that only administrators can change, because Claude Desktop runs the helper under each user's operating-system account. Do the same for any script that `headersHelperArgs` names. On Windows, use a folder under `C:\Program Files`, and write the full path with its drive letter, not a variable such as `%ProgramFiles%`.

When one configuration serves Windows devices and macOS or Linux devices, put the Windows path in `headersHelper` and the other paths under `platformOverrides`, where `darwin` means macOS. In JSON, double each backslash in a Windows path:

```json theme={null}
{
  "name": "ticketing",
  "transport": "http",
  "url": "https://tickets.example.corp/mcp",
  "headersHelper": "C:\\Program Files\\Corp\\corp-sso-token.exe",
  "platformOverrides": {
    "darwin": { "headersHelper": "/opt/corp/bin/corp-sso-token" },
    "linux": { "headersHelper": "/opt/corp/bin/corp-sso-token" }
  }
}
```

The [`managedMcpServers` schema](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) lists the settings that `platformOverrides` accepts. Follow these rules when you use `platformOverrides`:

* **Whole values**: each value under `platformOverrides` replaces the entry's whole value on that operating system, so write a list such as `args` in full
* **Earlier versions**: a Claude Desktop version from before `platformOverrides` uses the entry's own values on every device, so update macOS and Linux devices before you move their paths. The [configuration changelog](https://claude.com/docs/third-party/claude-desktop/configuration-changelog.md) records when `platformOverrides` became available.
* **Local (`stdio`) entries**: put the Windows values of `command`, `envHelper`, and `args` in the entry and the other systems' values under `platformOverrides`. Install each file that `command`, `envHelper`, and `args` name, and any script that `envHelperArgs` names, in a folder that only administrators can change.

The headers helper follows the [`inferenceCredentialHelper`](https://claude.com/docs/third-party/claude-desktop/credential-helper) execution model, with these differences: a 30-second time limit, no `CLAUDE_HELPER_CONTEXT`, and no prompting for input. The helper applies only to servers provisioned through managed configuration and never replaces the `Authorization` header on `oauth` entries.

Claude Desktop also re-runs the helper when the server answers HTTP 401 or 403, and retries the request once if the headers changed. If the helper fails on an open connection, Claude Desktop keeps the current headers. If the helper fails while the server is connecting, Claude Desktop shows the server as needing authentication.

## TLS client certificates

When a remote server in `managedMcpServers` requires a TLS client certificate (mutual TLS), Claude Desktop presents the first matching certificate from the operating system's certificate store.

Have the server reject the TLS handshake or answer HTTP 403 when no certificate is presented. If the server accepts the connection without a certificate, tool calls reach the server without one. **Test this connection** can pass either way, so also check that the server connects under **Plugins > Your plugins > Show all**.

* **Refused connections in the server's log**: Claude Desktop first connects without a certificate each time. It connects again with the certificate if the server rejects the TLS handshake, resets the connection, or answers with HTTP 400, 403, 495, or 496. After any other answer, such as HTTP 401, Claude Desktop doesn't present the certificate.
* **Endpoints that get no certificate**: Claude Desktop presents no certificate to a server that only a plugin declares, or to an authorization server on another host. For either endpoint, put a gateway or reverse proxy that asks for no client certificate in front of it. Authenticate the connection to a plugin's server with headers or OAuth.

## Exchange files with managed servers

In Claude Desktop 19.28495.1 or later, Claude can exchange files with your `http` servers that support it.

* **Uploads**: set [`mcpFileUploadsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpfileuploadsenabled) to `true` to let Claude send files from the session's folders, and in a task also files that the user attached
* **Downloads**: set [`mcpFileDownloadsEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpfiledownloadsenabled) to `true` to let Claude save the files that these servers return

Set these keys in your managed configuration, outside any server's entry. Each key covers all the `http` entries in `managedMcpServers`. Both keys are off by default, and neither works in Code sessions on an SSH host or in WSL.

If a server keeps its files at an `https` address on another host, add that host by its full name to your [egress allowlist](https://claude.com/docs/third-party/claude-desktop/web-tools.md#set-the-egress-allowlist). Claude's shell commands and Web Fetch can then reach that host too.

In Claude Desktop 19.56994.0 or later, these rules apply to the files:

* **Approval**: Claude asks the user once before Claude sends the first file to a server, and once before Claude saves the first file from that server, even in **Auto mode** and bypass permissions mode. After the user approves, the tool's policy and the permission mode decide whether Claude asks before a call.
* **Duration of an approval**: an approval lasts until the user disconnects the server, or you remove the server's entry or change its `url`. With [`mcpPersistentAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcppersistentalwaysallowenabled) set to `false`, an approval lasts only for the session.
* **Scheduled tasks**: when a scheduled task runs on its own, Claude sends files to a server only if the user has approved that before, and the same goes for saving files from it. [`mcpScheduledTaskApprovalLifetimeDays`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpscheduledtaskapprovallifetimedays) decides which approvals count:
  * **Not set**: any approval for that server that still lasts. With `mcpPersistentAlwaysAllowEnabled` set to `false`, none lasts, so a scheduled task exchanges no files
  * **`1` or more**: only an approval that the user gave in a run of that same task, for that many days, even where `mcpPersistentAlwaysAllowEnabled` is `false`. The key isn't limited to files: in scheduled tasks, users can then also save approvals [for other connector tools and for deleting files in a folder](https://claude.com/docs/third-party/claude-desktop/configuration.md#tool-approvals-on-scheduled-tasks)
  * **`0`**: none, so a scheduled task exchanges no files
* **File size**: each file that Claude sends can be up to 499 MB, and each file that Claude saves can be up to 500 MB
* **Refused hosts**: if Claude Desktop refuses a file's host, `main.log` in the [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) names that host

Before you update, tell users whose scheduled tasks exchange files with a server. After the update, such a task exchanges no files until its user approves, and sending and saving each need their own approval. What the user does depends on `mcpScheduledTaskApprovalLifetimeDays`:

* **Not set**: the user asks Claude, in a task or Code session, to exchange a file with that server, and approves
* **`1` or more**: the user starts a run of the scheduled task themselves and approves in that run, and does so again once that many days have passed

If you set `mcpPersistentAlwaysAllowEnabled` to `false` or `mcpScheduledTaskApprovalLifetimeDays` to `0`, decide whether these tasks should go on exchanging files. If they should, and you accept the other approvals that `mcpScheduledTaskApprovalLifetimeDays` lets users save, set that key to `1` or more.

Before that release, Claude asks no separate question about files. In those versions, the files of one call can total up to 100 MB to send and 25 MB to save.

## Background jobs in Code sessions

In Claude Desktop 19.28495.1 or later, in a Code session, a tool of a remote server that Claude Desktop connects can run as a background job: Claude ends its turn, and starts a new turn by itself when the job ends.

To turn these jobs off, set `CLAUDE_CODE_DISABLE_MCP_TASKS` to `1` under `env` in Claude Code [managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings). If these are the device's first Claude Code managed settings, also set `parentSettingsBehavior` to `"merge"` in them, or Claude Code ignores the policy that Claude Desktop supplies.

## MCP Apps

Some connectors return [MCP Apps](https://claude.com/docs/connectors/building/mcp-apps/getting-started.md), interactive widgets that Claude Desktop renders in place of a plain-text tool result. Each widget loads in a sandboxed iframe on `*.claudemcpcontent.com`.

To show widgets, leave [`disableNonessentialServices`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialservices) unset or `false`, and allow the widget hosts listed in [Firewall rules](https://claude.com/docs/third-party/claude-desktop/firewall.md) at your perimeter firewall. Setting the key to `true` blocks `*.claudemcpcontent.com`, so the conversation shows an error in place of the widget.

### MCP Apps in Code sessions

In a Code session on the device or in WSL, an MCP server that Claude Code connects itself can also return an MCP App. Claude Desktop shows that widget in a frame that the app serves itself, not on `*.claudemcpcontent.com`. The widget can't call tools. Requires Claude Desktop 19.9903.0 or later.

* **Network access**: the widget can load only from public websites that it names and that [`allowedEgressHosts`](https://claude.com/docs/third-party/claude-desktop/web-tools#how-the-egress-allowlist-applies-in-code-sessions) allows, so a widget that needs any other host can stay blank.
* **With `allowedEgressHosts` unset**: the widget loads from no website where [the unset key turns on the sandbox](https://claude.com/docs/third-party/claude-desktop/web-tools.md#unset-allowlist-in-code-sessions). On a device with only the local configuration file, the widget loads from every public website that it names.
* **With `disableNonessentialServices` set to `true`**: the conversation shows the plain tool result
* **Availability**: Code sessions on an SSH host don't show these widgets. In an organization managed from the [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md), Claude Desktop doesn't show them if the organization is [HIPAA-ready](https://support.claude.com/en/articles/13296973-hipaa-ready-enterprise-plans).

### MCP Apps from user-added local servers

The widget of a local MCP server that the user added in Claude Desktop, under **Settings > Developer** or as an extension, can call tools. In a Code session on the device or in WSL, that widget can call its own server's tools with no approval prompt, even a tool that the user turned off or set to **Blocked** for Claude.

Claude Desktop refuses the widget's call to a tool that your organization's settings block or set to `ask`, for example a tool that you list in [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools) as `mcp__<server>__<tool>`. Before Claude Desktop 19.28495.1, Claude Desktop also refuses the call to a tool that the user turned off or set to **Blocked**.

## Troubleshoot a managed server

> [!NOTE]
>
> For OAuth errors, see [Troubleshoot sign-in](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in.md#troubleshoot-sign-in).

* **The server is missing, and the app reports a configuration error**: check that the entry has a `transport`, which every entry other than a built-in server needs. Claude Desktop doesn't read `type`, the field name that a plugin's `.mcp.json` file uses.
* **The connection test reports that redirects are not followed**: put the server's final address in `url`, including any trailing slash. Claude Desktop doesn't follow HTTP redirects from a managed server, or from its authorization server on metadata and token requests.
* **A user's local server shows "Replaced by organization’s server"**: the user's server has the same or a similar name as your server, so Claude Desktop doesn't start the user's server. To use both, the user renames their server in the file that **Edit config** opens.
