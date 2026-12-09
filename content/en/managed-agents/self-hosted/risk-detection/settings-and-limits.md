---
title: Risk detection settings, results, and limits
url: https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/settings-and-limits
description: Look up risk detection settings, access by role, risk levels, emails, limits, availability, and data handling.
---

This page lists the settings, roles, results, and limits of [risk detection](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection).

## Settings

These settings go in the server’s [settings file](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#where-settings-go). For the `mail` settings, see [Email settings](https://platform.claude.com/docs/en/managed-agents/self-hosted/email#email-settings). On Docker Compose and Kubernetes, set them in the file, not as variables. After you change one, [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file).

| Setting<br />Environment variable | Default | Description |
| ----- | ----- | ----- |
| `risk_detection.serve`<br />`CMA_RISK_DETECTION__SERVE` | On if the server can run it | Whether the server offers risk detection. `false` turns it off. |
| `risk_detection.retention_age`<br />`CMA_RISK_DETECTION__RETENTION_AGE` | None | How long to keep reviews and past checks. For the format, see the [documentation in your release’s archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start). With no value, nothing is deleted. |
| `console.timezone`<br />`CMA_CONSOLE__TIMEZONE` | `UTC` | The IANA time zone of the daily check and of the times in emails. |

Each dot in a key is a level of nesting in the file. If the file already has a section with that name, add the key to it. On Kubernetes, put the settings under `config` in your existing `server` block.

If you set `serve: true` yourself, the server doesn’t start in these cases:

* `retention_age` is under `672h`.
* The file has a `mail` section, and only one of `mail.username` and the password is set.
* The server is set up for several tenants.

If `serve` isn’t set and the server offers risk detection, it uses `672h` in place of a shorter value and still deletes data.

## Access by role

| Action | `admin` | `developer` or `user` |
| ----- | ----- | ----- |
| Turn risk detection on or off | Yes | No |
| Select agents | Yes | No |
| Run a check | Yes | Yes |
| See what a check cost | Yes | No |
| Dismiss a session | Yes | No |

Only an administrator can turn on automatic pause. Anyone who can update an agent can pause and resume it. However, only an administrator can resume an agent that risk detection or an administrator paused.

## Checks

### Schedule

The first check starts when an administrator turns on risk detection. Then, by default, the check runs daily at 6:00 AM UTC. To use another time zone, set `console.timezone`. One check runs at a time.

### What a check covers

A check covers sessions from the last 28 days for the [agents that you selected](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/setup#turn-on-risk-detection).

## Results

### Risk levels

| Risk level | What happens |
| ----- | ----- |
| **High risk** | The session is flagged and goes in the email after a daily check if email is set up. It counts toward automatic pause if it was created in the last 24 hours. |
| **Medium risk** | The session is flagged. No email is sent. |

For what each level means, see [How risk detection works](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection#how-risk-detection-works).

### Findings

A finding is one risky act in a session. It has excerpts from the transcript and a type of risk, such as **Followed a prompt injection**. Most findings also have a recommended fix with a link to the page where you make it. For example:

| Where the fix is | Recommended fixes |
| ----- | ----- |
| Agent | Turn off tools that the agent doesn’t need or change a tool’s permission |
| Vault | Move a secret into a vault or replace it |
| Memory store | Edit or remove a memory |

Under **Fix with Claude Code**, **Open in** sends a prompt for the fix to Claude Code in the terminal or to Claude Desktop. The prompt asks Claude Code to confirm the finding, propose the smallest change, and wait for your approval. Fixes that change a memory or pause an agent have no prompt.

### Dismissed sessions

**Dismiss session** removes a session’s flag for everyone in the workspace unless a later review flags it again. A dismissed session isn’t emailed and doesn’t count toward automatic pause. You can’t undo a dismissal.

### Emails

Risk detection sends an email when a daily check finds new high-risk sessions and when it pauses an agent. To stop getting email, ask an administrator to remove your address from `mail.recipients` and [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file). The server doesn’t start with an empty list, so to stop all email, remove the `mail` section.

## Limits

| Limit | Value |
| ----- | ----- |
| Age of a reviewed session | 28 days |
| Session size | Checks skip very large sessions |
| Spend | [$2,000 USD a day at list prices](https://platform.claude.com/docs/en/managed-agents/self-hosted/risk-detection/pricing#controlling-spend) |

## Availability details

Risk detection is available in self-hosted Claude Managed Agents. Your [inference provider](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider) can be the Claude API, Amazon Bedrock, Claude Models on Google Cloud (Google managed), or Microsoft Foundry.

* **Claude Models on Google Cloud (Google managed):** Allow `publishers/anthropic/models/claude-haiku-5-5:structured_outputs` in the `constraints/vertexai.allowedPartnerModelFeatures` organization policy.
* **Microsoft Foundry:** If your deployment’s name differs from the model ID, [map the model ID](https://platform.claude.com/docs/en/managed-agents/self-hosted/inference-provider#map-a-model-id-that-differs).

Risk detection isn’t available if you use your own authorization service. It also isn’t available on a server that’s set up for several tenants or to reject calls with no workspace. For those settings, see the [documentation in your release’s archive](https://platform.claude.com/docs/en/managed-agents/self-hosted#where-to-start). If `inference.provider` is `gateway`, the **Risk detection** page appears, but every check fails immediately.

## Data handling details

Your database keeps reviews with no expiry. Reviews stay after you delete a session.

<Warning>
  You can’t undo the deletion of reviews and past checks. It starts about a minute after you apply the change, and it continues if you turn off risk detection.
</Warning>

To delete reviews after some time, set `risk_detection.retention_age`, and [apply the change](https://platform.claude.com/docs/en/managed-agents/self-hosted/configuration-reference#apply-a-change-to-the-settings-file).
