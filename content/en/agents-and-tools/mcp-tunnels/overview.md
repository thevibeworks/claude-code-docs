---
title: MCP tunnels
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/overview
description: Use MCP servers inside your private network with Claude Platform or Claude Enterprise.
---

What if you want Claude to search an internal knowledge base, but its [Model Context Protocol (MCP)](https://modelcontextprotocol.io) server is private? An MCP tunnel gives Claude a path to that server. The tunnel’s connections start inside your network, so your firewall doesn’t need inbound rules.

## When to use MCP tunnels

Use MCP tunnels when you:

* Need Claude to use an MCP server that can’t have a public endpoint
* Can’t allow inbound traffic from Anthropic’s [IP addresses](https://platform.claude.com/docs/en/api/ip-addresses)

If the server is already reachable from the internet, connect to it directly. Use the [Messages API MCP connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-connector), the [Claude Managed Agents MCP connector](https://platform.claude.com/docs/en/managed-agents/mcp-connector), or a [custom connector in claude.ai](https://claude.com/docs/connectors/custom/add-unlisted#add-a-connector-by-url).

## Choose Claude Platform or Claude Enterprise

Choose the product where you want to use the server. To use the server in both, get access and set up a tunnel for each.

MCP tunnels are available in Claude Enterprise. On Claude Platform, they’re in research preview.

<CardGroup cols={2}>
  <Card title="Claude Platform" icon="code" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-platform/overview">
    For apps and agents that you build with the Messages API or Managed Agents. Request access to the research preview.
  </Card>

  <Card title="Claude Enterprise" icon="building" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview">
    For your organization’s members who work in claude.ai. Ask your Anthropic account team for access.
  </Card>
</CardGroup>
