---
title: Wrong MCP tunnel domain or ID in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id
description: Steps to correct a tunnel domain or ID that setup stored.
---

The setup component stores the tunnel domain and ID at its first run and can’t check the domain. When a troubleshooting fix sends you here, follow these steps in order.

For a research preview tunnel in claude.ai (its page shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section), these instructions apply only on release 3.0.0 or later. On an earlier release, follow [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview) or contact your Anthropic account team.

An Owner (Owner or Primary Owner) opens the tunnel’s page from [**Organization settings > Tunnels**](https://claude.ai/admin-settings/tunnels) in claude.ai.

Unless a step says otherwise, these rules apply:

* **Helm:** Commands use `values.yaml` and the name `mcp-tunnel`.
* **Docker Compose:** Commands run in the install’s deployment directory.
* **An install with [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name):** Use that name in place of `mcp-tunnel` in each of its steps and commands, including on linked pages.
* **Argo CD or `kubectl apply` (including Kustomize):** Follow the Helm instructions wherever your tool has none of its own.

## Edit the value

With Argo CD, turn off automated sync first, because it deploys each edit immediately. With Argo CD, also record `setup.skip`, and set it to `false`.

Then, have an Owner read the values on the correct tunnel’s page. Edit each wrong value, and don’t deploy it yet:

* **Helm:** `tunnel.domain` or `tunnel.id` in your values
* **Docker Compose:** `TUNNEL_DOMAIN` or `TUNNEL_ID` in the [first host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#first-host)’s `.env`

## Get credentials for the correct tunnel

Skip to [Deploy the correct value](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id#deploy-the-correct-value) if only the domain was wrong. Also skip to that section if all of these are true:

* This install’s connect token is on the correct tunnel’s page.
* Its [certificate authority (CA) fingerprint](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#print-the-ca-fingerprint) is there, not revoked.
* Setup never passed with another tunnel’s setup token.

### Store a connect token

Skip this section where the connect token is on the correct tunnel’s page. Otherwise, ask an Owner for one there. On an added host, wait until a later step links here.

<Tabs>
  <Tab title="Helm">
    <Steps>
      <Step title="Record the old Secret’s name">
        Record the old Secret’s name from `tunnel.connectTokenSecret`.
      </Step>

      <Step title="Create the new Secret">
        Store the new connect token in a new Secret.

        ```bash
        (
          printf 'Connect token: '; read -rs TOKEN; echo
          [ -n "$TOKEN" ] && printf %s "$TOKEN" |
            kubectl -n mcp-tunnel create secret generic "tunnel-connect-$(date +%Y%m%d%H%M)" \
              --from-file=connect-token=/dev/stdin
        )
        ```

        `kubectl` prints the new Secret’s name.
      </Step>

      <Step title="Switch to the new Secret">
        Set `tunnel.connectTokenSecret` to the new name.
      </Step>
    </Steps>
  </Tab>

  <Tab title="Docker Compose">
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
  </Tab>
</Tabs>

### Let the correct tunnel trust your CA

Follow only the steps for your CA.

#### With your own CA or server certificate

If you [supplied the CA or the server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates), have an Owner look for the CA on the correct tunnel’s page:

* **The CA is revoked there:** Don’t add it. [Replace the revoked CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca#if-the-ca-was-revoked), and use the old fingerprint in steps 2 and 3 of [Revoke the unused credentials](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id#revoke-the-unused-credentials).
* **The CA isn’t there:** Ask the Owner to [add the CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#add-a-ca-to-the-tunnel).

Then, [deploy the correct value](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id#deploy-the-correct-value).

#### With a CA that setup created

If setup created the CA, it needs room under the [tunnel maximums](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-limits) and a setup token on the correct tunnel. To get both, follow these steps:

<Steps>
  <Step title="Make room for the CA if needed">
    If an Owner finds two other CAs under **Certificates** that aren’t revoked, [revoke an unused certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#revoke-an-unused-certificate) on that tunnel.
  </Step>

  <Step title="Get a setup token">
    Ask the Owner for a setup token.
  </Step>

  <Step title="On Helm, store the setup token">
    Create the setup token’s Secret, and paste the token at the prompt.

    ```bash
    kubectl -n mcp-tunnel delete secret tunnel-setup --ignore-not-found
    (
      printf 'Setup token: '; read -rs TOKEN; echo
      [ -n "$TOKEN" ] && printf %s "$TOKEN" |
        kubectl -n mcp-tunnel create secret generic tunnel-setup \
          --from-file=setup-token=/dev/stdin
    )
    ```

    `kubectl` prints `secret/tunnel-setup created`.
  </Step>
</Steps>

## Deploy the correct value

Follow only the steps for your server certificate, then [test the tunnel with a tool call](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#test-the-tunnel-with-a-tool-call).

### With your own server certificate

Setup doesn’t run with this option. An install made with `kubectl apply` always uses it. To deploy the correct value, follow these steps:

<Steps>
  <Step title="Check the domain in the certificate">
    [Check the certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#check-a-server-certificate) against the correct domain.

    On Docker Compose, also print each host’s names with `sudo openssl x509 -in data/tls.crt -noout -ext subjectAltName`, and compare them with that domain.
  </Step>

  <Step title="Renew the certificate if a check fails">
    If a check fails, [renew your server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#renew-your-server-certificate) for that domain.
  </Step>

  <Step title="Correct any added host">
    On Docker Compose, correct `.env` on each added host with a wrong value, because it still takes calls and fails them. For a new ID, also [store a connect token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id#store-a-connect-token) there.
  </Step>

  <Step title="Apply the change">
    [Apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change) in the cluster or, on Docker Compose, on each host whose `.env` or token changed, one at a time.
  </Step>
</Steps>

### With a server certificate that setup issues

Remove the stored domain and run setup, even if only the ID is wrong. Setup needs no valid setup token unless you got one for the correct tunnel. If setup fails, [correct the setup error](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#setup-errors) and repeat the command or sync.

<Tabs>
  <Tab title="Helm">
    <Warning>
      After you remove the stored domain, new pods can’t start until setup passes.
    </Warning>

    To remove the stored domain and run setup, do these steps in order:

    <Steps>
      <Step title="Prepare the command">
        Unless you use Argo CD, prepare this command without running it. Use your recorded [chart version and digest](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#helm-upgrade-options), and add `--set setup.force=true` after `-f values.yaml`.

        ```bash
        helm upgrade mcp-tunnel \
          oci://us-docker.pkg.dev/anthropic-public-registry/charts/tunnel:<chart-version>@<chart-digest> \
          -n mcp-tunnel \
          -f values.yaml &&
          kubectl -n mcp-tunnel rollout status deployment/mcp-tunnel &&
          kubectl -n mcp-tunnel get pods -l app.kubernetes.io/component=gateway
        ```
      </Step>

      <Step title="Remove the stored domain">
        ```bash
        kubectl -n mcp-tunnel patch secret mcp-tunnel -p '{"data":{"tunnel-domain":null}}'
        ```
      </Step>

      <Step title="Run setup immediately">
        Immediately run the prepared command. With Argo CD, start a full sync with no `setup.force` instead.
      </Step>

      <Step title="Wait for the rollout">
        When setup has passed, wait until any rollout has ended and `kubectl -n mcp-tunnel get pods -l app.kubernetes.io/component=gateway` lists no `Terminating` pod.
      </Step>

      <Step title="Restart the pods">
        Run `kubectl -n mcp-tunnel rollout restart deployment/mcp-tunnel`, because the upgrade doesn’t always replace the pods.
      </Step>
    </Steps>
  </Tab>

  <Tab title="Docker Compose">
    If only an added host has the wrong value, skip these steps. On that host, correct `.env` and, for a new ID, [store a connect token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id#store-a-connect-token). Then, [copy the first host’s certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#copy-a-new-certificate) to that host only, which applies the change.

    Otherwise, to remove the stored domain and run setup, do these steps in order:

    <Steps>
      <Step title="Remove the stored domain">
        On the first host, remove the stored domain.

        ```bash
        sudo rm data/tunnel-domain
        ```
      </Step>

      <Step title="Run setup immediately">
        Immediately run setup. Without a setup token for the correct tunnel, run only `docker compose run --rm -T setup`. Otherwise, use the following command.

        From the deployment directory, run the setup component, which writes its CA and the proxy’s server certificate to `data/` and keeps a CA that it finds there. Paste the setup token at the prompt.

        ```bash
        (
          printf 'Setup token: '; read -rs API_TOKEN; echo
          export API_TOKEN
          docker compose run --rm -T -e API_TOKEN setup </dev/null
        )
        ```

        The log ends with `init completed successfully`.
      </Step>

      <Step title="Update the first host">
        [Apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change).
      </Step>

      <Step title="Correct each added host">
        On each host that you added from this one, correct `.env` and, for a new ID, [store a connect token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id#store-a-connect-token).
      </Step>

      <Step title="Copy the new certificate">
        [Copy the new certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#copy-a-new-certificate) to those hosts, which applies the change.
      </Step>
    </Steps>
  </Tab>
</Tabs>

If an Owner finds this install’s [CA fingerprint](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#print-the-ca-fingerprint) revoked under **Certificates** on the correct tunnel, [replace the CA that setup created](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca#replace-the-ca-that-setup-created) now. Record the old fingerprint, and use it in steps 2 and 3 of [Revoke the unused credentials](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id#revoke-the-unused-credentials).

## Revoke the unused credentials

Always do step 1. Skip steps 2 and 3 unless another tunnel (the wrong tunnel) is involved: this install or an added host used its ID or tokens, setup ran for it, or it lists the CA.

<Warning>
  When a CA is revoked, requests fail immediately on any install that still uses it, until an Owner adds it again or you replace it.
</Warning>

Revoke a CA only on the wrong tunnel, and keep each token or CA that one of its installs still uses.

<Steps>
  <Step title="Revoke the setup tokens that you got">
    Have an Owner revoke each setup token that you got for the correct tunnel (under **Setup tokens**), unless it’s already revoked. On Helm, delete any `tunnel-setup` Secret.
  </Step>

  <Step title="Compare the CA fingerprints">
    Print the CA fingerprint of this install and of the wrong tunnel’s installs, including stopped ones, each with its own name. Keep this install’s CA on the wrong tunnel if another install there prints the same fingerprint.
  </Step>

  <Step title="Revoke credentials on the wrong tunnel">
    On the wrong tunnel’s page, have an Owner revoke the tokens that this install and its added hosts used there and, unless you keep it, the CA with this install’s fingerprint.
  </Step>

  <Step title="Delete the old Secret if you replaced it">
    If you stored a new connect token on Helm, delete the old Secret that you recorded. Keep the `mcp-tunnel` Secret.
  </Step>

  <Step title="Restore your Argo CD settings">
    With Argo CD, restore `setup.skip` and automated sync.
  </Step>
</Steps>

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
