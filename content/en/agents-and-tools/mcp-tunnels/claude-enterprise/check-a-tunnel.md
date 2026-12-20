---
title: Check an MCP tunnel in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel
description: Check a tunnel's connection, test it with a tool call, find where a request failed, and print its CA fingerprint.
---

A few commands on each install of the [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) show whether a failure comes from the connection, the certificate, or your MCP server.

For a research preview tunnel in claude.ai (its page shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section), these instructions apply only on release 3.0.0 or later. On an earlier release, follow [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview) or contact your Anthropic account team.

Unless a step says otherwise, these rules apply:

* **Helm:** Commands use `values.yaml` and the name `mcp-tunnel`.
* **Docker Compose:** Commands run in the install’s deployment directory.
* **An install with [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name):** Use that name in place of `mcp-tunnel` in each of its steps and commands, including on linked pages.
* **Argo CD or `kubectl apply` (including Kustomize):** Follow the Helm instructions wherever your tool has none of its own.

## Check the connection

Search the tunnel client’s log for `relay authenticated`, which shows that Anthropic accepted the [connect token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-credentials).

<Tabs>
  <Tab title="Helm">
    ```bash
    kubectl -n mcp-tunnel get pods -l app.kubernetes.io/component=gateway
    kubectl -n mcp-tunnel logs -l app.kubernetes.io/component=gateway -c tunnel-client --prefix --tail=-1 |
      grep -E "relay authenticated|at capacity"
    ```

    Each pod shows `2/2` under `READY`, the `relay authenticated` lines list your route names, and no `at capacity` line appears.
  </Tab>

  <Tab title="Docker Compose">
    ```bash
    docker compose logs tunnel-client | grep -E "relay authenticated|at capacity"
    ```

    The `relay authenticated` lines list your route names, and no `at capacity` line appears.
  </Tab>
</Tabs>

If your output differs, find your case:

* **No log lines in the first seconds:** Run the search again.
* **Still no `relay authenticated` line:** Follow [The tunnel client never connects](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#the-tunnel-client-never-connects).
* **An `at capacity` line:** Follow [The tunnel is at capacity](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#the-tunnel-is-at-capacity), unless it’s an older line from a Helm pod that shows `2/2`.
* **A pod that stays below `2/2`:** Follow [A rollout doesn’t finish](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#a-rollout-does-not-finish).
* **A missing route name:** [Add the route](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/add-a-server#add-the-route).

The lines don’t prove a current connection or a correct domain and certificate. When a server has a connector, [test the tunnel with a tool call](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#test-the-tunnel-with-a-tool-call).

## Test the tunnel with a tool call

Test the tunnel with a member of your organization. The member finds the connector in their connector settings in claude.ai and clicks **Connect** to sign in, as [Add a connector by URL](https://claude.com/docs/connectors/custom/add-unlisted#add-a-connector-by-url) describes. Then, the member asks Claude to use one of the connector’s tools.

Within 2 minutes of the call, run the following command.

<Tabs>
  <Tab title="Helm">
    ```bash
    kubectl -n mcp-tunnel logs -l app.kubernetes.io/component=gateway \
      -c mcp-proxy --prefix --tail=-1 --since=2m | grep "request completed"
    ```
  </Tab>

  <Tab title="Docker Compose">
    ```bash
    docker compose logs --since 2m mcp-proxy | grep "request completed"
    ```
  </Tab>
</Tabs>

Find the line with the connector’s hostname in `request_host`. Your MCP server’s response is in `status`:

* **`200` or `202` at the time of the request:** The tunnel works.
* **`401` before sign-in:** This is normal.
* **No line or another status for the call:** [Find where the request failed](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#find-where-a-request-failed).

With several clusters or hosts, read the log on each, and repeat the call until each one shows a new line, unless your procedure names the install to test.

## Find where a request failed

Read the last 15 minutes of the tunnel client’s and the proxy’s logs.

<Tabs>
  <Tab title="Helm">
    ```bash
    kubectl -n mcp-tunnel logs -l app.kubernetes.io/component=gateway -c tunnel-client --prefix --tail=-1 --since=15m
    kubectl -n mcp-tunnel logs -l app.kubernetes.io/component=gateway -c mcp-proxy --prefix --tail=-1 --since=15m
    ```
  </Tab>

  <Tab title="Docker Compose">
    ```bash
    docker compose logs --since 15m tunnel-client
    docker compose logs --since 15m mcp-proxy
    ```
  </Tab>
</Tabs>

To find where the request failed, check each point of failure in order:

<Steps>
  <Step title="Check the tunnel client’s connection to Anthropic">
    * **Helm:** [Check that each pod is Ready](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#check-the-connection), which takes at least one connection.
    * **Docker Compose:** Run the `doctor` command in [The tunnel client never connects](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#the-tunnel-client-never-connects), and follow the case for its result, even a pass.
  </Step>

  <Step title="Check the TLS handshake between Anthropic and the proxy">
    When it fails, the proxy logs [`tls handshake failed`](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#proxy-logs-tls-handshake-failed) or [`refused inner TLS handshake`](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#proxy-logs-refused-inner-tls-handshake).
  </Step>

  <Step title="Check the proxy’s routing to your MCP server">
    The proxy logs either `request completed` with your server’s status or one of the [Proxy errors](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#routes-and-certificates), which cover `421` and redirects. A `404` can mean a wrong path in the connector URL.
  </Step>
</Steps>

If the logs show nothing for the request, do the organization, certificate, and route checks in [Adding the connector fails, or no tools appear](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#connector-fails).

## Print the CA fingerprint

On a release before 3.0.0, ask your Anthropic account team for the fingerprint of the certificate authority (CA), and revoke no certificate until then.

<Warning>
  When a CA is revoked, requests fail immediately on any install that still uses it, until an Owner adds it again or you replace it.
</Warning>

Print the fingerprint for each install before you ask an Owner (Owner or Primary Owner) to revoke a CA. The 64 hexadecimal characters show which CA under **Certificates** on the tunnel’s page belongs to the install. With your own server certificate, use the **Your own server certificate** tab on any deployment.

<Tabs>
  <Tab title="Helm">
    ```bash
    kubectl -n mcp-tunnel get secret mcp-tunnel -o jsonpath='{.data.ca\.crt}' | base64 -d |
      openssl x509 -noout -fingerprint -sha256 | cut -d= -f2 | tr -d : | tr A-F a-f
    ```
  </Tab>

  <Tab title="Docker Compose">
    Run this command in the deployment directory (on the [first host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#first-host) if you added hosts).

    ```bash
    sudo cat data/ca.crt | openssl x509 -noout -fingerprint -sha256 | cut -d= -f2 | tr -d : | tr A-F a-f
    ```
  </Tab>

  <Tab title="Your own server certificate">
    Use the `ca.crt` of the CA that signed this install’s deployed `tls.crt`, which might not be your newest CA.

    From the directory that holds `ca.crt`, print its SHA-256 fingerprint.

    ```bash
    openssl x509 -in ca.crt -noout -fingerprint -sha256 | cut -d= -f2 | tr -d : | tr A-F a-f
    ```
  </Tab>
</Tabs>

## Reference

<CardGroup cols={2}>
  <Card title="Configuration" icon="settings" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration">
    Proxy settings and chart values.
  </Card>

  <Card title="Setup repairs" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs">
    Run setup again or revoke an unused CA.
  </Card>
</CardGroup>
