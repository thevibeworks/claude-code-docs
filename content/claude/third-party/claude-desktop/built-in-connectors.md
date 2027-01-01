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

# Built-in connectors

> MCP servers bundled inside Claude Desktop on 3P: which servers ship in the app, how built-in entries work, and where each one is documented

Claude Desktop ships copies of some MCP servers inside the app itself. A built-in server runs as a local process on the user's device and calls the data provider from the device, so no data or tokens pass through Anthropic's infrastructure. There is nothing to install or host on your side: a [`managedMcpServers`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) entry activates the server, and the app runs it.

What Claude reads becomes part of the conversation, which goes to your inference provider. See [Data handling by provider](https://claude.com/docs/third-party/claude-desktop/overview.md#data-handling-by-provider).

A built-in entry names the bundled server in a `server` field, in place of the `url`, `transport`, or `command` fields that remote and stdio entries use. An entry that mixes `server` with any remote or stdio field is rejected.

## Available servers

| Server | `server` value | What Claude can reach | Setup guide |
| - | - | - | - |
| Microsoft 365 | `microsoft365` | Outlook mail and calendar, OneDrive, SharePoint, and Teams, through Microsoft Graph | [Connect to Microsoft 365, local connector](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local.md) |
| Web search | `websearch` | Web search through Brave, Tavily, Exa, or a search endpoint you host | [Built-in web search](https://claude.com/docs/third-party/claude-desktop/web-tools.md#built-in-web-search) |
| GitHub | `github` | Repositories, issues, pull requests, and other GitHub data, on github.com or GitHub Enterprise Server | [Connect to GitHub, local connector](https://claude.com/docs/third-party/claude-desktop/connectors-github.md#local-connector) |

> [!NOTE]
>
> In the in-app configuration window, the **Add server** menu lists built-in servers separately from remote templates. A remote template (Box, or the Microsoft 365 remote connector) only pre-fills the form for a server that runs outside the app.

## How built-in servers behave

All built-in servers work the same way:

* **Managed configuration only.** A built-in server activates only from a `managedMcpServers` entry. Users cannot add one themselves and cannot remove one you deploy.
* **Sign-in on the device.** Where the server needs user credentials (Microsoft 365 and GitHub), the user signs in from the app, and tokens are stored encrypted on the device. If users sign in to GitHub with [GitHub CLI](https://claude.com/docs/third-party/claude-desktop/connectors-github.md#sign-in-with-github-cli), GitHub CLI keeps the token instead. **Disconnect** in connector settings signs the user out of the connector, but not out of GitHub CLI. The web search server has no user sign-in, so you [supply the search key with a helper script](https://claude.com/docs/third-party/claude-desktop/web-tools.md#built-in-web-search).
* **Versioned with the app.** Each built-in server requires a Claude Desktop version that includes it. On older versions, the server is missing from the **Add server** menu, **Test this connection** reports that it is not included, and a deployed entry is dropped. The fix is to upgrade Claude Desktop.

### Approvals for built-in tools

Each entry accepts the same per-tool [`toolPolicy`](https://claude.com/docs/third-party/claude-desktop/configuration#managedmcpservers) as any managed server:

* **No policy**: Claude asks the user before each call to a built-in write tool, except [in a task in Auto mode](#write-tools-in-auto-mode) and, for most Microsoft 365 write tools in Claude Desktop 20.12914.0 or later, in a Code session in Auto mode or bypass permissions mode. In Claude Desktop 19.28495.1 or later, the prompt in a task or a chat can also offer **Allow for this task**, which covers that tool until the user archives or deletes the task or quits Claude Desktop. In Claude Desktop 20.3155.0 or later, Claude uses the Microsoft 365 connector's read-only tools [without asking the user](https://claude.com/docs/third-party/claude-desktop/configuration.md#read-only-tools-that-run-without-a-prompt) in the Claude tab. In Claude Desktop 20.12914.0 or later, [approvals for most Microsoft 365 write tools can last longer](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#approvals-that-last-for-write-tools).
* **`"ask"`**: Claude asks before every call to the tool.
* **`"allow"` for `"*"` or a wildcard**: a wildcard such as `outlook_*` doesn't cover any write tool that asks by default. `"*"` covers those tools except a small set of irreversible GitHub actions, such as merging a pull request, and the Microsoft 365 tools that send mail, post in Teams, or create or change an event. To have Claude use one of those without asking, set `"allow"` under the tool's exact name, as the [GitHub](https://claude.com/docs/third-party/claude-desktop/connectors-github.md#approvals-for-github-write-tools) and [Microsoft 365](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#approvals-for-send-tools) pages describe.

### Write tools in Auto mode

In Claude Desktop 19.39161.1 or later, when a task runs in [Auto mode](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled), the safety classifier decides whether each call to a built-in write tool goes ahead, and the user sees no prompt. In Claude Desktop 20.12914.0 or later, this also applies to most Microsoft 365 write tools in a Code session in Auto mode, which is the mode that new Code sessions start in by default. The classifier also decides in a scheduled task's run in the Claude tab, on calls that the task's subagents make, and on the irreversible GitHub actions, such as merging a pull request. Versions before 19.39161.0 ask the user before each call in Auto mode too.

To have Claude ask the user before every call to a tool in Auto mode, set that tool to `"ask"` in `toolPolicy` before devices update. If `toolPolicy` has no entry that covers the tool, Claude still asks the user in Auto mode in these cases:

* The call is to a GitHub tool in a Code session, including a scheduled task's run in the Code tab. Before Claude Desktop 20.12914.0, Claude also asks before calls to Microsoft 365 write tools in a Code session.
* In Claude Desktop 20.12914.0 or later, the user set the tool to [**Always ask**](https://claude.com/docs/third-party/claude-desktop/configuration.md#tools-with-no-policy-entry).
* The tool is one of the eleven [Microsoft 365 tools that ask in Auto mode](https://claude.com/docs/third-party/claude-desktop/connectors-m365-local-permissions.md#grant-write-scopes).

Claude Desktop [refuses a mod's own calls](https://claude.com/docs/third-party/claude-desktop/code-mods.md#tool-calls-that-a-mod-makes) to built-in write tools in Auto mode too, unless `toolPolicy` allows the tool.
