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

# Build an MCP server for Claude

> Build a remote MCP server that people use as a connector in Claude: where it runs, authentication, what it exposes, size and timeout limits, and distribution.

An MCP server gives Claude access to your product or data, and people who use Claude see it as a connector. It's the piece of your [plugin](https://claude.com/docs/build/overview.md) that reaches your product: the plugin's `.mcp.json` points at the server you build and host, and any skills you include teach Claude how to use it. Claude connects to your server from claude.ai, Claude Desktop, Claude mobile, Cowork, and Claude Code, and the same connector infrastructure backs all of them.

This page is for developers building a remote MCP server for other people to use in Claude. It covers the decisions you make as you build, in the order you meet them, and what Claude's MCP client supports for each one.

> [!NOTE]
>
> * If you're new to the protocol itself, see [Model Context Protocol (MCP)](https://claude.com/docs/connectors/building/mcp.md) for a short orientation
> * If you want to build a minimal server first and watch Claude call it, see [Build your first MCP server for Claude](https://claude.com/docs/connectors/building/quickstart.md)
> * If you're not sure your plugin needs an MCP server, see [Decide what to include in your plugin](https://claude.com/docs/connectors/building/what-to-build.md)

## Plan your server

Claude implements a subset of the MCP specification, with its own callback URL and its own size and timeout limits.

> [!TIP]
>
> To build with Claude's help, install the official [`mcp-server-dev` plugin](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/mcp-server-dev) in Claude Code. It walks you through building, testing, and packaging an MCP server interactively, using these docs as its reference.

### Choose where the server runs

A remote server runs on infrastructure you host and is reachable over the internet. Claude connects to it from every Claude app, and a remote server is the recommended kind for a directory listing.

A local server runs on the user's computer. To package one for the Claude desktop app, see [Build a desktop extension with MCPB](https://claude.com/docs/connectors/building/mcpb.md).

A transport is how Claude and your server exchange MCP messages. Use [Streamable HTTP](https://modelcontextprotocol.io/specification/latest/basic/transports/streamable-http), which the MCP specification defines for remote servers. Claude also supports the legacy [HTTP+SSE transport](https://modelcontextprotocol.io/specification/2024-11-05/basic/transports#http-with-sse), which is being deprecated in favor of Streamable HTTP.

### Choose how users authenticate

Decide on authentication before you write tool code. Claude's OAuth client differs from the generic MCP specification in a few places.

Your server can let Claude in with OAuth 2.0, where each user signs in with their own account; with a static credential that Claude sends as a request header on every call; or with no authentication at all. [Supported authentication types](https://claude.com/docs/connectors/building/authentication.md#supported-authentication-types) lists each type and which ones you contact Anthropic to use.

If you use OAuth, check these parts of your setup against Claude's client:

* **Specification version**: Claude follows the [2025-03-26](https://modelcontextprotocol.io/specification/2025-03-26/basic/authorization), [2025-06-18](https://modelcontextprotocol.io/specification/2025-06-18/basic/authorization), and [2025-11-25](https://modelcontextprotocol.io/specification/2025-11-25/basic/authorization) authorization specifications
* **Client registration**: Claude can register itself with your authorization server through Dynamic Client Registration (DCR). If your server doesn't support DCR, [Register Claude as an OAuth client](https://claude.com/docs/connectors/building/authentication.md#register-claude-as-an-oauth-client) lists the other ways to give Claude a client identity
* **Redirect URI**: allow `https://claude.ai/api/mcp/auth_callback` for the hosted surfaces and a loopback redirect for Claude Code, as [Callback URLs](https://claude.com/docs/connectors/building/authentication.md#callback-urls) describes
* **Token refresh**: Claude refreshes access tokens when they expire. [Token refresh](https://claude.com/docs/connectors/building/authentication.md#token-refresh) has the requirements for your token endpoint

If you need one of these related flows, follow its page:

* **[Lazy authentication](https://claude.com/docs/connectors/building/lazy-authentication.md)**: if some of your tools work without the user's account, people can use those right away and sign in only when Claude reaches a tool that needs it
* **[Enterprise Managed Auth](https://claude.com/docs/connectors/building/enterprise-managed-auth.md)**: support auto-connect, so an organization can connect its users without a consent screen

### Decide what the server exposes

Your server can expose these to Claude:

* [Tools](https://modelcontextprotocol.io/specification/latest/server/tools), [prompts](https://modelcontextprotocol.io/specification/latest/server/prompts), and [resources](https://modelcontextprotocol.io/specification/latest/server/resources)
* [Text](https://modelcontextprotocol.io/specification/latest/schema#textcontent) and [image-based](https://modelcontextprotocol.io/specification/latest/server/tools#image-content) tool results
* [Text](https://modelcontextprotocol.io/specification/latest/schema#textresourcecontents) and [binary](https://modelcontextprotocol.io/specification/latest/schema#blobresourcecontents) resources

On specification version 2026-07-28, your server can also ask the person for input during a tool call, with a form or a link. See [Ask the user for input with MCP elicitation](https://claude.com/docs/connectors/building/elicitation.md) for where Claude shows these requests, the specification version to target, and the limits.

Claude doesn't yet support these MCP features, so don't build a feature that depends on them:

* Resource subscriptions
* Sampling
* Advanced or draft capabilities, apart from [Skills over MCP](https://claude.com/docs/connectors/building/skills.md) and [file transfers](https://claude.com/docs/connectors/building/files.md)

If you plan to list the server in the directory, [Design tools that pass review](https://claude.com/docs/connectors/building/review-criteria.md#design-tools-that-pass-review) covers how to name, describe, and annotate tools.

### Design within the size and timeout limits

Keep tool results and tool call durations within these limits. They differ between the hosted surfaces and Claude Code.

| Limit | claude.ai and Desktop | Claude Code |
| - | - | - |
| Maximum tool result size | \~150,000 characters | 25,000 tokens, configurable with `MAX_MCP_OUTPUT_TOKENS` |
| Tool call timeout | 240 seconds per tool call | Configurable with `MCP_TOOL_TIMEOUT` |

If a tool starts a job that can outlast the timeout, such as a report export, see [MCP tasks for server authors](https://code.claude.com/docs/en/mcp#mcp-tasks-for-server-authors) for how to accept the job and report its result later. [MCP tasks in cloud sessions and claude.ai chats](https://code.claude.com/docs/en/mcp#mcp-tasks-in-the-cloud) lists where a connector call can become a task.

Once your server advertises file transfers, also follow the [limits on file transfers](https://claude.com/docs/connectors/building/files.md#limits-on-file-transfers).

### Decide whether to support file uploads and downloads

File transfers let a tool receive a user's file from Claude or return a file to Claude, with the bytes outside the tool call and its result. To build them, see [Support file uploads and downloads](https://claude.com/docs/connectors/building/files.md).

### Decide whether to add interactive UI

An MCP App is interactive UI that your MCP server renders inside a Claude conversation, such as an interactive chart or map. It's optional, and you build it as part of the same server. [Get started with MCP Apps](https://claude.com/docs/connectors/building/mcp-apps/getting-started.md) shows an example and how to build your own.

## Test your server against Claude

You test against the real Claude client, not a staging environment. [Test your connector](https://claude.com/docs/connectors/building/testing.md) covers adding the server to Claude as a custom connector, validating auth flows with the MCP Inspector, tunneling a local server, and preparing a test account for Verified review. To connect and debug from the Claude Code command line, see the [Claude Code MCP quickstart](https://code.claude.com/docs/en/mcp-quickstart).

## Decide how people get your server

People add your server to Claude as a connector in one of these ways:

* **As a custom connector**: a user or an organization Owner adds it by entering its URL, with no review by Anthropic
* **From the directory**: you publish it in the directory after Anthropic approves it, so people find it in Claude. [Publish to the directory](https://claude.com/docs/directory/publish.md) covers who can submit and what review involves
* **Inside a plugin**: you bundle the server with the skills that teach Claude to use it, so people install both together. See [Plugin structure and testing](https://claude.com/docs/plugins/build.md)

Directory and custom connectors run on the same infrastructure. [Directory connectors vs custom connectors](https://claude.com/docs/connectors/building/directory-vs-custom.md) compares the two and explains when to offer both.

## Related resources

These resources cover the MCP protocol itself rather than Claude's client:

* **SDKs**: the [TypeScript](https://github.com/modelcontextprotocol/typescript-sdk) and [Python](https://github.com/modelcontextprotocol/python-sdk) SDKs contain server implementation examples
* **Protocol specification**: [modelcontextprotocol.io](https://modelcontextprotocol.io)
* **Authorization specification**: read the [authorization spec](https://modelcontextprotocol.io/specification/latest/basic/authorization), especially the third-party service flows
* **MCP Inspector**: validate auth flows outside Claude with the [inspector](https://modelcontextprotocol.io/docs/tools/inspector)

## Next steps

* [Authentication for connectors](https://claude.com/docs/connectors/building/authentication.md): pick an authentication type and meet Claude's OAuth requirements
* [Test your connector](https://claude.com/docs/connectors/building/testing.md): add your server as a custom connector and debug connection failures
* [Plugin structure and testing](https://claude.com/docs/plugins/build.md): bundle your connector with skills so people install both together
* [Publish to the directory](https://claude.com/docs/directory/publish.md): submit your connector for review so people find it in claude.ai on the web, the desktop and mobile apps, and Cowork. Anyone on a paid Claude plan can submit, and on Team and Enterprise an Owner submits
