---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Policy status on the device

> Find out when Claude Code managed settings replace your Claude Desktop policy on a device, fix the cause, and monitor it from your collector

Claude Desktop checks whether Claude Code managed settings replace your policy on the device. Each time it starts Claude Code on the device for a session in the Claude or Code tab, it asks Claude Code whether Claude Code applies the [managed policy](https://claude.com/docs/third-party/claude-desktop/code-keys.md#applied-as-managed-policy) values that Claude Desktop sent. Requires Claude Desktop 5.1231.0 or later.

> [!NOTE]
>
> These sessions have their own check:
>
> * **A session over SSH**: see [Policy status on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#policy-status-on-the-remote-host)
> * **A Code session in WSL**: see [Policy status in WSL](#policy-status-in-wsl)

## How Claude Desktop reports a replaced policy

If Claude Code answers that it doesn't apply the values (a no), the session continues. Sessions in the Claude tab show no message. A Code session shows a message that begins with these words:

```text theme={null}
Your organization's policy isn't fully applied on this computer
```

Claude Desktop also reports that answer outside the session:

* **On the device**: Claude Desktop writes a warning to `main.log` in the [logs directory](https://claude.com/docs/third-party/claude-desktop/data-storage.md#where-data-lives) and to the [diagnostic report](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#generate-a-diagnostic-report). The warning names the affected session types and the fix.
* **On your collector**: if you set [`otlpEndpoint`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpendpoint), you receive a `desktop_local_policy_check_failed` event under the `service.name` value `claude-desktop`, unless you set [`otlpDesktopLogLevel`](https://claude.com/docs/third-party/claude-desktop/configuration#otlpdesktoploglevel) to `off`.

In a Code session, Claude Desktop treats a no as a yes if no restriction is lost, for example where Claude Desktop sent only your model list and Claude Code applies the same list. The session then shows no message, and Claude Desktop doesn't write the warning or send the event.

> [!WARNING]
>
> Claude Code answers yes when it applies at least one of the sent values, not necessarily all of them. Even with no message and no event, Claude Code can still leave out part of your policy.

## Apply your policy on the device

To have your Claude Desktop policy apply on the device, make a change in whichever of these supplies the device's Claude Code managed settings:

* **A `managed-settings.json` file, a configuration profile, a registry policy, or server-managed settings**: set `parentSettingsBehavior` to `"merge"` in each one that holds your Claude Code policy. Claude Code reads the key only from [the highest-priority one](https://code.claude.com/docs/en/managed-settings#how-claude-code-combines-managed-sources) that the session uses. See [Interaction with Claude Code's own managed settings](https://claude.com/docs/third-party/claude-desktop/code.md#interaction-with-claude-code%E2%80%99s-own-managed-settings).
* **A [`policyHelper`](https://code.claude.com/docs/en/settings-reference#policyhelper)**: put the limits from your Claude Desktop policy in what the helper returns. Claude Code never merges Claude Desktop's values with a helper's output. Claude Code still answers that it doesn't apply those values, and [the message, the warning, and the event](#how-claude-desktop-reports-a-replaced-policy) keep appearing.

To check the fix, have the user start a new session of each type that the warning in `main.log` names, and then generate a [diagnostic report](https://claude.com/docs/third-party/claude-desktop/installation-troubleshooting.md#generate-a-diagnostic-report). Once Claude Code answers yes, `managed-config.txt` in the report no longer lists the warning. `main.log` and your collector don't show the recovery.

## Policy check event on your collector

The `desktop_local_policy_check_failed` event carries these attributes:

* **`tab`**: `code` for a Code session, or `cowork` for a session in the Claude tab
* **`session_id`**: Claude Desktop's ID for the session that got the answer
* **`why`**: one word for why Claude Desktop reports the answer, such as `cowork_tab` for a session in the Claude tab, `sent_sandbox` for sandbox settings that Claude Desktop sent, or `helper_named` for a `policyHelper` in the device's managed settings. Requires Claude Desktop 19.28495.1 or later

Claude Desktop sends the event when Claude Code first [answers no to the policy check](#how-claude-desktop-reports-a-replaced-policy), once for Code sessions and once for sessions in the Claude tab. It sends the event again if Claude Code answers no after a restart of Claude Desktop, or after it answered yes.

The event doesn't name the device. To find the device, identify the user from the event's [user attribution](https://claude.com/docs/third-party/claude-desktop/telemetry-export.md#user-attribution) attributes, and ask that user.

## Policy status in WSL

In Claude Desktop 18.19841.0 or later, Claude Desktop asks Claude Code whether it applies your policy values in a Code session in WSL, once each time Claude Code starts there.

If Claude Code answers no, the session continues and shows the message under [Policy status on the remote host](https://claude.com/docs/third-party/claude-desktop/ssh-policy.md#policy-status-on-the-remote-host), with `wsl:<distribution>` in place of the host. Your collector receives the [`desktop_ssh_policy_check_failed` event](https://claude.com/docs/third-party/claude-desktop/ssh-policy#policy-events-in-your-collector), with `backend_kind` set to `wsl`.

To fix a distribution, set `parentSettingsBehavior` to `"merge"` in the Claude Code managed settings that the distribution uses. Claude Desktop doesn't ask again after each turn, so have the user start a new session to check the fix.
