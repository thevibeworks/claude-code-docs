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

# Manage remote MCP servers in plugins

> Set up sign-in and tool permissions for the remote MCP servers that plugins bring to Claude Desktop on 3P, and limit or replace those servers.

A plugin can declare remote MCP servers in its `.mcp.json` file, and Claude Desktop shows each one as a connector. For a plugin from one of your [marketplaces](https://claude.com/docs/third-party/claude-desktop/plugin-marketplaces.md), or a plugin that a user added, Claude can use these servers in the tasks, chats, and Code sessions that load the plugin.

> [!NOTE]
>
> To declare a server for a plugin in the `org-plugins/` directory, see [MCP servers in a directory plugin](https://claude.com/docs/third-party/claude-desktop/organization-plugins.md#mcp-servers-in-a-directory-plugin).

## Add a server to a plugin

1. Add the server to the plugin's `.mcp.json`, in [Claude Code's format](https://code.claude.com/docs/en/mcp#authenticate-with-remote-mcp-servers). The entry needs no `oauth` field, even if the server requires sign-in. Claude Code skips a server whose entry says `"oauth": true`.
2. In your terminal, run [`claude plugin validate <plugin-folder>`](https://code.claude.com/docs/en/plugins/cli-reference#plugin-validate) on the plugin's own folder.
3. Test the server in Claude Desktop too. The app runs its own version of Claude Code, which can skip an entry that your terminal's version accepts. A skipped server still shows as a connector, but Claude can't use it.

## Sign in to a plugin server

If a server requires OAuth, each user signs in once for **Code** and once for the rest of Claude Desktop. In both places, the user goes to **Plugins**, selects the plugin, and finds the server's row under **Connectors**:

* **Outside Code**: the user clicks the row's button, such as **Check status**, and then clicks **Connect**. The sign-in covers tasks, chats, and scheduled tasks in the Claude tab on that device, and works where Code is turned off. A scheduled task's run asks for approval of the server's tools as it does for other MCP tools that have no `toolPolicy` entry, as described under [Tool approvals on scheduled tasks](https://claude.com/docs/third-party/claude-desktop/configuration.md#tool-approvals-on-scheduled-tasks).
* **In Code**: the user clicks **Connect**, which is available only while a local Code session that loads the plugin is running. The sign-in covers local Code sessions.

To end a sign-in made outside **Code**, the user opens the server's page in the same way and clicks **Disconnect**. Claude Desktop removes the sign-in from the device and revokes it at the authorization server, if that server supports revocation.

On Windows and Linux, sign-ins to plugin servers are stored in a file that isn't encrypted. See [Credentials](https://claude.com/docs/third-party/claude-desktop/data-storage.md#credentials).

### Requirements for plugin server sign-in outside Code

A sign-in outside **Code** has these main requirements. If a server can't meet them, [replace it with a managed server](#replace-a-plugin-server-with-a-managed-mcp-server).

* **Device**: leave [`disableDeepLinkRegistration`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledeeplinkregistration) unset or `false`, and let users' browsers open `claude://` links
* **Server entry**: leave `oauth.clientId` and `headersHelper` out of `.mcp.json`, and use no `${…}` placeholder in `url` or `headers`
* **Authorization server**: it must support dynamic client registration and accept the redirect URI `claude://claude.ai/mcp-auth-callback/sdk`

If the authorization server restricts client names, allow `Claude Code (plugin:<plugin-name>:<server-name>)`, with the names from `plugin.json` and `.mcp.json`. Each user's first sign-in on a device registers a client, and so does a sign-in after **Disconnect**. Check any limit on registrations, such as an hourly limit per network address.

## Set tool permissions for a plugin server

Set permissions in either key, with the server's name exactly as `.mcp.json` declares it:

* **[`orgPluginSettings`](https://claude.com/docs/third-party/claude-desktop/configuration#orgpluginsettings)**: add the server by name
* **[`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers)**: add an entry with `"transport": "policy-only"`, the server's `name`, and a `toolPolicy`. This entry connects to nothing, and Claude Desktop then ignores `orgPluginSettings` for that server.

`"ask"` and `"blocked"` apply to every plugin's server of that name. A regular `managedMcpServers` entry that matches a plugin's server by URL or name can set them too.

For a plugin from a marketplace, `"allow"` removes the approval prompt only when all of these are true:

* The marketplace is in [`allowedPluginMarketplaces`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmarketplaces).
* The session is in the Claude tab. That includes a scheduled run, with nobody at the computer.
* The session is in **Manual**. In **Auto**, the safety classifier still reviews each call.
* No `"ask"` or `"blocked"` value covers the tool. On these servers, a wildcard `"ask"` or `"blocked"` outranks an exact `"allow"`.
* The device's own Claude Code managed settings don't replace your [plugin server lists](#limit-plugin-servers-and-end-sign-ins).

> [!WARNING]
>
> An `"allow"` matches the server's name, not its address, so it covers a server of that name in every plugin from your marketplaces. To limit the addresses that plugin servers can use, set [`allowedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmcpservers).

### Approvals that users keep for a plugin server

In the Claude tab, a user can click **Allow for all tasks** for a remote server's tool in any plugin, including one that you didn't provide. Claude then uses the tool without asking in later sessions and conversations that are in **Manual**. In **Auto**, the safety classifier still reviews each call.

The approval is saved on the device, and covers that tool of that plugin's server at that address. Users remove their approvals under **Plugins**, on the plugin's page.

Your settings take precedence:

* **`"ask"` or `"blocked"` on the tool**: Claude doesn't use the approval.
* **[`mcpPersistentAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcppersistentalwaysallowenabled) set to `false`**: the prompt doesn't offer **Allow for all tasks**, and Claude doesn't use saved approvals.
* **[`mcpWriteToolsAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpwritetoolsalwaysallowenabled) set to `false`**: for a tool that the server doesn't mark as read-only, the prompt doesn't offer **Allow for all tasks**, and Claude doesn't use saved approvals. Scheduled runs still use them.
* **[`mcpScheduledTaskApprovalLifetimeDays`](https://claude.com/docs/third-party/claude-desktop/configuration#mcpscheduledtaskapprovallifetimedays) set to any value**: scheduled runs don't use these approvals. While the key is unset, an approval also covers scheduled runs with nobody at the computer, and the prompt says so.

Your settings don't delete saved approvals. Claude uses each saved approval again once you lift the setting. After you change a tool's policy or the plugin server lists from the Enterprise Admin Console or a bootstrap server, users can see the prompt again until the app restarts, even for a tool set to `"allow"`.

## Limit plugin servers and end sign-ins

To choose which plugin servers sessions connect to, set [`allowedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#allowedpluginmcpservers) or [`deniedPluginMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#deniedpluginmcpservers). Users can't sign in to a server that these lists keep out.

* **OAuth hosts aren't checked**: both lists match the server's own `url`. They don't check the hosts that sign-in, registration, and token requests go to. The server's OAuth metadata or the plugin's `.mcp.json` file can point those requests at other hosts.
* **Blocking doesn't revoke**: after you block a server or remove its plugin, new sessions don't connect to it. Sign-ins that users already made stay on their devices and aren't revoked. To end them, revoke them at the server's authorization server.

## Replace a plugin server with a managed MCP server

If a [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers) entry has the same `url` or the same name as a plugin's remote server, Claude Desktop uses your entry in place of the plugin server. Give the entry a `transport`, the plugin server's `url`, and one of these:

* **[`oauth`](https://claude.com/docs/third-party/claude-desktop/mcp-sign-in)**: each user opens **Plugins**, clicks **Add** next to your entry's name under **From your organization**, and signs in once for tasks, chats, and Code sessions
* **[`headersHelper`](https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers#short-lived-credentials-with-a-headers-helper)**: use this field, rather than the plugin's `.mcp.json`, for a server that takes its token from a script

## Troubleshoot a plugin server

Find the message that the user sees. If it asks you to "add the connector for your organization" or "set it up as a managed connector", you can [replace the plugin server](#replace-a-plugin-server-with-a-managed-mcp-server).

| Message | What to check |
| - | - |
| "Claude can't access `<server-name>`." | Check that the user has [signed in](#sign-in-to-a-plugin-server) |
| "Open a Code session that loads this connector, then try again" | Start a local Code session that loads the plugin |
| "Claude can't sign you in to `<server-name>` through this plugin." | Check that `disableDeepLinkRegistration` isn't `true`, that `claude://` links open Claude Desktop, and that the entry is [valid](#add-a-server-to-a-plugin) and has no `oauth.clientId` |
| "This connector is provided by a plugin, and you can't sign in to it here." ("cannot" before Claude Desktop 19.28495.1) | The entry uses a placeholder or `headersHelper`. If Claude can't use the server, [replace it](#replace-a-plugin-server-with-a-managed-mcp-server). |
| "Claude couldn't sign you in to `<server-name>` through this plugin." | Check that the authorization server has a registration endpoint and accepts the [redirect URI](#requirements-for-plugin-server-sign-in-outside-code) |
| "Your organization’s policy may not allow `<server-name>` to run." | Check that your [plugin server lists](#limit-plugin-servers-and-end-sign-ins) allow the server, and that the entry is [valid](#add-a-server-to-a-plugin) |
| "Disabled by your organization" or "Your organization’s policy doesn’t allow `<server-name>` to run." | Check whether `allowedPluginMcpServers` is an empty list |
| "Sign-in for `<server-name>` timed out." | Check for a [blocked `claude://` link](#sign-in-times-out) |

### Sign-in times out

A sign-in times out when the `claude://` link doesn't reach Claude Desktop within five minutes. Check for causes such as these:

* **The browser doesn't open the link**: a browser policy blocks `claude://` links, or the user doesn't let the browser open Claude Desktop. In Microsoft Edge, for example, a `URLBlocklist` entry such as `claude://*` blocks the link, and an `AutoLaunchProtocolsFromOrigins` entry with the protocol `claude` and the authorization server's origin opens it without asking the user.
* **The authorization server's consent page blocks the link**: the authorization server, or a proxy in front of it, sends a `Content-Security-Policy` header whose `form-action` directive doesn't allow `claude:`. The browser can block the link without showing an error.
