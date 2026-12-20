---
title: Add an MCP server to a tunnel in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/add-a-server
description: Add a route for another MCP server to a running tunnel, and add the server as a custom connector.
---

To serve another MCP server, you add a route to your [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works), and an Owner (Owner or Primary Owner) adds a connector in claude.ai. If the server has a route but no connector, only [add the connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/add-a-server#add-the-connector).

If you already have a research preview tunnel in claude.ai, first read [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview). The page for such a tunnel shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section.

## Add the route

The tunnel stack needs at least one [route to a server](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works). Each route follows these rules:

* **Name:** Use lowercase letters, digits, and hyphens.
* **Internal URL:** Use the form `scheme://host:port` with no path. An `https://` URL also needs `include_system_cas` or a mounted `ca_file` from the [proxy settings](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#proxy-settings).
* **Server:** Route only to MCP servers that [require OAuth](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security#require-authentication) and, if sign-in needs it, to their authorization server. That server needs a route for [OAuth sign-in through a tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth) if it’s inside your network or its source-IP allowlist blocks Anthropic.

With [more than 100 routes](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-limits), the tunnel client can’t connect, and none of its routes work.

To add the route, follow these steps on each cluster or host that runs the tunnel stack. With Argo CD, turn off automated sync for these steps.

<Steps>
  <Step title="Check the proxy’s server certificate">
    A wildcard certificate, such as the one from the setup component, covers the route’s new hostname. With any other kind, [renew your server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#renew-your-server-certificate) with one that also covers it.
  </Step>

  <Step title="Map the name to the server">
    The route is one line, as in `docs: http://docs-mcp.example.corp:8080`.

    <Warning>
      A route exposes each path on its internal host and port to Claude and to any process that can reach the proxy.
    </Warning>

    Add the route for your deployment:

    * **Helm, Argo CD, or `kubectl apply`:** Add it under `gateway.config.routes` in your chart values.
    * **Docker Compose:** Add it under `routes` in `config/mcp-proxy.yaml`, and add its name under `servers` in `config/tunnel-client.yaml`, as in `- name: docs`.
  </Step>

  <Step title="Check the proxy settings">
    All routes share the [proxy settings](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#proxy-settings), so keep what your other servers need. Reuse any existing `upstream` key, and read a dot as a nested key. Make each change that applies under `gateway.config` in your chart values, or in `config/mcp-proxy.yaml` on Docker Compose:

    | If the route uses | Change |
    | ----- | ----- |
    | `https://` with a public certificate authority (CA) or one that you added to the proxy’s image | Set `upstream.tls.include_system_cas` to `true`. |
    | `https://` with any other private CA | Set `upstream.tls.ca_file` to a bundle that holds this CA, mounted in the proxy’s container as the proxy settings show. Keep any CA that’s already in the bundle. |
    | An address outside the allowed ranges, by default the RFC 1918 private ranges | Add the narrowest range that covers it to `upstream.allowed_ips`. The list replaces the default, so include the ranges that your other servers use. |

    With the Helm chart’s [egress policy](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#egress-policy) on, the top-level value `networkPolicy.egress.mcpServers` also needs the server. The first entry ends the default rule that allows all pods in the release’s namespace, so if the list is empty, add your other servers too.
  </Step>

  <Step title="Apply the change">
    [Apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change) to the running tunnel stack.
  </Step>
</Steps>

## Add the connector

Each MCP server needs one custom connector. Its URL joins the route name, the tunnel domain from the tunnel’s page, and the server’s path, as in `https://docs.abc123.tunnel.anthropic.com/mcp`.

If the OAuth authorization server is inside your network or its source-IP allowlist blocks Anthropic, first find its case:

* **No route on the tunnel:** [Set up OAuth sign-in](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth) in place of the following steps.
* **A route and no [split metadata](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#publish-split-metadata):** [Set the Tunnel OAuth configuration](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#set-the-tunnel-oauth-configuration) in place of the following steps.
* **A route and split metadata:** Check that `authorization_servers` in this MCP server’s `/.well-known/oauth-protected-resource` lists that route’s hostname, or sign-in can fail. If it does, continue. If it doesn’t, edit that document as step 4 of [Publish split metadata](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#publish-split-metadata) shows.

Give an Owner the connector URL, the [authentication settings](https://claude.com/docs/connectors/custom/add-unlisted#choose-authentication-settings) to choose, and any OAuth client ID. To add the connector, the Owner then follows these steps:

<Steps>
  <Step title="Start a custom connector">
    In claude.ai, go to **Organization settings > Connectors** and click **Add** or **Add connector**. Select the custom connector option. If the dialog asks for a type, select **Web**.
  </Step>

  <Step title="Enter the URL, name, and authentication settings">
    Enter the connector URL, check or enter the name, and then choose the authentication settings.
  </Step>

  <Step title="Add the connector">
    Leave **Tunnel OAuth configuration** off and click **Add**.
  </Step>
</Steps>

To confirm that the route works, [test the tunnel with a tool call](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#test-the-tunnel-with-a-tool-call).

## Reference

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
</CardGroup>
