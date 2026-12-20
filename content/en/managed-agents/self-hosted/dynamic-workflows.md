---
title: Dynamic workflows for self-hosted Claude Managed Agents
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/dynamic-workflows
description: See where workflow scripts run on your server, limit what a run spends, end a run, or turn dynamic workflows off.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

With [dynamic workflows](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration#dynamic-workflows), an agent takes on a large task by writing a script that starts many agents and combines their results. Your self-hosted Claude Managed Agents server runs the script in the background as a workflow run. Dynamic workflows are in beta.

## When to adjust dynamic workflows

Adjust dynamic workflows when you:

* Need to limit what one task can spend on model requests
* Have background work that you need to stop
* Don’t allow code that an agent wrote to run outside a sandbox

Dynamic workflows are on by default. Keep them on if your organization accepts agent-written code that runs outside a sandbox.

An agent whose multiagent type is `multiagent_20261001` has workflows unless its definition turns them off. It can start a run without being asked.

<Warning>
  After the first workflow run, even a failed one, releases that predate dynamic workflows can’t start on your database. To [roll back](https://platform.claude.com/docs/en/managed-agents/self-hosted/roll-back#choose-how-to-roll-back) to one, you must restore a backup from before that run and lose later changes. To prevent a first run, [turn off dynamic workflows](https://platform.claude.com/docs/en/managed-agents/self-hosted/dynamic-workflows#turn-off).
</Warning>

## How workflows run on your server

To review hundreds of documents, an agent might write a script that starts one agent for each document. The script and its agents have different access:

* **The script runs inside your server’s process:** It’s the only agent-written code that does. An interpreter keeps it from reaching files, the network, other programs, environment variables, credentials, and other sessions. There is no sandbox around the interpreter.
* **The agents run as threads of the same session:** An agent that the script defines has the tools, credentials, and permission policies of the session’s agent.

## Limit what a run spends

By default, one run can start 1,000 agents, and a run can last about a day. To limit the cost, have your clients set a [session budget](https://platform.claude.com/docs/en/managed-agents/budgets) on each session whose agent has workflows.

When a session reaches its budget, each running agent finishes its current model request, so a run can spend several times a small budget.

To limit spending further, lower these [dynamic workflow settings](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#dynamic-workflows-on-your-server) in the [settings file](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#where-settings-go) and [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file):

* **For a smaller overrun:** Let fewer agents work at once. Lower `workflows.max_live_threads_per_run` for each new run and `workflows.max_live_threads` for all of a session’s runs.
* **For smaller runs:** Lower `workflows.max_agents_per_run`, the number of agents that each new run can start.

## End a run

A run that you end can’t be resumed. First, list the open runs to find the session ID and the run ID:

<Tabs>
  <Tab title="Kubernetes">
    ```bash
    kubectl -n cma-server exec deployment/cma-server -- /usr/local/bin/cma-server sched -config /etc/cma-server/config.yaml runs
    ```

    If your server values file sets `earlierNames: true`, use the [earlier object names](https://platform.claude.com/docs/en/managed-agents/self-hosted/upgrade/special-cases#object-names) in this command.
  </Tab>

  <Tab title="Docker Compose">
    Run this command from the directory that holds `docker-compose.yml`:

    ```bash
    docker compose exec cma-server sh -ec '
      case "$(uname -m)" in x86_64) plat=linux_amd64 ;; aarch64) plat=linux_arm64 ;; esac
      exec "/opt/cma-server/bin/$plat/cma-server" sched -config /etc/cma-server/config.yaml runs'
    ```
  </Tab>
</Tabs>

Then, run the command again with one of the following in place of `runs`:

* **To end one run:** `end-run <session-id> <run-id>`
* **To end all of a session’s runs:** `end-run <session-id> --all`

The session’s agent can still start another run. To prevent that, save any files that you need and then [archive the session](https://platform.claude.com/docs/en/managed-agents/session-operations#archiving-a-session).

## Turn off dynamic workflows

While dynamic workflows are off, you can’t start a session with an agent that still has them. To turn them off and keep those agents working, follow these steps:

1. List your agents and find those whose multiagent type is `multiagent_20261001`. Have their owners turn workflows off in the [agent’s workflow settings](https://platform.claude.com/docs/en/managed-agents/multiagent-orchestration#turn-on-dynamic-workflows).

2. If a [scheduled deployment](https://platform.claude.com/docs/en/managed-agents/self-hosted/scheduled-deployments) or a client uses an earlier version of one of those agents, ask its creator to switch to the new version.

3. Add this setting to the [settings file](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#where-settings-go) (not to `.env`) and [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file):

   ```yaml
   workflows:
     enabled: false
   ```

4. To check the result, try to create an agent with this multiagent configuration:

   ```json
   { "type": "multiagent_20261001", "workflows": { "type": "enabled" } }
   ```

   Your server returns a `400` error that includes `this server runs no workflows`.

Runs that are already open continue until they finish or you [end each run](https://platform.claude.com/docs/en/managed-agents/self-hosted/dynamic-workflows#end-a-run).

## Considerations

With the default `scheduler.max_concurrent_turns`, each server runs up to 128 workflow agents at once, on top of its 128 other turns. If your runs often approach that number, give each server 4 vCPUs and 8 GiB of memory, plus 1 GiB if you use the Files API. On Kubernetes, set `requests.cpu` and `limits.memory` under `server.resources` in the server values file. On Docker Compose, size the host.

## Next steps

<CardGroup cols={2}>
  <Card title="Workflow runs" icon="play" href="https://platform.claude.com/docs/en/managed-agents/workflow-runs">
    Follow a run’s states and events from your client.
  </Card>
</CardGroup>
