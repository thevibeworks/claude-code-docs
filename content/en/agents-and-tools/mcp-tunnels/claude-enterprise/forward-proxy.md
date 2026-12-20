---
title: Set up a forward proxy for an MCP tunnel in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy
description: Send the tunnel stack's outbound connections through your network's HTTP forward proxy, including one that intercepts TLS.
---

The setup component and the tunnel client of the [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) can connect to Anthropic through your network’s HTTP forward proxy. That proxy is separate from the stack’s own proxy, `mcp-proxy`.

## Prerequisites

For a new install, follow this page before you start the [Helm setup](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup) or [Docker Compose setup](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose). For any install, you need the following:

* If you already wrote them, as for a running stack or a failed setup, the [`values.yaml` file](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup#write-values-yaml) on Helm or the [`docker-compose.yaml` and `.env` files](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#write-the-deployment-files) on Docker Compose
* The address of a forward proxy that allows the stack’s [connections to Anthropic](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/network-requirements#outbound-connections)
* A path for other outbound connections, such as image pulls
* An entry for the forward proxy’s egress address on your organization’s [IP allowlist](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/network-requirements#ip-allowlist), if it has one
* Docker, [cosign 3 or later](https://docs.sigstore.dev/cosign/system_config/installation/), a container registry, your choice of [certificate option](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates#choose-who-creates-the-certificates), and your network team’s copy of the forward proxy’s root certificate authority (CA) certificate, if you [build images for TLS interception](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#add-the-ca-to-the-images)

## Choose what the forward proxy inspects

If the forward proxy doesn’t intercept TLS, you only [set the forward proxy’s address](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#set-the-address), [configure the forward proxy](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#configure-the-forward-proxy), and [continue the deployment](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#continue-the-deployment).

If it intercepts TLS, it can read any setup token. A setup token’s holder can add or revoke a CA on the tunnel.

<Warning>
  If the forward proxy inspects all connections, it can also read the connect token and your tunnel hostnames. A holder of both tokens can impersonate the stack’s proxy, so revoke the setup token after setup.
</Warning>

Choose which [tunnel tokens](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-credentials) it can read:

| Choice | Use when | Trade-off |
| ----- | ----- | ----- |
| Exempt the tunnel client | You want to hide the connect token. The forward proxy sees only the setup component’s requests and its setup token. | Two hostnames need an exemption. [Tenant Restrictions](https://support.claude.com/en/articles/13198485-enforce-network-level-access-control-with-tenant-restrictions) don’t apply to the exempt connections, which carry no Tenant Restrictions header. |
| Inspect all connections | You trust the forward proxy with both tokens. Don’t use it otherwise. | The forward proxy needs WebSocket settings. Once the tunnel client’s image trusts its CA, it can also send its own requests to your MCP servers, so [require OAuth on each server](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security#require-authentication). |

Inspection doesn’t let the forward proxy read MCP requests or responses. They travel inside the inspected connection in a second TLS session, between Anthropic and `mcp-proxy`.

## Set the forward proxy’s address

If you haven’t written this install’s own files yet, skip this section.

Give the setup component and the tunnel client the forward proxy’s address in the `HTTPS_PROXY` environment variable:

* Start the address with `http://`.
* Don’t set `HTTP_PROXY`. You need no `NO_PROXY`, because only connections to Anthropic use the forward proxy.
* If the forward proxy requires credentials, prefer a rule that lets the stack through without them.

<Tabs>
  <Tab title="Helm">
    With Argo CD, turn off automated sync on a running stack until you verify the result.

    Merge the following values into `values.yaml`, and reuse existing keys, such as `tunnel`. Keep credentials out of the address, because the pod spec and the Helm history store it.

    Leave out `networkPolicy` unless you use the [chart’s egress policy](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#egress-policy). If you do, list your own MCP servers, including those in the release’s namespace, because the first `mcpServers` entry ends the default rule that allows pods there.

    With that policy, also allow the forward proxy:

    * **A new install, as in the sample:** Give `anthropic` the forward proxy’s IP ranges and port.
    * **A running stack:** Leave `anthropic` unchanged until a [second egress policy change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#finish-the-egress-policy), because a new value can cut the old pods’ connections. Add the forward proxy under `mcpServers` with its `cidr` and `port`.

    ```yaml values.yaml
    setup:
      extraEnv:
        - {name: HTTPS_PROXY, value: "http://proxy.example.corp:3128"}
    tunnel:
      client:
        extraEnv:
          - {name: HTTPS_PROXY, value: "http://proxy.example.corp:3128"}
    networkPolicy:
      egress:
        enabled: true
        anthropic: {port: 3128, cidrs: [10.20.0.15/32]}
        mcpServers:
          - {labels: {app: docs-mcp}, namespace: docs, port: 8080}
          - {cidr: 10.0.12.7/32, port: 9000}
    ```
  </Tab>

  <Tab title="Docker Compose">
    In `docker-compose.yaml`, add a line such as `HTTPS_PROXY: http://proxy.example.corp:3128` under `environment` for each of these services:

    * **`tunnel-client`:** Use its existing `environment` key.
    * **`setup`:** Add an `environment` key. If you deleted this service to use your own server certificate, skip it.
  </Tab>
</Tabs>

## Add the forward proxy’s CA to the images

An image whose connections are inspected must trust the forward proxy’s CA. That trust lets the forward proxy read tokens, so build only the images that your [inspection choice](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#choose-what-it-inspects) needs. The two images are `tunnel-client` and `tunnel-gateway`, which runs the setup component and `mcp-proxy`.

If the setup component created a running install’s CA, use the setup token column even after you revoke the token. A later setup run can fail without the forward proxy’s CA.

| Your choice | With a setup token | With [your own certificates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates) and no setup token |
| ----- | ----- | ----- |
| Exempt the tunnel client | `tunnel-gateway` | None, so skip to [Configure the forward proxy](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#configure-the-forward-proxy) |
| Inspect all connections | Both images | `tunnel-client` |

You’re responsible for [keeping the images that you build current](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#keep-your-images-current). To add the CA to the images, follow these steps:

<Steps>
  <Step title="Verify the published images">
    Verify the release, and keep the digests. Your images have no signature from Anthropic, so this check covers only the published ones.

    Anthropic’s release workflow signs the Helm chart and both images, `tunnel-gateway` (the proxy) and `tunnel-client`. Helm, Argo CD, and Docker don’t check these signatures, so check them before each install or upgrade.

    Take the chart version and the three digests from [MCP tunnel releases](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/releases), not from the registry, because older signed releases also pass the signature check. Use the version and digests in place of the placeholders in each command, here and in later steps. Each digest starts with `sha256:`. If the signing identity changes, the releases page gives the new value for `--certificate-identity-regexp`.

    With cosign 3 or later, check the signatures and the provenance.

    ```bash
    (
      set -- \
        --certificate-identity-regexp '^https://github\.com/anthropics/(mcp-gateway|tunnel)/\.github/workflows/publish\.yml@refs/heads/main$' \
        --certificate-oidc-issuer https://token.actions.githubusercontent.com
      for REF in \
        us-docker.pkg.dev/anthropic-public-registry/charts/tunnel@<chart-digest> \
        us-docker.pkg.dev/anthropic-public-registry/images/tunnel-gateway@<gateway-digest> \
        us-docker.pkg.dev/anthropic-public-registry/images/tunnel-client@<client-digest>
      do
        cosign verify "$@" "$REF" > /dev/null &&
          cosign verify-attestation --type slsaprovenance1 "$@" "$REF" > /dev/null &&
          echo "Verified $REF" || exit 1
      done
    )
    ```

    Count the `Verified` lines:

    * **Three:** Deploy by these digests. To use a [private registry](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-your-own-registry), copy the release to it.
    * **Fewer:** Don’t deploy the release. Find the fix under [Verification fails](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#verification-fails).
  </Step>

  <Step title="Save the forward proxy’s CA certificate">
    In an empty directory, save the certificate in PEM format as `forward-proxy-ca.crt`. Include no private key and no other CA.
  </Step>

  <Step title="Write the Dockerfile">
    In the same directory, create this file.

    ```dockerfile Dockerfile
    # check=skip=InvalidDefaultArgInFrom
    ARG IMAGE
    FROM ${IMAGE}
    COPY --chmod=644 forward-proxy-ca.crt /etc/ssl/certs/forward-proxy-ca.crt
    ```
  </Step>

  <Step title="Build and push the images">
    Copy only the commands that you need, and replace these values:

    * `linux/amd64`: The platform of your nodes or host
    * `<gateway-digest>` and `<client-digest>`: The digests that you verified
    * `registry.example.corp`: Your registry
    * `<chart-version>-1`: A new tag of your choice for each build

    ```bash
    docker build --platform linux/amd64 --build-arg IMAGE=us-docker.pkg.dev/anthropic-public-registry/images/tunnel-gateway@<gateway-digest> \
      -t registry.example.corp/tunnel-gateway:<chart-version>-1 . &&
      docker push registry.example.corp/tunnel-gateway:<chart-version>-1

    docker build --platform linux/amd64 --build-arg IMAGE=us-docker.pkg.dev/anthropic-public-registry/images/tunnel-client@<client-digest> \
      -t registry.example.corp/tunnel-client:<chart-version>-1 . &&
      docker push registry.example.corp/tunnel-client:<chart-version>-1
    ```
  </Step>

  <Step title="Pin your digests">
    If you haven’t written this install’s own files yet, record each image’s repository and digest, and skip the rest of this step.

    Point the deployment at each image that you built for the forward proxy, if any.

    <Tabs>
      <Tab title="Helm">
        In `values.yaml`, reuse the existing `gateway` and `tunnel` keys. Set `repository` and `digest` under each image’s key: `gateway.image` for `tunnel-gateway` and `tunnel.client.image` for `tunnel-client`.

        List a pull Secret under `imagePullSecrets`, and create it before you deploy. When you render the chart, check that the images have your digests.
      </Tab>

      <Tab title="Docker Compose">
        In `.env`, set `PROXY_IMAGE` for `tunnel-gateway` and `TUNNEL_CLIENT_IMAGE` for `tunnel-client`, each as `<repository>@<digest>`. Sign in to your registry on each host.
      </Tab>
    </Tabs>
  </Step>
</Steps>

## Configure the forward proxy

Ask your network team for the required [forward proxy settings](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/network-requirements#forward-proxy-settings). Every forward proxy must set no time or size limit on the connection.

If the stack is already running, also ask them to keep the direct route to Anthropic open until you [check that the tunnel client uses the forward proxy](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#check-the-forward-proxy).

## Continue the deployment

To continue the deployment, use the first case that applies to this install:

| Case | What to do |
| ----- | ----- |
| **A failed setup** | [Run setup again](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#run-setup-again). As soon as setup passes, continue with the following sections. |
| **A new install that you started with the steps to add a cluster or host** | Continue [Add a cluster](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#add-a-cluster) or [Add a host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#add-a-host) from where you stopped, so you’re done here. |
| **A new install** | Follow [Set up with Helm](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup) or [Set up with Docker Compose](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose) from its start or, if you already started it, from where you stopped. That page covers the rest, including revoking any setup token as soon as setup passes, so you’re done here. |
| **A running stack** | [Apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change). Then, continue with the following sections. |

If your install has [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name), use it in place of `mcp-tunnel` in the following commands.

### Revoke the setup token

Revoke any setup token as soon as setup passes, and check the tunnel’s CAs. On Docker Compose, skip the Secret and its command.

A running install doesn’t need the token. If you stored one for this install, first delete its Secret, which doesn’t revoke the token. Leave that install’s `certificates.setupTokenSecret` value in place, because later upgrades and syncs work without the Secret.

```bash
kubectl -n mcp-tunnel delete secret tunnel-setup
```

If no setup token was created for the tunnel, skip the following steps.

<Warning>
  Until the setup token is revoked or expires, its holder can add or revoke a CA on the tunnel.
</Warning>

To revoke a setup token and check the tunnel’s CAs, do these steps once for each token:

<Steps>
  <Step title="Revoke the token">
    If the token isn’t revoked yet, ask an Owner to revoke it under **Setup tokens** on the tunnel’s page.
  </Step>

  <Step title="Print the CA fingerprints">
    [Print the CA fingerprint](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#print-the-ca-fingerprint) of each install of the tunnel, including stopped ones and any that share a cluster or host. Use each install’s own name and cluster context on Helm or its own deployment directory on Docker Compose. An added host uses its first host’s CA.
  </Step>

  <Step title="Compare the fingerprints with the tunnel’s page">
    Ask the Owner to compare the fingerprints with **Certificates** on the tunnel’s page, because revoking the token doesn’t remove a CA that it added. Don’t expect a forward proxy’s CA among them.
  </Step>
</Steps>

If nobody can account for a listed CA, work with an Owner to follow [Revoke an unused certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#revoke-an-unused-certificate), which first rules out an old CA that an install still serves. If the CA is still unexplained after that check, also [respond to a compromised MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise), even if the Owner revoked it.

### Finish what failed

After a failed setup, finish the install or procedure that failed, and then finish the rest of the repair that you followed.

### Check that the tunnel client uses the forward proxy

A tunnel client without the forward proxy’s address connects directly to Anthropic. It passes the [connection checks in Verify](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#verify), but it loses its connection when the egress policy or your network team closes the direct route. Keep that route open until this check passes.

Run the tunnel client’s `doctor` command, which shows how the client connects to Anthropic.

<Tabs>
  <Tab title="Helm">
    Wait until the rollout ends and `kubectl -n mcp-tunnel get pods -l app.kubernetes.io/component=gateway` shows no old pod.

    Then, run this command on each pod in that list. Replace `<pod>` with the pod’s name.

    ```bash
    kubectl -n mcp-tunnel exec <pod> -c tunnel-client -- \
      /tunnel-client doctor --config /etc/tunnel-client/config/tunnel-client-config.yaml
    ```
  </Tab>

  <Tab title="Docker Compose">
    Run this command in the deployment directory.

    ```bash
    docker compose exec tunnel-client /tunnel-client doctor --config /etc/tunnel-client/config.yaml
    ```
  </Tab>
</Tabs>

The check passes when each of the two `relay.anthropic.com` hostnames has a `path` line that names the forward proxy and an `auth` line that starts with `OK`. The `path` lines start with `SKIP`, because the `auth` check tests the connection. If the check doesn’t pass, stop, fix the cause, and run the command again:

* **A hostname has no `path` line that names the forward proxy:** [Set the forward proxy’s address](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#set-the-address) for the tunnel client. On Helm, it goes under `tunnel.client.extraEnv`. Remove any `NO_PROXY` entry that matches the hostname. Then, [apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change).
* **An `auth` line starts with `FAIL`:** Run the command again first, because a deployment at Anthropic can cause a brief failure. If it fails again, check the address and the [forward proxy settings](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/network-requirements#forward-proxy-settings), and look up the message in [Tunnel client errors](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#tunnel-client-connection).

### Finish the egress policy on a running stack

If you added the forward proxy under `mcpServers` in the chart’s egress policy, make a second change, which removes the pods’ direct route to Anthropic. Make it only after the check shows that each pod [uses the forward proxy](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/forward-proxy#check-the-forward-proxy):

<Steps>
  <Step title="Point the Anthropic rule at the forward proxy">
    In `values.yaml`, give `networkPolicy.egress.anthropic` the forward proxy’s IP ranges and port.
  </Step>

  <Step title="Remove the temporary entry">
    Remove only the forward proxy from `networkPolicy.egress.mcpServers`.
  </Step>

  <Step title="Apply the change">
    [Apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change) to the running tunnel stack.
  </Step>
</Steps>

## Verify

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
    Run this command in the deployment directory.

    ```bash
    docker compose logs tunnel-client | grep -E "relay authenticated|at capacity"
    ```

    The `relay authenticated` lines list your route names, and no `at capacity` line appears.
  </Tab>
</Tabs>

If your output differs, find your case in [Check the connection](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#check-the-connection). Then, [test the tunnel with a tool call](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#test-the-tunnel-with-a-tool-call).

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
