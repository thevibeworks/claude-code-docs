---
title: Scheduled deployments for self-hosted Claude Managed Agents
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/scheduled-deployments
description: Check that scheduled runs start on your server, see whose access they use, and stop the runs of someone who leaves.
---

<Note>
  To request access to self-hosted Claude Managed Agents, contact your Anthropic account team. If you belong to a Claude Console organization that already has access, [sign in to the Claude Console](https://platform.claude.com) and switch to that organization. Then reload this page.
</Note>

A scheduled deployment runs an agent at set times, so recurring work happens without anyone starting it. For each run, your self-hosted Claude Managed Agents server starts a new session.

## When to use scheduled deployments

Use scheduled deployments when you:

* Have work that repeats, such as a nightly report
* Want agents to run on a schedule without maintaining a scheduler of your own

If your own authorization service replaces the built-in roles, scheduled deployments aren’t available, and existing ones stop running without an alert. Have a scheduler such as cron [start each session](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#start-a-session) instead.

## Create a scheduled deployment

<Warning>
  Your server doesn’t archive the sessions of finished runs. On Kubernetes, each one keeps a 10 GiB volume unless you change `sandbox.workspace.size`. At 10 GiB, an hourly schedule adds 240 GiB a day until you [free the sessions’ volumes](https://platform.claude.com/docs/en/managed-agents/self-hosted/kubernetes#free-a-sessions-volume).
</Warning>

[Point your client at your server](https://platform.claude.com/docs/en/managed-agents/self-hosted/call-the-api#point-your-client-at-your-server) and then [create a scheduled deployment](https://platform.claude.com/docs/en/managed-agents/scheduled-deployments#create-a-scheduled-deployment) as you would on the hosted service. Your server accepts only user messages as initial events and only memory stores as resources. A scheduled deployment therefore can’t use a repository or an uploaded file.

The credential that you create a scheduled deployment with determines what its runs can access:

* **A person’s sign-in:** Runs act as that person with the default access of the `user` role, even if the person is an administrator. If the runs need another person’s subagent, skill, or memory store, your server saves the scheduled deployment but refuses every run.
* **The server API key:** Runs have an administrator’s access, and they continue after you replace the key.

Only the creator can update a scheduled deployment, unpause it, or run it manually. An administrator can read, pause, or archive anyone’s.

## Check that runs start

When something that a schedule uses is archived or missing, such as a vault, your server refuses the run and pauses the schedule. With the server API key, [list the runs that have errors](https://platform.claude.com/docs/en/managed-agents/scheduled-deployments#deployment-runs). Use each error to [fix a scheduled deployment that stops starting sessions](https://platform.claude.com/docs/en/managed-agents/self-hosted/troubleshooting#scheduled-runs-fail).

To get an alert when a scheduled run starts no session, first [send your server’s metrics](https://platform.claude.com/docs/en/managed-agents/self-hosted-data-and-access#where-the-log-traces-and-metrics-go) to Prometheus. Then, load the `CMAScheduledRunsMissed` rule from `monitoring/prometheus-alerts.yaml` in your release’s archive. When the alert fires, look for `deployment_id` in the server’s log to find the scheduled deployment.

A run counts as a success as soon as its session starts, even if a model call then fails. To confirm that the agent finished the work, read the session history.

## Stop the runs of someone who leaves

When a person leaves or loses their role, their scheduled deployments keep starting sessions in their name. To stop the runs permanently, follow these steps as an administrator:

1. In your identity provider, look up the person’s subject. It’s their `sub` claim unless you [set `subject_claim`](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#issuer-entries) to another.
2. [List scheduled deployments](https://platform.claude.com/docs/en/api/beta/deployments) with the percent-encoded subject in the `created_by_ids[]` query parameter. Send both the `managed-agents-2026-04-01` and `self-hosted-2026-12-01` betas, or your server lists everyone’s.
3. Check that each result names the person as its creator.
4. [Archive each scheduled deployment](https://platform.claude.com/docs/en/managed-agents/scheduled-deployments#managing-deployment-lifecycle) that the person created.

If the person also had the server API key, review the scheduled deployments created with that key. To list them, use `server` as the subject.

## Late and skipped runs

A run can start late or not at all in these situations:

| Situation | What happens |
| ----- | ----- |
| Every server is busy | The run waits up to 30 minutes so that people’s messages go first, and then it starts. A schedule that comes due several times meanwhile runs once. |
| The run meets a temporary error, such as a rate limit | Your server retries every 2 minutes for up to an hour. A schedule that runs more often than hourly gets no retries. |
| Every server is down | After the outage, only the latest missed run starts, and only if it’s less than an hour late. |

To find skipped runs, search the server’s log for `skipped a deployment's scheduled runs`. If busy servers often delay runs, add a server or raise `scheduler.max_concurrent_turns`.

## Considerations

* **A run can stop to wait for a person:** A wait for approval can hold a worker for an hour. Give the agent tools that need no approval and say in the run’s first message that nobody is there to answer questions.
* **Restoring a backup can restart schedules:** A restore undoes later pauses and archives, so [pause the restored schedules](https://platform.claude.com/docs/en/managed-agents/self-hosted/restore-a-backup#schedules-and-workflows) before you start a server.

## Next steps

<CardGroup cols={2}>
  <Card title="Scheduled deployments" icon="arrows-clockwise" href="https://platform.claude.com/docs/en/managed-agents/scheduled-deployments">
    Write a schedule, set a budget on each run, and start a run manually.
  </Card>
</CardGroup>
