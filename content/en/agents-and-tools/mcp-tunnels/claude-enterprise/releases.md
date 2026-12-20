---
title: MCP tunnel releases in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/releases
description: The supported releases with the versions and digests of the Helm chart, the tunnel client image, and the proxy image.
---

Each release of the [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) is listed under its chart version, which `helm list -n mcp-tunnel` shows for an install made with `helm`. On Docker Compose, find your release by the image digests in the deployment directory’s `.env` file.

Before you deploy, [verify the release](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup#verify-the-release). That step is the same on Helm and Docker Compose. To move an install to a later release, follow [Upgrade to a new release](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrade-to-a-new-release).

If you already have a research preview tunnel in claude.ai, first read [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview). The page for such a tunnel shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section.

## Supported releases

Anthropic supports Helm chart 3.0.0 and later. It also supports the images of those releases. Anthropic gives notice before it raises this minimum.

## 3.0.0

Released December 15, 2026. This is the first published release of Helm chart 3 and of the [reference Docker Compose file](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#write-docker-compose-yaml).

| Component | Name | Version | Digest |
| ----- | ----- | ----- | ----- |
| Helm chart | `tunnel` | `3.0.0` | `sha256:0a37c8cdadc366611c92db24d0c13bb616484d036acf7454b1d275fe9d92aa17` |
| Proxy image, which also runs the setup component | `tunnel-gateway` | `v1.0.0` | `sha256:c146ff0fe686494319ef97252d598165e0ae04f75ab0be15b1639bb4db176593` |
| Tunnel client image | `tunnel-client` | `v0.4.9` | `sha256:c2c8d7e0b49f5cd892d76e9912d87a7c543d929425637d7d2fa7a57d1444f94b` |

The images are for `linux/amd64` and `linux/arm64`. A certificate authority (CA) that the setup component creates uses ECDSA P-384.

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

  <Card title="Wrong domain or ID" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id">
    Correct the value that setup stored.
  </Card>
</CardGroup>
