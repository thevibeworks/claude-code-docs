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

# Auto mode checks on an LLM gateway

> Prepare and test your LLM gateway so that the model provider can review Claude's actions in Auto mode, and see what users get when no verdict arrives

In [**Auto mode**](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled), a safety check reviews Claude's actions and blocks the ones it judges risky. On an [LLM gateway](https://claude.com/docs/third-party/claude-desktop/gateway.md) deployment, the model provider behind your gateway does the review by default, and its decision on each action is called a verdict. Claude Code's built-in safety check, which [can take over](#who-reviews-actions-in-auto-mode), is temporary.

> [!NOTE]
>
> If a message in Claude Desktop sent you here and you don't manage the gateway, see [what each message means](https://claude.com/docs/third-party/claude-desktop/gateway.md#auto-mode-checks).

## Keep Auto mode working after the built-in safety check ends

Claude Code's built-in safety check ends on February 16, 2027, at 10 AM Pacific Time (18:00 UTC), for all organizations, in Code sessions, tasks, and scheduled tasks. After the check ends, Auto mode relies on the provider's review, and sessions that get the provider's verdicts work as before. An action that needs a review and doesn't get one [waits for a user's approval or doesn't run](#what-users-see-after-the-built-in-safety-check-ends).

In announcements about this change, "client-side checks" means the built-in safety check, and "server-side checks" means the provider's review. Do the following before the check ends:

**1. Have your gateway pass the provider's review through**

Meet the [requirements for Auto mode checks](#gateway-requirements-for-auto-mode-checks), which also list the session details that the review sends to your gateway and your provider.

**2. Test each model**

[Test Auto mode checks on one device](#test-auto-mode-checks-on-one-device) with each model that your users can select.

**3. Turn Server-side Auto mode checks back on, if you turned the setting off**

If you turned the setting off to keep session details from your provider, read [Turn off server-side Auto mode checks](#turn-off-server-side-auto-mode-checks) first.

Once the test passes, set `inferenceGatewayAutoModeServerChecks` to `true` [wherever you set it to `false`](#where-to-change-the-server-side-checks-setting). Then have users quit and reopen Claude Desktop and start new sessions.

**4. Update Claude Desktop on every device**

Update to 19.9903.1 or later. After the check ends, turns in Auto mode can fail on earlier versions, with an error such as `Auto mode needs a newer version of Claude Code`. If you install Claude Code on SSH hosts yourself, [update those hosts first](https://claude.com/docs/third-party/claude-desktop/ssh-hosts.md#install-new-versions-before-devices-update).

If your gateway or provider can't return verdicts by the time the built-in safety check ends, turn off **Allow Auto mode** ([`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled)), which removes Auto mode from both tabs. If turns in the Claude tab still fail in **Manual** mode after that, also [turn off **Server-side Auto mode checks**](#turn-off-server-side-auto-mode-checks). Each change takes effect once each user [quits and reopens Claude Desktop](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#when-a-configuration-change-on-a-device-takes-effect).

The end of the check also [lets browser actions in bypass permissions mode run without a review](https://claude.com/docs/third-party/claude-desktop/browser.md#site-approvals-and-protections-in-the-built-in-browser).

## Who reviews actions in Auto mode

One of these does the review:

* **The model provider behind your gateway (the default)**: the session asks for the review in its normal request, and the provider returns its verdicts with the response. The request describes the session to the provider, with [details such as folder paths and a user name](#gateway-requirements-for-auto-mode-checks). The session sends no separate request for an action that gets a verdict.
* **Claude Code's built-in safety check**: until it ends, it reviews actions on devices where the provider's review is off, and it can take over when no verdict arrives. It sends its own requests through your gateway, and you pay for them like the rest of your usage. See [what your gateway must accept](https://claude.com/docs/third-party/claude-desktop/configuration.md#automodeenabled) for this check, and how to [choose its model](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#choose-the-auto-mode-classifier-model).

![Diagram of the provider's Auto mode review. A session in Claude Desktop sends a request through your gateway to the model provider, with the beta value and the safeguards field. The provider returns its verdicts through your gateway, in the safeguard\_results field, along with the tool\_use IDs. Your gateway passes these parts through. If no verdict arrives, Claude Code's built-in safety check can take over until that check ends, and it sends its own requests through your gateway.](https://mintcdn.com/claude-ai/Qee3oBM33zKlZUxY/images/third-party/diagrams/gateway-auto-mode-review.svg?fit=max\&auto=format\&n=Qee3oBM33zKlZUxY\&q=85\&s=a626bdc113b081b3ab8a7490d7679de6)

Sessions ask the provider for the review while **Server-side Auto mode checks** ([`inferenceGatewayAutoModeServerChecks`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencegatewayautomodeserverchecks)) is on. If you don't set the key, the setting is on. After the built-in safety check ends for all organizations, Claude Desktop 19.9903.1 or later asks your provider for the review [even with the setting off](#turn-off-server-side-auto-mode-checks).

## Gateway requirements for Auto mode checks

For the provider's review, your gateway needs to pass these parts through unchanged wherever they appear in a request or a response. Sessions in the Claude tab in **Manual** mode [send the same parts](#review-of-shell-commands-in-manual-mode).

| What to pass through | Where it appears |
| - | - |
| The `dangerous-tool-use-2026-09-03` value, or in newer versions of Claude Code the `dangerous-tool-use-2026-10-15` value. Accept both, because a request carries one or the other | The `anthropic-beta` request header |
| The `safeguards` field | The top level of the request body |
| The `safeguard_results` field | The `delta` object of the `message_delta` streaming event, or the top level of a non-streaming response |
| The `id` of each `tool_use` content block | The `content_block_start` streaming events, or the `content` array of a non-streaming response |

Have your gateway accept unknown keys anywhere in the `safeguards` field and pass them through. The field's contents can change between Claude Desktop versions. The provider also needs to run the review, so [test each model](#test-auto-mode-checks-on-one-device) that your users can select.

> [!WARNING]
>
> The `safeguards` field describes the session so that the provider can judge each action. A gateway that logs request bodies logs this field too. The field includes details such as the following:
>
> * [Auto mode rules](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#tune-the-auto-mode-classifier), including any that your organization or, in Code sessions, the user added
> * Permission rules and folder paths, including the user's home folder
> * A user name, such as the login name on the device or the part of the user's Git email address before the `@`
> * Git state such as the branch, the remotes, and the number of changed files

### Gateways that forward to Amazon Bedrock

The Converse API doesn't pass the review through. Have your gateway send requests in one of these ways:

* **In the [InvokeModel format](https://code.claude.com/docs/en/llm-gateway-protocol#api-formats)**: Amazon Bedrock reads beta values from the `anthropic_beta` body field, not from the `anthropic-beta` header. For each request whose `anthropic-beta` header carries the `dangerous-tool-use-2026-09-03` or the `dangerous-tool-use-2026-10-15` value, have your gateway put that value in the `anthropic_beta` field.
* **To an endpoint that implements the Anthropic Messages API**, such as [Amazon Bedrock Mantle](https://claude.com/docs/third-party/claude-desktop/mantle.md)

## Test Auto mode checks on one device

Run the test on a device where **Server-side Auto mode checks** is on, as it is by default in current versions of Claude Desktop. If it's off, [turn it on](#where-to-change-the-server-side-checks-setting) for one test device. For that, pick a device that isn't signed in to an Enterprise Admin Console organization, because the console can't limit the setting to a group. With a profile or a bootstrap server, change only that device's profile or the response for its user.

**1. Start a Code session in Auto mode**

Note the time in UTC. Start a new Code session on the device itself, not on an SSH host. Select a [model that supports Auto mode](https://code.claude.com/docs/en/permission-modes#eliminate-prompts-with-auto-mode), and set the session's permission mode to **Auto**.

If the **Auto** row is missing or shows `Disabled by your organization`, check that [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) isn't `false`, and that [Claude Code managed settings](https://code.claude.com/docs/en/managed-settings) on the device don't set `disableAutoMode`.

**2. Ask for an action that Auto mode reviews**

For example, ask Claude to create a file outside the project folder or fetch a web page. If a card with **Continue** appears, select **Continue**, because the session may write its result only after you answer. Go to the next step even if the action or the turn fails.

**3. Export the diagnostic report**

Right away, go to **Help > Troubleshooting > Generate Diagnostic Report** and select **Export to file**.

**4. Read the result**

In the saved `.zip` file, open `cli-diagnostics-log.txt` and find the lines whose `event` is `cli_api_auto_mode_server_check`. Every session on the device writes to this log, so read only the lines whose `timestamp` is later than the time you noted. Then [look up each line](#auto-mode-check-results-in-the-diagnostic-report).

## Auto mode check results in the diagnostic report

Each `cli_api_auto_mode_server_check` line's `data` holds a `state`, a `switch`, and sometimes a `reason`. A `requested` line means that the session asked for the review, and the lines after it are the result. A session writes each kind of line only once, so start a new session for each test. The report covers streamed responses only.

* **A `verdict` line**: your gateway passes the review through. If a `no_verdict` line also appears, follow [its row](#lines-with-no_verdict) first. Then repeat the test with each model that your users can select.
* **No line**: the session recorded nothing about the review. Check that the session ran in **Auto** mode, then update Claude Desktop.
* **A line that no table lists, or steps that don't help**: share the report with your Anthropic representative

### Lines with `no_verdict`

| Reason | What it means | What to do |
| - | - | - |
| `server_no_result` | No result came back. Part of the review was dropped on the way, or the provider returned none. | Compare what the gateway sent upstream and returned to the client with [the requirements](#gateway-requirements-for-auto-mode-checks). If it passed everything through, follow the `server_unsupported` row. |
| `server_unsupported` | The provider doesn't run the review for this model or key. | Use a provider and model that run the review. If the built-in safety check hasn't ended, you can instead [turn off **Server-side Auto mode checks**](#turn-off-server-side-auto-mode-checks) for now. |
| `other_tool_use_ids` | Verdicts came back under IDs that none of the response's actions has. | Return the provider's `tool_use` IDs unchanged. |
| `server_unrecognized_result` | The session can't read the `safeguard_results` field. Actions that need a review don't run. | If the built-in safety check hasn't ended, [turn off **Server-side Auto mode checks**](#turn-off-server-side-auto-mode-checks) for now. Then compare what your gateway returned to the client with [the requirements](#gateway-requirements-for-auto-mode-checks). |
| `server_unavailable_disabled` | The provider has turned the review off. | Follow the `server_unsupported` row. |
| Any other reason that begins `server_unavailable_` | The provider couldn't run the review this time. | Run the test again later. If the line keeps appearing, share the report with your Anthropic representative. |

### Lines with `not_requested`

| Reason | What it means | What to do |
| - | - | - |
| `beta_rejected` | Your gateway, or the provider behind it, returned a `400`, `403`, `422`, `500`, or `502` to an earlier request that asked for the review, so the session stopped asking. | Check your gateway's logs for which of the two refused the request. If your gateway did, have it accept [both `dangerous-tool-use` values and the `safeguards` field](#gateway-requirements-for-auto-mode-checks). If the provider did, follow the [`server_unsupported` row](#lines-with-no_verdict). |
| `betas_disabled`, `switch` is `off` | **Server-side Auto mode checks** is off on this device. You turned it off, Claude Desktop can't read the key's value, or the key isn't set on an earlier version of Claude Desktop, where the setting is off by default. | [Turn the setting on for the device](#test-auto-mode-checks-on-one-device). On an earlier version, you can update Claude Desktop instead. |
| `betas_disabled`, `switch` is `on` | The device's own Claude Code managed settings or a compliance policy turn experimental betas off, which takes priority. | If a `requested` line follows, ignore this line. If none follows, check whether the device's [Claude Code managed settings](https://code.claude.com/docs/en/managed-settings) set `CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS`. |
| `third_party_switch_off` or `user_switch_off` | The `CLAUDE_CODE_AUTO_MODE_SERVER` variable turns off the provider's review. | Remove the variable from the test device. |

### Only a `requested` line

| What you saw | What it means | What to do |
| - | - | - |
| Claude's actions show as `Blocked` | The session couldn't read the verdicts, or the response ended before they arrived. | If the log also holds `cli_stream_failed` lines, see [Streaming and timeouts](https://claude.com/docs/third-party/claude-desktop/gateway-requirements.md#streaming-and-timeouts). Otherwise, follow the [`server_unrecognized_result` row](#lines-with-no_verdict). |
| The turn failed with an error | The request that asked for the review got an error. | See [Every Auto mode turn fails](https://claude.com/docs/third-party/claude-desktop/gateway-troubleshooting.md#every-auto-mode-turn-fails). |
| The turn finished | No action in the turn got a verdict. | Check your gateway's logs for errors on the requests that asked for the review. If you find a `500` or `502`, follow the [`beta_rejected` row](#lines-with-not_requested). If there are no errors, start a new session, and ask for an action that Auto mode reviews. |

## Turn off server-side Auto mode checks

Set [`inferenceGatewayAutoModeServerChecks`](https://claude.com/docs/third-party/claude-desktop/configuration#inferencegatewayautomodeserverchecks) to `false` to have Claude Code's built-in safety check review Auto mode's actions. Keep the setting off only until your gateway meets [the requirements](#gateway-requirements-for-auto-mode-checks), because the built-in safety check [ends for all organizations](#keep-auto-mode-working-after-the-built-in-safety-check-ends). Setting the key to `false` also stops the [review of shell commands in **Manual** mode](#review-of-shell-commands-in-manual-mode).

> [!WARNING]
>
> After the built-in safety check ends for all organizations, Claude Desktop 19.9903.1 or later asks your provider for the review even on devices where **Server-side Auto mode checks** is off, except for the [review of shell commands in **Manual** mode](#review-of-shell-commands-in-manual-mode). The setting is deprecated in favor of **Allow Auto mode** ([`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled)).
>
> * **While Auto mode is allowed**: sessions in Auto mode and Code sessions in **Plan** mode ask your provider for the review. Sessions in other permission modes, such as **Manual**, also ask for the review when Claude can act in a [browser](https://claude.com/docs/third-party/claude-desktop/browser.md) or the preview pane. Each of these requests sends session details, such as folder paths and a user name, to your gateway and your provider in the [`safeguards` field](#gateway-requirements-for-auto-mode-checks).
> * **With `autoModeEnabled` set to `false`**: Claude Desktop removes Auto mode from both tabs. Once each user [quits and reopens Claude Desktop](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#when-a-configuration-change-on-a-device-takes-effect), Code sessions don't send these requests. Sessions in the Claude tab don't send them either if [**Server-side Auto mode checks** is also off](#review-of-shell-commands-in-manual-mode).

Claude Desktop's setting takes priority over Claude Code's [`CLAUDE_CODE_AUTO_MODE_SERVER`](https://code.claude.com/docs/en/permission-modes#server-side-classifier-review) variable, so set the key even where that variable is already `0`.

> [!NOTE]
>
> From January 6, 2027, Claude Desktop 19.9903.1 or later shows users a warning where `inferenceGatewayAutoModeServerChecks` is `false` and Auto mode is allowed. To clear the warning, remove the key once [the test passes](#test-auto-mode-checks-on-one-device), or turn off **Allow Auto mode**. To hide it until 24 hours before the check ends, set [`disableConfigDeprecationWarnings`](https://claude.com/docs/third-party/claude-desktop/configuration#disableconfigdeprecationwarnings) to `true`.

### Where to change the server-side checks setting

Set `inferenceGatewayAutoModeServerChecks` to `false` or `true` in whichever of these holds the device's gateway settings:

* **A managed profile that doesn't set `bootstrapUrl`**: set the key in the profile that already holds your gateway settings. Don't add it to a profile without them, because [the managed configuration would take effect](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#which-configuration-source-applies-on-a-device), and Claude Desktop would ignore gateway settings made in the in-app configuration window.
* **A [bootstrap server](https://claude.com/docs/third-party/claude-desktop/bootstrap.md) that you host, other than a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway)**: return the key in the response.
* **The [in-app configuration window](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#open-the-configuration-window)**: use the **Server-side Auto mode checks** toggle under **Connection**. To turn the setting off where the toggle already shows off, turn it on and then off. Then use the [**Export** menu](https://claude.com/docs/third-party/claude-desktop/in-app-configuration.md#apply-locally-or-export-for-a-fleet) for a profile to deploy, or click **Apply Changes** and **Save & Restart** on a device that takes its settings from the window.
* **The [Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console.md#configure-claude-desktop)**: open **Organization settings**, go to the **Connection** page under **Desktop 3P**, and use the **Server-side Auto mode checks** switch. If the switch is off and its row shows **Reset to default**, the console already stores the setting as off. To turn the setting off where the switch shows off without that label, turn it on and then off. Then click **Save changes**.
* **A Claude apps gateway**: you [can't turn the setting off](#devices-that-a-claude-apps-gateway-configures).

The change takes effect once each user [quits and reopens Claude Desktop](https://claude.com/docs/third-party/claude-desktop/configuration-format.md#when-a-configuration-change-on-a-device-takes-effect). To confirm that the setting is off on a device, go to **Help > Troubleshooting > Generate Diagnostic Report** and select **Export to file**. In the saved `.zip` file, `managed-config.txt` lists `inferenceGatewayAutoModeServerChecks = false`.

### Devices that a Claude apps gateway configures

With a [Claude apps gateway](https://code.claude.com/docs/en/claude-apps-gateway), the gateway server included with Claude Code, you can't turn the **Server-side Auto mode checks** setting off. The devices that it configures follow the default, so their sessions ask for the provider's review.

* **Leave `inferenceGatewayAutoModeServerChecks` out**: the Claude apps gateway [doesn't start](https://code.claude.com/docs/en/claude-apps-gateway-config#claude-desktop-overlay) if a `desktop` block holds the key, and a copy of the key in a device's managed profile has no effect.
* **To avoid the review**: set [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) to `false` in the `desktop` block of each policy that serves the devices, which turns Auto mode off in Claude Desktop for everyone that the policy serves. In Claude Desktop 19.28495.1 or later, sessions in the Claude tab in **Manual** mode [still ask for the review](#review-of-shell-commands-in-manual-mode).

## What users see when no Auto mode verdict arrives

In sessions that ask the provider for the review, users see one of the following when your gateway or provider doesn't meet the requirements. After the built-in safety check [ends for all organizations](#what-users-see-after-the-built-in-safety-check-ends), it doesn't review actions in any of these cases. An action that needs a review and doesn't get a verdict then waits for a user's approval or doesn't run.

### A card or notice about the built-in safety check

The built-in safety check takes over. A Code session on the device shows a card titled **Auto mode switched to its built-in safety check for this session**, and the turn waits until the user selects **Continue**. A task, a scheduled task in Code, and a Code session on an SSH host show the same words as a notice, and the turn continues. This happens in these cases:

* No result comes back
* The provider answers that it doesn't run the review or has turned the review off
* The request gets one of these errors and then succeeds when the session sends it again without asking for the review: `400`, `403`, `422`, or a `500` or `502` whose response has no `request-id` header

If Anthropic [ended the check early](#early-end-of-the-built-in-safety-check) for your organization, the check doesn't take over in Code sessions when no result comes back or when your gateway or provider refuses the request for the review.

### No message, and work continues

Users see nothing when the `tool_use` IDs are rewritten, or the provider answers that it couldn't run the review this time. The built-in safety check reviews actions until it ends. In Claude Desktop 18.57950.2 and later, where the provider refused to judge a call or found the conversation too long, Claude Code instead refuses an edit or a file command such as `touch` in the working directories, and asks nobody.

### Actions show as blocked

When the `safeguard_results` field arrives in a form the session can't read, actions that need a review don't run and show as `Blocked`. The turn can stop with a card titled `Auto mode’s safety check was unavailable`, and a task also shows a notice that begins `Auto mode is unavailable`. As a temporary measure until the built-in safety check ends, [turn off **Server-side Auto mode checks**](#turn-off-server-side-auto-mode-checks).

### Turns in Auto mode fail

Every Auto mode turn fails when each request that asks for the review gets an error other than [those that let the built-in safety check take over](#a-card-or-notice-about-the-built-in-safety-check), such as `401`, `404`, or `413`. The same happens after a `500` or `502` whose response has a `request-id` header, because the session treats it as the provider's own error. The session doesn't send the request again without asking for the review. See [Every Auto mode turn fails](https://claude.com/docs/third-party/claude-desktop/gateway-troubleshooting.md#every-auto-mode-turn-fails).

### Find out which case a user saw

Have the user select **Continue** on any card that offers it, then go to **Help > Troubleshooting > Generate Diagnostic Report** and select **Export to file** right away. Read the report as in [Test Auto mode checks on one device](#test-auto-mode-checks-on-one-device). A Code session on an SSH host doesn't write its Auto mode lines to this report.

After a user selects **Continue**, the card stays hidden for 24 hours in that user's sessions on the same computer, so rely on the diagnostic report when you test again.

## What users see after the built-in safety check ends

No setting brings Claude Code's built-in safety check back after it ends. After the check ends for all organizations, Claude Desktop 19.9903.1 or later does the following when a session would have [switched to the built-in safety check with a card or notice](#what-users-see-when-no-auto-mode-verdict-arrives):

* **In a Code session, including one on an SSH host**: Code shows a notice that begins `Auto mode can't check actions in this session`. From then on, Code asks the user to approve actions that need a review, and each action waits for the answer. Where [Auto mode block rules](https://claude.com/docs/third-party/claude-desktop/auto-mode.md#tune-the-auto-mode-classifier) are set, Code refuses these actions instead, because only a safety check can apply the rules.
* **In a task, and in a [scheduled task](https://claude.com/docs/third-party/claude-desktop/scheduled-tasks.md) in either tab**: Claude Desktop refuses actions that need a review, and it doesn't ask anyone for approval. In a task, the refused actions include every shell command in Auto mode. If Claude keeps trying actions that need a review, the task's turn or the scheduled task's run stops.

Users can also see these approval requests and refusals on devices where [**Server-side Auto mode checks** is off](#turn-off-server-side-auto-mode-checks).

### Early end of the built-in safety check

If your gateway forwards requests to the Claude API, Anthropic can end the built-in safety check early for your organization's Code sessions. Code then asks the user to approve actions that need a review, or refuses those actions, in cases such as these:

* **Server-side Auto mode checks** is off.
* The session would have [switched to the built-in safety check](#what-users-see-when-no-auto-mode-verdict-arrives) because no result came back or the request for the review was refused.

Ending the check early doesn't affect tasks or scheduled tasks in the Claude tab, or sessions in which the provider answers that it doesn't run the review or has turned the review off.

## Review of shell commands in Manual mode

In Claude Desktop 19.28495.1 or later, a session in the Claude tab in **Manual** mode also asks the provider for the review, even where [`autoModeEnabled`](https://claude.com/docs/third-party/claude-desktop/configuration#automodeenabled) is `false`. That includes a scheduled task's runs, and a chat where [advanced file analysis](https://claude.com/docs/third-party/claude-desktop/chat.md#advanced-file-analysis) is on. Code sessions in **Manual** mode don't ask for a review of shell commands.

* **What the review covers**: shell commands, and the sub-agents that Claude starts. A command that the review flags doesn't run, and nobody is asked. A command that gets no verdict usually runs.
* **What your gateway receives**: every request of such a session carries [the same parts](#gateway-requirements-for-auto-mode-checks) as an Auto mode request, with the same details of the session.
* **If your gateway or provider refuses the request**: the session usually sends it again without asking for the review, and commands run with no review. After some errors, such as `401`, the turn fails instead.
* **To stop these requests**: [turn off **Server-side Auto mode checks**](#turn-off-server-side-auto-mode-checks). Shell commands in **Manual** mode then run with no review and, by default, no approval prompt, as in earlier versions.
