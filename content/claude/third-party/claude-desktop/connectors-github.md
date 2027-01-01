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

# Connect to GitHub

> Give Claude access to your organization's GitHub repositories, issues, and pull requests, either through GitHub's hosted MCP server or a server built into the desktop app.

When Claude Desktop is deployed on third-party inference, Claude can work with your organization's GitHub data (repositories, issues, pull requests, and more) through GitHub's open-source [github-mcp-server](https://github.com/github/github-mcp-server). With either the [remote connector](#remote-connector) or the [local connector](#local-connector), the device talks to GitHub; no GitHub data or tokens pass through Anthropic's infrastructure.

What Claude reads becomes part of the conversation, which goes to your inference provider. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider).

## Choose a connector

Both connectors expose the same family of GitHub tools; they differ in where the server runs and how users authenticate.

| | Remote connector | Local connector |
| - | - | - |
| Where the server runs | GitHub's infrastructure | On the user's device, bundled in the app |
| Authentication | A personal access token you issue and distribute | OAuth device flow or, in Claude Desktop 20.10192.0 or later, the user's GitHub CLI sign-in; no tokens to issue or distribute |
| Credential handling | Token delivered through a headers helper script | User signs in; the token is acquired and stored encrypted on the device. With the GitHub CLI sign-in, GitHub CLI keeps the token. |
| GitHub Enterprise Server | Not available; github.com only | Supported; set `host` |
| Tool surface controls | Per-tool [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) | `toolsets`, `readOnly`, and per-tool [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) |

## Remote connector

GitHub hosts a copy of github-mcp-server on its own infrastructure. Claude Desktop on 3P connects to it as a standard remote [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) entry, authenticated with a GitHub personal access token: the device connects to GitHub's endpoint, and the token travels only in the request headers from the user's device.

```json theme={null}
{
  "name": "GitHub",
  "url": "https://api.githubcopilot.com/mcp/",
  "transport": "http",
  "headersHelper": "/opt/org/bin/github-token"
}
```

