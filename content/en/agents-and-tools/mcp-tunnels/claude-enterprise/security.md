---
title: MCP tunnel security model in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security
description: What protects a request through an MCP tunnel, which threats remain, and what your organization is responsible for.
---

An MCP tunnel protects traffic between Anthropic and the [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) in your network.

## Data path and protection layers

When a member uses an MCP server from Claude, the data makes three hops:

1. **Between the member’s app and Anthropic:** Tool arguments and results travel through Anthropic’s content delivery network (CDN) like any other Claude request or response.
2. **Between Anthropic and your proxy:** The request crosses the CDN and reaches your proxy through the tunnel client’s connection.
3. **Between your proxy and the MCP server:** The proxy decrypts the request and forwards it along a route. An `http://` route leaves this hop unencrypted.

These layers protect a request:

| Layer | What it is | Protects against |
| ----- | ----- | ----- |
| Outbound connection | TLS from the tunnel client, authenticated with a connect token | Clients without a valid token receiving your tunnel’s requests |
| TLS session | Encryption from Anthropic to your proxy through the tunnel | Networks and systems between Anthropic and your proxy reading or changing MCP payloads |
| OAuth | Sign-in on each MCP server | Unauthorized use of MCP tools by traffic that has reached the server |

Anthropic also restricts tunnel access, which stops callers on the internet. [Impersonation threats](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security#impersonation-threats-that-remain) and [other threats](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security#other-threats-that-remain) remain.

In the TLS session, Anthropic verifies your proxy’s server certificate against the tunnel’s certificate authority (CA) certificates that aren’t revoked or expired. It doesn’t connect to a tunnel that has no CA certificate. The private keys of the CA and the server certificate stay with you.

After setup, revoke the setup token ([revocation on Helm](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup#revoke-the-setup-token) or [revocation on Docker Compose](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#revoke-the-setup-token)). [Tunnel credentials](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-credentials) lists the upkeep of a connect token and a setup token and what each allows.

## Authentication on each server

Require OAuth on each MCP server, as the [MCP authorization specification](https://modelcontextprotocol.io/specification/2025-11-25/basic/authorization) describes. Check whether you also need to [set up OAuth sign-in](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth) through the tunnel.

The tunnel doesn’t authenticate to your MCP servers, and Claude can call a route on behalf of any member. To limit which members use a server, restrict access on that server. The proxy doesn’t authenticate its caller, so any process that can reach it can reach your MCP servers.

A route exposes each path on its internal host and port. Require authentication on each path. If an endpoint must work without authentication, place it by its kind:

* **OAuth metadata, token, or registration endpoint:** It can stay open on the route’s port.
* **Any other endpoint, such as health, metrics, or an MCP server with no sign-in:** Keep it on a port that has no route.

## What the TLS session protects

The TLS session protects only the hop between Anthropic and your proxy, which carries the MCP requests and the credentials in them. On that hop, it prevents these threats:

* **Reading with a stolen connect token:** Someone who has only a connect token can’t read your requests but can divert them.
* **Reading in transit:** A system that only forwards or logs this hop, such as the CDN, can’t read the requests or their credentials there. The CDN can still [read tool data on the first hop](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security#other-threats-that-remain).
* **Delivery to another customer:** A routing fault can’t send a request to another customer’s proxy.

### Impersonation threats that remain

The TLS session doesn’t stop an attacker who impersonates your proxy. With any of these sets of credentials, an attacker can run a proxy that Anthropic trusts and read your requests, including OAuth tokens:

| Credentials | Why they’re enough |
| ----- | ----- |
| A connect token and a setup token | The attacker can add their own CA. |
| A connect token and a private key | The key can be your CA’s or your server certificate’s. |
| An Owner’s account | An Owner (Owner or Primary Owner) can create both tokens, so their claude.ai session alone is enough. |

A compromised CDN can steal both tokens in transit or steal an Owner’s claude.ai session. The TLS session doesn’t stop that CDN from adding its own CA and receiving your requests.

<Warning>
  If one kind of token could be exposed, [respond to the leak](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-leak). For both tokens, a private key, or an Owner’s account, [respond to a compromise](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise).
</Warning>

### Other threats that remain

The TLS session doesn’t prevent these threats:

| Threat | Details |
| ----- | ----- |
| Reading tool data | The CDN can read tool arguments and results between a member’s app and Anthropic. |
| Reading credentials | The CDN can also read a credential that you send to Anthropic, such as a token for your MCP server or an OAuth client secret. |
| Dropped requests | A system between Anthropic and your proxy can drop traffic. |
| Diverted requests | Someone who has only a connect token can divert requests to their own tunnel client, and the requests can fail. |
| Injected requests | A system between Anthropic and your proxy can send its own requests to the proxy, despite the restriction on tunnel access. The TLS session doesn’t prove that a request comes from Anthropic, so each MCP server must authenticate its callers. |
| Callers in your network | The proxy [doesn’t authenticate its caller](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security#require-authentication). |
| Unencrypted routes | If your network needs encryption past the proxy, use `https://` routes, which need a CA setting in the [proxy settings](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#proxy-settings). |

## Tunnel change monitoring

Watch for a CA that you didn’t add, because Anthropic sends no email about a CA change. A CA stays trusted after you revoke the token that added it, until an Owner revokes the CA.

An added CA appears on the tunnel’s page in [**Organization settings > Tunnels**](https://claude.ai/admin-settings/tunnels), and in the [Compliance API](https://platform.claude.com/docs/en/manage-claude/compliance-api) if that’s turned on. Both records reach you through the CDN.

With the Compliance API, alert on these activities:

| Activity | Change |
| ----- | ----- |
| `tunnel_certificate_added`, `tunnel_certificate_revoked` | A CA was added or revoked |
| `tunnel_token_minted`, `tunnel_token_revoked` | A token of either kind was created or revoked |
| `tunnel_archived` | A tunnel was archived |

Don’t rely on alerts alone. After setup and on a schedule, check the tunnel’s CAs:

<Steps>
  <Step title="List the CAs in use">
    [Print the CA fingerprint](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#print-the-ca-fingerprint) of each install of the tunnel, including stopped ones and any that share a cluster or host. Use each install’s own name and cluster context on Helm or its own deployment directory on Docker Compose. An added host uses its first host’s CA.
  </Step>

  <Step title="Compare the list with the tunnel’s page">
    Compare the fingerprints with **Certificates** on the tunnel’s page.
  </Step>

  <Step title="Resolve any CA that nobody can account for">
    If nobody can account for a listed CA, work with an Owner to follow [Revoke an unused certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#revoke-an-unused-certificate), which first rules out an old CA that an install still serves. If the CA is still unexplained after that check, also [respond to a compromised MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise), even if the Owner revoked it.
  </Step>
</Steps>

## Shared responsibility

Anthropic is responsible for these tasks:

* Restricting tunnel access so that only Anthropic can send requests
* Validating your server certificate against your CA before sending requests to your proxy
* Sending Claude’s requests only to tunnels that your organization owns

Your organization is responsible for all content and traffic that transits your tunnel and for these tasks:

* Securing the connect token, the setup token, and the TLS private keys with your secrets-management controls
* Replacing the connect token, the server certificate, and the CA in time, as [Track expiry dates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/maintain#track-expiry-dates) lists
* Requiring OAuth on each MCP server
* Limiting each MCP server to the tools that its purpose requires
* Restricting network access to the proxy and the MCP servers
* Notifying your Anthropic account team if you suspect a compromise

## Tunnel data and encryption keys

When a tunnel client connects, it sends Anthropic this data:

* The tunnel ID
* The names that you gave your routes, such as `docs`
* The versions of the tunnel client and the proxy
* The version of the chart, if you deploy with Helm

If you use [customer-managed encryption keys](https://platform.claude.com/docs/en/manage-claude/cmek), your key encrypts the tunnel names and CA certificates that you add while the key is active. Anthropic’s key encrypts this data:

* The names of your tokens
* Certificate fingerprints
* [Connector URLs](https://claude.com/docs/connectors/custom/add-unlisted#add-a-connector-by-url)

MCP requests and responses follow the [key coverage of the Claude product](https://platform.claude.com/docs/en/manage-claude/cmek-coverage-claude-enterprise) that sends them.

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

  <Card title="Limits and credentials" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits">
    Credential lifetimes and maximums.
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
