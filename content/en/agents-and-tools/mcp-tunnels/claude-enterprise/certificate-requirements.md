---
title: MCP tunnel certificate requirements in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificate-requirements
description: The requirements that your own CA and server certificate must meet.
---

These requirements apply to [your own certificates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates). A successful upload doesn’t prove that your certificate authority (CA) meets them all, so also [check any server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#check-a-server-certificate) that you issue from it.

## CA certificate requirements

Rows that name a [certificate option](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates#choose-who-creates-the-certificates) apply only to it. For a new CA, use ECDSA P-384.

| Item | Requirement |
| ----- | ----- |
| File | One PEM-encoded certificate of at most 8 kB |
| Type | A private, self-signed root |
| Use | Dedicated to the tunnel |
| Validity | Within its validity period |
| Validity, **Your own CA** | More than 90 days remain (see [Replace your own CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca#replace-your-own-ca)) |
| Signature | SHA-256 or stronger |
| Key, **Your own CA** | ECDSA only (no passphrase) |
| Key, **Your own server certificate** | RSA (2,048 bits or larger) or ECDSA |
| ECDSA curve | Named curve P-256, P-384, or P-521 |
| `BasicConstraints` | `CA:TRUE`, marked critical |
| `KeyUsage` | Includes `keyCertSign` |
| `SubjectKeyIdentifier` | Present |

Two kinds of CA don’t meet the type requirement:

* **Intermediate CA:** It uploads without an error, but each request fails when the tunnel has no other CA.
* **Publicly trusted root:** Anthropic refuses it.

## Server certificate requirements

These requirements apply only when you issue the server certificate.

| Item | Requirement |
| ----- | ----- |
| Files | `tls.crt` and `tls.key`, both PEM-encoded |
| Issuer | Signed directly by a CA that is active on the tunnel (added and not revoked or expired) |
| Validity | Within its validity period |
| Signature | SHA-256 or stronger |
| Key | RSA (2,048 bits or larger) or ECDSA on the named curve P-256, P-384, or P-521 |
| Key passphrase | None |
| `AuthorityKeyIdentifier` | Present and matches the CA’s `SubjectKeyIdentifier` |
| Subject Alternative Name | Either a DNS name for each [route’s hostname](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) or the wildcard `*.<your-tunnel-domain>`, which covers all routes |
| `ExtendedKeyUsage` | Includes `serverAuth`, if the extension is present |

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

  <Card title="Security model" icon="shield" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security">
    What a tunnel protects and what remains.
  </Card>

  <Card title="Setup repairs" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs">
    Run setup again or revoke an unused CA.
  </Card>

  <Card title="Releases" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/releases">
    Versions and digests.
  </Card>
</CardGroup>
