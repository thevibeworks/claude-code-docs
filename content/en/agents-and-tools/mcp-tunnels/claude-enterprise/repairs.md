---
title: MCP tunnel setup repairs in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs
description: Steps to run setup again or with a new token, revoke an unused CA, and switch to a CA that setup added.
---

Run setup or revoke a certificate authority (CA) only when a step or fix sends you here. An Owner (Owner or Primary Owner) opens the tunnel’s page from [**Organization settings > Tunnels**](https://claude.ai/admin-settings/tunnels) in claude.ai.

For a research preview tunnel in claude.ai (its page shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section), these instructions apply only on release 3.0.0 or later. On an earlier release, follow [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview) or contact your Anthropic account team.

Unless a step says otherwise, these rules apply:

* **Helm:** Commands use `values.yaml` and the name `mcp-tunnel`.
* **Docker Compose:** Commands run in the install’s deployment directory.
* **An install with [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name):** Use that name in place of `mcp-tunnel` in each of its steps and commands, including on linked pages.
* **Argo CD or `kubectl apply` (including Kustomize):** Follow the Helm instructions wherever your tool has none of its own.

## Create a lost Docker Compose data directory again

If all of `data/` was lost, how you get it back depends on whether you have a current backup.

### Restore a backup

If all of `data/` was lost on Docker Compose and you have a current [backup of `data/`](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#protect-the-data-directory), follow these steps:

<Steps>
  <Step title="Restore the directory">
    Restore `data/` with the same owner and mode.
  </Step>

  <Step title="Update the server certificate">
    The restored server certificate can be expired, so use the first case that matches:

    * **Your own server certificate:** Copy the current one with the copy command in [Set up the certificates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#set-up-the-certificates).
    * **An added host:** [Copy the certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#copy-a-new-certificate) from the first host.
    * **The first host:** From the deployment directory, run the [renewal command](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#schedule-certificate-renewal), `docker compose run --rm -T setup renew-cert --output=dir:/data --renew-before=720h`.
  </Step>

  <Step title="Create the containers again">
    [Create both containers again](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change).
  </Step>
</Steps>

### Rebuild without a backup

Without a current backup, follow these steps to rebuild `data/`:

<Steps>
  <Step title="Create the directory">
    Run `sudo install -d -m 0700 -o 65532 -g 65532 data`.
  </Step>

  <Step title="Store the connect token">
    [Store your connect token again](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#start-the-stack), but don’t start the stack.
  </Step>

  <Step title="Put the certificates back">
    Use the case that fits:

    * On the first host, copy your own CA with the command in [Set up the certificates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#set-up-the-certificates).
    * With your own server certificate, use the copy command in [Set up the certificates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#set-up-the-certificates) on any host.
    * With a CA that setup created, [run setup with a new token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#run-setup-with-a-new-token) on the first host.
    * On an added host, unless you use your own server certificate, [copy the certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#copy-a-new-certificate) from the first host instead.
  </Step>

  <Step title="Create the containers again">
    Skip this step if [Switch to a CA that setup added](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#switch-to-a-new-ca) already did it. Otherwise, after setup passes or after the copy, [create both containers again](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change).
  </Step>

  <Step title="Revoke a replaced connect token">
    If the token is new, have an Owner [revoke the old token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-a-connect-token#revoke-the-old-token).
  </Step>
</Steps>

## Run setup again

Setup doesn’t run if your [certificate option](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates#choose-who-creates-the-certificates) is your own server certificate, which `kubectl apply` requires. If setup needs a token, such as to add its CA to the tunnel, and has none that is valid, [run setup with a new token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#run-setup-with-a-new-token) instead.

<Warning>
  Keep the `mcp-tunnel` Secret on Helm and Argo CD, and keep `data/` on Docker Compose. They can hold a CA already on the tunnel, which setup keeps.
</Warning>

To run setup again, follow the tab for your deployment tool.

<Tabs>
  <Tab title="Helm">
    * **The first install failed:** If `helm history mcp-tunnel -n mcp-tunnel` shows only a failed revision 1, run `helm uninstall mcp-tunnel -n mcp-tunnel`, which keeps that Secret. Then, [install the chart](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup#install-the-chart) again.
    * **An upgrade failed:** Leave the release installed, and run the same `helm upgrade` again.
    * **Any other case:** Leave the release installed, and [apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change). With your own CA, add `--set setup.force=true` after `-f values.yaml` to run setup.
  </Tab>

  <Tab title="Argo CD">
    1. Set `setup.skip: false`.
    2. Start a full sync. After a failed sync, start it as in [An Argo CD sync fails at setup](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#an-argo-cd-sync-fails-at-setup).
    3. With your own CA, set `setup.skip` back to `true`.
  </Tab>

  <Tab title="Docker Compose">
    Run setup only on the [first host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#first-host). On an added host, it can add a second CA to the tunnel and replace that host’s certificate.

    If setup needs no token, as with your own CA, run only `docker compose run --rm -T setup`. Otherwise, or if you got a new setup token, use the following command.

    From the deployment directory, run the setup component, which writes its CA and the proxy’s server certificate to `data/` and keeps a CA that it finds there. Paste the setup token at the prompt.

    ```bash
    (
      printf 'Setup token: '; read -rs API_TOKEN; echo
      export API_TOKEN
      docker compose run --rm -T -e API_TOKEN setup </dev/null
    )
    ```

    The log ends with `init completed successfully`.
  </Tab>
</Tabs>

When setup passes, finish any install or procedure that it interrupted. If setup passes and interrupted nothing, check whether to [switch to a CA that setup added](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#switch-to-a-new-ca).

## Run setup with a new token

To replace a setup token that is missing or that setup failed with, follow these steps:

<Steps>
  <Step title="Get a setup token">
    Ask an Owner to create a [setup token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-credentials) for this tunnel under **Setup tokens**.
  </Step>

  <Step title="Store the token on Helm">
    Skip this step on Docker Compose, where setup prompts for the token. If the old Secret holds the wrong credential, first record which one.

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

  <Step title="Run setup">
    Setup doesn’t run if your [certificate option](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates#choose-who-creates-the-certificates) is your own server certificate, which `kubectl apply` requires. If the new token fails the same way, contact your Anthropic account team.

    <Warning>
      Keep the `mcp-tunnel` Secret on Helm and Argo CD, and keep `data/` on Docker Compose. They can hold a CA already on the tunnel, which setup keeps.
    </Warning>

    To run setup again, follow the tab for your deployment tool.

    <Tabs>
      <Tab title="Helm">
        * **The first install failed:** If `helm history mcp-tunnel -n mcp-tunnel` shows only a failed revision 1, run `helm uninstall mcp-tunnel -n mcp-tunnel`, which keeps that Secret. Then, [install the chart](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup#install-the-chart) again.
        * **An upgrade failed:** Leave the release installed, and run the same `helm upgrade` again.
        * **Any other case:** Leave the release installed, and [apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change). With your own CA, add `--set setup.force=true` after `-f values.yaml` to run setup.
      </Tab>

      <Tab title="Argo CD">
        1. Set `setup.skip: false`.
        2. Start a full sync. After a failed sync, start it as in [An Argo CD sync fails at setup](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#an-argo-cd-sync-fails-at-setup).
        3. With your own CA, set `setup.skip` back to `true`.
      </Tab>

      <Tab title="Docker Compose">
        Run setup only on the [first host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#first-host). On an added host, it can add a second CA to the tunnel and replace that host’s certificate.

        If setup needs no token, as with your own CA, run only `docker compose run --rm -T setup`. Otherwise, or if you got a new setup token, use the following command.

        From the deployment directory, run the setup component, which writes its CA and the proxy’s server certificate to `data/` and keeps a CA that it finds there. Paste the setup token at the prompt.

        ```bash
        (
          printf 'Setup token: '; read -rs API_TOKEN; echo
          export API_TOKEN
          docker compose run --rm -T -e API_TOKEN setup </dev/null
        )
        ```

        The log ends with `init completed successfully`.
      </Tab>
    </Tabs>

    When setup passes, finish any install or procedure that it interrupted. Then, do the next step.
  </Step>

  <Step title="Revoke the token">
    Do this step when setup passes.

    Have an Owner revoke each setup token that you got for this install (under **Setup tokens**), unless it’s already revoked. On Helm, delete any `tunnel-setup` Secret.

    If setup added a CA, or the procedure that sent you here goes on to serve a new certificate, [check the tunnel’s CAs](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/security#monitor-changes) after that certificate is served. Otherwise, check them now.
  </Step>
</Steps>

An API key or token that you stored by mistake stays valid. If it’s a connect token that an install uses, [replace the connect token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-a-connect-token) instead of revoking it. Otherwise, revoking it cuts off its other uses, so check for them, then have it revoked. A setup token that belongs to another tunnel is on that tunnel’s page.

Then, unless setup interrupted a CA replacement, check whether to [switch to a CA that setup added](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#switch-to-a-new-ca).

## Revoke an unused certificate

Revoke a CA only after you find that no install uses it:

<Steps>
  <Step title="List the CAs in use">
    [Print the CA fingerprint](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#print-the-ca-fingerprint) of each install of the tunnel, including stopped ones and any that share a cluster or host. Use each install’s own name and cluster context on Helm or its own deployment directory on Docker Compose. An added host uses its first host’s CA.
  </Step>

  <Step title="Add an old CA that is still served">
    The proxy can use an old CA that the command doesn’t print. Add the old fingerprint from your records in either case:

    * A CA replacement failed or isn’t finished, or a CA was lost, and a proxy, including one on an added host, might still serve the old server certificate.
    * An install that has ever connected to this tunnel prints either nothing or a fingerprint that an Owner doesn’t find under **Certificates**.

    If you went back to the old CA, and a proxy, including one on an added host, might still serve a certificate from the new one, add the new CA’s fingerprint.

    Instead of adding the new CA’s fingerprint, you can first finish going back to the old CA on each host.

    If a case applies and you have no record, revoke nothing and contact your Anthropic account team.
  </Step>

  <Step title="Compare and revoke">
    <Warning>
      When a CA is revoked, requests fail immediately on any install that still uses it, until an Owner adds it again or you replace it.
    </Warning>

    Revoke a CA only when no replacement is under way and each install passes a [tool call test](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#test-the-tunnel-with-a-tool-call) on the CA that stays. If an install’s CA is revoked or expired, or the install serves no requests, it needs no test, but its CA stays on your list. A replacement that stopped at the [limit of two CAs](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-limits) isn’t under way.

    Have an Owner compare your list with the CAs under **Certificates** that aren’t revoked:

    * **A CA isn’t on your list:** The Owner revokes it.
    * **Each is on your list:** Revoke nothing.

    To make room when each is on your list, [remove a cluster or host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#remove-one-cluster-or-host) whose CA no other install shares. If none fits, or the tunnel has one install, contact your Anthropic account team.
  </Step>
</Steps>

If nobody can account for a CA under **Certificates**, also [respond to a compromised tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise), even if the Owner revoked it. One entry for a CA that an install lost is accounted for, unless its key could be exposed.

## Switch to a CA that setup added

If the install worked before and an Owner finds that setup added a new CA under **Certificates**, the stored CA was lost. With OpenSSL 3, switch to the new CA in the cluster or on the [first host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#first-host):

<Steps>
  <Step title="Serve the new certificate">
    Check that the stored CA signed the stored server certificate. Continue only if the check prints `OK`. Otherwise, revoke nothing.

    <Tabs>
      <Tab title="Helm">
        The first command overwrites any `ca.crt` in the current directory.

        ```bash
        kubectl -n mcp-tunnel get secret mcp-tunnel -o jsonpath='{.data.ca\.crt}' | base64 -d > ca.crt
        kubectl -n mcp-tunnel get secret mcp-tunnel -o jsonpath='{.data.tls\.crt}' | base64 -d |
          openssl verify -no-CApath -no-CAstore -CAfile ca.crt &&
          kubectl -n mcp-tunnel rollout restart deployment/mcp-tunnel &&
          kubectl -n mcp-tunnel rollout status deployment/mcp-tunnel
        ```
      </Tab>

      <Tab title="Docker Compose">
        Run the check.

        ```bash
        sudo openssl verify -no-CApath -no-CAstore -CAfile data/ca.crt data/tls.crt
        ```

        From the deployment directory, rerun `docker compose logs --since 1h mcp-proxy` until it shows `TLS certificate reloaded` with a time after setup ran. If that line is missing after 2 minutes, [create the proxy and tunnel client containers again](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change) instead.

        If you added hosts, [copy the new certificate to each one](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#copy-a-new-certificate).
      </Tab>
    </Tabs>
  </Step>

  <Step title="Check the new CA">
    [Print the CA fingerprint](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#print-the-ca-fingerprint), and have an Owner compare it with the CA that setup added. If they don’t match, revoke nothing, and [replace the CA that setup created](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca#replace-the-ca-that-setup-created).

    Otherwise, wait until no old pod is left (Helm) and each added host has the new server certificate (Docker Compose). Then, [test the tunnel with a tool call](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#test-the-tunnel-with-a-tool-call).
  </Step>

  <Step title="Revoke the old CA and the setup token">
    When the test passes, follow [Revoke an unused certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/repairs#revoke-an-unused-certificate), where the old CA is the one missing from your list.

    Have an Owner revoke each setup token that you got for this install (under **Setup tokens**), unless it’s already revoked. On Helm, delete any `tunnel-setup` Secret.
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

  <Card title="Releases" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/releases">
    Versions and digests.
  </Card>

  <Card title="Wrong domain or ID" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/correct-a-domain-or-id">
    Correct the value that setup stored.
  </Card>
</CardGroup>
