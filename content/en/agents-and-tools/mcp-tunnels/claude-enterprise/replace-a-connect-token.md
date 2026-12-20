---
title: Replace an MCP tunnel connect token in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-a-connect-token
description: Switch each install of a tunnel to a new connect token before an Owner revokes the old one.
---

The tunnel client in your [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) reads the [connect token](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-credentials) at startup and disconnects soon after it expires.

If the token leaked, [respond to the leaked credential](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/respond-to-a-leak) instead, even on a research preview tunnel.

If you already have a research preview tunnel in claude.ai, first read [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview). The page for such a tunnel shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section.

## Switch each install to a new token

An Owner (Owner or Primary Owner) opens the tunnel’s page from [**Organization settings > Tunnels**](https://claude.ai/admin-settings/tunnels) in claude.ai. To get a new token, ask the Owner to do the following there:

<Steps>
  <Step title="Create the new token">
    Create a token under **Connect tokens**. Each token needs its own name, so add the date.
  </Step>

  <Step title="Hand it over">
    Send the token, which is shown once, through your secrets manager.
  </Step>

  <Step title="Leave the old token active">
    Keep the old token, because an install of the stack disconnects when its token is revoked.
  </Step>
</Steps>

Then, record when the new token expires, and switch each install that uses the old one.

Unless a step says otherwise, these rules apply:

* **Helm:** Commands use `values.yaml` and the name `mcp-tunnel`.
* **Docker Compose:** Commands run in the install’s deployment directory.
* **An install with [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name):** Use that name in place of `mcp-tunnel` in each of its steps and commands, including on linked pages.
* **Argo CD or `kubectl apply` (including Kustomize):** Follow the Helm instructions wherever your tool has none of its own.

<Tabs>
  <Tab title="Helm">
    If you create the token’s Secret yourself, use a new one:

    <Steps>
      <Step title="Store the token in a new Secret">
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
        Record the old name from `tunnel.connectTokenSecret` in your values. Set the new name there.

        [Apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change), and wait until no old pod is left and each new pod is Ready (connected to Anthropic).

        If the new pods don’t become Ready, keep the old token, set the old name again, and apply that change.
      </Step>

      <Step title="Check the Secret in use">
        Print the connect token Secret that each pod reads.

        ```bash
        kubectl -n mcp-tunnel get pods -l app.kubernetes.io/instance=mcp-tunnel,app.kubernetes.io/component=gateway \
          -o jsonpath='{..env[?(@.name=="TUNNEL_TOKEN")].valueFrom.secretKeyRef.name}'
        ```

        Continue only if the output holds the new name and no other.
      </Step>
    </Steps>
  </Tab>

  <Tab title="Helm with a secrets tool">
    If a secrets tool writes the token into the Secret, keep that Secret and restart the pods:

    <Steps>
      <Step title="Write the new token">
        Have the tool write the new token, and confirm that the Secret holds it.
      </Step>

      <Step title="Restart the pods">
        Change `tunnel.tokenVersion` to any new value and [apply the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change). Wait until no old pod is left and each new pod is Ready.
      </Step>
    </Steps>
  </Tab>

  <Tab title="Docker Compose">
    You briefly run a second tunnel client, so the tunnel must be below its [tunnel client limit](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-limits). To switch the host to the new token, run all steps in one shell.

    <Steps>
      <Step title="Store the new token">
        This step replaces the stored token, so first make sure that your secrets manager holds the old one. Keep it there until it’s revoked.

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

      <Step title="Start a second tunnel client">
        The second tunnel client reads the new token.

        ```bash
        OLD=$(docker compose ps -aq tunnel-client)
        docker compose up -d --no-deps --no-recreate --scale tunnel-client=2 tunnel-client
        NEW=$(docker compose ps -aq tunnel-client | grep -v "$OLD")
        ```
      </Step>

      <Step title="Stop the old tunnel client">
        This command removes the old tunnel client only if the new one has authenticated.

        ```bash
        sleep 5; docker logs "${NEW:?}" 2>&1 | grep "at capacity" ||
          { docker logs "$NEW" 2>&1 | grep "relay authenticated" && docker stop "$OLD" && docker rm "$OLD"; }
        ```

        Match the output:

        * **`relay authenticated`:** Continue.
        * **Nothing:** Run the command again.
        * **Nothing a second time or `at capacity`:** [Remove the second tunnel client](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/replace-a-connect-token#if-the-second-tunnel-client-fails).
      </Step>
    </Steps>
  </Tab>
</Tabs>

## Revoke the old token

Wait until no install uses the old token. After the Owner revokes it, don’t roll back to a revision that names an old Secret. To revoke the token and delete any old Secret, follow these steps:

<Steps>
  <Step title="Have the Owner revoke it">
    Ask the Owner to find the token by its partial **Token** value and select **Revoke** in its three-dot menu.
  </Step>

  <Step title="Delete any old Secret">
    In each cluster with a new Secret, delete the one whose name you recorded.
  </Step>
</Steps>

## If the second tunnel client fails

On Docker Compose, the old tunnel client keeps serving, but it reads the stored token if it restarts. Recover in the same shell:

<Steps>
  <Step title="Remove the second tunnel client">
    Read the cause with `docker logs "$NEW"`, then run `docker rm -f "$NEW"`.
  </Step>

  <Step title="Restore the old token if needed">
    If you can’t correct the cause immediately, store the old token again with the command in **Store the new token**.
  </Step>

  <Step title="Correct what failed">
    Correct the cause. For `at capacity`, follow [The tunnel is at capacity](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#the-tunnel-is-at-capacity).
  </Step>

  <Step title="Repeat the switch">
    Start again at **Store the new token**.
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
