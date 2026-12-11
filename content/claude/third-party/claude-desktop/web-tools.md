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

# Web search and web fetch

> How Claude Desktop on 3P reaches the internet, which providers support search, and how to control or disable web access

Claude Desktop includes two built-in tools for reaching the web:

* **Web Search** runs a search-engine query and returns ranked results.
* **Web Fetch** retrieves the contents of a specific URL.

In Claude Desktop on third-party (3P), both are subject to your configuration: search depends on your inference provider, and fetch depends on the egress allowlist you set, or on your own MCP server if you route Web Fetch through it.

## Web Search

Web Search is a **server-side tool** executed by your inference provider, not by the desktop app. Availability depends on which provider you've configured:

| Provider | Web Search |
| - | - |
| Google Cloud's Agent Platform | Available |
| Microsoft Foundry | Available on both [hosting options](https://platform.claude.com/docs/en/build-with-claude/claude-in-microsoft-foundry#hosting-options) |
| Amazon Bedrock | Not available natively; use the [built-in web search](#built-in-web-search) below |
| Anthropic API | Available |
| Gateway | Available if your gateway implements Anthropic's `web_search` server tool, passes it through to a provider that does, or runs the search itself; see [Gateway-side search](#gateway-side-search) |

On any provider you can configure the [built-in web search](#built-in-web-search) to choose the search backend yourself. Once it is configured, the app stops offering provider-side search and routes the model's search calls to the built-in server. If you want no web search at all, add `"WebSearch"` to [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools) instead. That entry also blocks the built-in web search tool, so do not combine the two.

The [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway) passes the `web_search` tool through to its upstream provider, so Web Search works in Claude Desktop behind that gateway when the upstream is Google Cloud's Agent Platform, Microsoft Foundry, or the Anthropic API. The exception is a gateway policy that holds settings under [`code`](https://code.claude.com/docs/en/claude-apps-gateway-config#apply-code-settings-in-the-code-tab), which turns Web Search off in Cowork, Chat, and Code. Claude Desktop can't see which upstream the gateway routes to, so if the gateway routes any model to Amazon Bedrock, configure the [built-in web search](#built-in-web-search), which replaces provider-side search on every route. To turn web search off instead, add `"WebSearch"` to `disabledBuiltinTools` in the gateway's [Claude Desktop overlay](https://code.claude.com/docs/en/claude-apps-gateway-config#claude-desktop-overlay).

Provider-side search needs no additional firewall rules beyond the inference endpoint itself.

> [!NOTE]
>
> `coworkEgressAllowedHosts` governs client-side egress (Web Fetch and in-sandbox shell network activity). Provider-side Web Search executes at your inference provider, so the allowlist does not apply to it. The built-in `websearch` server under [Web search options](#web-search-options) runs in the desktop app itself, outside the sandbox, and `coworkEgressAllowedHosts` does not apply to it either. Its search provider's host (`api.search.brave.com`, `api.tavily.com`, `api.exa.ai`, or the host of your `customUrl`) does need to be reachable through your perimeter firewall and proxy, and the **Egress** section of the in-app configuration window lists that host. To let the agent fetch pages it finds via search, add the relevant hosts to `coworkEgressAllowedHosts` or set it to `["*"]`.

### Web search options

| Option | Best for | Where you configure it | Search backend |
| - | - | - | - |
| [Provider-native](#provider-native-search) | Google Cloud's Agent Platform, Microsoft Foundry | Your cloud provider's console | The provider's |
| [Built-in](#built-in-web-search) | Amazon Bedrock or a custom gateway; or any provider when you want to choose the search backend | `managedMcpServers` | Brave, Tavily, Exa, or your own server |
| [Gateway-side](#gateway-side-search) | A custom gateway you already run | Your gateway's configuration | Whatever your gateway is wired to |
| [Remote search MCP](#remote-search-mcp) | A search MCP you already run, or Amazon Bedrock AgentCore | `managedMcpServers` | Whatever that MCP exposes |

#### Provider-native search

Google Cloud's Agent Platform grounding and Microsoft Foundry both execute search inside the model call. There's nothing to configure in Claude Desktop. Any setup happens on the cloud provider's side.

#### Built-in web search

Add the bundled `websearch` server to [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers). Search runs in the desktop app itself, so it works on every inference provider, including Amazon Bedrock.

You can add it from the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md): under **Connectors**, add a **Web search** server, choose the search provider, and supply the vendor key as a header or through a headers helper script.

![Web search server card in the in-app configuration window with fields for name, tool policy, headers, and headers helper script, and a search provider menu offering brave, tavily, exa, and custom.](https://mintcdn.com/claude-ai/iVbkJluVpijKTo5a/images/third-party/config-window-web-search.png?fit=max\&auto=format\&n=iVbkJluVpijKTo5a\&q=85\&s=19cf4844972d9fd47addec8690db09c8)

The Web search server in the Connectors section of the in-app configuration window, with the search provider menu open.

In the exported configuration, set `provider` to a hosted search vendor (`brave`, `tavily`, or `exa`), which needs the least setup, or to `custom` with `customUrl` set to the address of a search server that you run.

Hosted vendor:

```json theme={null}
{
  "managedMcpServers": [
    {
      "name": "Web search",
      "server": "websearch",
      "provider": "tavily",
      "headersHelper": "/opt/org/bin/tavily-headers",
      "toolPolicy": { "web_search": "allow" }
    }
  ]
}
```

> [!NOTE]
>
> A hosted-vendor key configured in `headers` or returned by `headersHelper` is the same key on every device, and a local user can extract it. Use a key from a vendor account or team that you keep for Claude Desktop alone, so that the exposure is limited to billing abuse on that key. For regulated environments, set spend caps and rotate the key on a schedule, or have `headersHelper` fetch a per-user key: Tavily and Exa support per-user or per-team keys; see their key-management docs.

Your own server:

```json theme={null}
{
  "managedMcpServers": [
    {
      "name": "Web search",
      "server": "websearch",
      "provider": "custom",
      "customUrl": "https://search.internal.example.com/v1/search",
      "headersHelper": "/opt/org/bin/search-headers",
      "toolPolicy": { "web_search": "allow" }
    }
  ]
}
```

In Cowork sessions and Chat conversations, Claude runs each search without an approval prompt, so the entry needs no `toolPolicy` for that. To have Claude Desktop ask the user before every search, in Auto mode too, set `web_search` to `"ask"` in the entry's `toolPolicy`, or `WebSearch` to `"ask"` in [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy). Do so if your users must read each query before the query leaves the device.

Outside Auto mode, Claude Desktop also asks in these cases, unless the entry's `toolPolicy` sets `web_search` to `"allow"`:

* **Standing approvals are off**: [`mcpPersistentAlwaysAllowEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#mcppersistentalwaysallowenabled) is `false`. The user can then allow searches for the rest of the task
* **The user chose to be asked**: the user set the tool to **Needs approval** on the **Permissions** tab of the server's page, under **Plugins > Your plugins > Show all**

Before Claude Desktop 19.9903.0, users are prompted to approve each search unless the entry's `toolPolicy` sets `web_search` to `"allow"`. For Code sessions, see [Tool permissions for managed MCP servers](https://claude.com/docs/third-party/claude-desktop/configuration.md#tool-permissions-for-managed-mcp-servers).

`headersHelper` is an executable that prints the auth header as a JSON object to stdout; it follows the same execution model as [`inferenceCredentialHelper`](https://claude.com/docs/third-party/claude-desktop/credential-helper) (exit 0, stdout read as JSON), but the output here is a flat header map, not the `{token, headers}` shape `inferenceCredentialHelper` uses.

| Provider | Header your script should output |
| - | - |
| `brave` | `{"X-Subscription-Token": "<key>"}` |
| `tavily` | `{"Authorization": "Bearer <key>"}` |
| `exa` | `{"x-api-key": "<key>"}` |
| `custom` | Whatever your search server expects |

You can use a static `headers` object instead if you don't need a secrets manager.

With `provider: "custom"`, Claude Desktop sends each search as an HTTP `POST` to `customUrl` exactly as written (nothing is substituted into the URL), with `Content-Type: application/json`, any headers from `headers` and `headersHelper`, and the body `{"q": "<search terms>"}`. Your server must answer within 15 seconds with a 2xx status and a JSON body of the form `{"results": [{"title": "...", "url": "...", "snippet": "..."}]}`. Results without a `url` are dropped, at most 10 are used, and each `snippet` is truncated to 600 characters.

#### Gateway-side search

If your inference gateway can execute search itself, the search key stays server-side and never reaches end-user devices.

For LiteLLM proxy server, enable [`websearch_interception`](https://docs.litellm.ai/docs/tutorials/claude_code_websearch) in `callbacks` and configure a search backend in the proxy. The gateway intercepts the model's `web_search_20250305` request, runs the search, and returns results to Claude Desktop.

If your gateway translates between API formats (for example, Anthropic to OpenAI chat completions), note that `web_search_20250305` is an Anthropic server tool with no chat-completions equivalent. The translation layer needs to handle it explicitly: run the search when the model requests it and emit `server_tool_use` and `web_search_tool_result` blocks in the response. Ask your account team for a reference implementation.

#### Remote search MCP

Connect a search MCP server as a remote `managedMcpServers` entry: either one you host, or Amazon Bedrock AgentCore Gateway with the Web Search target enabled (configure AgentCore for JWT authentication through your identity provider). Whether this stays inside your boundary depends on where the server is hosted; AgentCore is available in commercial AWS regions.

#### Data handling

Search queries go to whichever backend you configure. In every option, the query is also visible to your inference provider as part of the conversation, because the model emits the search call. For Amazon Bedrock, Anthropic does not receive search queries in any of these options. For provider-side search on Google Cloud's Agent Platform, see [Google's web search page](https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/partner-models/claude/web-search). For Microsoft Foundry, the Anthropic API, or a gateway, the query is part of the conversation content covered under [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider). To keep the search backend itself inside your network, use `provider: "custom"` (or a self-hosted MCP) pointed at a search index that runs inside your boundary.

For audit, each search the model runs is recorded in the Cowork or Code session telemetry sent to your [OTLP collector](https://claude.com/docs/third-party/claude-desktop/telemetry.md#sending-telemetry-to-your-own-collector) as a `tool_result` event, whichever option you choose (a `WebSearch` event for provider-side or gateway-side search, an MCP tool event for the built-in or a remote search server). Add `toolDetails` to [`otlpContentCapture`](https://claude.com/docs/third-party/claude-desktop/telemetry#content-capture) to include the tool input, which carries the query text (long values are truncated). The built-in `websearch` server also emits a `builtin_websearch_call` event on the desktop application's own stream with the search provider, query length, result count, duration, and status, never the query text. The app exports that event only when [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) is `info` or `debug`, not at the default `error` level.

## Web Fetch

In Cowork and Chat, Web Fetch runs in the Claude Desktop main process on the user's device. The model supplies only the target URL; it cannot set headers, a request body, or credentials. Each request carries the app's own browser-style `User-Agent` header, which includes `Claude/<app version>`. The app checks every fetch, including redirect targets, against `coworkEgressAllowedHosts` before it sends the request. For Code sessions, see [How the egress allowlist applies in Code sessions](#how-the-egress-allowlist-applies-in-code-sessions). If you [route Web Fetch through your own MCP server](#route-web-fetch-through-your-own-mcp-server), that server makes the requests instead, and `coworkEgressAllowedHosts` doesn't limit them.

Unless you route Web Fetch through your own MCP server, Cowork and Chat refuse every fetch while the key is unset or empty. To permit fetches:

| Goal | Set `coworkEgressAllowedHosts` to |
| - | - |
| Allow specific domains | `["docs.example.com", "*.example.corp"]` |
| Allow all hosts (no sandbox filtering) | `["*"]` |
| Block all fetches, in Code sessions too | `[]` and add `"WebFetch"` to `disabledBuiltinTools`. If you route Web Fetch through your own MCP server, also [stop that server's fetches](#route-web-fetch-through-your-own-mcp-server). |

Wildcards match one or more leading subdomain labels (`*.example.com` matches `a.example.com` and `a.b.example.com`, but not `example.com`). A listed host that many organizations share, such as a cloud provider's API endpoint, is reachable from the agent's shell with any account's credentials. A command can then send data to an account outside your organization.

> [!NOTE]
>
> Your perimeter firewall is a separate, outer layer from `coworkEgressAllowedHosts`, so a host allowed by this key still won't be reachable if your corporate network blocks it. See [Telemetry and egress](https://claude.com/docs/third-party/claude-desktop/telemetry.md#required-egress-paths) for the distinction.

The same allowlist governs other in-sandbox network activity (for example, `curl` or `pip install` from the agent's shell), not just the Web Fetch tool. A command-line tool that a [plugin](https://claude.com/docs/third-party/claude-desktop/extensions.md#controlling-user-extensions) adds to the Cowork sandbox can also reach the hosts its plugin declares, whatever the list holds. The list doesn't limit the Cowork virtual machine's [own update checks](https://claude.com/docs/third-party/claude-desktop/telemetry.md#updates-inside-the-cowork-virtual-machine) either. Claude Desktop's own connections for inference, sign-in, model discovery, telemetry export, and MCP servers aren't checked against it and need no entry.

If a shell command or a Claude Code [HTTP hook](https://code.claude.com/docs/en/hooks#http-hook-fields) calls your gateway, inference provider, OTLP collector, or `api.anthropic.com`, add that host to `coworkEgressAllowedHosts`. Earlier versions of Claude Desktop added some of these hosts automatically, so when you update, add the hosts that the agent calls.

In [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions, Claude Code's Web Fetch tool also asks `api.anthropic.com` whether each domain is on Anthropic's blocklist before fetching, and refuses the fetch if that lookup cannot complete. If your devices cannot reach `api.anthropic.com`, or you do not want fetched hostnames sent there, set [`skipWebFetchPreflight`](https://claude.com/docs/third-party/claude-desktop/configuration#skipwebfetchpreflight) to `true`. The key requires Claude Desktop 1.37937.0 or later. Cowork sessions do not perform this lookup.

### Route Web Fetch through your own MCP server

To have your own server fetch every page that Web Fetch reads for Claude, add `replacesBuiltinTools` to that server's remote or local entry in [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers), with the fetch tool's name as the server lists it. For example, `"replacesBuiltinTools": { "WebFetch": "fetch_page" }`. Your tool receives the page's `https` address in an argument named `url` and returns the page as text.

Claude and users still see Web Fetch in Chat, Cowork, and Code sessions. Older versions of Claude Desktop either ignore the key or turn Web Fetch off.

* **What limits a fetch**: your server decides which hosts it reaches, including private addresses and redirect targets. `coworkEgressAllowedHosts` and the sandbox don't limit these fetches, even while the list is unset or empty.
* **What still applies**: a `WebFetch` entry in [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy), each [user's setting for Web Fetch](#user-settings-for-web-tools), and Claude Code permission rules and hooks for `WebFetch`. Claude Code runs no hook under your tool's name. In the server entry's `toolPolicy`, `"ask"` for your tool makes Web Fetch ask, and `"blocked"` turns Web Fetch off. If a deny or ask rule names a site, such as `WebFetch(domain:example.com)`, every fetch fails unless your tool returns the page's final address as `destination_url` in its structured content.
* **Also add `"WebFetch"` to `disabledBuiltinTools`**: sessions that use your tool keep Web Fetch despite this entry. The entry removes Web Fetch where Claude would otherwise fetch pages directly, which covers versions that ignore the key, Claude Code in the terminal when it [follows your console settings](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#console-settings-that-claude-code-follows), and users whose [permission policy](https://claude.com/docs/third-party/claude-desktop/admin-console.md#per-group-permission-policies) leaves the server out. A permission policy that sets its own `disabledBuiltinTools` must list `"WebFetch"` too.
* **When Web Fetch stops**: Web Fetch is off while more than one entry has `replacesBuiltinTools`, while the value can't be read, and for a user while the server's connector is switched off in that user's app. A fetch fails while the server isn't connected. In each case, Web Fetch doesn't request the page directly.
* **To turn Web Fetch off**: list `"WebFetch"` in `disabledBuiltinTools`, and remove the server's entry or set your tool to `"blocked"`. If you remove only `replacesBuiltinTools`, Claude can still call your tool like any other MCP tool.

### How the egress allowlist applies in Code sessions

In [Code](https://claude.com/docs/third-party/claude-desktop/code.md) sessions, `coworkEgressAllowedHosts` reaches Claude Code's own Web Fetch tool and shell sandbox as managed settings, unless [Claude Code managed settings that you deploy separately](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings) take precedence:

* **Web Fetch**: each host you list becomes a Claude Code `WebFetch` allow rule. The key doesn't block a fetch to another host. In Auto mode, which new Code sessions start in by default, and in bypass permissions mode, Claude Code doesn't ask the user before that fetch. For the other modes, see [WebFetch tool behavior](https://code.claude.com/docs/en/tools-reference#webfetch-tool-behavior).
* **Web Fetch controls**: to require approval for every fetch that Claude makes, set `WebFetch` to `"ask"` in [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy), which also applies in Cowork and Chat. To remove the tool, see [Disabling web tools](#disabling-web-tools).
* **Shell commands**: commands that run in [Claude Code's sandbox](https://claude.com/docs/third-party/claude-desktop/code.md#applied-as-managed-policy) reach only the hosts you list, and no host while the list is empty. For a key that isn't set, see [Unset allowlist in Code sessions](#unset-allowlist-in-code-sessions). On Windows, and on Linux without Claude Code's sandbox dependencies, shell commands run unsandboxed and can reach any host your network allows. To keep Code off such devices, see [Disabling Code](https://claude.com/docs/third-party/claude-desktop/code.md#disabling-code). For SSH hosts, see [Refuse sessions on a host without a working sandbox](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#refuse-sessions-on-a-host-without-a-working-sandbox) and [Sandbox status on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-remote-sessions.md#sandbox-status-on-the-remote-host).
* **Hooks, local MCP servers, and mods**: [hooks that run a command](https://code.claude.com/docs/en/hooks#hook-handler-fields), local (stdio) MCP servers, and [Claude Code mods](https://claude.com/docs/third-party/claude-desktop/code.md#claude-code-mods) run outside Claude Code's sandbox and can reach any host your network allows. To limit which of them run, see the warning under [Applied as managed policy](https://claude.com/docs/third-party/claude-desktop/code.md#applied-as-managed-policy).
* **Preview pane**: Claude Desktop applies the list itself, also while the [built-in browser](https://claude.com/docs/third-party/claude-desktop/browser.md) is off. A page that a user previews in Code, such as one from a local development server, loads content only from the device and from the hosts you list. To let such pages load scripts, fonts, or data from another host, add it to the list, which also opens that host to the agent's shell. An unset list, or one that contains `*`, limits nothing there. Before Claude Desktop 6.6395.0, the list applied to previewed pages only while the built-in browser was on.
* **MCP Apps**: Claude Desktop applies the list itself to a widget that one of the session's own MCP servers returns. The widget loads only from the public websites that it names and that you list. For a key that isn't set, see [Unset allowlist in Code sessions](#unset-allowlist-in-code-sessions). See also the note under [Supported MCP servers](https://claude.com/docs/third-party/claude-desktop/extensions.md#supported-mcp-servers).
* **Pull request status**: Claude Desktop itself reads the status of a Code session's pull requests, GitLab merge requests, and Gerrit changes. It reads a Gerrit change on a `googlesource.com` host without a sign-in, and only if the list allows the change's review host, `<name>-review.googlesource.com`. For a key that isn't set, see [Unset allowlist in Code sessions](#unset-allowlist-in-code-sessions). The list doesn't limit the reads from GitHub and GitLab, which use the user's own `gh` and `glab` sign-ins. To stop the GitLab and Gerrit reads, set [`disableNonessentialServices`](https://claude.com/docs/third-party/claude-desktop/configuration#disablenonessentialservices) to `true`.

#### Unset allowlist in Code sessions

The [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md) shows `coworkEgressAllowedHosts` as **Allowed egress hosts**, an unset key as **Not set**, and an empty list (`[]`) as **None, except plugins’ hosts**. Before Claude Desktop 19.9903.0, the window shows an empty list as **Allow none**. Where [Claude Code's sandbox](https://claude.com/docs/third-party/claude-desktop/code.md#applied-as-managed-policy) doesn't run, such as a Code session on Windows, shell commands run unsandboxed and can reach any host your network allows, whatever the key holds. To keep Code off those devices, see [Disabling Code](https://claude.com/docs/third-party/claude-desktop/code.md#disabling-code).

When you deliver configuration through the Enterprise Admin Console, a bootstrap server, or a [managed source](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#where-claude-desktop-reads-configuration-on-a-device) such as an MDM profile, an unset key turns on Claude Code's sandbox. Where the sandbox runs, shell commands in it reach no host, and the **Local sandbox** and **Strict sandbox mode** toggles under **Settings > Code** are on and locked. To let shell commands reach a host, add it to `coworkEgressAllowedHosts` in your configuration.

> [!WARNING]
>
> On a device whose only configuration is the local configuration file, including a file that you copy to the device with a script, an unset key doesn't turn on the sandbox by itself. Unless [`blockReadsOutsideWorkingDirectories`](https://claude.com/docs/third-party/claude-desktop/configuration#blockreadsoutsideworkingdirectories) is `true`, Claude Desktop doesn't limit the hosts that shell commands in Code sessions reach. Enrolling the device in MDM doesn't change that. What counts is a [managed source](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#where-claude-desktop-reads-configuration-on-a-device) for Claude Desktop itself.
>
> To turn the sandbox on with no host allowed, set `coworkEgressAllowedHosts` to `[]` in the file. The device's user can edit the file, so to keep the user from changing the setting, deliver the configuration from a managed source.

For what a list of hosts does, see [How the egress allowlist applies in Code sessions](#how-the-egress-allowlist-applies-in-code-sessions). To change the list, open the in-app configuration window, go to **Capabilities**, edit **Allowed egress hosts**, click **Apply Changes**, and then click **Save & Restart**. Removing the last host leaves **None, except plugins’ hosts** selected, which allows no host. The label's exception is a command-line tool that a plugin adds to the Cowork sandbox: as [Web Fetch](#web-fetch) says, the tool can still reach the hosts that its plugin declares. To unset the key again, select **Not set** once the list is empty.

## Disabling web tools

To remove web tools entirely, add them to `disabledBuiltinTools`:

```json theme={null}
["WebSearch", "WebFetch"]
```

`"WebFetch"` doesn't remove Web Fetch while you [route Web Fetch through your own MCP server](#route-web-fetch-through-your-own-mcp-server).

To remove a web tool from one part of the app and keep it in the other, write the entry as an object with `surfaces`. `"claude"` stands for Cowork sessions and Chat conversations, and `"code"` stands for Code sessions. This list removes Web Search from Cowork and Chat and keeps it in Code:

```json theme={null}
[{ "tool": "WebSearch", "surfaces": ["claude"] }, "mcp__none__none"]
```

* **Which tools**: only `WebSearch` and `WebFetch` take `surfaces`. An object that names another tool removes that tool everywhere, and the app reports a configuration warning. So does an object whose `surfaces` holds neither `"claude"` nor `"code"`. While you [route Web Fetch through your own MCP server](#route-web-fetch-through-your-own-mcp-server), an object for `WebFetch` changes nothing, and Web Fetch stays on in every part of the app
* **Earlier versions**: an object requires Claude Desktop 19.9903.0 or later. An earlier version skips the object, so the tool stays on in every part of the app. Add objects after your devices run that release
* **Keep one plain name in the list**: if every entry is an object, an earlier version turns off every built-in tool. `mcp__none__none` matches no tool, so it changes nothing else
* **Without JSON**: in the [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md), the row for `WebSearch` or `WebFetch` under **Disabled built-in tools** has a menu with **Everywhere**, **Claude only**, and **Code only**. The window adds `mcp__none__none` where the list needs it

With the web tools removed and `coworkEgressAllowedHosts` empty, commands in the agent's sandboxed shell reach no host other than those a [plugin declares for its command-line tool](#web-fetch). In Code sessions where [Claude Code's sandbox doesn't run](#how-the-egress-allowlist-applies-in-code-sessions), shell commands can reach any host your network allows.

The agent can still read and write local files, run code against them, and call any MCP servers you've provisioned. See the [Locked down profile](https://claude.com/docs/third-party/claude-desktop/configuration.md#recommended-security-profiles).

## User settings for web tools

Each user can make Web Search or Web Fetch stricter for themselves than your configuration requires, and can't make either tool looser. The user goes to **Plugins > Your plugins > Show all** and sets **Web search** or **Web fetch** under **Built-in tools**, or opens the message box's **+** menu and selects **Plugins**, then **Connectors**. Each tool's setting covers the user's Cowork, Chat, and Code sessions and takes one of these values:

* **Default**: your configuration and the session's permission mode decide whether Claude asks first
* **Always ask**: Claude asks the user before each call to the tool, including in Auto mode
* **Blocked**: new sessions don't include the tool

A session that's already running can keep its earlier setting until the session next starts. When a [scheduled Cowork task](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md) runs on its schedule in **Auto**, Claude Desktop declines a call to a tool that the user, and not your configuration, set to **Always ask**, and the run continues without that step.

Your configuration sets the minimum for each tool:

* **`WebSearch` or `WebFetch` set to `"ask"` in [`builtinToolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#builtintoolpolicy)**: the user selects **Always ask** or **Blocked**, next to the line **Restricted by your admin**
* **`WebSearch` or `WebFetch` listed in [`disabledBuiltinTools`](https://claude.com/docs/third-party/claude-desktop/configuration#disabledbuiltintools)**: the tool has no row, so the user has nothing to set. The **Web fetch** row stays while you [route Web Fetch through your own MCP server](#route-web-fetch-through-your-own-mcp-server). Where you remove the tool from [one part of the app](#disabling-web-tools) only, the **Plugins** page keeps the row, and the **+** menu leaves the row out in the part where you removed the tool.

The **Web search** row appears where your provider or gateway runs Web Search and `disabledBuiltinTools` doesn't list it, and controls that tool. When you configure the [built-in web search](#built-in-web-search), that server has a row of its own under **Plugins > Your plugins > Show all** and under **Plugins** in the **+** menu, and users control search from that row.

A user's setting is a preference that the user can change back at any time. **Blocked** removes that tool, and shell commands and browser tools still reach what your configuration allows. To enforce a restriction for everyone, see [Disabling web tools](#disabling-web-tools).
