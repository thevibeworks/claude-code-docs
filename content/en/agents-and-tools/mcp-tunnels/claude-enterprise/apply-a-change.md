---
title: Apply a change to an MCP tunnel in Claude Enterprise
url: https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change
description: Deploy edited values or config files to a running MCP tunnel, and avoid a gap on a single Docker Compose host.
---

Applying a change rolls out an edit to a running [tunnel stack](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/overview#how-it-works) with as few interrupted calls as possible.

## Deploy the change

If you already have a research preview tunnel in claude.ai, first read [Upgrading from research preview](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrading-from-research-preview). The page for such a tunnel shows a **Beta** badge or **Beta token**, or has no **Connect tokens** section.

For a new release, start at [Upgrade to a new release](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrade-to-a-new-release), which verifies and prepares the release before it sends you here.

<Warning>
  On Kubernetes, a change to the [egress policy](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#egress-policy) or another `networkPolicy` value applies to the running pods immediately. A wrong egress rule cuts their connections before any rollout check, so check the change first.
</Warning>

A stopping tunnel client takes no new requests and gives open calls up to 60 seconds to end.

Unless a step says otherwise, these rules apply:

* **Helm:** Commands use `values.yaml` and the name `mcp-tunnel`.
* **Docker Compose:** Commands run in the install’s deployment directory.
* **An install with [another install name](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#use-another-name):** Use that name in place of `mcp-tunnel` in each of its steps and commands, including on linked pages.
* **Argo CD or `kubectl apply` (including Kustomize):** Follow the Helm instructions wherever your tool has none of its own.

<Tabs>
  <Tab title="Helm">
    Make any edits in `values.yaml`, then upgrade with the chart version and digest that you recorded. Pass the complete file, because with `--reuse-values` Helm can keep a route that you deleted.

    ```bash
    helm upgrade mcp-tunnel \
      oci://us-docker.pkg.dev/anthropic-public-registry/charts/tunnel:<chart-version>@<chart-digest> \
      -n mcp-tunnel \
      -f values.yaml &&
      kubectl -n mcp-tunnel rollout status deployment/mcp-tunnel &&
      kubectl -n mcp-tunnel get pods -l app.kubernetes.io/component=gateway
    ```

    [Helm upgrade options](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/configuration#helm-upgrade-options) cover a lost digest and more time for open calls.
  </Tab>

  <Tab title="Argo CD">
    <Steps>
      <Step title="Edit the Application">
        Edit the values in the Application. For a new release, set the chart only after the upgrade’s checks pass:

        * **Argo CD 3.1 or later:** Set its digest in `targetRevision`.
        * **Earlier versions:** Copy the verified chart to a registry that you control and that has immutable tags, and set its exact version.
      </Step>

      <Step title="Sync the Application">
        Start a manual sync.
      </Step>

      <Step title="Watch the rollout">
        Run `kubectl -n mcp-tunnel rollout status deployment/mcp-tunnel`.

        Then, run `kubectl -n mcp-tunnel get pods -l app.kubernetes.io/component=gateway`.
      </Step>
    </Steps>
  </Tab>

  <Tab title="kubectl apply">
    <Steps>
      <Step title="Edit the values">
        Make any edits in `values.yaml`.
      </Step>

      <Step title="Render the chart">
        From the directory that holds `values.yaml`, render the chart to `rendered.yaml` with the chart version and digest that you verified.

        ```bash
        helm template mcp-tunnel \
          oci://us-docker.pkg.dev/anthropic-public-registry/charts/tunnel:<chart-version>@<chart-digest> \
          -n mcp-tunnel \
          -f values.yaml > rendered.yaml
        ```
      </Step>

      <Step title="Deploy the output">
        Run `kubectl apply -f rendered.yaml`, or use Kustomize.
      </Step>

      <Step title="Watch the rollout">
        Run `kubectl -n mcp-tunnel rollout status deployment/mcp-tunnel`.

        Then, run `kubectl -n mcp-tunnel get pods -l app.kubernetes.io/component=gateway`.
      </Step>
    </Steps>
  </Tab>

  <Tab title="Docker Compose">
    The host takes no new requests until the open calls end and the new tunnel client connects, unless you [apply the change with no gap](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change-with-no-gap).

    <Steps>
      <Step title="Create both containers again">
        Make any edits in `config/`, then create the proxy and tunnel client containers again together, because a restart of the proxy alone can cut open calls.

        ```bash
        docker compose stop tunnel-client &&
          docker compose up -d --force-recreate mcp-proxy tunnel-client &&
          sleep 5 && docker compose logs mcp-proxy
        ```
      </Step>

      <Step title="Check the proxy’s log">
        Check that the proxy’s log in the output shows `mcp-proxy listening`. If it doesn’t, run `docker compose stop tunnel-client` so that this host takes no requests. Then, correct the error and repeat the full command in step 1.
      </Step>

      <Step title="Check the tunnel client’s log">
        Check that `docker compose logs tunnel-client` shows `relay authenticated` and no `at capacity` line. If it doesn’t, find the cause in [Tunnel client errors](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#tunnel-client-connection).
      </Step>
    </Steps>
  </Tab>
</Tabs>

On Kubernetes, the change is complete when no old pod is left and each new pod is Ready (connected to Anthropic). If the new pods don’t become Ready, [correct what stalled the rollout](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting#a-rollout-does-not-finish) immediately, because the remaining old pods serve only until they restart.

After the change, [test the tunnel with a tool call](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/check-a-tunnel#test-the-tunnel-with-a-tool-call), unless another page’s steps sent you here.

## Apply a change with no gap on Docker Compose

To keep a single host serving, start a second Compose project from the same directory before you stop the first. All four conditions must hold:

* The tunnel is below its [tunnel client limit](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/limits#tunnel-limits).
* `docker-compose.yaml` has no service other than `setup`, `mcp-proxy`, and `tunnel-client`.
* The file has no `name`, `networks`, `ports`, `container_name`, or named volume.
* Your MCP servers don’t use the first project’s Docker network, because the new project gets its own.

Otherwise, [deploy the change](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/apply-a-change#apply-a-change) with a gap.

If a check in steps 2–4 fails, remove the new project with `docker compose -p "${NEW:?}" down` before you try again. Undo or correct the edit immediately, because the first project reads the same files when it restarts.

To move the host to a second Compose project without a gap, run all steps in one shell in the install’s deployment directory.

<Steps>
  <Step title="Make the change">
    Unless you already did, edit the files in `config/`. For new images, start at [Upgrade to a new release](https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/migration#upgrade-to-a-new-release), which sets them before it sends you here.
  </Step>

  <Step title="Start the new proxy">
    Record the project names as `OLD` and `NEW`, and start the proxy.

    ```bash
    OLD=$(docker compose config | sed -n 's/^name: //p'); NEW=mcp-tunnel-$(date +%s)
    docker compose -p "$NEW" up -d mcp-proxy && sleep 5 && docker compose -p "$NEW" logs mcp-proxy
    ```

    Continue only if the log shows `mcp-proxy listening`.
  </Step>

  <Step title="Start the new tunnel client">
    When the new tunnel client connects, either project can take a member’s call.

    ```bash
    docker compose -p "${NEW:?}" up -d && sleep 5 && docker compose -p "$NEW" logs tunnel-client
    ```

    Continue only if the log shows `relay authenticated` and no `at capacity` line.
  </Step>

  <Step title="Test the new project">
    Make tool calls from Claude until `docker compose -p "${NEW:?}" logs mcp-proxy` shows `request completed` with status `200` or `202`. Continue only if no call fails.
  </Step>

  <Step title="Stop the first project">
    This command also removes the project and records the new project’s name in `.env`.

    ```bash
    docker compose -p "${OLD:?}" stop tunnel-client && docker compose -p "${OLD:?}" down &&
      sed -i."${NEW:?}" '/^COMPOSE_PROJECT_NAME=/d' .env && rm ".env.$NEW" &&
      printf '\nCOMPOSE_PROJECT_NAME=%s\n' "$NEW" >> .env && unset OLD NEW
    ```

    `docker compose ps` then lists the new project’s containers.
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

  <Card title="Releases" icon="list" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/releases">
    Versions and digests.
  </Card>

  <Card title="Troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/agents-and-tools/mcp-tunnels/claude-enterprise/troubleshooting">
    Match a symptom or an error to its fix.
  </Card>
</CardGroup>
