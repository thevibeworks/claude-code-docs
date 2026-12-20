---
title: Set up OAuth sign-in through an MCP tunnel in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth
description: Make OAuth sign-in work for MCP servers reached through an MCP tunnel when the authorization server is private or blocks Anthropic.
---

If only your network can reach an MCP server’s OAuth authorization server (your identity provider), members can’t sign in from Claude. To make sign-in work, send Claude’s calls to the authorization server through the tunnel too.

Skip this setup if your authorization server is public, publishes public endpoint URLs, and has no source-IP allowlist that blocks Anthropic.

## Prerequisites

You need the following:

* A running tunnel, [set up with Helm](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup) or [set up with Docker Compose](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose), with a configuration that you can edit and a route to the MCP server
* An Owner (Owner or Primary Owner) to add the MCP server’s connector
* The authorization server’s metadata, usually at `/.well-known/oauth-authorization-server` or `/.well-known/openid-configuration`

## Register an OAuth client if you need one

You need [your own OAuth client](https://claude.com/docs/connectors/custom/add-unlisted#choose-authentication-settings) if the authorization server supports neither dynamic client registration nor Claude’s OAuth client, which uses a Client ID Metadata Document. Register it with that server, set its [callback URL](https://claude.com/docs/connectors/building/authentication#callback-urls) to `https://claude.ai/api/mcp/auth_callback`, and record the client ID.

With **Tunnel OAuth configuration**, use dynamic client registration or your own OAuth client. When the Owner turns the setting on, the form selects **Your own OAuth client**.

## Choose how Claude finds the endpoints

A sign-in has two callers:

* **The member’s browser** calls the authorization endpoint, which must be public or on a corporate network that the device is on.
* **Claude** calls the metadata, the token endpoint, and any dynamic client registration endpoint. Each must be public or on a tunnel hostname.

A [tunnel hostname](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#route-the-authorization-server-through-the-tunnel) accepts connections only from Claude, so a browser can’t load it.

By default, Claude reads the URLs from two metadata documents: the authorization server’s metadata and the MCP server’s `/.well-known/oauth-protected-resource`. Sign-in then fails if a private authorization server lists internal hostnames, which is usual. It also fails if a public one’s source-IP allowlist blocks Anthropic’s [outbound IP addresses](https://platform.claude.com/docs/en/api/ip-addresses#outbound-ip-addresses). In either case, choose one method:

| Method | Use when | Trade-off |
| ----- | ----- | ----- |
| **Tunnel OAuth configuration:** A connector setting holds the URLs, and the documents stay as they are. | Clients on your own network read either metadata document to sign in, you can’t edit both, or you prefer no tunnel hostnames in them. Also use it if your authorization server adds its own issuer to the redirect after sign-in, as Keycloak does. | You need a new connector, so connected members have to connect again. |
| **Split metadata:** The documents list one hostname for browsers and a tunnel hostname for Claude. | None of those cases applies. | The `issuer` changes for each application that validates it, and connected members might need to connect again. |

## Route the authorization server through the tunnel

Both methods need this route. Its name plus the tunnel domain from the tunnel’s page in claude.ai forms a tunnel hostname, such as `https://auth.abc123.tunnel.anthropic.com` for a route named `auth`. The URL has no port, and the route needs no connector.

To add the route, follow these steps on each cluster or host that runs the tunnel stack. With Argo CD, turn off automated sync for these steps.

<Steps>
  <Step title="Add the route">
    If you can, route to an address that serves only the OAuth endpoints.

    <Warning>
      A route exposes each path on its internal host and port to Claude and to any process that can reach the proxy.
    </Warning>

    Add the route for your deployment:

    * **Helm, Argo CD, or `kubectl apply`:** Add it under `gateway.config.routes` in your chart values.
    * **Docker Compose:** Add it under `routes` in `config/mcp-proxy.yaml`, and add its name under `servers` in `config/tunnel-client.yaml`, as in `- name: auth`.

    In this excerpt, `docs` is the MCP server and `auth` is the authorization server:

    ```yaml
    routes:
      docs: http://docs-mcp.example.corp:8080
      auth: https://sso.example.corp:8443
    ```
  </Step>

  <Step title="Let the proxy connect to the authorization server">
    All routes share the [proxy settings](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#proxy-settings), so keep what your other servers need. Reuse any existing `upstream` key, and read a dot as a nested key. Make each change that applies under `gateway.config` in your chart values, or in `config/mcp-proxy.yaml` on Docker Compose:

    | If the route uses | Change |
    | ----- | ----- |
    | `https://` with a public certificate authority (CA) or one that you added to the proxy’s image | Set `upstream.tls.include_system_cas` to `true`. |
    | `https://` with any other private CA | Set `upstream.tls.ca_file` to a bundle that holds this CA, mounted in the proxy’s container as the proxy settings show. Keep any CA that’s already in the bundle. |
    | An address outside the allowed ranges, by default the RFC 1918 private ranges | Add the narrowest range that covers it to `upstream.allowed_ips`. The list replaces the default, so include the ranges that your other servers use. |

    With the Helm chart’s [egress policy](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#egress-policy) on, the top-level value `networkPolicy.egress.mcpServers` also needs the server. The first entry ends the default rule that allows all pods in the release’s namespace, so if the list is empty, add your other servers too.
  </Step>

  <Step title="Check the proxy’s server certificate">
    A wildcard certificate, such as the one from the setup component, covers the route’s new hostname. With any other kind, [renew your server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#renew-your-server-certificate) with one that also covers it.
  </Step>

  <Step title="Apply the change">
    [Apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change) to the running tunnel stack.
  </Step>
</Steps>

Then, complete only the method that you chose: [set the Tunnel OAuth configuration](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#set-the-tunnel-oauth-configuration) or [publish split metadata](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#publish-split-metadata).

## Set the Tunnel OAuth configuration

After the [authorization server has a route](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#route-the-authorization-server-through-the-tunnel), collect the values for an Owner:

<Steps>
  <Step title="Collect the values">
    Copy each endpoint’s path, such as `/oauth/token`, unchanged from the authorization server’s metadata.

    | Field | What to enter |
    | ----- | ----- |
    | **Issuer** | The `https://` issuer identifier in the server’s metadata and tokens. It can be internal, because Claude uses it for validation and doesn’t connect to it. Example: `https://sso.example.corp:8443` |
    | **Authorization endpoint** | The `https://` sign-in URL, public or on your corporate network, with the host and port that members’ browsers use. It can’t be under `tunnel.anthropic.com`. Example: `https://sso.example.corp/authorize` |
    | **Token endpoint** | The endpoint’s `https://` URL on the route’s tunnel hostname. Example: `https://auth.abc123.tunnel.anthropic.com/oauth/token` |
    | **Registration endpoint (optional)** | The same kind of URL as **Token endpoint**. It’s required for dynamic client registration and must be blank with your own OAuth client. Example: `https://auth.abc123.tunnel.anthropic.com/oauth/register` |
    | **Requested scopes** | The scopes that Claude requests at sign-in, separated by spaces. Include `offline_access` if the authorization server’s metadata lists it, so that members stay connected. With dynamic client registration, Claude registers the scopes that the MCP server’s `401` response names. If it names none, Claude registers those that its protected-resource document lists in `scopes_supported`. Each scope here has to be among them. Otherwise, use your own OAuth client. Example: `openid docs:read docs:write offline_access` |

    The token and registration fields can instead take a public `https://` URL that Claude can reach. That URL must have the same origin (scheme, host, and port) as **Authorization endpoint**. The fields accept only URLs on that origin or under `tunnel.anthropic.com`, because Claude sends the token exchange and the client credentials to them.
  </Step>

  <Step title="Hand the values to an Owner">
    Check the values, because they’re fixed after the Owner adds the connector. Then, hand them over.

    Give an Owner the connector URL, the [authentication settings](https://claude.com/docs/connectors/custom/add-unlisted#choose-authentication-settings) to choose, and any OAuth client ID. The connector URL is the MCP server’s tunnel hostname plus its path.
  </Step>
</Steps>

To add the connector with these values, the Owner follows these steps:

<Steps>
  <Step title="Remove any existing connector">
    <Warning>
      After you remove a connector, each member has to connect again.
    </Warning>

    If the MCP server already has a connector, remove it in [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors).
  </Step>

  <Step title="Start a custom connector">
    In claude.ai, go to **Organization settings > Connectors** and click **Add** or **Add connector**. Select the custom connector option. If the dialog asks for a type, select **Web**.
  </Step>

  <Step title="Enter the URL, name, and authentication settings">
    Enter the connector URL, check or enter the name, and then choose the authentication settings.
  </Step>

  <Step title="Turn on the setting">
    If the dialog has **Advanced**, open it. With OAuth as the **Sign-in method**, turn on **Tunnel OAuth configuration** under **OAuth client**.
  </Step>

  <Step title="Enter the values">
    <Warning>
      You can’t change these values later. To correct one, remove the connector and add it again.
    </Warning>

    Enter the values and any client ID. Then, click **Add** and [verify the sign-in](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#verify).
  </Step>
</Steps>

## Publish split metadata

After the [authorization server has a route](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#route-the-authorization-server-through-the-tunnel), edit both metadata documents to send Claude to it.

<Steps>
  <Step title="Check what the edits affect">
    <Warning>
      After these edits, every client that reads the two documents gets tunnel hostnames. Clients on your own network, such as Claude Code on a member’s computer, then can’t sign in.
    </Warning>

    If you have such clients, [set the Tunnel OAuth configuration](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/oauth#set-the-tunnel-oauth-configuration) in place of these steps. The edits also change `issuer` to the route’s tunnel hostname, so check each other application that validates it.
  </Step>

  <Step title="Prepare for the new issuer">
    To prepare for the new `issuer`, make each change that applies:

    * **The MCP server:** If the authorization server puts `issuer` in its tokens, make the MCP server accept both the old and the new value.
    * **The redirect after sign-in:** Make any `iss` value ([RFC 9207](https://www.rfc-editor.org/rfc/rfc9207)) in it exactly match the new `issuer`, or Claude refuses the sign-in.
  </Step>

  <Step title="Edit the authorization server’s document">
    Edit `/.well-known/oauth-authorization-server`. If the server publishes only `/.well-known/openid-configuration`, edit that instead. If the new `issuer` has a path, such as `/realms/example`, edit `/.well-known/oauth-authorization-server/realms/example`. Choose each hostname by who calls it:

    * **Claude:** Use the route’s tunnel hostname for `issuer`, the token and registration endpoints, and any revocation or userinfo endpoint.
    * **Browsers:** For `authorization_endpoint`, use a hostname that browsers can reach.
    * **The MCP server:** Keep `jwks_uri` and any introspection endpoint on a hostname that the MCP server can reach.

    Keep `S256` in `code_challenge_methods_supported`, as in this excerpt:

    ```json
    {
      "issuer": "https://auth.abc123.tunnel.anthropic.com",
      "authorization_endpoint": "https://sso.example.corp/authorize",
      "token_endpoint": "https://auth.abc123.tunnel.anthropic.com/oauth/token",
      "registration_endpoint": "https://auth.abc123.tunnel.anthropic.com/oauth/register",
      "code_challenge_methods_supported": ["S256"]
    }
    ```
  </Step>

  <Step title="Edit the MCP server’s document">
    In `/.well-known/oauth-protected-resource`, point `authorization_servers` at the same tunnel hostname. Use the new `issuer` exactly, including any path, as in this excerpt:

    ```json
    {
      "resource": "https://docs.abc123.tunnel.anthropic.com/mcp",
      "authorization_servers": ["https://auth.abc123.tunnel.anthropic.com"]
    }
    ```
  </Step>

  <Step title="Have Claude read the documents">
    Find the case for the MCP server’s connector:

    * **No connector:** Ask an Owner to [add the connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/add-a-server#add-the-connector) with **Tunnel OAuth configuration** off.
    * **A connector with Tunnel OAuth configuration on:** Members have to connect again after this change. Ask an Owner to remove the connector and add it again with the setting off.
    * **Any other connector:** Wait 5 minutes, so that Claude [reads the metadata again](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#metadata-changes) at the next sign-in.
  </Step>
</Steps>

## Verify

On a device that can reach the authorization endpoint, [connect the connector](https://claude.com/docs/connectors/custom/add-unlisted#add-a-connector-by-url) from your own connector settings in claude.ai. After you sign in and approve access, the connector shows as connected. If it doesn’t, find the symptom in the [sign-in troubleshooting entries](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#oauth-sign-in).

To check the server’s tools too, [test the tunnel with a tool call](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#test-the-tunnel-with-a-tool-call).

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
