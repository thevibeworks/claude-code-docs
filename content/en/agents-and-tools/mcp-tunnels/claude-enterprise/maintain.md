---
title: MCP tunnel expiry and renewal in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/maintain
description: Track when a tunnel's tokens and certificates expire, and check that the server certificate renews.
---

Requests through the tunnel fail when the [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works)’s connect token, server certificate, or certificate authority (CA) expires.

If a credential leaked, [respond to the leak](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-leak) before anything else, even on a research preview tunnel.

If you already have a research preview tunnel in claude.ai, first read [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview). The page for such a tunnel shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section.

## Track expiry dates

Set a reminder for each of these [tunnel credentials](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-credentials). Your rows depend on your [certificate option](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/certificates#choose-who-creates-the-certificates).

An Owner (Owner or Primary Owner) opens the tunnel’s page from [**Organization settings > Tunnels**](https://claude.ai/admin-settings/tunnels) in claude.ai. **Revoke** is in each token’s and CA’s three-dot menu. A tunnel can hold more than one connect token and CA, so deploy a new credential before an Owner revokes the old one.

| Credential | Option | Expiry date | What to do before then |
| ----- | ----- | ----- | ----- |
| Connect token | All | On the tunnel’s page | [Replace the connect token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-a-connect-token) |
| Server certificate | Setup token or your own CA | In your install | [Check that renewal runs](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/maintain#renew-the-server-certificate) |
| CA | Setup token | On the tunnel’s page | [Replace the CA that setup created](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca#replace-the-ca-that-setup-created) |
| CA | Your own CA | On the tunnel’s page | [Replace your own CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca#replace-your-own-ca) more than 90 days early |
| Server certificate | Your own server certificate | Set by you | [Renew your server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#renew-your-server-certificate) |
| CA | Your own server certificate | Set by you | [Replace the CA of your server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca#replace-the-ca-of-your-server-certificate) |

The tunnel’s page warns 30 days before the last valid connect token or CA expires, but the warning has gaps:

* It never covers the server certificate.
* It’s silent while another install’s token or CA lasts longer.
* It’s too late for the **Your own CA** option, as [Replace your own CA](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-the-ca#replace-your-own-ca) explains.

## Check that the server certificate renews

Check each [install of the stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works). When 30 days or less remain, the daily renewal signs a new certificate with the install’s CA. It needs no token or API call, and that install’s proxy needs no restart.

With your own server certificate, which every `kubectl apply` install uses, skip this section and [renew your server certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/manage-your-certificates#renew-your-server-certificate) yourself.

Unless a step says otherwise, these rules apply:

* **Helm:** Commands use `values.yaml` and the name `mcp-tunnel`.
* **Docker Compose:** Commands run in the install’s deployment directory.
* **An install with [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name):** Use that name in place of `mcp-tunnel` in each of its steps and commands, including on linked pages.
* **Argo CD or `kubectl apply` (including Kustomize):** Follow the Helm instructions wherever your tool has none of its own.

<Tabs>
  <Tab title="Helm">
    The `mcp-tunnel-cert-renew` CronJob runs the renewal, so alert on its failed Jobs. Read the expiry date:

    ```bash
    kubectl -n mcp-tunnel get secret mcp-tunnel -o jsonpath='{.data.tls\.crt}' | base64 -d |
      openssl x509 -noout -enddate
    ```
  </Tab>

  <Tab title="Docker Compose">
    Only the first host renews. It uses the [daily schedule](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/setup-docker-compose#schedule-certificate-renewal) from setup. [Copy each new certificate](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#copy-a-new-certificate) to any added hosts. Read the expiry date on each host:

    ```bash
    sudo openssl x509 -in data/tls.crt -noout -enddate
    ```
  </Tab>
</Tabs>

While renewal works, the date stays about 30 days away or more. If it’s closer or has passed, see [The server certificate expired or didn’t renew](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#the-server-certificate-expired). A later date doesn’t prove that it works, so check again when that date is under 30 days away.

Renewal doesn’t check the CA’s expiry date, so also check it on the tunnel’s page.

## Considerations

* **Changes:** To deploy a new route or setting, [apply a change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change). If you must run at the tunnel client limit on Helm, change the [rollout strategy](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#rollout-strategy).
* **Removal:** [Remove a tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/remove-a-tunnel) that you retire.

## Reference

<CardGroup cols={2}>
  <Card title="Configuration" icon="settings" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration">
    Proxy settings and chart values.
  </Card>

  <Card title="Limits and credentials" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits">
    Credential lifetimes and maximums.
  </Card>
</CardGroup>
