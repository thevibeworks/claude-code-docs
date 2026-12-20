---
title: Remove an MCP tunnel in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/remove-a-tunnel
description: Remove a tunnel's connectors, stop its stack, archive it, and delete its credentials.
---

Until you remove a tunnel, its [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) keeps running, and its tokens and certificate authority (CA) stay on your cluster or host.

Removal is permanent. An Owner (Owner or Primary Owner) works in claude.ai, and you run the commands on every install of the stack. Finish each step before the next.

If you suspect a compromise, [respond to a compromised MCP tunnel](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-compromise) instead. If another cluster or host keeps serving the tunnel, [remove one cluster or host](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/several-installs#remove-one-cluster-or-host).

If you already have a research preview tunnel in claude.ai, first read [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview). The page for such a tunnel shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section.

## Remove the tunnel

Unless a step says otherwise, these rules apply:

* **Helm:** Commands use `values.yaml` and the name `mcp-tunnel`.
* **Docker Compose:** Commands run in the install’s deployment directory.
* **An install with [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name):** Use that name in place of `mcp-tunnel` in each of its steps and commands, including on linked pages.
* **Argo CD or `kubectl apply` (including Kustomize):** Follow the Helm instructions wherever your tool has none of its own.

<Steps>
  <Step title="Remove the connectors">
    In [**Organization settings > Connectors**](https://claude.ai/admin-settings/connectors), an Owner removes each custom connector that points at the tunnel domain.
  </Step>

  <Step title="Stop the tunnel stack">
    Stop every install. Use the install’s own cluster context, name, and directory.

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

  <Step title="Archive the tunnel">
    <Warning>
      Archiving is permanent and disconnects the tunnel’s clusters and hosts.
    </Warning>

    An Owner (Owner or Primary Owner) opens the tunnel’s page from [**Organization settings > Tunnels**](https://claude.ai/admin-settings/tunnels) in claude.ai. To revoke the tokens and archive the tunnel, ask the Owner to do the following there:

    1. Under **Connect tokens** and **Setup tokens**, select **Revoke** in each token’s three-dot menu, because archiving doesn’t revoke tokens.
    2. Select **Archive** in the three-dot menu at the top of the page.
  </Step>

  <Step title="Delete the stored credentials">
    Do this on every install.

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

## Reference

<CardGroup cols={2}>
  <Card title="Configuration" icon="settings" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration">
    Proxy settings and chart values.
  </Card>

  <Card title="Limits and credentials" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits">
    Credential lifetimes and maximums.
  </Card>
</CardGroup>
