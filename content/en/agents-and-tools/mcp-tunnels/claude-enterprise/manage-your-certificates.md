---
title: Add, check, and renew your own MCP tunnel certificates in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates
description: Add a CA to an MCP tunnel, check and renew a server certificate, or change the certificate option.
---

These tasks are for [your own certificates](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates). No job renews a server certificate that you issued, and requests fail when it expires.

When the setup component issues the server certificate, [check that renewal runs](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/maintain#renew-the-server-certificate) instead.

## Add a CA to the tunnel

Add your certificate authority (CA) before you deploy a certificate from it, because requests fail unless that CA is active on the tunnel.

You need OpenSSL 3, an Owner, and `ca.crt` from a CA that is dedicated to the tunnel and meets the [CA certificate requirements](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificate-requirements#ca-certificate-requirements). To add the CA, follow these steps:

<Steps>
  <Step title="Print the fingerprint">
    From the directory that holds `ca.crt`, print its SHA-256 fingerprint.

    ```bash
    openssl x509 -in ca.crt -noout -fingerprint -sha256 | cut -d= -f2 | tr -d : | tr A-F a-f
    ```
  </Step>

  <Step title="Have an Owner add the certificate">
    Send `ca.crt` to an Owner, and keep the CA key secret. An Owner (Owner or Primary Owner) opens the tunnel’s page from [**Organization settings > Tunnels**](https://claude.ai/admin-settings/tunnels) in claude.ai. There, the Owner adds the file with **Add certificate**.
  </Step>

  <Step title="Compare the fingerprints">
    Have the Owner copy the full fingerprint from the row just added. Revoking a CA in use makes requests fail, so if the fingerprints differ, the Owner revokes only that row and adds the file again.
  </Step>

  <Step title="Wait before you deploy">
    Wait 1 minute, because a new CA can take time to apply. Then, continue your task.
  </Step>
</Steps>

## Check a server certificate

Check each server certificate that you issue before you deploy it. The proxy can’t detect one that the tunnel doesn’t trust, so the tunnel stack looks healthy while [each request fails](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#proxy-logs-tls-handshake-failed).

<Steps>
  <Step title="Confirm that the CA is active">
    Skip this step only if you added the CA earlier in the same task, because the next step compares only local files.

    From the directory that holds `ca.crt`, print its SHA-256 fingerprint.

    ```bash
    openssl x509 -in ca.crt -noout -fingerprint -sha256 | cut -d= -f2 | tr -d : | tr A-F a-f
    ```

    Have an Owner find the fingerprint under **Certificates** on the tunnel’s page. If that CA isn’t active, find your case:

    * **Never added:** [Add the CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#add-a-ca-to-the-tunnel).
    * **Revoked or expired:** [Replace the CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca).
  </Step>

  <Step title="Check the certificate and its key">
    With OpenSSL 3, run these commands where you keep `ca.crt`, `tls.crt`, and `tls.key`. Replace `docs.abc123.tunnel.anthropic.com` with one of your routes’ hostnames.

    ```bash
    openssl verify -CAfile ca.crt -no-CApath -no-CAstore -x509_strict -purpose sslserver \
      -auth_level 2 -verify_hostname docs.abc123.tunnel.anthropic.com tls.crt
    openssl x509 -in tls.crt -noout -ext subjectAltName
    [ "$(openssl x509 -in tls.crt -noout -pubkey)" = "$(openssl pkey -in tls.key -pubout)" ] && echo "key matches"
    ```

    The certificate passes only when you see all three results:

    * **Trust:** The first command prints `tls.crt: OK`.
    * **Hostnames:** The second shows each route’s hostname or the wildcard for your tunnel domain as a `DNS:` entry.
    * **Key:** The third prints `key matches` with no passphrase prompt.
  </Step>
</Steps>

If a result is missing, compare both certificates with the [certificate requirements](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificate-requirements), and issue a server certificate that passes.

## Renew your server certificate

Renew your own server certificate before its [expiry date](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/maintain#track-expiry-dates) or to add a hostname. The proxy loads the new one with no restart.

Unless a step says otherwise, these rules apply:

* **Helm:** Commands use `values.yaml` and the name `mcp-tunnel`.
* **Docker Compose:** Commands run in the install’s deployment directory.
* **An install with [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name):** Use that name in place of `mcp-tunnel` in each of its steps and commands, including on linked pages.
* **Argo CD or `kubectl apply` (including Kustomize):** Follow the Helm instructions wherever your tool has none of its own.

To renew the certificate, follow these steps:

<Steps>
  <Step title="Issue the new certificate">
    From your CA, issue a new `tls.crt` and `tls.key` that meet the [server certificate requirements](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificate-requirements#server-certificate-requirements).
  </Step>

  <Step title="Check the new certificate">
    [Check the server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#check-a-server-certificate), and continue only if it passes.
  </Step>

  <Step title="Write both files to each install">
    <Tabs>
      <Tab title="Helm">
        From the directory that holds the new files, update the `tunnel-tls` Secret that `serverCertSecret` names.

        ```bash
        kubectl -n mcp-tunnel create secret generic tunnel-tls \
          --from-file=tls.crt --from-file=tls.key --dry-run=client -o yaml |
          kubectl -n mcp-tunnel patch secret tunnel-tls --patch-file /dev/stdin
        ```
      </Tab>

      <Tab title="Docker Compose">
        From the deployment directory, copy the new files over the old ones. Replace `/path/to` with the directory that holds them. Use `cp`, because the proxy doesn’t see a file that `mv` or `install` replaced.

        ```bash
        sudo cp /path/to/tls.key data/tls.key && sudo cp /path/to/tls.crt data/tls.crt
        ```
      </Tab>
    </Tabs>
  </Step>

  <Step title="Check that the proxy loaded the certificate">
    If the pods are in `Init` on Helm, delete them so that they restart, and skip this check.

    On each install, [read the `mcp-proxy` log](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#find-where-a-request-failed). It shows `TLS certificate reloaded` within 2 minutes of writing the files.
  </Step>
</Steps>

If that line is missing, find what the log shows:

* **`reload cert failed` with no reload after it:** The proxy still serves the old certificate, so correct the files.
* **No failure, and you used `mv` or `install` on Docker Compose:** [Create both containers again](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change). They start with the new files.
* **No failure otherwise:** The proxy didn’t see the files, so check that you wrote them to this install.

## Change the certificate option

Replace the running install with a second one that uses the new [certificate option](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates#choose-who-creates-the-certificates). Both count toward the [tunnel limits](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-limits), and either can receive any request while both are connected. Finish any [CA replacement](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca) before you start.

### Add the second install

To add an install with the new option, follow these steps:

<Steps>
  <Step title="Stay within three tunnel clients">
    With two [added hosts](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#first-host), [remove one added host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#remove-one-cluster-or-host) first.

    On Helm, choose the second install’s `gateway.replicaCount` so that all installs total at most three tunnel clients (pods and hosts), or one can be refused. Beside one default install, which has two, use `1`. If three already run, lower one install’s count and [apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change) first.
  </Step>

  <Step title="Choose a name and a directory">
    Choose [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name) for the second install, and use it in each step and command for that install. Work in a new directory, so that the first install’s files aren’t overwritten.
  </Step>

  <Step title="Check whether to remove the first install early">
    Skip this step unless all of these are true:

    * The second install needs a CA that isn’t on the tunnel yet.
    * Another install uses the tunnel’s second CA.
    * No other install, except added hosts, shares the first install’s CA.

    To remove the first install early, first [remove any added hosts](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#remove-one-cluster-or-host) of the first install. Then, [remove the first install](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#remove-one-cluster-or-host), using its own name and directory. There, an Owner revokes its CA if nothing else uses it.
  </Step>

  <Step title="Set up the second install">
    Set up the second install with the new option and any count from step 1. Follow the [Helm setup](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup) or [Docker Compose setup](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose) from start to end as another install of an existing tunnel.
  </Step>
</Steps>

### Remove the first install

Continue only when the second install passes the setup page’s tool call test. To move any added hosts and remove the first install, follow these steps:

<Steps>
  <Step title="Move any added hosts">
    If you [added Docker Compose hosts](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#first-host), they still use the first install’s CA. With each host’s own name and directory, [remove the host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#remove-one-cluster-or-host) and [add the host again](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#add-a-host) from the second install, the new first host.
  </Step>

  <Step title="Remove the first install if you haven’t yet">
    Unless you removed it early, [remove the first install](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#remove-one-cluster-or-host), using its own name and directory. There, an Owner revokes its CA if nothing else uses it.
  </Step>

  <Step title="Add back any hosts that you removed">
    If the second install has passed its test, [add any host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#add-a-host) that you removed in step 1 or 3 of [Add the second install](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#add-the-second-install), and use the second install as its first host.
  </Step>

  <Step title="Optional: Raise the replica count on Helm">
    On Helm, you can raise the second install’s `gateway.replicaCount` to the first install’s value and [apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change).
  </Step>
</Steps>

## Reference

<CardGroup cols={2}>
  <Card title="Certificate requirements" icon="lock" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificate-requirements">
    Rules for your CA and server certificate.
  </Card>

  <Card title="Limits and credentials" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits">
    Credential lifetimes and maximums.
  </Card>
</CardGroup>
