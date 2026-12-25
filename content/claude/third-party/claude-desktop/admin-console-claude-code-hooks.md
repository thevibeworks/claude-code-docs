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

# Add Claude Code hooks and a status line from the Enterprise Admin Console

> Deliver hooks and a status line to Claude Code in the terminal from the Enterprise Admin Console, and check that the hooks run on each computer.

If you [manage Claude Code in the terminal from the Enterprise Admin Console](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md), the JSON on the **Claude Code** page can set [`hooks`](https://code.claude.com/docs/en/hooks) and `statusLine`. Both settings run commands on the developer's computer. Claude Code applies them as managed settings and doesn't ask the developer first.

The two settings require Claude Code 2.1.336 or later. Earlier versions ignore them and still use your connection.

## Add hooks and a status line as JSON

Before you start, check [when your hooks don't apply](#when-claude-code-runs-without-your-hooks). On some computers, setting `hooks` stops Claude Code from using your connection.

**1. Install the program on each computer**

The console delivers the setting but doesn't install the program. If the program is missing and `onFailure` is `block`, Claude Code blocks each tool call that the hook matches.

**2. Write the hook**

Write each hook with `args` and a full path. Claude Code then starts the program directly, without a shell.

A hook in the organization-wide JSON applies on macOS, Linux, and Windows alike. If the program's path differs by operating system, and your organization has a parent organization, set the hook in the policy of a group whose developers all use that system.

This example runs a program before Claude uses its Write, Edit, or NotebookEdit tool, and blocks the change if the program fails:

```json theme={null}
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Write|Edit|NotebookEdit",
        "hooks": [
          {
            "type": "command",
            "command": "/opt/corp/bin/license-scan",
            "args": ["--stdin"],
            "onFailure": "block"
          }
        ]
      }
    ]
  }
}
```

A hook can also approve a tool call. If your hook answers `allow`, Claude Code runs the call without asking the developer, unless a deny or ask rule matches the call. A Bash command that your hook approves runs outside the sandbox by default. See [the limits of the sandbox](#how-hooks-and-the-status-line-combine-with-other-settings).

**3. Save the JSON**

If your organization has a parent organization, try your hooks in one group's policy first. If a `PreToolUse` hook has a value that Claude Code can't read, Claude Code loads none of your hooks. Claude Code shows the developer a settings error at each start, and the developer can continue without your hooks.

Add the settings to the JSON, and click **Save changes**:

* **For a group**: go to **Organization settings > People > Permission policies**, and open the group's policy. The policy's JSON is in its **Claude Code** section.
* **For everyone**: go to **Organization settings > Products > Claude Code**

**4. Test the hook**

After a developer starts Claude Code again, the **Managed settings (remote)** row of `/status` in Claude Code names which of `hooks` and `statusLine` Claude Code took from your JSON. It names `hooks` even if Claude Code couldn't read them, and the settings error at the start says so.

A misspelled name inside a hook, such as `onfailure`, or a misspelled matcher gives no warning, so test a change that your hook must block.

## When Claude Code runs without your hooks

Check for these cases, among others:

* **A developer uses Claude Desktop**: on Claude Desktop 19.56994.0 or later, your hooks run in [Code sessions on the developer's computer](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#add-claude-code-settings-as-json), but not in SSH or WSL sessions, tasks, or chats. On a computer with Claude Code managed settings, your hooks run in Code sessions only if those settings have `"parentSettingsBehavior": "merge"` and don't set `allowManagedHooksOnly` to `true`.
* **A computer has Claude Code managed settings that don't name your organization**: Claude Code in the terminal and in VS Code [ignores your console completely](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#which-settings-take-priority)
* **A computer doesn't accept your organization's commands**: a computer applies `hooks` and `statusLine` only if it [accepts your organization's commands](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#settings-that-run-commands). A computer with no managed settings accepts them, unless another organization's commands ran in the developer's user account in the last 30 days. If your JSON sets `hooks`, Claude Code doesn't use your connection on a computer that doesn't accept them, and doesn't start there unless the developer or the computer sets a provider.
* **The gateway's own settings apply**: if [**Gateway-managed Claude Code**](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#credentials-and-gateways) is on with **Interactive sign-in** and no identity provider, the gateway's own settings apply after a developer runs `/login` in Claude Code. Neither `hooks` nor `statusLine` then applies, on any computer.
* **A developer signs out or uses `--bare`**: a developer who signs out, or who starts `claude` with `--bare`, uses Claude Code in the terminal without your hooks. To stop both, [require the sign-in with managed settings](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#require-the-sign-in-with-managed-settings). Claude Code then refuses `claude --bare`, and refuses a session on a cloud provider or a gateway for a developer who isn't signed in. For other ways around your settings, see [Security considerations](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#security-considerations).
* **A developer has a version before 2.1.336**: to stop Claude Code versions that ignore your hooks from starting, set `requiredMinimumVersion` in the computer's managed settings. For the steps, see [Require the sign-in with managed settings](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code.md#require-the-sign-in-with-managed-settings).

## How hooks and the status line combine with other settings

`hooks` and `statusLine` combine with other settings this way:

* **The computer's managed settings**: in the terminal and in VS Code, the computer's hooks and your hooks both run. Your status line replaces the computer's status line. If you set none, the computer's status line shows. Before Claude Code 2.1.337, the computer's status line doesn't show, even if you set none.
* **The developer's own settings**: the developer's hooks also run, unless you set `allowManagedHooksOnly`. The developer's `disableAllHooks` doesn't stop your hooks. Your status line shows in place of the developer's status line. The VS Code panel has no status line.
* **The sandbox**: a hook can approve a tool call. Claude Code then runs the call without asking the developer, unless a deny or ask rule matches the call. A Bash command that your hook approves runs outside the sandbox if nothing turns the sandbox on.
  * To turn the sandbox on, list hosts in **Allowed egress hosts**, with no `*` entry, or use the computer's managed settings. `sandbox.enabled` in your JSON doesn't turn the sandbox on.
  * Whichever setting turns the sandbox on, the command still runs outside it on native Windows, or where the sandbox can't start. A command that the developer excludes from the sandbox also runs outside it.
* **A group's policy**: hooks in a policy add to the organization-wide ones. `disableAllHooks` set to `true` in a policy turns off your hooks and status line for that group. It also turns off the developers' own hooks and status lines. The computer's hooks and status line still run.

## Check your hooks on every computer

`/status` in Claude Code shows one computer. To see every computer that sends telemetry, use your own OpenTelemetry collector. Fill in **OTLP endpoint** on the **Telemetry & updates** page. Then add this `env` entry to your JSON on the **Claude Code** page, beside your `hooks`, so that the data includes the computer's name. Claude Code doesn't send the name to Anthropic.

```json theme={null}
{
  "env": {
    "OTEL_RESOURCE_INCLUDE_HOST": "1"
  }
}
```

Each session then sends these log events to your collector. A record's body is the event's name, such as `claude_code.hook_registered`. Its `event.name` attribute is the same name without `claude_code.`.

| Event | What it shows | Attributes to use |
| :- | :- | :- |
| `claude_code.managed_settings_resolved` | Claude Code received your console settings | `managed_settings.trigger` is `startup`, and `managed_settings.sources` includes `remote` |
| `claude_code.hook_registered`, one for each hook | Claude Code loaded a managed hook | `hook_source` is `policySettings`, with `hook_event` and `hook_type` |
| `claude_code.hook_execution_complete` | Claude Code ran the hooks for an event | `hook_event`, `hook_name`, `num_success`, `num_blocking`, `num_non_blocking_error` |

`hook_name` holds the event and the tool, such as `PreToolUse:Write`. Each record also has `session.id`, `process.owner`, and, unless **End-user attribution** is off, `enduser.id`. The resource of each record has `host.name`, and the Claude Code version as `service.version`. For the full list of attributes, see [Monitoring](https://code.claude.com/docs/en/monitoring-usage) in the Claude Code docs.

Use the events to answer these questions for the period that you check:

* **Which computers have the hook**: list the `host.name` values of the `hook_registered` events whose `hook_source` is `policySettings` and whose `hook_event` is your hook's event
* **Which sessions started without the hook**: find each `session.id` that has a `managed_settings_resolved` event whose `managed_settings.trigger` is `startup`, but no `hook_registered` event for your hook. Group these sessions by `service.version`, because Claude Code versions before 2.1.336 ignore your hooks. These versions also leave out `host.name`, so use `enduser.id` or `process.owner` for them. On 2.1.336 or later, one cause is a computer that doesn't [accept your organization's commands](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#settings-that-run-commands).
* **Whether the hook ran and blocked**: for each `host.name`, total each of `num_success`, `num_blocking`, and `num_non_blocking_error` of the `hook_execution_complete` events whose `hook_event` is your hook's event. The counts arrive as text, so convert them to numbers first.

The events have these limits:

* **A session that sends nothing doesn't appear**: this covers a developer who is signed out, and the sessions under **Which sessions send** in [Where data goes](https://claude.com/docs/third-party/claude-desktop/admin-console-claude-code-reference.md#where-data-goes). A signed-out developer's sessions run without your hooks, even on a computer that's on your list. Compare the computers in your collector with your organization's own list of computers.
* **The events don't tell your hook from the computer's own**: `hook_registered` gives only the hook's event and type, not its program. A hook from the computer's managed settings also shows `policySettings`.
* **`hook_execution_complete` counts every hook for the event together**: this includes the developer's own hooks, unless you set `allowManagedHooksOnly`
* **`num_blocking` also counts a hook that didn't run**: with `onFailure` set to `block`, a missing program or a timeout blocks the tool call
