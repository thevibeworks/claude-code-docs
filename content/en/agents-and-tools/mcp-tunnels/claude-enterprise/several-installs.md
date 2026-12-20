---
title: MCP tunnels on several clusters or hosts in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs
description: Serve one tunnel from more than one cluster or host, and add or remove an install.
---

One tunnel can run on several clusters or hosts, each with its own install of the [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works).

## When to use several clusters or hosts

Use several clusters or hosts when you:

* Want the tunnel to keep serving when one cluster or host stops
* Need to move the tunnel by adding an install and then removing the old one

If you already have a research preview tunnel in claude.ai, first read [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview). The page for such a tunnel shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section.

## How several installs work

With two installs, a request can arrive at either one, because any connected tunnel client can receive it. Each install needs the same routes, and each MCP server must accept a request for a session that started through another install.

On Docker Compose, the first host is the one that you set up first. It ran the setup component, unless you use your own server certificate. An added host uses the first host’s server certificate and certificate authority (CA).

## Add a cluster

Read the [best practices for several installs](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#best-practices), then deploy the Helm chart:

<Steps>
  <Step title="Meet the prerequisites">
    Meet the [Helm prerequisites](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup#prerequisites), including the new cluster’s IP allowlist entry and outbound connections.
  </Step>

  <Step title="Choose the replica counts">
    Choose `gateway.replicaCount` (2 by default) for each cluster so that all installs total at most three tunnel clients, one for each pod or host. [Apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change) in each existing cluster whose count changes.
  </Step>

  <Step title="Follow the Helm setup">
    From a new directory, follow the [Helm setup](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup) from start to end with the count from step 2. The page marks each step that differs for another install of an existing tunnel.
  </Step>
</Steps>

## Add a host

An added Docker Compose host runs one tunnel client. Run three at most across all installs, as the [tunnel limits](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-limits) explain. Meet the [Docker Compose prerequisites](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#prerequisites), including the host’s IP allowlist entry and outbound connections.

Then, to add the host, do these steps on it, and don’t run setup or schedule renewal there:

<Steps>
  <Step title="Prepare the deployment directory">
    Take the `.env` values from the first host’s file.

    <Warning>
      If the host already runs a tunnel stack from a directory named `mcp-tunnel`, use another [install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name). The same name replaces that stack’s containers and can overwrite its files.
    </Warning>

    Create the directory and its `.env` file with your tunnel ID, tunnel domain, and image digests.

    ```bash
    mkdir -p mcp-tunnel/config && cd mcp-tunnel
    cat > .env <<'EOF'
    TUNNEL_ID=tnl_01...
    TUNNEL_DOMAIN=abc123.tunnel.anthropic.com
    PROXY_IMAGE=us-docker.pkg.dev/anthropic-public-registry/images/tunnel-gateway@<gateway-digest>
    TUNNEL_CLIENT_IMAGE=us-docker.pkg.dev/anthropic-public-registry/images/tunnel-client@<client-digest>
    EOF
    sudo install -d -m 0700 -o 65532 -g 65532 data
    ```
  </Step>

  <Step title="Copy the first host’s files">
    Copy `docker-compose.yaml`, `config/`, `data/tls.crt`, and `data/tls.key` from the first host.
  </Step>

  <Step title="Protect the TLS files">
    Give both TLS files owner `65532` and mode `0600`. Delete any transfer copy.
  </Step>

  <Step title="Store a connect token">
    Ask an Owner (Owner or Primary Owner) for a connect token named for this host.

    From the deployment directory, store the connect token in `data/connect-token`.

    ```bash
    (
      sudo -v && printf 'Connect token: ' && read -rs TOKEN; echo
      [ -n "$TOKEN" ] && printf %s "$TOKEN" |
        sudo install -m 0400 -o 65532 -g 65532 /dev/stdin data/connect-token &&
        sudo ls -l data/connect-token
    )
    ```

    The listing shows the current time and a size above zero.
  </Step>

  <Step title="Start the stack">
    Run `docker compose up -d` and [check the connection](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#check-the-connection).

    [Test the tunnel with a tool call](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#test-the-tunnel-with-a-tool-call) until the `mcp-proxy` log of this host shows `request completed` with status `200` or `202`.
  </Step>
</Steps>

From now on, [copy each new certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#copy-a-new-certificate) to this host.

## Copy a new certificate to added hosts

When setup issues the server certificate, only the first host renews it (about every 60 days). Requests fail when a copy expires, so alert on each host’s [certificate expiry date](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/maintain#renew-the-server-certificate). After each renewal or new CA, update one added host at a time:

<Steps>
  <Step title="Copy the TLS files">
    Copy `data/tls.crt` and `data/tls.key` from the first host.
  </Step>

  <Step title="Protect the TLS files">
    Give both TLS files owner `65532` and mode `0600`. Delete any transfer copy.
  </Step>

  <Step title="Load the new files">
    [Create both containers again](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change), because a running proxy doesn’t see a file that `mv` or `install` replaced.
  </Step>
</Steps>

If you issue the certificate, [renew your server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#renew-your-server-certificate) on each host.

## Remove one cluster or host

For the last install, [remove the tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/remove-a-tunnel) instead. Otherwise, follow these steps to remove one install, and leave the tunnel and its connectors in place.

Unless a step says otherwise, these rules apply:

* **Helm:** Commands use `values.yaml` and the name `mcp-tunnel`.
* **Docker Compose:** Commands run in the install’s deployment directory.
* **An install with [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name):** Use that name in place of `mcp-tunnel` in each of its steps and commands, including on linked pages.
* **Argo CD or `kubectl apply` (including Kustomize):** Follow the Helm instructions wherever your tool has none of its own.

<Steps>
  <Step title="Find out which installs share the CA">
    [Print the CA fingerprint](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#print-the-ca-fingerprint) of each install of the tunnel, including stopped ones and any that share a cluster or host. Use each install’s own name and cluster context on Helm or its own deployment directory on Docker Compose. An added host uses its first host’s CA.

    Record each install’s fingerprint. Two cases differ:

    * **An added host:** Record each fingerprint of the first host whose certificate it uses.
    * **An install partway through a CA replacement:** Use the old CA’s fingerprint from your records and any new one that the command prints.

    Also record a CA that is still served after a return to the old CA or by an install that prints nothing. **Add an old CA that is still served** in [Revoke an unused certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#revoke-an-unused-certificate) describes both cases.
  </Step>

  <Step title="Move the CA if added hosts stay">
    Skip this step unless you’re removing a first host and keeping added hosts that use its certificate.

    To make an added host the first host, copy everything in `data/` except `connect-token` to it from the first host, with the same owner and mode. Delete any transfer copy, but keep your [backup of `data/`](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#protect-the-data-directory).

    Then, move the [daily renewal](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#schedule-certificate-renewal) to that host. Finally, [create both containers again](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change) there.
  </Step>

  <Step title="Test a remaining install">
    Skip this test only if calls already fail on every install. Repeat the test until the `mcp-proxy` log of a remaining install shows `request completed` with status `200` or `202`. Run the command with that install’s own cluster context, name, and directory.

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
  </Step>

  <Step title="Stop the departing install">
    Use the install’s own cluster context, name, and directory.

    <Tabs>
      <Tab title="Helm">
        On Argo CD, turn off automated sync first. On Argo CD or `kubectl apply`, leave out `helm uninstall` and the `&&` before it.

        ```bash
        kubectl -n mcp-tunnel scale deployment/mcp-tunnel --replicas=0
        kubectl -n mcp-tunnel wait --for=delete pod --timeout=330s \
          -l app.kubernetes.io/instance=mcp-tunnel,app.kubernetes.io/component=gateway &&
          helm uninstall mcp-tunnel -n mcp-tunnel
        ```

        If the wait times out, check `kubectl -n mcp-tunnel get pods` for a stuck pod before you run the commands again.

        Without `helm uninstall`, finish the removal when the pods are gone:

        * **Argo CD:** Delete this install’s Application.
        * **`kubectl apply`:** Delete the resources in this install’s manifests from the cluster.
      </Tab>

      <Tab title="Docker Compose">
        Stop the tunnel client and remove the containers.

        ```bash
        docker compose stop tunnel-client && docker compose down
        ```

        Remove any [daily renewal](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#schedule-certificate-renewal) of this install from the host’s schedule.

        If `docker compose ls -a` shows other projects from this directory, repeat the stop command for each with `-p <name>` after both uses of `docker compose`.
      </Tab>
    </Tabs>
  </Step>

  <Step title="Revoke its tokens">
    If another install shares the connect token, keep that token until you replace it after the last step.

    Ask an Owner to find these tokens by name on the tunnel’s page and revoke them: this install’s own connect token and any setup token that it got.
  </Step>

  <Step title="Revoke its CA if nothing else uses it">
    <Warning>
      When a CA is revoked, requests fail immediately on any install that still uses it, until an Owner adds it again or you replace it.
    </Warning>

    Leave each CA whose fingerprint you recorded for a remaining install or added host. Also leave any new CA that one of them still has to move to. Give the Owner this install’s other fingerprints to match and revoke under **Certificates**.
  </Step>

  <Step title="Delete its credentials">
    Work on the departing install only. If you moved the CA, check that it’s on the new first host before you delete `data/`.

    Delete the credentials so that a new install doesn’t use the CA again. Use the install’s own cluster context, name, and directory.

    <Tabs>
      <Tab title="Helm">
        With `kubectl -n mcp-tunnel get secrets`, find the `mcp-tunnel` Secret and each one that you created for a token, a CA, or a certificate.

        | Secret | What it holds |
        | ----- | ----- |
        | `mcp-tunnel` | CA and server certificate, stored by setup |
        | `tunnel-connect` | Connect token |
        | `tunnel-setup` | Setup token |
        | `tunnel-ca` | Your own CA |
        | `tunnel-tls` | Your own server certificate |

        Change the `delete secret` command to name each one that you found. A name changes when you replace a connect token or your own CA.

        ```bash
        kubectl -n mcp-tunnel delete secret mcp-tunnel tunnel-connect
        kubectl -n mcp-tunnel get pods,secrets
        ```

        Check that the list shows nothing from this install, apart from any renewal pods that stay on Argo CD. If a failed setup Job or its pods remain, remove the Job and its objects.

        ```bash
        kubectl delete job,sa,role,rolebinding,netpol -n mcp-tunnel \
          --field-selector metadata.name=mcp-tunnel-setup
        ```

        With Argo CD, if an object stays, remove its `argocd.argoproj.io/hook-finalizer` finalizer, for example with `kubectl edit`.
      </Tab>

      <Tab title="Docker Compose">
        Delete `data/` by its full path to protect other directories with that name.

        ```bash
        sudo rm -r /path/to/mcp-tunnel/data
        ```
      </Tab>
    </Tabs>

    When no install uses the CA, delete any backup of these credentials.
  </Step>
</Steps>

If another install shares the connect token, finish by [replacing the connect token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-a-connect-token) there.

## Best practices

* **Connect tokens:** Give each install its own, so that revoking one keeps the others connected.
* **CAs:** Each install with a setup token adds a CA, and a tunnel holds at most two. To keep room for a CA replacement, share [your own CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates#choose-who-creates-the-certificates) between clusters.

## Reference

<CardGroup cols={2}>
  <Card title="Configuration" icon="settings" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration">
    Proxy settings and chart values.
  </Card>

  <Card title="Limits and credentials" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits">
    Credential lifetimes and maximums.
  </Card>
</CardGroup>
