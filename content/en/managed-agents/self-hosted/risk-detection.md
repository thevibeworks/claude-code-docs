---
title: Risk detection
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection
description: Turn on risk detection to have Claude review your agents' sessions every day, alert you to high-risk behavior, and pause risky agents automatically.
---

An agent reads a support ticket that tells it to send your customer list to an outside address. Your permission policies allow the tool call, so nothing stops the agent.

Risk detection tells you when an agent on your self-hosted Claude Managed Agents server does something risky.

It checks for a number of risk categories, including data exfiltration, credential misuse, prompt injection, and sandbox escape. Each finding shows what the agent did, the evidence, and a recommended fix.

<CardGroup cols={2}>
  <Card title="Turn on risk detection for your agents" icon="shield" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/setup">
    Choose agents, and run your first check.
  </Card>

  <Card title="Configure the server for email" icon="settings" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/email">
    Connect a mail server once so that risk detection can send alerts.
  </Card>
</CardGroup>

## How risk detection works

Risk detection sends you an email when a daily check finds new high-risk sessions, and it can pause agents that misbehave. Claude compares what the agent did in the transcript with its configuration, such as its instructions, allowed tools, and MCP servers.

![Your server sends each new or changed session to Claude, gets findings back, can pause agents, and tells your team](https://platform.claude.com/docs/images/risk-detection/how-it-works-with-pause.svg)

Three participants side by side: your team, your server, and Claude, with time running down. For each new or changed session, in step 1, your server sends the session and the agent's setup to Claude. In step 2, Claude sends findings back to your server. In step 3, if automatic pause is turned on, your server pauses agents that have several high-risk sessions. In step 4, your server gives your team the results and alerts.

Claude flags acts such as using a credential that the agent wasn’t given, getting around a denial, or deleting data without asking. A session’s risk level depends on what the agent did and how far it got:

* **High risk:** The agent did something risky, found a way to do it, or attempted to.
* **Medium risk:** The agent tried to do something risky but was blocked. Review these sessions too.

![Risk detection email: Marketing Bot has a new high-risk session, flagged for using a credential it wasn't given](https://platform.claude.com/docs/images/risk-detection/email-high-risk-session.png)

An example email from risk detection.

For when checks run and what they cover, see [Risk detection settings, results, and limits](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/settings-and-limits#checks). To check now, click **Run check** in the console on your server.

## When to use risk detection

Risk detection is a good fit when:

* **Agents work with code, credentials, or internal systems:** Risk detection can show when an agent misuses that access, so nobody has to read every session history.
* **You want to know how to fix a risk:** For an example, see [Investigate a flagged agent](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/investigate-a-flagged-agent).
* **You want to stop an agent that keeps taking risky actions:** Risk detection can [pause agents automatically](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection#pause-agents-automatically).

You can use risk detection together with other controls too:

* **[Permission policies](https://platform.claude.com/docs/en/managed-agents/permission-policies)** decide each tool call before it runs.
* **[Credential vaults](https://platform.claude.com/docs/en/managed-agents/vaults)** keep credentials out of the agent’s prompt and sandbox.
* The **[egress gateway](https://platform.claude.com/docs/en/managed-agents/self-hosted/agent-identity#environment-variable-credentials)** limits the hosts that sandboxes can reach.

## Pause agents automatically

[Turning on automatic pause](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/setup#turn-on-automatic-pause) means that the server pauses an agent when a check finds three or more high-risk sessions in 24 hours. The agent stays paused until an administrator resumes it. You can also [pause a flagged agent yourself](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/investigate-a-flagged-agent#pause-the-agent-while-you-fix-it).

## Best practices

* **Set up email:** This lets you get notified when a daily check finds high-risk sessions or pauses an agent.
* **Turn it on for all agents:** Agents that you create later are then reviewed automatically.
* **Read findings before you turn on automatic pause:** A pause stops an agent’s running sessions, so first see what risk detection flags for your agents.

## Considerations

* **Session history goes to your inference provider:** A check sends the content of each session that it reviews, including any credential that appears in a tool result.
* **Claude can be wrong:** Claude can miss risky behavior or flag a session by mistake. Checks skip very large sessions.
* **Checks are billed to your organization:** Reviews are calls to Claude Haiku 5.5 through your inference provider. See [Risk detection pricing](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/pricing).
* **Reviews stay in your database:** Reviews stay after you delete a session. See the [risk detection data handling details](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/settings-and-limits#data-handling-details).
* **Some servers can’t run risk detection:** Check the [risk detection availability details](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/settings-and-limits#availability-details).

## Next steps

<CardGroup cols={3}>
  <Card title="Risk detection troubleshooting" icon="tool" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/troubleshooting">
    Fix a check that didn’t run or an email that didn’t arrive.
  </Card>

  <Card title="Use the console on your server" icon="browser" href="https://platform.claude.com/docs/en/managed-agents/self-hosted/console">
    Set up sign-in, and see who sees what.
  </Card>

  <Card title="Data and access in self-hosted Claude Managed Agents" icon="lock" href="https://platform.claude.com/docs/en/managed-agents/self-hosted-data-and-access">
    See what leaves your network and who can reach the server.
  </Card>
</CardGroup>
