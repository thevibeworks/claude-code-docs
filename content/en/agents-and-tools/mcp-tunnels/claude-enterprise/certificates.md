---
title: Your own certificates for MCP tunnels in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates
description: Use your own certificate authority or server certificate with an MCP tunnel.
---

With your own certificates, you create the certificate authority (CA) and, optionally, the server certificate for the [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works)’s proxy. An Owner (Owner or Primary Owner) adds the CA in claude.ai, so the stack needs a connect token but no setup token and no access to `api.anthropic.com`.

## When to use your own certificates

Use your own certificates when you:

* Can’t give a deployment a setup token or access to `api.anthropic.com`
* Must keep the CA key out of the deployment, which requires your own server certificate
* Deploy with `kubectl apply` or Kustomize, which also requires your own server certificate
* Want several clusters to share one CA, which a setup token doesn’t allow

Use a [setup token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-credentials) when none of these applies.

## How your own certificates work

The options differ in what you leave to the stack’s setup component.

| Option | Who creates and adds the CA | Where the CA key is | Who issues and renews the server certificate |
| ----- | ----- | ----- | ----- |
| Setup token | The setup component | In the deployment | The setup component |
| Your own CA | You, then an Owner | In the deployment | The setup component |
| Your own server certificate | You, then an Owner | In your own certificate system | You |

For a new install, follow a setup page from its start.

<CardGroup cols={2}>
  <Card title="Set up with Helm" icon="rocket" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup">
    Use Helm, Argo CD, `kubectl apply`, or Kustomize.
  </Card>

  <Card title="Set up with Docker Compose" icon="rocket" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose">
    Deploy on a Linux host.
  </Card>
</CardGroup>

## Considerations

* **Server certificate:** If you issue it, you [check and renew the certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates).
* **CA expiry:** Under any option, you [replace the CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca) in time. For the deadline, see [Track expiry dates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/maintain#track-expiry-dates).
* **Running installs:** To [change the certificate option](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#change-the-certificate-option), a second install replaces the first.

## Availability

Your own certificates have the same [availability as MCP tunnels](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#availability).

## Reference

<CardGroup cols={2}>
  <Card title="Certificate requirements" icon="lock" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificate-requirements">
    Rules for your CA and server certificate.
  </Card>

  <Card title="Limits and credentials" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits">
    Credential lifetimes and maximums.
  </Card>
</CardGroup>
