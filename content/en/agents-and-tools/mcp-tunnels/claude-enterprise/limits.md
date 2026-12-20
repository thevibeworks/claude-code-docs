---
title: MCP tunnel limits and credentials in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits
description: The credentials that a tunnel uses, its maximums, and the limits that MCP servers must fit.
---

## Tunnel credentials

An Owner (Owner or Primary Owner) creates connect tokens and setup tokens in claude.ai and selects their lifetimes. Each token works for one tunnel. This table assumes that the setup component of the [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) creates the certificates:

| Credential | What it does | Lifetime | Upkeep |
| ----- | ----- | ----- | ----- |
| Connect token | Lets a tunnel client connect to the tunnel and receive its requests | 90, 180, or 365 days | An Owner creates a new one, and you [replace the connect token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-a-connect-token). |
| Server certificate | Identifies your proxy to Anthropic | 90 days | **Helm:** The chart schedules renewal. **Docker Compose:** You [schedule renewal](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#schedule-certificate-renewal). |
| Certificate authority (CA) | Signs the server certificate | 5 years | You [replace the CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca), with a new setup token from an Owner. |
| Setup token | Lets the setup component add, view, and revoke the tunnel’s CAs | 1 or 7 days | An Owner revokes it after setup. A running install doesn’t need it. |

Requests fail when the connect token, the server certificate, or the CA expires. With [your own certificates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates), you need no setup token, and the upkeep differs. [Track expiry dates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/maintain#track-expiry-dates) covers each case.

### Tunnel certificate API

The setup component adds its CA through Anthropic’s tunnel certificate API, which is in beta. If your code calls the API with a setup token, send the required `anthropic-beta: mcp-tunnels-2026-06-22` header.

## Tunnel maximums

| Limit | Value | What counts | At the limit |
| ----- | ----- | ----- | ----- |
| Tunnels in an organization | 10 | Tunnels that aren’t archived, including each [research preview tunnel in claude.ai](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview) | claude.ai shows [Limit of 10 tunnels reached](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#limit-of-10-tunnels-reached). |
| Routes on a tunnel | 100 | Every route, including any for an OAuth authorization server | Above 100, the stack’s tunnel client can’t connect, and none of its routes work. |
| Tunnel clients on a tunnel | 4 at a time (run 3 at most) | Each pod or host that runs the tunnel stack | Above 4, a tunnel client can connect at first and be refused at a later reconnection. |
| CAs on a tunnel | 2 | CA certificates that aren’t revoked, including expired ones | claude.ai shows [Limit of 2 certificates reached](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#limit-of-2-certificates-reached), or [setup fails at the limit](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#setup-fails-with-a-maximum-of-2-certificates). |

Run three tunnel clients at most across all clusters and hosts, because a change can add one.

A tunnel’s token maximums are 20 connect tokens and 20 setup tokens. Each counts until it’s revoked, even after it expires.

## Limits for MCP servers

| Limit | Details |
| ----- | ----- |
| IP version | The proxy connects to MCP servers over IPv4 only. |
| Allowed address ranges | The proxy connects only to addresses in an allowed range and logs `IP validation failed` for any other. By default, it allows only the [RFC 1918 private ranges](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#proxy-settings), and you can [allow another address range](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#allowed-ips). |
| Call length | A tool call can run for up to 240 seconds under the [size and timeout limits for connectors](https://claude.com/docs/connectors/building/index#design-within-the-size-and-timeout-limits). |
| Interrupted calls | Any call in progress can fail when the tunnel client’s connections close, which happens routinely at any time of day. The member or Claude has to send a failed call again. A long call has more risk, so make long-running tools safe to call more than once. |
| OAuth sign-in | Each member signs in to the MCP server, because auto-connect with [Enterprise Managed Auth](https://claude.com/docs/connectors/building/enterprise-managed-auth) doesn’t work through a tunnel. |

## More on MCP tunnels

<CardGroup cols={2}>
  <Card title="How MCP tunnels work" icon="link" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview">
    Get access and follow a request’s path.
  </Card>

  <Card title="Set up with Helm" icon="rocket" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup">
    Deploy on Kubernetes and test a tool call.
  </Card>

  <Card title="Set up with Docker Compose" icon="rocket" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose">
    Deploy on a Linux host and test a tool call.
  </Card>

  <Card title="Expiry and renewal" icon="clock" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/maintain">
    Track when tokens and certificates expire.
  </Card>

  <Card title="Migration" icon="code" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration">
    Upgrade a release or leave research preview.
  </Card>

  <Card title="Troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting">
    Match a symptom or an error to its fix.
  </Card>
</CardGroup>

## More reference

<CardGroup cols={2}>
  <Card title="Configuration" icon="settings" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration">
    Proxy settings and chart values.
  </Card>

  <Card title="Network requirements" icon="link" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/network-requirements">
    Hostnames, ports, and forward proxy settings.
  </Card>

  <Card title="Security model" icon="shield" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security">
    What a tunnel protects and what remains.
  </Card>

  <Card title="Setup repairs" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs">
    Run setup again or revoke an unused CA.
  </Card>

  <Card title="Releases" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/releases">
    Versions and digests.
  </Card>

  <Card title="Wrong domain or ID" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id">
    Correct the value that setup stored.
  </Card>
</CardGroup>
