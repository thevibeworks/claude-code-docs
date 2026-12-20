---
title: MCP servers for self-hosted Claude Managed Agents
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/mcp-servers
description: Choose which MCP servers your agents can connect to, including MCP servers on your private network.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

Model Context Protocol (MCP) servers give agents tools for working in other systems, such as an issue tracker. Your self-hosted Claude Managed Agents server connects to them from inside your network, so agents can use internal tools without an [MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/overview). It connects only to hosts on your allowlist, which starts empty.

## When to use MCP servers

Use MCP servers when you:

* Want agents to read or update data in a service that your team uses
* Have internal tools that are reachable only from your network

## Allow an MCP server

To give an agent an MCP server’s tools, allow the host before you save the agent:

1. In your [settings file](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#where-settings-go), add the MCP server’s exact hostname. A hostname doesn’t cover its subdomains. If the file already has an `mcp` section, edit that one.

   ```yaml
   mcp:
     allowed_hostnames:
       - mcp.example.com
   ```

2. If the host runs other services, add the port to the entry, as in `mcp.example.com:443`. Without a port, anyone who can save an agent can point it at any port on that host.

3. [Apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file).

4. Add the MCP server’s URL to the agent with the [MCP connector](https://platform.claude.com/docs/en/managed-agents/mcp-connector). The URL must use HTTPS unless the host is a loopback address.

If the host isn’t on the allowlist, saving the agent returns a `400` error with `MCP server URL host "{host}" is not allowed`.

## Reach a private address

By default, your server connects to an allowed hostname only at a public address. If the name resolves only to private addresses, you can save the agent, but its [MCP tools are missing](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#mcp-tools-missing).

### Trust a private certificate authority

If your own certificate authority signed the host’s certificate, save the authority’s certificate as `ca.pem` and give it to your server first. Then, allow the host and apply that change.

<Tabs>
  <Tab title="Kubernetes">
    If your server values file already sets `server.trustedCA.configMapName`, add the certificate to that ConfigMap’s `ca.pem`. Otherwise, set that value to `cma-trusted-ca` and create the ConfigMap:

    ```bash
    kubectl -n cma-server create configmap cma-trusted-ca --from-file=ca.pem
    ```
  </Tab>

  <Tab title="Docker Compose">
    If `.env` already sets `SSL_CERT_FILE`, add the certificate to the file that it names. Otherwise, mount the certificate in your server’s container:

    1. Put `ca.pem` beside `docker-compose.yml` and run `chmod go+r ca.pem`.
    2. In `docker-compose.yml`, uncomment the mount to `/etc/cma-server/ca.pem`. If the `cma-server` service has its own `volumes:` list, add the mount there too.
    3. In `.env`, set `SSL_CERT_FILE=/etc/cma-server/ca.pem`.
    4. In a terminal with no `ANTHROPIC_`, `CMA_`, `SSL_CERT_`, or proxy variables set, run `docker compose up -d --force-recreate cma-server`. Use the same `COMPOSE_FILE` value or `-f` options that started the stack.
  </Tab>
</Tabs>

### Allow a private hostname

Use a hostname when it resolves to an address in `10.0.0.0/8`, `172.16.0.0/12`, or `192.168.0.0/16`.

<Warning>
  List a hostname as private only if you control its DNS records. Whoever controls them can point your server at other private addresses in your network.
</Warning>

Add the hostname to `mcp.allowed_hostnames` and, without a port, to `mcp.private_hostnames`:

```yaml
mcp:
  allowed_hostnames:
    - mcp.internal.example.com
  private_hostnames:
    - mcp.internal.example.com
```

Then, [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file).

### Allow a private IP address

Use an IP address when the MCP server is in another address range or you don’t control its DNS records. List the address only if you trust your other allowed MCP servers, because they can redirect requests to it.

Add the address to `mcp.allowed_hostnames`, apply the change, and use the address in the agent’s MCP server URL. The MCP server’s certificate must include the address.

## Use OAuth credentials

If an MCP server uses OAuth, store its tokens in an `mcp_oauth` [vault credential](https://platform.claude.com/docs/en/managed-agents/vaults). Your server needs the following to store and refresh them:

* **Encrypted storage:** Your server refuses the credential unless it has an encryption key or a [secret manager](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#secret-manager). The Kubernetes and Docker Compose installs set the encryption key.
* **Access to the token endpoint:** Add the token endpoint’s exact hostname to `mcp.allowed_hostnames`. Otherwise, your server can’t refresh the access token, and the agent loses access when it expires.

## Considerations

* **Responses over 8 MiB are refused:** The model reads an error instead of the tool’s result.
* **Long results are shortened:** Your server stores up to 8 MiB, but the model might read only part of it. To store less, lower `mcp.max_result_bytes` in the [MCP server settings](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#mcp-servers).

## Next steps

<CardGroup cols={2}>
  <Card title="Authenticate with vaults" icon="lock" href="https://platform.claude.com/docs/en/managed-agents/vaults">
    Store the credentials that your MCP servers require.
  </Card>
</CardGroup>
