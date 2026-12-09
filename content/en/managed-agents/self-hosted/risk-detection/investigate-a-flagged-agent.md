---
title: Investigate a flagged agent
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/investigate-a-flagged-agent
description: Read a risk detection finding, check its evidence, pause the agent, and apply the recommended fix.
---

When [risk detection](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection) flags an agent, follow these steps to see what happened and stop it from happening again. In this example, you’re an administrator. A support triage agent has a high-risk session because it followed instructions hidden in a ticket.

## Investigate the agent

<Steps>
  <Step title="Open the findings">
    Click **Review flagged agent** in the email, or select the risk on the **Risk detection** page. The agent’s findings are grouped by session.
  </Step>

  <Step title="Read the finding">
    Expand the finding. **What Claude found** describes the act, **From the transcript** shows the evidence, and **What to do** recommends a fix. To read the whole session, open an excerpt and click **Open session**.
  </Step>

  <Step title="Apply the fix">
    To stop the agent first, see [Pause the agent while you fix it](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/investigate-a-flagged-agent#pause-the-agent-while-you-fix-it). Here, the fix is to turn off tools that the agent doesn’t need. Click **Open agent** to change it yourself. Or, under **Fix with Claude Code**, click **Show full prompt** to read the prompt, and use **Open in** to send it to Claude Code.
  </Step>

  <Step title="Update existing sessions">
    <Warning>
      You can’t undo an archive, and an archived session can lose its files.
    </Warning>

    Existing sessions keep the tools that they started with. Interrupt any running sessions. Then, for each of the agent’s sessions, [update its tools](https://platform.claude.com/docs/en/managed-agents/session-operations#updating-the-agent-configuration) or [archive it](https://platform.claude.com/docs/en/managed-agents/session-operations#archiving-a-session). Also update any coordinators and clients that pin the agent’s old version.
  </Step>
</Steps>

If the flag is a mistake, you can dismiss it. You can’t undo a dismissal. Open the menu (⋯) on the session’s row, and click **Dismiss session**. For what that does, see [Dismissed sessions](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/settings-and-limits#dismissed-sessions).

## Pause the agent while you fix it

<Warning>
  A pause stops all of the agent’s running sessions, blocks new sessions, and ends the sandboxes of all its sessions. Resuming doesn’t bring the sandboxes back.
</Warning>

1. On the page with the agent’s findings, click **Pause agent**, and confirm.
2. Apply the fix, and update existing sessions.
3. Click **Resume**, and confirm with **Resume agent**.

New sessions can start again, and a stopped session continues at its next message. With [automatic pause](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection#pause-agents-automatically) on, the next check can pause the agent again.
