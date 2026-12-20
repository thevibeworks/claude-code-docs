---
title: MCP tunnel network requirements in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/network-requirements
description: The outbound connections, IP allowlist behavior, and forward proxy settings that the tunnel stack needs.
---

## Outbound connections

The [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) needs DNS, these outbound connections, and no inbound firewall rules.

| Component | Destination | Port and protocol | Used during |
| ----- | ----- | ----- | ----- |
| `tunnel-client`, the tunnel client | `elm.relay.anthropic.com` and `maple.relay.anthropic.com` | 443 TCP | Runtime (long-lived connections) |
| `setup`, the setup component | `api.anthropic.com` | 443 TCP | Each run with a [setup token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-credentials), including a later CA replacement |
| `mcp-proxy`, the stack’s proxy | Your MCP servers | As configured in your routes | Runtime |
| Helm, cluster nodes, and Docker | `us-docker.pkg.dev` or your own registry mirror | 443 TCP | Install and upgrade |
| cosign | `us-docker.pkg.dev` and `tuf-repo-cdn.sigstore.dev` | 443 TCP | Verification before an install or upgrade |

Your rules depend on how your network filters traffic:

* **By hostname:** Allow the hostnames that your deployment uses. Anthropic gives notice before it adds one.
* **By wildcard:** You can allow `*.relay.anthropic.com` in place of the two tunnel client hostnames, so that an added hostname needs no firewall change.
* **By IP address:** For the connections to Anthropic, allow outbound TCP 443 to the ranges that the [IP addresses](https://platform.claude.com/docs/en/api/ip-addresses) page lists as inbound.
* **Through a forward proxy:** [Set up a forward proxy for the tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy). Only the stack’s connections to Anthropic use it.

## IP allowlist

If your organization has a [Claude IP allowlist](https://support.claude.com/en/articles/13200993-restrict-access-to-claude-with-ip-allowlisting), it applies to connect tokens and setup tokens. An Owner (Owner or Primary Owner) adds the egress address of each cluster, host, or forward proxy.

Anthropic checks the address when setup runs and when a tunnel client connects. For a connected tunnel client, an allowlist change takes effect at its next connection, which happens within 24 hours. If an address is missing, [setup fails with 403](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#setup-fails-with-403) or the [tunnel client logs `HTTP 403 Forbidden`](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#the-tunnel-client-logs-http-403-forbidden).

## Forward proxy settings

For any forward proxy, ask your network team to allow the stack’s [connections to Anthropic](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/network-requirements#outbound-connections). Ask for no time or size limit on the tunnel client’s connections, because closing one ends the calls on it.

If the forward proxy intercepts TLS, [choose what the forward proxy inspects](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#choose-what-it-inspects). Ask for the settings under your choice’s heading and for these, which apply to both choices:

* Pass the `anthropic-beta` header unchanged in the setup component’s requests to `api.anthropic.com`.
* Keep the `Authorization` header out of the forward proxy’s logs.
* If you use [Tenant Restrictions](https://support.claude.com/en/articles/13198485-enforce-network-level-access-control-with-tenant-restrictions), keep `api.anthropic.com` under interception, and include the organization that owns the tunnel in the Tenant Restrictions list.

### If you exempt the tunnel client

Exempt `elm.relay.anthropic.com` and `maple.relay.anthropic.com` from interception. Apply the exemption only to the tunnel stack’s egress addresses, so that inspection and Tenant Restrictions still cover other machines.

### If you inspect all connections

The forward proxy can then read both tokens and send its own requests to your MCP servers.

The tunnel client connects over WebSocket to `elm.relay.anthropic.com` and `maple.relay.anthropic.com`, and all calls share the connection. For those hostnames, the forward proxy must do the following:

* Allow the WebSocket upgrade over HTTP/1.1.
* Pass the `Authorization` and `X-Relay-*` headers unchanged.
* Allow binary messages of up to 128 KiB.
* Forward each binary message, ping, and pong with no added delay.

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

  <Card title="Limits and credentials" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits">
    Credential lifetimes and maximums.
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