Have the `headersHelper` executable print `{"Authorization": "Bearer GITHUB_PAT"}` to stdout, with the token in place of `GITHUB_PAT`. For where to install the helper and how to write its path on Windows, see [Short-lived credentials with a headers helper](https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers.md#short-lived-credentials-with-a-headers-helper).

Use the helper to fetch a per-user fine-grained token from your secrets manager. If users share one token, every session acts as that one identity. Don't put the token in the entry's `headers` object, which is for values that aren't secret. To avoid issuing tokens, use the [local connector](#local-connector).

Check the endpoint URL, the supported authentication methods, and the token scopes your tools need against [GitHub's github-mcp-server documentation](https://github.com/github/github-mcp-server), which is the source of truth for the hosted server.

## Local connector

Claude Desktop includes a built-in copy of github-mcp-server and runs it as a local process when a `managedMcpServers` entry sets `server` to `github`. The server calls github.com, your GitHub Enterprise Cloud tenant on `ghe.com`, or your GitHub Enterprise Server instance, from the device. Behind a proxy, the server's calls go through the proxy that the app resolves for the host that serves the GitHub API. See [What is and is not routed](https://claude.com/docs/third-party/claude-desktop/network-proxy.md#what-is-and-is-not-routed).

### Set up the local connector

**1. Register a GitHub OAuth app**

In Claude Desktop 20.10192.0 or later, you can skip this step and leave `clientId` out of the entry. Users then connect with [their GitHub CLI sign-in](#sign-in-with-github-cli). Update your devices first, because an earlier version doesn't load an entry without `clientId`. Register an app in these cases:

* **You want to limit the token's access**: without an app, Claude gets all the access that the user's GitHub CLI sign-in has, within the entry's `toolsets`, `readOnly`, and `toolPolicy`
* **You want to approve or audit Claude's access separately in GitHub**: without an app, GitHub sees Claude's requests as requests from GitHub CLI
* **Your GitHub Enterprise Server address has a port**: GitHub CLI can't sign in there

In your GitHub organization, open **Settings → Developer settings → OAuth Apps → New OAuth App** and register an app for Claude Desktop:

1. Set **Application name** and **Homepage URL** to values your users will recognize on the authorization screen.
2. Enter any valid URL as the **Authorization callback URL**. The device flow does not use a redirect, but GitHub requires the field.
3. After registering, select **Enable Device Flow** on the app's settings page and save. Sign-in fails without it.
4. Note the app's **Client ID**. Do not create a client secret; the device flow does not use one, and Claude Desktop never asks for it.

A GitHub App works in place of an OAuth app: put its client ID in the entry's `clientId` field. Its permissions come from the app registration itself (the entry's `scope` field is ignored), and it must be installed where users need access.

**2. Add the managed entry**

In the Claude Desktop [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), open **Connectors**, select **Add server**, and choose **GitHub** under **Built-in servers**. Enter the client ID from step 1, if you registered an app, select **Test this connection** to verify that the bundled server starts and lists its tools, and select **Save Changes**.

If you manage configuration through JSON or a plist directly, add an entry to [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) with the `server` field set to `github`:

```json theme={null}
{
  "name": "GitHub",
  "server": "github",
  "clientId": "OAUTH_APP_CLIENT_ID_FROM_STEP_1"
}
```

| Field | Required | Description |
| - | - | - |
| `name` | Yes | Unique display name, shown to users in connector settings. |
| `server` | Yes | Must be `github`. |
| `clientId` | No | The client ID of the OAuth app (or GitHub App) from step 1. Required before Claude Desktop 20.10192.0. |
| `host` | No | Base URL of your GitHub Enterprise Server instance, for example `https://github.example.com`, or of your GitHub Enterprise Cloud tenant on `ghe.com`, for example `https://<tenant>.ghe.com`. Leave unset for github.com. HTTPS is required. An address with a port requires `clientId`. |
| `scope` | No | Space-separated OAuth scopes to request at sign-in, for example `repo read:org`. Defaults to `repo read:org read:user`. Ignored for GitHub Apps. Requires `clientId`. |
| `toolsets` | No | Comma-separated [github-mcp-server toolsets](https://github.com/github/github-mcp-server) to enable, for example `context,repos,issues,pull_requests`. Defaults to the bundled server's default toolsets. |
| `readOnly` | No | `true` starts the server with read tools only; write tools are not registered at all. |
| `toolPolicy` | No | Per-tool approval locks, the same as for any managed server. See [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers). |

In the in-app configuration window, the GitHub form offers the client ID, GitHub Enterprise Server URL, toolsets, and read-only fields; set `scope` through exported JSON or your device-management tool if you need a non-default scope set.

**3. Allow the required network hosts**

The server and the sign-in flow call GitHub from the device, so in addition to the [base egress hosts](https://claude.com/docs/third-party/claude-desktop/firewall.md), devices need outbound HTTPS access to:

| Host | Purpose |
| - | - |
| `github.com` | OAuth device-flow sign-in |
| `api.github.com` | GitHub API calls |

GitHub Enterprise Server deployments need access to the instance's own host instead. For a GitHub Enterprise Cloud tenant on `ghe.com`, devices need `<tenant>.ghe.com` and `api.<tenant>.ghe.com` instead. No egress to any Anthropic host is needed for GitHub data.

### How users sign in

If the entry has a `clientId`, Claude Desktop shows a short code the first time that a user opens the GitHub connector, and opens GitHub's device-authorization page in the system browser. The user enters the code, reviews the requested access, and approves it. The resulting token is stored encrypted on the device and reused until it is revoked or you change the entry's `name`, `host`, `clientId`, or `scope`; **Disconnect** in connector settings deletes it. If GitHub issues your app tokens that expire, Claude Desktop renews the token without a new sign-in.

#### Sign in with GitHub CLI

In Claude Desktop 20.10192.0 or later, users sign in with [GitHub CLI](https://cli.github.com/) (`gh`) if the entry has no `clientId`:

1. On the device, the user runs `gh auth login`. For a GitHub Enterprise Server instance or a tenant on `ghe.com`, the user adds `--hostname` and the host's name.
2. The user connects the GitHub connector in Claude Desktop.
3. Claude Desktop asks **Connect with your GitHub CLI sign-in?** and names the GitHub account. The user clicks **Connect**.

Claude Desktop saves the user's answer and the name of the account, and reads the token from GitHub CLI each time the connector starts. If GitHub CLI is later signed in to another account, the user connects again. After `gh auth logout`, a running connector keeps its access until the user clicks **Disconnect** or quits Claude Desktop.

### Control what Claude can do

These fields of the entry limit what Claude can do through the local connector, from the broadest to the most specific:

* **`readOnly`** removes every write tool from the server. Claude never sees them.
* **`toolsets`** selects which github-mcp-server tool groups are registered, so you can expose repositories and pull requests without, for example, the Actions tools.
* **`toolPolicy`** locks the [approval state per tool](#approvals-for-github-write-tools).

With a client ID, the default `repo` OAuth scope grants read and write access to repositories the user can reach, so pair a broad scope with `readOnly` or a restrictive `toolPolicy` rather than relying on the scope alone to keep sessions read-only. A narrower `scope` list, or a GitHub App with minimal permissions, limits what the token itself can do.

### Files from a repository in a project

In Claude Desktop 20.12914.0 or later, users can add files from a GitHub repository to a project, unless you set [`projectCoordinatorEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#projectcoordinatorenabled) to `true`. With the user's sign-in to this connector, Claude Desktop copies the files to the project's folder on the device. The user gets newer versions with **Sync now**. If the user's account can no longer open the repository, the user disconnects GitHub, or you block `get_file_contents`, Claude Desktop removes the copies the next time that the user opens the project's page or Claude works in the project. Copies that somebody edited stay. All copies also stay while the user's GitHub sign-in has expired or is revoked, while GitHub can't be reached, and while your GitHub IP allow list refuses the device, even if the user has lost access to the repository. Deleting the project deletes the copies.

To turn this off, set `get_file_contents` to `"blocked"` in the entry's `toolPolicy`, which also keeps Claude from reading files in repositories.

### Approvals for GitHub write tools

To decide when Claude asks before it calls one of the local connector's write tools, set `toolPolicy` in the entry:

* **No policy**: Claude asks the user before each call to a write tool outside Auto mode, and the prompt can offer [an approval for the rest of the task](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md#approvals-for-built-in-tools).
* **An `allow` for a narrower wildcard, such as `"issue_*"`**: the rule covers no write tool, so Claude goes on asking
* **An `allow` for `"*"`**: the rule doesn't cover seven irreversible tools: `merge_pull_request`, `push_files`, `create_or_update_file`, `delete_file`, `actions_run_trigger`, `pull_request_review_write`, and `delete_repository`. The user can still approve one of them for the rest of a task, unless you set the tool to `ask`.
* **An `allow` by exact name**: in Claude Desktop 19.28495.1 or later, an `allow` that names one of the seven exactly takes effect, by [the same rules as for the Microsoft 365 send tools](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#approvals-for-send-tools). Such an `allow` that you set earlier takes effect when a device updates, so to have Claude ask before every call, set the tool to `ask` before devices update.

In Claude Desktop 19.39161.1 or later, a task in Auto mode can call write tools without a prompt, including the irreversible ones. To keep the prompt, follow [Write tools in Auto mode](https://claude.com/docs/third-party/claude-desktop/built-in-connectors.md#write-tools-in-auto-mode) before devices update.
