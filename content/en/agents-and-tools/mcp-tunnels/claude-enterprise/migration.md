---
title: MCP tunnel migration in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration
description: Upgrade a tunnel to a new release, or move from a research preview tunnel in claude.ai.
---

The steps for moving a tunnel to the current release depend on what it runs now, and the wrong steps can cut it off.

## Who needs to migrate

Migrate if a tunnel doesn’t run one of the [supported releases](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/releases#supported-releases) or needs a later one. The tunnel’s page in [**Organization settings > Tunnels**](https://claude.ai/admin-settings/tunnels) shows your starting point.

| The tunnel’s page shows | Starting point | What to do |
| ----- | ----- | ----- |
| A **Connect tokens** section, no **Beta** badge, and no **Beta token** | Release 3.0.0 or later | [Upgrade to a new release](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrade-to-a-new-release) |
| No **Connect tokens** section and no banner | The research preview, in an organization without access | Ask your account team for [access to MCP tunnels](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#get-access), and then check the page again |
| The banner “This is a beta tunnel” | Helm chart 2 (or earlier) or the research preview’s Docker Compose file | [Replace the tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#replace-a-research-preview-tunnel) |
| “Use connect tokens for this tunnel” or a **Beta token** | A `3.0.0-alpha` release of the chart | [Upgrade an alpha release](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrade-an-alpha-release) |
| The same | Release 3.0.0 or later, upgraded from alpha | [Upgrade to a new release](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrade-to-a-new-release) |

For the last three rows, choose by the banner or token, not the badge, and first read [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview).

## Upgrade to a new release

To upgrade, do these steps for each install of the [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works), and change no file until the release passes verification.

If you already have a research preview tunnel in claude.ai, first read [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview). The page for such a tunnel shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section.

Unless a step says otherwise, these rules apply:

* **Helm:** Commands use `values.yaml` and the name `mcp-tunnel`.
* **Docker Compose:** Commands run in the install’s deployment directory.
* **An install with [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name):** Use that name in place of `mcp-tunnel` in each of its steps and commands, including on linked pages.
* **Argo CD or `kubectl apply` (including Kustomize):** Follow the Helm instructions wherever your tool has none of its own.

<Steps>
  <Step title="Verify the release">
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

  <Step title="Rebuild any images that you built">
    If you added a forward proxy’s CA to the images, [rebuild those images](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#keep-your-images-current) on the new release and pin the new digests.
  </Step>

  <Step title="Prepare the new release">
    <Tabs>
      <Tab title="Helm">
        <Warning>
          Don’t deploy chart 3 over a research preview install of chart 2. With Argo CD or applied `helm template` output, nothing stops it from replacing that install, so check the install that you name against [Earlier versions](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#earlier-versions).
        </Warning>

        From the directory that holds `values.yaml`, render the chart to `rendered.yaml` with the chart version and digest that you verified.

        ```bash
        helm template mcp-tunnel \
          oci://us-docker.pkg.dev/anthropic-public-registry/charts/tunnel:<chart-version>@<chart-digest> \
          -n mcp-tunnel \
          -f values.yaml > rendered.yaml
        ```

        Continue only if each `image` in `rendered.yaml` has a digest that you verified or built for this release.
      </Tab>

      <Tab title="Docker Compose">
        Use only digests that you verified or built, because the daily renewal also runs the image in `PROXY_IMAGE`. For `PROXY_IMAGE` and `TUNNEL_CLIENT_IMAGE` in `.env`, find each image’s case:

        * **An image that you pinned in the previous step:** Keep it.
        * **Any other image:** Set the new digest.
      </Tab>
    </Tabs>
  </Step>

  <Step title="Apply the change">
    On Kubernetes, use and record the new release’s chart version and digest, which later changes need.

    To keep a single Docker Compose host serving, [apply the change with no gap](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change-with-no-gap). Otherwise, [apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change).
  </Step>

  <Step title="Test the tunnel">
    [Test the tunnel with a tool call](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#test-the-tunnel-with-a-tool-call).
  </Step>
</Steps>

## Upgrading from research preview

A research preview tunnel in claude.ai keeps working. Before you follow its row in [Who needs to migrate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#who-needs-to-migrate), check these points:

<Steps>
  <Step title="Check your access">
    If your organization has access, the tunnel’s page shows a **Beta** badge or a **Beta token**. If you see neither, ask your Anthropic account team for [access to MCP tunnels](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#get-access). Research preview access doesn’t carry over.
  </Step>

  <Step title="Check for a Tunnels API key">
    If you installed with this key, ask an Owner (Owner or Primary Owner) to revoke it before you start and after each later use of such a key. The Owner clicks **Manage keys** under **Tunnels API** in **Organization settings > Tunnels**.

    Helm records the key in its release history Secrets, so it stays recoverable from the cluster until it’s revoked.
  </Step>

  <Step title="Check the IP allowlist">
    Your organization’s [IP allowlist](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/network-requirements#ip-allowlist) applies to connect tokens, so an install that uses one needs an entry. It doesn’t limit where a research preview tunnel’s token works.
  </Step>

  <Step title="Check for a Beta token">
    On release 3.0.0 or later, don’t rotate it for an upgrade, because that disconnects the tunnel clients that use it.
  </Step>
</Steps>

### Replace a tunnel marked “This is a beta tunnel”

You can’t upgrade this tunnel in place, so replace it, and [keep the old tunnel working](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#until-you-replace-the-tunnel) until then. Never change the old install’s chart, because with Argo CD or `helm template` nothing stops chart 3 from replacing it.

<Steps>
  <Step title="Set up a new tunnel">
    For the new install only, use the [name `mcp-tunnel-3`](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name) in place of `mcp-tunnel` in each step and command, and keep its files in their own directory. Next to the old install, follow the [Helm setup](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup) or [Docker Compose setup](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose) through the test tool call.
  </Step>

  <Step title="Add the new connectors">
    The new domain gives each connector a new URL, so this step and the next two move members to new connectors. Ask an Owner to [add each connector](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/add-a-server#add-the-connector) that you didn’t add during setup. Keep the old ones until step 4.
  </Step>

  <Step title="Move members to the new connectors">
    Ask members to connect again.
  </Step>

  <Step title="Remove the old connectors">
    Wait until members connect, and then have the old connectors removed. In [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors), an Owner removes each custom connector that points at the old domain.
  </Step>

  <Step title="Stop the old install">
    <Warning>
      A removal command that names `mcp-tunnel-3` or runs in its directory acts on the new install.
    </Warning>

    Do this for each install of the old tunnel, and use the install’s own name (`mcp-tunnel` by default).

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
        In the old install’s directory, run `docker compose down`. Then, remove its renewal job from the host’s schedule.
      </Tab>
    </Tabs>
  </Step>

  <Step title="Archive the old tunnel">
    <Warning>
      Archiving is permanent.
    </Warning>

    Ask the Owner to open the tunnel with the old domain and select **Archive** in its three-dot menu. It has no connect or setup tokens to revoke first.
  </Step>

  <Step title="Delete the old credentials">
    For each install of the old tunnel, delete the credentials with commands that don’t name `mcp-tunnel-3`:

    * **Helm:** Delete the old install’s Secret, which by default is `mcp-tunnel` in the `mcp-tunnel` namespace.
    * **Docker Compose:** Delete the old install’s `data/` directory by its full path.
  </Step>
</Steps>

#### Until you replace the tunnel

The old tunnel’s server certificate expires after 90 days, so check that [renewal on Helm](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/deploy-helm#certificate-renewal) or [renewal on Docker Compose](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/deploy-compose#certificate-renewal) runs. If a token or key leaks, [respond for a research preview tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-leak#if-you-have-a-research-preview-tunnel).

### Upgrade an alpha release

A `3.0.0-alpha` release uses different values and image names, so contact your Anthropic account team for the steps before you create a token or upgrade. The tunnel keeps its ID, domain, and connectors, but the upgrade can cut long calls.

## Earlier versions

The research preview’s chart 2 is named `mcp-tunnel`, its proxy image is `mcp-proxy`, and it has no tunnel client image.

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

  <Card title="Troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting">
    Match a symptom or an error to its fix.
  </Card>
</CardGroup>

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

  <Card title="Setup repairs" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs">
    Run setup again or revoke an unused CA.
  </Card>

  <Card title="Releases" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/releases">
    Versions and digests.
  </Card>

  <Card title="Wrong domain or ID" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id">
    Correct the value that setup stored.
  </Card>

  <Card title="Certificate requirements" icon="lock" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificate-requirements">
    Rules for your CA and server certificate.
  </Card>
</CardGroup>
