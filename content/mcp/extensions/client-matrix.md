---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://modelcontextprotocol.io/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://modelcontextprotocol.io/llms.txt
> Use this file to discover all available pages before exploring further.

# Extension Support Matrix

> Which MCP clients implement which official extensions

This matrix shows which MCP clients support each [official extension](https://modelcontextprotocol.io/extensions/overview.md). Extensions are always opt-in: a client only uses an extension if both client and server declare support in the `extensions` field of their [capabilities](https://modelcontextprotocol.io/extensions/overview.md#negotiation).

> [!NOTE]
>
> This list is maintained by the community. If you notice any inaccuracies or would like to add or update information, please [submit a pull request](https://github.com/modelcontextprotocol/modelcontextprotocol/pulls).

## Extension overview

| Extension | Identifier | Description |
| - | - | - |
| [MCP Apps](https://modelcontextprotocol.io/extensions/apps/overview.md) | `io.modelcontextprotocol/ui` | Interactive HTML interfaces rendered inline in the conversation |
| [OAuth Client Credentials](https://modelcontextprotocol.io/extensions/auth/oauth-client-credentials.md) | `io.modelcontextprotocol/oauth-client-credentials` | Machine-to-machine auth without interactive user login |
| [Enterprise-Managed Authorization](https://modelcontextprotocol.io/extensions/auth/enterprise-managed-authorization.md) | `io.modelcontextprotocol/enterprise-managed-authorization` | Centralized access control via enterprise IdP |
| [Skills over MCP](https://modelcontextprotocol.io/extensions/skills/overview.md) | `io.modelcontextprotocol/skills` | Discover skills and read their instructions and supporting files |
| [Tasks](https://modelcontextprotocol.io/extensions/tasks/overview.md) | `io.modelcontextprotocol/tasks` | Asynchronous task execution for long-running operations |
| [Events](https://modelcontextprotocol.io/extensions/events/overview.md) | `io.modelcontextprotocol/events` | Subscribe to upstream events and receive them by poll, push or webhook |

## Support matrix

### Host applications

Apps where people use MCP servers directly, such as chat assistants, IDEs and coding agents.

| Client | [MCP Apps](https://modelcontextprotocol.io/extensions/apps/overview.md) | [Client Credentials](https://modelcontextprotocol.io/extensions/auth/oauth-client-credentials.md) | [Enterprise Auth](https://modelcontextprotocol.io/extensions/auth/enterprise-managed-authorization.md) | [Skills](https://modelcontextprotocol.io/extensions/skills/overview.md) | [Tasks](https://modelcontextprotocol.io/extensions/tasks/overview.md) | [Events](https://modelcontextprotocol.io/extensions/events/overview.md) |
| - | :-: | :-: | :-: | :-: | :-: | :-: |
| [Claude (web)](https://claude.ai) | | | | | | |
| [Claude Desktop](https://claude.ai/download) | | | | | | |
| [Claude Code](https://claude.com/claude-code) | | | | | | [Poll, push](https://code.claude.com/docs/en/mcp#mcp-events) |
| [VS Code GitHub Copilot](https://code.visualstudio.com/) | | | | | | |
| [Microsoft 365 Copilot](https://www.microsoft.com/microsoft-365-copilot) | | | | | | |
| [Goose](https://block.github.io/goose/) | | | | | | |
| [ChatGPT](https://chatgpt.com/) | | | | [Partial](https://developers.openai.com/plugins/build/mcp-server#import-skills-from-the-mcp-server) | | [Webhook](https://developers.openai.com/plugins/build/mcp-events) |
| [Cursor](https://cursor.com/) | | | | | | |
| [Kiro](https://kiro.dev/) | [Partial](https://github.com/kirodotdev/KiroCrew/blob/main/src/kiro_crew/docs/mcp-apps.md) | | | | | |
| [Glean](https://www.glean.com/) | | | | | | |
| [OpenCode](https://opencode.ai/) | | | | | | [Push](https://github.com/anomalyco/opencode/pull/65271) |
| [Hermes Agent](https://github.com/NousResearch/hermes-agent) | | | | | | [Webhook](https://hermes-agent.nousresearch.com/docs/user-guide/features/mcp) |
| [OpenClaw](https://github.com/openclaw/openclaw) | | | | | | [Webhook](https://docs.openclaw.ai/automation/mcp-events) |
| [Paperclip](https://paperclip.ing) | | | | | | |
| [Cherry Studio](https://cherryai.com) | [Partial](https://github.com/CherryHQ/cherry-studio/releases/tag/v2.2.5) | | | [Partial](https://github.com/CherryHQ/cherry-studio/pull/22382) | | |
| [Docker Agent](https://github.com/docker/docker-agent) | | | | | | [Push](https://github.com/docker/docker-agent/blob/main/docs/configuration/tools/index.md#experimental-mcp-events) |

### Developer tools

Tools for building, testing and debugging MCP servers.

| Client | [MCP Apps](https://modelcontextprotocol.io/extensions/apps/overview.md) | [Client Credentials](https://modelcontextprotocol.io/extensions/auth/oauth-client-credentials.md) | [Enterprise Auth](https://modelcontextprotocol.io/extensions/auth/enterprise-managed-authorization.md) | [Skills](https://modelcontextprotocol.io/extensions/skills/overview.md) | [Tasks](https://modelcontextprotocol.io/extensions/tasks/overview.md) | [Events](https://modelcontextprotocol.io/extensions/events/overview.md) |
| - | :-: | :-: | :-: | :-: | :-: | :-: |
| [Postman](https://postman.com) | | | | | | |
| [MCPJam](https://www.mcpjam.com/) | | | | | | |
| [MCP Inspector](https://github.com/modelcontextprotocol/inspector) | | | | | | |
| [mcpc MCP CLI](https://github.com/apify/mcpc) | | | | | | |

### Frameworks and SDKs

Libraries for building your own MCP client or agent.

| Client | [MCP Apps](https://modelcontextprotocol.io/extensions/apps/overview.md) | [Client Credentials](https://modelcontextprotocol.io/extensions/auth/oauth-client-credentials.md) | [Enterprise Auth](https://modelcontextprotocol.io/extensions/auth/enterprise-managed-authorization.md) | [Skills](https://modelcontextprotocol.io/extensions/skills/overview.md) | [Tasks](https://modelcontextprotocol.io/extensions/tasks/overview.md) | [Events](https://modelcontextprotocol.io/extensions/events/overview.md) |
| - | :-: | :-: | :-: | :-: | :-: | :-: |
| [MCP TypeScript SDK](https://github.com/modelcontextprotocol/typescript-sdk) | [Via ext-apps](https://github.com/modelcontextprotocol/ext-apps/blob/v2.2.0/src/app-bridge.ts) | | | | | |
| [MCP Python SDK](https://github.com/modelcontextprotocol/python-sdk) | | | | | | |
| [MCP C# SDK](https://github.com/modelcontextprotocol/csharp-sdk) | | | | | | |
| [MCP Go SDK](https://github.com/modelcontextprotocol/go-sdk) | | [Partial](https://github.com/modelcontextprotocol/go-sdk/blob/v1.9.1/auth/extauth/client_credentials.go) | | | | |
| [MCP Rust SDK](https://github.com/modelcontextprotocol/rust-sdk) | | | | | | |
| [MCP Ruby SDK](https://github.com/modelcontextprotocol/ruby-sdk) | | | | | | |
| [MCP Swift SDK](https://github.com/modelcontextprotocol/swift-sdk) | [Partial](https://github.com/modelcontextprotocol/swift-sdk/blob/1.0.0/design/apps.md) | | | | | |
| [MCP Java SDK](https://github.com/modelcontextprotocol/java-sdk) | | | | | | |
| [MCP PHP SDK](https://github.com/modelcontextprotocol/php-sdk) | | | | | | |
| [MCP Kotlin SDK](https://github.com/modelcontextprotocol/kotlin-sdk) | | | | | | |
| [fast-agent](https://github.com/evalstate/fast-agent) | | | | | | [Poll, push](https://github.com/evalstate/fast-agent/blob/main/docs/docs/mcp/events.md) |
| [mcp-use](https://github.com/mcp-use/mcp-use) | | | | | | [Poll, webhook](https://github.com/mcp-use/mcp-use/pull/3211) |
| [Eve](https://github.com/vercel/eve) | | | | | | [Webhook](https://github.com/vercel/eve/blob/main/docs/connections/mcp.mdx) |
| [Mastra](https://mastra.ai/) | | | | | | |
| [FastMCP](https://gofastmcp.com/) | | | | | | |
| [Microsoft Agent Framework](https://github.com/microsoft/agent-framework) | | | | [Partial](https://github.com/microsoft/agent-framework/pull/10275) | [Partial](https://github.com/microsoft/agent-framework/tree/main/dotnet/samples/02-agents/ModelContextProtocol/Agent_MCP_LongRunningTask_Client) | |
| [Strands Agents](https://github.com/strands-agents/harness-sdk) | | [Partial](https://github.com/strands-agents/harness-sdk/blob/main/strands-py/src/strands/tools/mcp/mcp_types.py) | | | | |

### Platforms and gateways

Platforms that manage or route connections between MCP clients and servers.

| Client | [MCP Apps](https://modelcontextprotocol.io/extensions/apps/overview.md) | [Client Credentials](https://modelcontextprotocol.io/extensions/auth/oauth-client-credentials.md) | [Enterprise Auth](https://modelcontextprotocol.io/extensions/auth/enterprise-managed-authorization.md) | [Skills](https://modelcontextprotocol.io/extensions/skills/overview.md) | [Tasks](https://modelcontextprotocol.io/extensions/tasks/overview.md) | [Events](https://modelcontextprotocol.io/extensions/events/overview.md) |
| - | :-: | :-: | :-: | :-: | :-: | :-: |
| [Archestra.AI](https://www.archestra.ai/) | | | | | | |
| [agentgateway](https://agentgateway.dev/) | | | | | | |
| [ToolHive](https://github.com/stacklok/toolhive) | | | | | | |
| [Kody](https://kody.codes) | | | | | | Poll, webhook |

> [!NOTE]
>
> An Events entry that names delivery modes means the client supports only those modes out of poll, push and webhook. Clients marked with a check support all three. Most of these implementations predate SEP-3415 reaching Final and track the draft specification.

> [!NOTE]
>
> Auth extension support (OAuth Client Credentials and Enterprise-Managed Authorization) is tracked separately from the core MCP authorization features. Check each extension's specification and the [ext-auth repository](https://github.com/modelcontextprotocol/ext-auth) for the latest implementation status.

## Adding extension support to your client

If you're building an MCP client and want to implement extension support:

1. Review the extension specification (e.g., in the [ext-auth](https://github.com/modelcontextprotocol/ext-auth) or [ext-apps](https://github.com/modelcontextprotocol/ext-apps) repository)
2. Declare support in the `extensions` field of the `io.modelcontextprotocol/clientCapabilities` your client sends in each request's `_meta`, and read the server's `extensions` from its [`server/discover`](https://modelcontextprotocol.io/specification/draft/server/discover) response
3. Implement the extension's protocol requirements
4. Submit a pull request to update this matrix

See [Extensions Overview](https://modelcontextprotocol.io/extensions/overview.md#negotiation) for details on the capability negotiation mechanism.


This documentation is built and hosted on [Mintlify](https://mintlify.com), a developer documentation platform.