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

# What is the Model Context Protocol (MCP)?

MCP (Model Context Protocol) is an open-source standard for connecting AI applications to external systems.

Using MCP, AI applications like Claude or ChatGPT can connect to data sources (e.g. local files, databases), tools (e.g. search engines, calculators) and workflows (e.g. specialized prompts)—enabling them to access key information and perform tasks.

Think of MCP like a USB-C port for AI applications. Just as USB-C provides a standardized way to connect electronic devices, MCP provides a standardized way to connect AI applications to external systems.

![Diagram of MCP as a standardized protocol between AI applications (chat interfaces, IDEs and code editors, and other AI applications) and data sources and tools (data and file systems, development tools, and productivity tools), with bidirectional data flow on both sides](https://mintcdn.com/mcp/bEUxYpZqie0DsluH/images/mcp-simple-diagram.png?fit=max\&auto=format\&n=bEUxYpZqie0DsluH\&q=85\&s=35268aa0ad50b8c385913810e7604550)

## What can MCP enable?

* Agents can access your Google Calendar and Notion, acting as a more personalized AI assistant.
* Claude Code can generate an entire web app using a Figma design.
* Enterprise chatbots can connect to multiple databases across an organization, empowering users to analyze data using chat.
* AI models can create 3D designs on Blender and print them out using a 3D printer.

## Why does MCP matter?

Depending on where you sit in the ecosystem, MCP can have a range of benefits.

* **Developers**: MCP reduces development time and complexity when building, or integrating with, an AI application or agent.
* **AI applications or agents**: MCP gives them access to an ecosystem of data sources, tools and apps, which enhances their capabilities and improves the end-user experience.
* **End-users**: MCP results in more capable AI applications or agents that can access user data and take actions on the user's behalf when necessary.

## Broad ecosystem support

MCP is an open protocol supported across a wide range of clients and servers. AI assistants like [Claude](https://claude.com/docs/connectors/building) and [ChatGPT](https://developers.openai.com/api/docs/mcp/), development tools like [Visual Studio Code](https://code.visualstudio.com/docs/copilot/chat/mcp-servers), [Cursor](https://cursor.com/docs/context/mcp), [MCPJam](https://docs.mcpjam.com/getting-started), and many others all support MCP — making it easy to build once and integrate everywhere.

## Start Building

> [card] [Build servers](https://modelcontextprotocol.io/docs/2026-07-28/develop/build-server.md)
>
> Create MCP servers to expose your data and tools

> [card] [Build clients](https://modelcontextprotocol.io/docs/2026-07-28/develop/build-client.md)
>
> Develop applications that connect to MCP servers

> [card] [Build MCP Apps](https://modelcontextprotocol.io/extensions/apps/overview.md)
>
> Build interactive apps that run inside AI clients

## Learn more

> [card] [Architecture](https://modelcontextprotocol.io/docs/2026-07-28/learn/architecture.md)
>
> Learn the core concepts and architecture of MCP

> [card] [Security](https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/security_best_practices.md)
>
> Understand the security considerations and best practices for MCP

## Community

> [card] [Contributing](https://modelcontextprotocol.io/community/contributing.md)
>
> Learn how to get involved and contribute to MCP


This documentation is built and hosted on [Mintlify](https://mintlify.com), a developer documentation platform.